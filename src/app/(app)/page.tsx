import Link from "next/link";
import { NOM031 } from "@/lib/normas/catalogo";

export default function Panel() {
  const total = NOM031.requisitos.length;
  const publicables = NOM031.requisitos.filter((r) => r.publicable).length;
  const porActividad = NOM031.requisitos.filter((r) => r.aplicabilidad.actividades.length > 0).length;
  const tarjetas = [
    { etiqueta: "Requisitos en el catálogo", valor: total },
    { etiqueta: "Validados por la especialista", valor: publicables },
    { etiqueta: "Carpetas (numerales)", valor: NOM031.carpetas.length },
    { etiqueta: "Se activan por actividad de riesgo", valor: porActividad },
  ];
  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-semibold">Panel</h1>
        <p className="text-text-muted">
          Fase 0: catálogo {NOM031.norma.clave} cargado. El panel por obra llega en la fase 1.
        </p>
      </div>
      <div className="grid grid-cols-2 gap-4 lg:grid-cols-4">
        {tarjetas.map((t) => (
          <div key={t.etiqueta} className="rounded-[8px] border border-border bg-surface p-4 shadow-[var(--shadow-card)]">
            <div className="tabular text-3xl font-semibold">{t.valor}</div>
            <div className="mt-1 text-text-muted">{t.etiqueta}</div>
          </div>
        ))}
      </div>
      <div className="flex gap-3">
        <Link href="/catalogo" className="rounded-[6px] bg-primary px-4 py-2 text-white hover:bg-primary-hover">Ver catálogo</Link>
        <Link href="/clasificar" className="rounded-[6px] border border-border bg-surface px-4 py-2 hover:bg-bg">Clasificar una obra</Link>
      </div>
    </div>
  );
}
