import { Badge } from "@/components/badge";
import { NOM031 } from "@/lib/normas/catalogo";

export default function Catalogo() {
  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-semibold">{NOM031.norma.clave}</h1>
        <p className="text-text-muted">{NOM031.norma.titulo} · DOF {NOM031.norma.fecha_dof.split("-").reverse().join("/")}</p>
      </div>
      {NOM031.requisitos.some((r) => !r.publicable) && (
        <p className="rounded-[6px] border border-warning bg-surface px-3 py-2">
          <Badge tono="alerta">Borrador</Badge>{" "}
          {NOM031.requisitos.filter((r) => !r.publicable).length} de {NOM031.requisitos.length} criterios aún no los valida la
          especialista. No deben presentarse a clientes como revisados.
        </p>
      )}
      {NOM031.carpetas.map((c) => {
        const reqs = NOM031.requisitos.filter((r) => r.carpeta === c.clave);
        return (
          <section key={c.clave} className="rounded-[8px] border border-border bg-surface shadow-[var(--shadow-card)]">
            <h2 className="border-b border-border px-4 py-3 text-base font-semibold">
              {c.titulo} <span className="tabular font-normal text-text-muted">· {reqs.length}</span>
            </h2>
            <table className="w-full text-left">
              <thead className="text-xs text-text-muted">
                <tr><th className="px-4 py-2">Código</th><th>Numeral</th><th>Documento o evidencia</th><th>Aplica a</th><th className="pr-4">Método PEC</th></tr>
              </thead>
              <tbody>
                {reqs.map((r) => (
                  <tr key={r.codigo} className="border-t border-border align-top">
                    <td className="tabular px-4 py-2 whitespace-nowrap">{r.codigo}{!r.publicable && <div><Badge tono="alerta">Sin validar</Badge></div>}</td>
                    <td className="py-2 pr-3 whitespace-nowrap">{r.numeral}</td>
                    <td className="py-2 pr-3">{r.texto}</td>
                    <td className="py-2 pr-3 whitespace-nowrap">
                      {r.aplicabilidad.tamanos.length > 0 && <Badge>{r.aplicabilidad.tamanos.join(" ")}</Badge>}{" "}
                      {r.aplicabilidad.actividades.length > 0 && <Badge tono="info">Si realiza la actividad</Badge>}
                      {r.tipo === "Plataforma" && <Badge>Regla de la plataforma</Badge>}
                    </td>
                    <td className="py-2 pr-4 text-text-muted">{r.metodo_pec ?? "—"}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </section>
        );
      })}
    </div>
  );
}
