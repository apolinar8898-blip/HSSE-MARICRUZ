/** Esqueleto de carga (sin spinners), según el sistema visual. */
export default function Cargando() {
  return (
    <div className="space-y-4" aria-busy="true" aria-label="Cargando">
      <div className="h-8 w-64 animate-pulse rounded-[6px] bg-border" />
      <div className="h-24 animate-pulse rounded-[8px] bg-border/60" />
      <div className="h-64 animate-pulse rounded-[8px] bg-border/60" />
    </div>
  );
}
