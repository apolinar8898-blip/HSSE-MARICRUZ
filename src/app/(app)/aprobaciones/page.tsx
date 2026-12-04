import Link from "next/link";
import { pendientesDeRevision } from "@/lib/datos";
import { Tarjeta, Vacio } from "@/components/tarjeta";
import { diasDesde, fechaHora } from "@/lib/formato";
import { Badge } from "@/components/badge";
import { Decision } from "./decision";

export default async function Aprobaciones() {
  const pendientes = await pendientesDeRevision();
  return (
    <Tarjeta titulo="Pendientes de mi revisión">
      {pendientes.length === 0 ? <Vacio>No tienes documentos pendientes de revisión.</Vacio> : (
        <table className="w-full text-left">
          <thead className="text-xs text-text-muted"><tr><th className="px-4 py-2">Documento</th><th>Obra</th><th>Versión</th><th>Enviado</th><th className="pr-4">Decisión</th></tr></thead>
          <tbody>
            {pendientes.map((p) => {
              const dias = diasDesde(p.enviado_revision_en);
              return (
                <tr key={p.version_id} className="border-t border-border align-top">
                  <td className="px-4 py-2">{p.codigo && <span className="tabular text-text-muted">{p.codigo} · </span>}{p.titulo}
                    {p.comentario && <div className="text-xs text-text-muted">{p.comentario}</div>}</td>
                  <td><Link href={`/obras/${p.obra_id}?tab=documentos`} className="text-accent hover:underline">{p.obra}</Link></td>
                  <td className="tabular">v{p.version}</td>
                  <td>{fechaHora(p.enviado_revision_en)} {dias > 5 && <Badge tono="alerta">{dias} días</Badge>}</td>
                  <td className="pr-4"><Decision versionId={p.version_id} /></td>
                </tr>
              );
            })}
          </tbody>
        </table>
      )}
    </Tarjeta>
  );
}
