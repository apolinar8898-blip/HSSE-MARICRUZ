"use server";
import { revalidatePath } from "next/cache";
import { z } from "zod";
import { supabaseServidor } from "@/lib/supabase/servidor";
import type { Resultado } from "./obras";

export const MIME_PERMITIDOS = [
  "application/pdf",
  "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
  "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
  "image/jpeg", "image/png", "image/heic", "video/mp4",
] as const;
const LIMITE_BYTES = 50 * 1024 * 1024;

const Preparar = z.object({
  obraId: z.string().uuid(),
  documentoId: z.string().uuid().optional(), // si existe, se agrega una versión
  carpetaId: z.string().uuid(),
  titulo: z.string().trim().min(2),
  codigo: z.string().trim().optional(),
  vigenciaHasta: z.string().regex(/^\d{4}-\d{2}-\d{2}$/).optional().or(z.literal("")),
  requisitos: z.array(z.string().uuid()).default([]), // ids de cumplimiento_requisito
  archivo: z.object({ nombre: z.string(), mime: z.enum(MIME_PERMITIDOS), bytes: z.number().int().positive().max(LIMITE_BYTES) }),
});

function limpiarNombre(nombre: string) {
  return nombre.normalize("NFD").replace(/[̀-ͯ]/g, "").replace(/[^a-zA-Z0-9._-]+/g, "-").slice(-80);
}

/** Paso 1 de la carga: crea el documento si es nuevo y devuelve la ruta donde subir el archivo. */
export async function prepararCarga(entrada: z.input<typeof Preparar>): Promise<Resultado<{ documentoId: string; version: number; ruta: string }>> {
  const p = Preparar.safeParse(entrada);
  if (!p.success) return { ok: false, error: p.error.issues.map((i) => `${i.path.join(".")}: ${i.message}`).join("; ") };
  const d = p.data;
  const supabase = await supabaseServidor();

  const { data: obra } = await supabase.from("obras").select("id, empresa_id").eq("id", d.obraId).single();
  const { data: carpeta } = await supabase.from("carpetas").select("id, clave, norma_id, normas(clave)").eq("id", d.carpetaId).single();
  if (!obra || !carpeta) return { ok: false, error: "Obra o carpeta no encontrada" };

  let documentoId = d.documentoId;
  let version = 1;
  if (documentoId) {
    const { data: doc } = await supabase.from("documentos").select("version_actual, documento_versiones(version)").eq("id", documentoId).single();
    if (!doc) return { ok: false, error: "Documento no encontrado" };
    version = Math.max(0, ...doc.documento_versiones.map((v: { version: number }) => v.version)) + 1;
  } else {
    const { data: doc, error } = await supabase.from("documentos").insert({
      empresa_id: obra.empresa_id, obra_id: obra.id, norma_id: carpeta.norma_id, carpeta_id: carpeta.id,
      titulo: d.titulo, codigo: d.codigo || null, vigencia_hasta: d.vigenciaHasta || null,
    }).select("id").single();
    if (error) return { ok: false, error: `No se pudo crear el documento: ${error.message}` };
    documentoId = doc.id;
    if (d.requisitos.length > 0) {
      const { error: eEv } = await supabase.from("evidencia_requisito").insert(
        d.requisitos.map((c) => ({ cumplimiento_id: c, documento_id: doc.id, empresa_id: obra.empresa_id, obra_id: obra.id })),
      );
      if (eEv) return { ok: false, error: `Documento creado, pero no se ligó a los requisitos: ${eEv.message}` };
    }
  }
  const norma = (carpeta.normas as unknown as { clave: string }).clave.toLowerCase();
  const ruta = `${obra.empresa_id}/${obra.id}/${norma}/${carpeta.clave}/${documentoId}/v${version}-${limpiarNombre(d.archivo.nombre)}`;
  return { ok: true, datos: { documentoId: documentoId!, version, ruta } };
}

const Confirmar = z.object({
  obraId: z.string().uuid(),
  documentoId: z.string().uuid(),
  version: z.number().int().positive(),
  ruta: z.string().min(10),
  sha256: z.string().regex(/^[0-9a-f]{64}$/),
  bytes: z.number().int().positive().max(LIMITE_BYTES),
  mime: z.enum(MIME_PERMITIDOS),
  comentario: z.string().trim().optional(),
  enviarARevision: z.boolean().default(true),
  vigenciaHasta: z.string().regex(/^\d{4}-\d{2}-\d{2}$/).optional().or(z.literal("")),
});

