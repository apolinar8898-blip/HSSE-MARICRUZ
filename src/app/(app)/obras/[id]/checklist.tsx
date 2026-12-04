"use client";
import { useState, useTransition } from "react";
import { ChevronDown, ChevronRight } from "lucide-react";
import type { Carpeta, EstadoCumplimiento, FilaChecklist } from "@/lib/datos";
import { actualizarCumplimiento } from "@/lib/acciones/obras";
import { Avance, ETIQUETA_CUMPLIMIENTO, EstadoReq } from "@/components/estados";
import { Badge } from "@/components/badge";
import { campo } from "@/components/tarjeta";

export function Checklist({ obraId, carpetas, filas, pctCarpeta, puedeEditar }: {
  obraId: string; carpetas: Carpeta[]; filas: FilaChecklist[]; pctCarpeta: Record<string, number | null>; puedeEditar: boolean;
}) {
  const [abiertas, setAbiertas] = useState<Set<string>>(new Set());
  const conFilas = carpetas.filter((c) => filas.some((f) => f.requisitos.carpeta_id === c.id));
  if (conFilas.length === 0) return <p className="text-text-muted">Esta obra aún no tiene requisitos aplicables.</p>;

  return (
    <div className="space-y-2">
      {conFilas.map((c) => {
        const propias = filas.filter((f) => f.requisitos.carpeta_id === c.id);
        const abierta = abiertas.has(c.id);
        return (
          <section key={c.id} className="rounded-[8px] border border-border bg-surface shadow-[var(--shadow-card)]">
            <button className="flex w-full items-center gap-2 px-4 py-3 text-left"
              onClick={() => setAbiertas((s) => { const n = new Set(s); if (n.has(c.id)) n.delete(c.id); else n.add(c.id); return n; })}>
              {abierta ? <ChevronDown size={16} /> : <ChevronRight size={16} />}
              <span className="font-semibold">{c.titulo}</span>
              <span className="tabular text-text-muted">· {propias.length}</span>
              <span className="ml-auto"><Avance valor={pctCarpeta[c.id]} /></span>
            </button>
            {abierta && (
              <div className="border-t border-border">
                {propias.map((f) => <FilaRequisito key={f.id} fila={f} obraId={obraId} puedeEditar={puedeEditar} />)}
              </div>
            )}
          </section>
        );
      })}
    </div>
  );
}

function FilaRequisito({ fila, obraId, puedeEditar }: { fila: FilaChecklist; obraId: string; puedeEditar: boolean }) {
  const [estado, setEstado] = useState<EstadoCumplimiento>(fila.estado);
  const [justif, setJustif] = useState(fila.justificacion ?? "");
  const [error, setError] = useState("");
  const [pendiente, iniciar] = useTransition();
  const r = fila.requisitos;
  const cambio = estado !== fila.estado || justif !== (fila.justificacion ?? "");

  function guardar() {
    setError("");
    iniciar(async () => {
      const res = await actualizarCumplimiento(fila.id, obraId, estado, justif);
      if (!res.ok) { setError(res.error); setEstado(fila.estado); }
    });
  }

  return (
    <div className="grid grid-cols-[6rem_1fr_16rem] gap-3 border-t border-border px-4 py-3 first:border-t-0">
      <div className="tabular text-text-muted">{r.codigo}<div className="text-xs">{r.numeral}</div>
        {!r.publicable && <div className="mt-1"><Badge tono="alerta">Sin validar</Badge></div>}</div>
      <div>
        <div>{r.texto}</div>
        <div className="mt-1 text-xs text-text-muted">Evidencia: {r.evidencia_esperada ?? "—"}{r.metodo_pec && <> · Método PEC: {r.metodo_pec}</>}{r.periodicidad?.texto && <> · Periodicidad: {r.periodicidad.texto}</>}</div>
        {(estado === "no_aplica" || fila.justificacion) && (
          <textarea className={`${campo} mt-2`} rows={2} placeholder="Justificación (obligatoria para No aplica)"
            value={justif} disabled={!puedeEditar} onChange={(e) => setJustif(e.target.value)} />
        )}
        {error && <p className="mt-1 text-danger">{error}</p>}
      </div>
      <div className="space-y-2">
        {puedeEditar ? (
          <>
            <select className={campo} value={estado} disabled={pendiente} onChange={(e) => setEstado(e.target.value as EstadoCumplimiento)}>
              {(Object.keys(ETIQUETA_CUMPLIMIENTO) as EstadoCumplimiento[]).map((k) => <option key={k} value={k}>{ETIQUETA_CUMPLIMIENTO[k]}</option>)}
            </select>
            {cambio && <button className="text-accent hover:underline" disabled={pendiente} onClick={guardar}>{pendiente ? "Guardando…" : "Guardar"}</button>}
          </>
        ) : <EstadoReq estado={fila.estado} />}
      </div>
    </div>
  );
}
