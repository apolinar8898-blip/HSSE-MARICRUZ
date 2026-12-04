import Link from "next/link";
import { notFound } from "next/navigation";
import {
  carpetasDeObra, checklistDeObra, cumplimientoPorCarpeta, documentosDeObra, obraPorId, permisosEnObra,
} from "@/lib/datos";
import { supabaseServidor } from "@/lib/supabase/servidor";
import { Avance, ClasificacionBadge } from "@/components/estados";
import { NOM031 } from "@/lib/normas/catalogo";
import { fecha } from "@/lib/formato";
import { Checklist } from "./checklist";
import { NubeDocumental } from "./nube";

const PESTANAS = [["checklist", "Checklist"], ["documentos", "Nube documental"]] as const;

export default async function DetalleObra({ params, searchParams }: {
  params: Promise<{ id: string }>;
  searchParams: Promise<{ tab?: string; avisos?: string }>;
}) {
  const { id } = await params;
  const { tab = "checklist", avisos } = await searchParams;
  const obra = await obraPorId(id);
  if (!obra) notFound();

  const supabase = await supabaseServidor();
  const [permisos, carpetas, filas, pctCarpeta, documentos, { data: pctObra }] = await Promise.all([
    permisosEnObra(id), carpetasDeObra(id), checklistDeObra(id), cumplimientoPorCarpeta(id), documentosDeObra(id),
    supabase.from("v_cumplimiento_obra").select("porcentaje").eq("obra_id", id).maybeSingle(),
  ]);
  const nombresActividades = obra.actividades_riesgo
    .map((a) => NOM031.actividades.find((x) => x.clave === a)?.nombre ?? a).join(", ");

  return (
    <div className="space-y-4">
      {avisos && <p className="rounded-[6px] border border-warning bg-surface px-3 py-2 text-warning">{avisos}</p>}
      <div className="rounded-[8px] border border-border bg-surface p-5 shadow-[var(--shadow-card)]">
        <div className="flex flex-wrap items-center gap-3">
          <h1 className="text-2xl font-semibold">{obra.nombre}</h1>
          <ClasificacionBadge c={obra.clasificacion} />
          <span className="ml-auto"><Avance valor={pctObra?.porcentaje} /></span>
        </div>
        <p className="mt-1 text-text-muted">
          {obra.empresas?.razon_social} · <span className="tabular">{Number(obra.superficie_m2).toLocaleString("es-MX")} m²</span> ·{" "}
          <span className="tabular">{Number(obra.altura_m).toLocaleString("es-MX")} m</span>
          {obra.etapa && <> · Etapa: {obra.etapa}</>} · Inicio: {fecha(obra.fecha_inicio)}
        </p>
        <p className="mt-1 text-text-muted">Actividades de riesgo: {nombresActividades || "ninguna declarada"}</p>
      </div>

      <nav className="flex gap-1 border-b border-border">
        {PESTANAS.map(([clave, etiqueta]) => (
          <Link key={clave} href={`/obras/${id}?tab=${clave}`}
            className={`px-4 py-2 ${tab === clave ? "border-b-2 border-primary font-semibold text-primary" : "text-text-muted hover:text-text"}`}>
            {etiqueta}
          </Link>
        ))}
      </nav>

      {tab === "documentos" ? (
        <NubeDocumental obraId={id} carpetas={carpetas} documentos={documentos} filas={filas}
          puedeSubir={permisos.has("subir")} puedeDescargar={permisos.has("descargar_original")} />
      ) : (
        <Checklist obraId={id} carpetas={carpetas} filas={filas}
          pctCarpeta={Object.fromEntries([...pctCarpeta].map(([k, v]) => [k, v.porcentaje]))}
          puedeEditar={permisos.has("editar")} />
      )}
    </div>
  );
}