/** Paso 2: con el archivo ya en el almacenamiento, registra la versión (con SHA-256) y la envía a revisión. */
export async function confirmarVersion(entrada: z.input<typeof Confirmar>): Promise<Resultado<{ versionId: string }>> {
  const p = Confirmar.safeParse(entrada);
  if (!p.success) return { ok: false, error: "Datos de la versión inválidos" };
  const d = p.data;
  const supabase = await supabaseServidor();
  const { data: obra } = await supabase.from("obras").select("empresa_id").eq("id", d.obraId).single();
  if (!obra) return { ok: false, error: "Obra no encontrada" };
  if (!d.ruta.startsWith(`${obra.empresa_id}/${d.obraId}/`)) return { ok: false, error: "Ruta de archivo inválida" };

  const { data: v, error } = await supabase.from("documento_versiones").insert({
    documento_id: d.documentoId, empresa_id: obra.empresa_id, obra_id: d.obraId, version: d.version,
    storage_path: d.ruta, sha256: d.sha256, tamano_bytes: d.bytes, mime: d.mime, comentario: d.comentario || null,
  }).select("id").single();
  if (error) return { ok: false, error: `No se registró la versión: ${error.message}` };

  if (d.vigenciaHasta) await supabase.from("documentos").update({ vigencia_hasta: d.vigenciaHasta }).eq("id", d.documentoId);
  if (d.enviarARevision) {
    const { error: eR } = await supabase.rpc("enviar_a_revision", { p_version_id: v.id });
    if (eR) return { ok: false, error: `Versión guardada, pero no se envió a revisión: ${eR.message}` };
  }
  revalidatePath(`/obras/${d.obraId}`);
  revalidatePath("/aprobaciones");
  return { ok: true, datos: { versionId: v.id } };
}

export async function enviarARevision(versionId: string, obraId: string): Promise<Resultado<null>> {
  const supabase = await supabaseServidor();
  const { error } = await supabase.rpc("enviar_a_revision", { p_version_id: versionId });
  if (error) return { ok: false, error: error.message };
  revalidatePath(`/obras/${obraId}`);
  revalidatePath("/aprobaciones");
  return { ok: true, datos: null };
}

/** Aprobar o rechazar. RLS y el trigger impiden aprobar lo propio o sin permiso. */
export async function decidir(versionId: string, decision: "aprobado" | "rechazado", comentario: string): Promise<Resultado<null>> {
  if (decision === "rechazado" && comentario.trim().length === 0) return { ok: false, error: "Al rechazar, escribe el motivo" };
  const supabase = await supabaseServidor();
  const { error } = await supabase.from("aprobaciones").insert({
    // empresa_id y obra_id los completa el trigger a partir de la versión
    documento_version_id: versionId, decision, comentario: comentario.trim() || null,
  });
  if (error) {
    if (error.code === "42501") return { ok: false, error: "No puedes aprobar esta versión (sin permiso o la subiste tú)" };
    return { ok: false, error: error.message };
  }
  revalidatePath("/aprobaciones");
  revalidatePath("/obras", "layout");
  revalidatePath("/");
  return { ok: true, datos: null };
}

/** URL temporal (5 min) para ver o descargar el original. Queda registrado en la bitácora. */
export async function urlArchivo(versionId: string): Promise<Resultado<{ url: string }>> {
  const supabase = await supabaseServidor();
  const { data: v } = await supabase.from("documento_versiones").select("storage_path, empresa_id, obra_id").eq("id", versionId).single();
  if (!v) return { ok: false, error: "Versión no encontrada" };
  const { data, error } = await supabase.storage.from("documentos").createSignedUrl(v.storage_path, 300);
  if (error || !data) return { ok: false, error: "Sin permiso para descargar el original" };
  await supabase.rpc("registrar_evento", {
    p_accion: "descargar", p_entidad: "documento_versiones", p_entidad_id: versionId, p_empresa_id: v.empresa_id, p_obra_id: v.obra_id,
  });
  return { ok: true, datos: { url: data.signedUrl } };
}
