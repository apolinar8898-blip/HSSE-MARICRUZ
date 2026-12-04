"use server";
import { randomUUID } from "node:crypto";
import { revalidatePath } from "next/cache";
import { z } from "zod";
import { supabaseServidor } from "@/lib/supabase/servidor";
import { supabaseAdmin } from "@/lib/supabase/admin";

const RolInvitable = z.enum(["admin_empresa", "responsable_sst_obra", "residente", "comision_seh", "contratista", "lector"]);

const AltaObra = z.object({
  empresa: z.discriminatedUnion("tipo", [
    z.object({ tipo: z.literal("existente"), id: z.string().uuid() }),
    z.object({
      tipo: z.literal("nueva"),
      organizacion_id: z.string().uuid(),
      razon_social: z.string().trim().min(2),
      rfc: z.string().trim().max(13).optional(),
      registro_patronal_imss: z.string().trim().optional(),
      es_demo: z.boolean().default(false),
    }),
  ]),
  obra: z.object({
    nombre: z.string().trim().min(2),
    domicilio: z.string().trim().optional(),
    superficie_m2: z.number().min(0).max(10_000_000),
    altura_m: z.number().min(0).max(1_000),
    etapa: z.string().trim().optional(),
    fecha_inicio: z.string().regex(/^\d{4}-\d{2}-\d{2}$/).optional().or(z.literal("")),
  }),
  actividades: z.array(z.string()).default([]),
  invitaciones: z.array(z.object({ correo: z.string().email(), rol: RolInvitable })).default([]),
});

export type AltaObraEntrada = z.input<typeof AltaObra>;
export type Resultado<T> = { ok: true; datos: T } | { ok: false; error: string };

/** Alta guiada: empresa (existente o nueva) → obra → actividades → invitaciones. */
export async function crearObra(entrada: AltaObraEntrada): Promise<Resultado<{ obraId: string; avisos: string[] }>> {
  const p = AltaObra.safeParse(entrada);
  if (!p.success) return { ok: false, error: p.error.issues.map((i) => i.message).join("; ") };
  const supabase = await supabaseServidor();
  const { data: auth } = await supabase.auth.getUser();
  if (!auth.user) return { ok: false, error: "Sesión vencida" };
  const d = p.data;

  let empresaId: string;
  if (d.empresa.tipo === "nueva") {
    // El id se genera aquí: un insert con RETURNING falla por RLS porque la política de
    // lectura no ve la fila recién creada dentro de la misma sentencia.
    empresaId = randomUUID();
    const { error } = await supabase.from("empresas").insert({
      id: empresaId,
      organizacion_id: d.empresa.organizacion_id,
      razon_social: d.empresa.razon_social,
      rfc: d.empresa.rfc || null,
      registro_patronal_imss: d.empresa.registro_patronal_imss || null,
      es_demo: d.empresa.es_demo,
      created_by: auth.user.id,
    });
    if (error) return { ok: false, error: `No se pudo crear la empresa: ${error.message}` };
  } else {
    empresaId = d.empresa.id;
  }

  const obra = { id: randomUUID() };
  const { error: eObra } = await supabase
    .from("obras")
    .insert({
      id: obra.id,
      empresa_id: empresaId,
      nombre: d.obra.nombre,
      domicilio: d.obra.domicilio || null,
      superficie_m2: d.obra.superficie_m2,
      altura_m: d.obra.altura_m,
      etapa: d.obra.etapa || null,
      fecha_inicio: d.obra.fecha_inicio || null,
      actividades_riesgo: d.actividades,
      created_by: auth.user.id,
    });
  if (eObra) return { ok: false, error: `No se pudo crear la obra: ${eObra.message}` };

  // La obra adopta la versión vigente de la NOM-031 (más adelante: elegir normas en el asistente).
  const { data: norma } = await supabase
    .from("normas").select("id").eq("clave", "NOM-031-STPS-2011").eq("activa", true)
    .order("version_semilla", { ascending: false }).limit(1).single();
  if (norma) {
    const { error } = await supabase.from("obra_norma").insert({ obra_id: obra.id, norma_id: norma.id, empresa_id: empresaId });
    if (error) return { ok: false, error: `La obra se creó pero no se le asignó la norma: ${error.message}` };
  }

  const avisos = await invitar(empresaId, obra.id, d.invitaciones);
  revalidatePath("/");
  revalidatePath("/obras");
  return { ok: true, datos: { obraId: obra.id, avisos } };
}

