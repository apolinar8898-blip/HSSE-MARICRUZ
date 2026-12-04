import Link from "next/link";
import { NOM031 } from "@/lib/normas/catalogo";
import { supabaseConfigurado } from "@/lib/supabase/configurado";
import { misObras, pendientesDeRevision, usuarioActual } from "@/lib/datos";
import { Avance, ClasificacionBadge } from "@/components/estados";
import { Badge } from "@/components/badge";
import { boton, botonSec, Tarjeta, Vacio } from "@/components/tarjeta";
import { porcentaje, tonoCumplimiento } from "@/lib/formato";

const SEMAFORO = { ok: "En cumplimiento", alerta: "En riesgo", peligro: "Crítico", neutro: "Sin datos" } as const;

export default async function Panel() {
  const usuario = supabaseConfigurado ? await usuarioActual() : null;
  if (!usuario) return <PanelCatalogo />;

  const [obras, pendientes] = await Promise.all([misObras(), pendientesDeRevision()]);
  const tot = obras.reduce(
    (a, o) => ({ cumple: a.cumple + (o.cumplimiento?.cumple ?? 0), base: a.base + ((o.cumplimiento?.aplicables ?? 0) - (o.cumplimiento?.no_aplica ?? 0)) }),
    { cumple: 0, base: 0 },
  );
  const global = tot.base > 0 ? Math.round((1000 * tot.cumple) / tot.base) / 10 : null;
  const tono = tonoCumplimiento(global);

  return (
    <div className="space-y-6">
      <div className="flex items-center justify-between rounded-[8px] border border-border bg-surface px-5 py-3 shadow-[var(--shadow-card)]">
        <div className="flex items-center gap-3"><Badge tono={tono}>{SEMAFORO[tono]}</Badge>
          <span className="tabular text-xl font-semibold">{porcentaje(global)}</span>
          <span className="text-text-muted">de cumplimiento documental en {obras.length} obra(s)</span></div>
        <Link href="/aprobaciones" className="text-accent hover:underline">{pendientes.length} pendiente(s) de mi revisión</Link>
      </div>
      <Tarjeta titulo="Semáforo por obra" accion={<Link href="/obras/nueva" className={boton}>Nueva obra</Link>}>
        {obras.length === 0 ? <Vacio>Aún no hay obras. Da de alta la primera con el asistente.</Vacio> : (
          <table className="w-full text-left">
            <thead className="text-xs text-text-muted"><tr><th className="px-4 py-2">Obra</th><th>Empresa</th><th>Clasificación</th><th>Cumplimiento</th><th className="pr-4">Requisitos</th></tr></thead>
            <tbody>
              {[...obras].sort((a, b) => (a.cumplimiento?.porcentaje ?? 0) - (b.cumplimiento?.porcentaje ?? 0)).map((o) => (
                <tr key={o.id} className="border-t border-border">
                  <td className="px-4 py-2"><Link href={`/obras/${o.id}`} className="font-medium text-accent hover:underline">{o.nombre}</Link></td>
                  <td>{o.empresas?.razon_social}</td>
                  <td><ClasificacionBadge c={o.clasificacion} /></td>
                  <td><Avance valor={o.cumplimiento?.porcentaje} /></td>
                  <td className="tabular pr-4">{o.cumplimiento?.cumple ?? 0} / {(o.cumplimiento?.aplicables ?? 0) - (o.cumplimiento?.no_aplica ?? 0)}</td>
                </tr>
              ))}
            </tbody>
          </table>
        )}
      </Tarjeta>
    </div>
  );
}

function PanelCatalogo() {
  const total = NOM031.requisitos.length;
  const validados = NOM031.requisitos.filter((r) => r.publicable).length;
  const tarjetas = [
    { etiqueta: "Criterios en el catálogo (borrador)", valor: total },
    // Nunca se presenta un conteo de "validados" mientras la especialista no haya validado ninguno.
    validados > 0
      ? { etiqueta: "Validados por la especialista", valor: validados }
      : { etiqueta: "Pendientes de validación por la especialista", valor: total },
    { etiqueta: "Carpetas (numerales)", valor: NOM031.carpetas.length },
    { etiqueta: "Se activan por actividad de riesgo", valor: NOM031.requisitos.filter((r) => r.aplicabilidad.actividades.length > 0).length },
  ];
  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-semibold">Panel</h1>
        <p className="text-text-muted">Catálogo {NOM031.norma.clave} en borrador: aún no lo valida la especialista. Inicia sesión para ver tus obras.</p>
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
        <Link href="/catalogo" className={boton}>Ver catálogo</Link>
        <Link href="/clasificar" className={botonSec}>Clasificar una obra</Link>
      </div>
    </div>
  );
}
