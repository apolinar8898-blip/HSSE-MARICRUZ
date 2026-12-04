import { Badge } from "./badge";
import type { EstadoCumplimiento, EstadoDocumento } from "@/lib/datos";
import { ETIQUETA_CLASIFICACION, type Clasificacion } from "@/lib/normas/clasificacion";
import { porcentaje, tonoCumplimiento } from "@/lib/formato";

const DOC: Record<EstadoDocumento, [string, "neutro" | "info" | "ok" | "alerta" | "peligro"]> = {
  borrador: ["Borrador", "neutro"],
  en_revision: ["En revisión", "info"],
  aprobado: ["Aprobado", "ok"],
  vigente: ["Vigente", "ok"],
  vencido: ["Vencido", "peligro"],
  obsoleto: ["Obsoleto", "neutro"],
  rechazado: ["Rechazado", "peligro"],
};
export const EstadoDoc = ({ estado }: { estado: EstadoDocumento }) => <Badge tono={DOC[estado][1]}>{DOC[estado][0]}</Badge>;

export const ETIQUETA_CUMPLIMIENTO: Record<EstadoCumplimiento, string> = {
  pendiente: "Pendiente", cumple: "Cumple", no_cumple: "No cumple", no_aplica: "No aplica",
};
const TONO_CUMPLIMIENTO = { pendiente: "alerta", cumple: "ok", no_cumple: "peligro", no_aplica: "neutro" } as const;
export const EstadoReq = ({ estado }: { estado: EstadoCumplimiento }) => (
  <Badge tono={TONO_CUMPLIMIENTO[estado]}>{ETIQUETA_CUMPLIMIENTO[estado]}</Badge>
);

export const ClasificacionBadge = ({ c }: { c: Clasificacion }) => (
  <Badge tono={c === "grande" ? "peligro" : c === "mediana" ? "alerta" : "ok"}>{ETIQUETA_CLASIFICACION[c]}</Badge>
);

export function Avance({ valor }: { valor: number | null | undefined }) {
  const tono = tonoCumplimiento(valor);
  const color = { ok: "bg-success", alerta: "bg-warning", peligro: "bg-danger", neutro: "bg-border" }[tono];
  return (
    <span className="inline-flex items-center gap-2" title="Cumple ÷ (aplicables − No aplica) × 100">
      <span className="h-1.5 w-20 overflow-hidden rounded-full bg-border">
        <span className={`block h-full ${color}`} style={{ width: `${Math.min(100, valor ?? 0)}%` }} />
      </span>
      <span className="tabular">{porcentaje(valor)}</span>
    </span>
  );
}