/** Invita por correo y crea la membresía con alcance de obra (o empresa para admin_empresa). */
async function invitar(empresaId: string, obraId: string, lista: z.infer<typeof AltaObra>["invitaciones"]) {
  if (lista.length === 0) return [];
  const supabase = await supabaseServidor();
  const { data: puede } = await supabase.rpc("puede_en_obra", { p_obra_id: obraId, p_accion: "gestionar_usuarios" });
  if (!puede) return ["No tienes permiso para invitar usuarios; las invitaciones no se enviaron."];
  const avisos: string[] = [];
  let admin;
  try {
    admin = supabaseAdmin();
  } catch {
    return ["Falta configurar SUPABASE_SERVICE_ROLE_KEY; las invitaciones no se enviaron."];
  }
  const sitio = process.env.NEXT_PUBLIC_SITE_URL ?? "";
  for (const inv of lista) {
    const { data, error } = await admin.auth.admin.inviteUserByEmail(inv.correo, {
      redirectTo: sitio ? `${sitio}/auth/callback` : undefined,
    });
    let usuarioId = data?.user?.id;
    if (error) {
      // Ya existe: se busca para solo agregar la membresía.
      const { data: perfil } = await admin.from("perfiles").select("id").eq("correo", inv.correo).maybeSingle();
      usuarioId = perfil?.id;
      if (!usuarioId) { avisos.push(`${inv.correo}: ${error.message}`); continue; }
    }
    // La membresía se inserta con la sesión del usuario para que RLS valide quién otorga qué rol.
    const esEmpresa = inv.rol === "admin_empresa";
    const { error: eM } = await supabase.from("membresias").insert({
      usuario_id: usuarioId, rol: inv.rol,
      alcance_tipo: esEmpresa ? "empresa" : "obra", alcance_id: esEmpresa ? empresaId : obraId,
    });
    if (eM) avisos.push(`${inv.correo}: no se asignó el rol (${eM.message})`);
  }
  return avisos;
}

const Estado = z.enum(["pendiente", "cumple", "no_cumple", "no_aplica"]);

export async function actualizarCumplimiento(
  id: string, obraId: string, estado: z.infer<typeof Estado>, justificacion: string,
): Promise<Resultado<null>> {
  const e = Estado.safeParse(estado);
  if (!e.success) return { ok: false, error: "Estado inválido" };
  if (estado === "no_aplica" && justificacion.trim().length === 0)
    return { ok: false, error: "\"No aplica\" requiere justificación" };
  const supabase = await supabaseServidor();
  if (estado === "cumple") {
    // Cumple exige evidencia: al menos un documento vigente ligado.
    const { data } = await supabase
      .from("evidencia_requisito").select("documentos!inner(estado)").eq("cumplimiento_id", id).eq("documentos.estado", "vigente");
    if (!data || data.length === 0) return { ok: false, error: "\"Cumple\" requiere un documento vigente ligado como evidencia" };
  }
  const { error, count } = await supabase
    .from("cumplimiento_requisito")
    .update({ estado, justificacion: justificacion.trim() || null }, { count: "exact" })
    .eq("id", id);
  if (error) return { ok: false, error: error.message };
  if (!count) return { ok: false, error: "Sin permiso para editar este requisito" };
  revalidatePath(`/obras/${obraId}`);
  return { ok: true, datos: null };
}

export async function actualizarActividades(obraId: string, actividades: string[]): Promise<Resultado<null>> {
  const supabase = await supabaseServidor();
  const { error, count } = await supabase
    .from("obras").update({ actividades_riesgo: actividades }, { count: "exact" }).eq("id", obraId);
  if (error) return { ok: false, error: error.message };
  if (!count) return { ok: false, error: "Sin permiso para editar la obra" };
  revalidatePath(`/obras/${obraId}`);
  return { ok: true, datos: null };
}
