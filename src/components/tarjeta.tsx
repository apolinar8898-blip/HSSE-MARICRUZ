export function Tarjeta({ titulo, children, accion }: { titulo?: React.ReactNode; children: React.ReactNode; accion?: React.ReactNode }) {
  return (
    <section className="rounded-[8px] border border-border bg-surface shadow-[var(--shadow-card)]">
      {titulo && (
        <div className="flex items-center justify-between border-b border-border px-4 py-3">
          <h2 className="text-base font-semibold">{titulo}</h2>
          {accion}
        </div>
      )}
      {children}
    </section>
  );
}

export function Vacio({ children }: { children: React.ReactNode }) {
  return <div className="px-4 py-10 text-center text-text-muted">{children}</div>;
}

export const boton = "inline-flex items-center gap-2 rounded-[6px] bg-primary px-4 py-2 text-white hover:bg-primary-hover disabled:opacity-50";
export const botonSec = "inline-flex items-center gap-2 rounded-[6px] border border-border bg-surface px-4 py-2 hover:bg-bg disabled:opacity-50";
export const campo = "w-full rounded-[6px] border border-border bg-surface px-3 py-2";
