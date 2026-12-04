/** Estado como punto de color + texto (nunca solo color), según el sistema visual. */
const COLORES = {
  neutro: "bg-text-muted",
  info: "bg-accent",
  ok: "bg-success",
  alerta: "bg-warning",
  peligro: "bg-danger",
} as const;

export function Badge({ tono = "neutro", children }: { tono?: keyof typeof COLORES; children: React.ReactNode }) {
  return (
    <span className="inline-flex items-center gap-1.5 rounded-full border border-border bg-surface px-2 py-0.5 text-xs text-text">
      <span className={`h-1.5 w-1.5 rounded-full ${COLORES[tono]}`} aria-hidden />
      {children}
    </span>
  );
}
