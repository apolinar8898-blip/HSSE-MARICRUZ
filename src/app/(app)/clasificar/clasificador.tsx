"use client";
import { useMemo, useState } from "react";
import { Badge } from "@/components/badge";
import { NOM031 } from "@/lib/normas/catalogo";
import { clasificarObra, ETIQUETA_CLASIFICACION, requisitoAplica } from "@/lib/normas/clasificacion";

export function ClasificadorObra() {
  const [superficie, setSuperficie] = useState(4200);
  const [altura, setAltura] = useState(18);
  const [actividades, setActividades] = useState<string[]>([]);

  const clasif = useMemo(() => clasificarObra(Math.max(0, superficie || 0), Math.max(0, altura || 0)), [superficie, altura]);
  const aplicables = NOM031.requisitos.filter((r) => requisitoAplica(r.aplicabilidad, clasif, actividades));
  const sinValidar = aplicables.filter((r) => !r.publicable).length;

  const campo = "w-full rounded-[6px] border border-border bg-surface px-3 py-2 tabular";
  return (
    <div className="space-y-4 rounded-[8px] border border-border bg-surface p-5 shadow-[var(--shadow-card)]">
      <div className="grid grid-cols-2 gap-4">
        <label className="space-y-1">
          <span className="text-text-muted">Superficie a construir o demoler (m²)</span>
          <input type="number" min={0} step="0.01" className={campo} value={superficie} onChange={(e) => setSuperficie(Number(e.target.value))} />
        </label>
        <label className="space-y-1">
          <span className="text-text-muted">Altura de la obra (m)</span>
          <input type="number" min={0} step="0.1" className={campo} value={altura} onChange={(e) => setAltura(Number(e.target.value))} />
        </label>
      </div>
      <fieldset>
        <legend className="mb-2 text-text-muted">Actividades de riesgo que se realizarán</legend>
        <div className="grid grid-cols-2 gap-x-4 gap-y-1">
          {NOM031.actividades.map((a) => (
            <label key={a.clave} className="flex items-center gap-2">
              <input type="checkbox" checked={actividades.includes(a.clave)}
                onChange={(e) => setActividades((p) => (e.target.checked ? [...p, a.clave] : p.filter((x) => x !== a.clave)))} />
              {a.nombre}
            </label>
          ))}
        </div>
      </fieldset>
      <div className="flex items-center gap-3 border-t border-border pt-4">
        <span>Clasificación:</span>
        <Badge tono={clasif === "grande" ? "peligro" : clasif === "mediana" ? "alerta" : "ok"}>{ETIQUETA_CLASIFICACION[clasif]}</Badge>
        <span className="text-text-muted">· <span className="tabular">{aplicables.length}</span> criterios aplicables
          {sinValidar > 0 && <> (<span className="tabular">{sinValidar}</span> sin validar por la especialista)</>}</span>
      </div>
    </div>
  );
}
