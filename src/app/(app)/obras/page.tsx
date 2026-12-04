import Link from "next/link";
import { misObras } from "@/lib/datos";
import { Avance, ClasificacionBadge } from "@/components/estados";
import { boton, Tarjeta, Vacio } from "@/components/tarjeta";
import { fecha } from "@/lib/formato";

export default async function Obras() {
  const obras = await misObras();
  return (
    <Tarjeta titulo="Obras" accion={<Link href="/obras/nueva" className={boton}>Nueva obra</Link>}>
      {obras.length === 0 ? <Vacio>No tienes obras asignadas.</Vacio> : (
        <table className="w-full text-left">
          <thead className="text-xs text-text-muted"><tr><th className="px-4 py-2">Obra</th><th>Empresa</th><th>Superficie (m²)</th><th>Altura (m)</th><th>Clasificación</th><th>Inicio</th><th className="pr-4">Cumplimiento</th></tr></thead>
          <tbody>
            {obras.map((o) => (
              <tr key={o.id} className="border-t border-border">
                <td className="px-4 py-2"><Link href={`/obras/${o.id}`} className="font-medium text-accent hover:underline">{o.nombre}</Link></td>
                <td>{o.empresas?.razon_social}</td>
                <td className="tabular">{Number(o.superficie_m2).toLocaleString("es-MX")}</td>
                <td className="tabular">{Number(o.altura_m).toLocaleString("es-MX")}</td>
                <td><ClasificacionBadge c={o.clasificacion} /></td>
                <td>{fecha(o.fecha_inicio)}</td>
                <td className="pr-4"><Avance valor={o.cumplimiento?.porcentaje} /></td>
              </tr>
            ))}
          </tbody>
        </table>
      )}
    </Tarjeta>
  );
}
