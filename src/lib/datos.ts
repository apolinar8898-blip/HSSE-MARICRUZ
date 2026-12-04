import "server-only";
import { cache } from "react";
import { supabaseServidor } from "@/lib/supabase/servidor";
import type { Clasificacion } from "@/lib/normas/clasificacion";

export type EstadoCumplimiento = "pendiente" | "cumple" | "no_cumple" | "no_aplica";
export type EstadoDocumento = "borrador" | "en_revision" | "aprobado" | "vigente" | "vencido" | "obsoleto" | "rechazado";
export type Accion = "ver" | "subir" | "editar" | "editar_propio" | "aprobar" | "eliminar" | "gestionar_usuarios" | "configurar_plantilla" | "descargar_original";

export interface Obra {
  id: string;
  empresa_id: string;
  nombre: string;
  domicilio: string | null;
  superficie_m2: number;
  altura_m: number;
  clasificacion: Clasificacion;
  etapa: string | null;
  fecha_inicio: string | null;
  actividades_riesgo: string[];
  empresas: { razon_social: string } | null;
}

export interface FilaChecklist {
  id: string;
  aplica: boolean;
  estado: EstadoCumplimiento;
  justificacion: string | null;
  proximo_vencimiento: string | null;
  requisitos: {
    id: string; codigo: string; numeral: string | null; texto: string; evidencia_esperada: string | null;
    periodicidad: { texto: string } | null; carpeta_id: string; publicable: boolean;
    metodo_pec: string | null; capitulo: string | null;
  };
}

export interface Carpeta { id: string; clave: string; titulo: string; orden: number; norma_id: string }

export interface Documento {
  id: string; titulo: string; codigo: string | null; estado: EstadoDocumento; vigencia_hasta: string | null;
  version_actual: number; carpeta_id: string; updated_at: string;
  documento_versiones: { id: string; version: number; estado: EstadoDocumento; sha256: string; tamano_bytes: number;
    storage_path: string; comentario: string | null; created_at: string; subido_por: string }[];
}

export const usuarioActual = cache(async () => {
  const supabase = await supabaseServidor();
  const { data } = await supabase.auth.getUser();
  return data.user;
});

export async function misObras() {
  const supabase = await supabaseServidor();
  const [{ data: obras, error }, { data: pct }] = await Promise.all([
    supabase.from("obras").select("*, empresas(razon_social)").eq("archivada", false).order("nombre"),
    supabase.from("v_cumplimiento_obra").select("obra_id, porcentaje, aplicables, cumple, no_aplica"),
  ]);
  if (error) throw error;
  const porObra = new Map((pct ?? []).map((p) => [p.obra_id as string, p]));
  return (obras as Obra[]).map((o) => ({ ...o, cumplimiento: porObra.get(o.id) ?? null }));
}

export async function obraPorId(id: string) {
  const supabase = await supabaseServidor();
  const { data } = await supabase.from("obras").select("*, empresas(razon_social)").eq("id", id).maybeSingle();
  return data as Obra | null;
}

export async function permisosEnObra(obraId: string): Promise<Set<Accion>> {
  const supabase = await supabaseServidor();
  const { data } = await supabase.rpc("mis_permisos_obra", { p_obra_id: obraId });
  return new Set((data ?? []) as Accion[]);
}

export async function carpetasDeObra(obraId: string) {
  const supabase = await supabaseServidor();
  const { data: normas } = await supabase.from("obra_norma").select("norma_id").eq("obra_id", obraId);
  const ids = (normas ?? []).map((n) => n.norma_id as string);
  if (ids.length === 0) return [] as Carpeta[];
  const { data } = await supabase.from("carpetas").select("id, clave, titulo, orden, norma_id").in("norma_id", ids).order("orden");
  return (data ?? []) as Carpeta[];
}

export async function checklistDeObra(obraId: string) {
  const supabase = await supabaseServidor();
  const { data, error } = await supabase
    .from("cumplimiento_requisito")
    .select("id, aplica, estado, justificacion, proximo_vencimiento, requisitos(id, codigo, numeral, texto, evidencia_esperada, periodicidad, carpeta_id, publicable, metodo_pec, capitulo)")
    .eq("obra_id", obraId)
    .eq("aplica", true);
  if (error) throw error;
  return ((data ?? []) as unknown as FilaChecklist[]).sort((a, b) => a.requisitos.codigo.localeCompare(b.requisitos.codigo));
}

export async function cumplimientoPorCarpeta(obraId: string) {
  const supabase = await supabaseServidor();
  const { data } = await supabase.from("v_cumplimiento_carpeta").select("carpeta_id, porcentaje, aplicables, cumple").eq("obra_id", obraId);
  return new Map((data ?? []).map((d) => [d.carpeta_id as string, d as { porcentaje: number | null; aplicables: number; cumple: number }]));
}

export async function documentosDeObra(obraId: string) {
  const supabase = await supabaseServidor();
  const { data, error } = await supabase
    .from("documentos")
    .select("id, titulo, codigo, estado, vigencia_hasta, version_actual, carpeta_id, updated_at, documento_versiones(id, version, estado, sha256, tamano_bytes, storage_path, comentario, created_at, subido_por)")
    .eq("obra_id", obraId)
    .order("updated_at", { ascending: false });
  if (error) throw error;
  return (data ?? []) as Documento[];
}

export async function pendientesDeRevision() {
  const supabase = await supabaseServidor();
  const { data } = await supabase.from("v_pendientes_revision").select("*").order("enviado_revision_en");
  return (data ?? []) as {
    version_id: string; documento_id: string; version: number; enviado_revision_en: string; titulo: string;
    codigo: string | null; obra_id: string; obra: string; comentario: string | null;
  }[];
}
