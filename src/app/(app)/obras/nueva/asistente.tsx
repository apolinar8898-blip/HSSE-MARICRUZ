"use client";
import { useMemo, useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import { Check } from "lucide-react";
import { crearObra, type AltaObraEntrada } from "@/lib/acciones/obras";
import { clasificarObra, requisitoAplica } from "@/lib/normas/clasificacion";
import { NOM031 } from "@/lib/normas/catalogo";
import { ClasificacionBadge } from "@/components/estados";
import { boton, botonSec, campo } from "@/components/tarjeta";

const PASOS = ["Empresa", "Obra", "Actividades de riesgo", "Invitar usuarios"];
const ROLES = [
  ["responsable_sst_obra", "Responsable de SST de obra"],
  ["residente", "Residente / Supervisor"],
  ["comision_seh", "Integrante Comisión SeH"],
  ["contratista", "Contratista / Subcontratista"],
  ["lector", "Lector (Dirección / cliente)"],
  ["admin_empresa", "Administrador de empresa"],
] as const;
type Rol = (typeof ROLES)[number][0];

export function AsistenteAlta({ empresas, organizaciones, actividades, errorPermisos }: {
  empresas: { id: string; razon_social: string }[];
  organizaciones: { organizacion_id: string; nombre: string }[];
  errorPermisos?: string | null;
  actividades: { clave: string; nombre: string }[];
}) {
  const router = useRouter();
  const [paso, setPaso] = useState(0);
  const [error, setError] = useState("");
  const [pendiente, iniciar] = useTransition();

  const puedeCrearEmpresa = organizaciones.length > 0;
  const [modoEmpresa, setModoEmpresa] = useState<"existente" | "nueva">(empresas.length > 0 ? "existente" : "nueva");
  const [empresaId, setEmpresaId] = useState(empresas[0]?.id ?? "");
  const [nueva, setNueva] = useState({ organizacion_id: organizaciones[0]?.organizacion_id ?? "", razon_social: "", rfc: "", registro_patronal_imss: "", es_demo: false });
  const [obra, setObra] = useState({ nombre: "", domicilio: "", superficie_m2: "", altura_m: "", etapa: "", fecha_inicio: "" });
  const [acts, setActs] = useState<string[]>([]);
  const [invs, setInvs] = useState<{ correo: string; rol: Rol }[]>([]);

  const sup = Number(obra.superficie_m2), alt = Number(obra.altura_m);
  const medidasOk = obra.superficie_m2 !== "" && obra.altura_m !== "" && sup >= 0 && alt >= 0;
  const clasif = medidasOk ? clasificarObra(sup, alt) : null;
  const aplicables = useMemo(
    () => (clasif ? NOM031.requisitos.filter((r) => requisitoAplica(r.aplicabilidad, clasif, acts)).length : 0),
    [clasif, acts],
  );

  const pasoValido = [
    modoEmpresa === "existente" ? Boolean(empresaId) : nueva.razon_social.trim().length >= 2 && Boolean(nueva.organizacion_id),
    obra.nombre.trim().length >= 2 && medidasOk,
    true,
    invs.every((i) => /^\S+@\S+\.\S+$/.test(i.correo)),
  ][paso];

  function terminar() {
    setError("");
    const entrada: AltaObraEntrada = {
      empresa: modoEmpresa === "existente" ? { tipo: "existente", id: empresaId } : { tipo: "nueva", ...nueva },
      obra: { ...obra, superficie_m2: sup, altura_m: alt },
      actividades: acts,
      invitaciones: invs,
    };
    iniciar(async () => {
      const r = await crearObra(entrada);
      if (!r.ok) { setError(r.error); return; }
      const aviso = r.datos.avisos.length ? `?avisos=${encodeURIComponent(r.datos.avisos.join(" | "))}` : "";
      router.push(`/obras/${r.datos.obraId}${aviso}`);
    });
  }

  return (
    <div className="rounded-[8px] border border-border bg-surface shadow-[var(--shadow-card)]">
      <ol className="flex border-b border-border">
        {PASOS.map((p, i) => (
          <li key={p} className={`flex flex-1 items-center gap-2 px-4 py-3 text-sm ${i === paso ? "font-semibold text-primary" : "text-text-muted"}`}>
            <span className={`flex h-6 w-6 items-center justify-center rounded-full text-xs ${i < paso ? "bg-success text-white" : i === paso ? "bg-primary text-white" : "bg-bg"}`}>
              {i < paso ? <Check size={14} /> : i + 1}
            </span>
            {p}
          </li>
        ))}
      </ol>

      <div className="space-y-4 p-5">
        {paso === 0 && (
          <>
            {puedeCrearEmpresa && empresas.length > 0 && (
              <div className="flex gap-4">
                <label className="flex items-center gap-2"><input type="radio" checked={modoEmpresa === "existente"} onChange={() => setModoEmpresa("existente")} /> Empresa existente</label>
                <label className="flex items-center gap-2"><input type="radio" checked={modoEmpresa === "nueva"} onChange={() => setModoEmpresa("nueva")} /> Nueva empresa</label>
              </div>
            )}
            {modoEmpresa === "existente" ? (
              empresas.length === 0 ? <p className="text-danger">No tienes empresas asignadas. Pide acceso a un administrador.</p> : (
                <label className="block space-y-1"><span className="text-text-muted">Empresa</span>
                  <select className={campo} value={empresaId} onChange={(e) => setEmpresaId(e.target.value)}>
                    {empresas.map((e) => <option key={e.id} value={e.id}>{e.razon_social}</option>)}
                  </select>
                </label>
              )
            ) : !puedeCrearEmpresa ? (
              <p className="text-danger">
                {errorPermisos
                  ? `No se pudieron comprobar tus permisos en la base de datos (${errorPermisos}). Revisa que estén aplicadas todas las migraciones.`
                  : "Solo CRECÍ puede dar de alta empresas nuevas."}
              </p>
            ) : (
              <div className="grid grid-cols-2 gap-4">
                <label className="col-span-2 space-y-1"><span className="text-text-muted">Razón social</span>
                  <input className={campo} value={nueva.razon_social} onChange={(e) => setNueva({ ...nueva, razon_social: e.target.value })} placeholder="Constructora Ejemplo, S.A. de C.V." /></label>
                <label className="space-y-1"><span className="text-text-muted">RFC</span>
                  <input className={campo} maxLength={13} value={nueva.rfc} onChange={(e) => setNueva({ ...nueva, rfc: e.target.value.toUpperCase() })} /></label>
                <label className="space-y-1"><span className="text-text-muted">Registro patronal IMSS</span>
                  <input className={campo} value={nueva.registro_patronal_imss} onChange={(e) => setNueva({ ...nueva, registro_patronal_imss: e.target.value })} /></label>
                <label className="col-span-2 flex items-start gap-2">
                  <input type="checkbox" className="mt-1" checked={nueva.es_demo} onChange={(e) => setNueva({ ...nueva, es_demo: e.target.checked })} />
                  <span>Empresa demo (para pruebas). Recibe todos los criterios del catálogo marcados &quot;Sin validar&quot;; una empresa real solo recibe los validados por la especialista.</span>
                </label>
              </div>
            )}
          </>
        )}

        {paso === 1 && (
          <div className="grid grid-cols-2 gap-4">
            <label className="col-span-2 space-y-1"><span className="text-text-muted">Nombre de la obra</span>
              <input className={campo} value={obra.nombre} onChange={(e) => setObra({ ...obra, nombre: e.target.value })} /></label>
            <label className="col-span-2 space-y-1"><span className="text-text-muted">Domicilio</span>
              <input className={campo} value={obra.domicilio} onChange={(e) => setObra({ ...obra, domicilio: e.target.value })} /></label>
            <label className="space-y-1"><span className="text-text-muted">Superficie a construir o demoler (m²)</span>
              <input type="number" min={0} step="0.01" className={`${campo} tabular`} value={obra.superficie_m2} onChange={(e) => setObra({ ...obra, superficie_m2: e.target.value })} /></label>
            <label className="space-y-1"><span className="text-text-muted">Altura de la obra (m)</span>
              <input type="number" min={0} step="0.1" className={`${campo} tabular`} value={obra.altura_m} onChange={(e) => setObra({ ...obra, altura_m: e.target.value })} /></label>
            <label className="space-y-1"><span className="text-text-muted">Etapa actual</span>
              <input className={campo} value={obra.etapa} onChange={(e) => setObra({ ...obra, etapa: e.target.value })} placeholder="Cimentación, estructura…" /></label>
            <label className="space-y-1"><span className="text-text-muted">Fecha de inicio</span>
              <input type="date" className={campo} value={obra.fecha_inicio} onChange={(e) => setObra({ ...obra, fecha_inicio: e.target.value })} /></label>
            {clasif && <p className="col-span-2 flex items-center gap-2">Clasificación según NOM-031 (7.1 y 7.2): <ClasificacionBadge c={clasif} /></p>}
          </div>
        )}

        {paso === 2 && (
          <fieldset>
            <legend className="mb-2 text-text-muted">Marca las actividades que se realizarán en la obra. Activan los numerales 11 a 16 y otros requisitos específicos.</legend>
            <div className="grid grid-cols-2 gap-x-4 gap-y-1">
              {actividades.map((a) => (
                <label key={a.clave} className="flex items-center gap-2">
                  <input type="checkbox" checked={acts.includes(a.clave)}
                    onChange={(e) => setActs((p) => (e.target.checked ? [...p, a.clave] : p.filter((x) => x !== a.clave)))} />
                  {a.nombre}
                </label>
              ))}
            </div>
          </fieldset>
        )}

        {paso === 3 && (
          <div className="space-y-3">
            <p className="text-text-muted">Opcional. Cada persona recibe un enlace por correo. Puedes invitar más tarde.</p>
            {invs.map((inv, i) => (
              <div key={i} className="flex gap-2">
                <input type="email" placeholder="correo@empresa.mx" className={campo} value={inv.correo}
                  onChange={(e) => setInvs(invs.map((x, j) => (j === i ? { ...x, correo: e.target.value.trim() } : x)))} />
                <select className={campo} value={inv.rol} onChange={(e) => setInvs(invs.map((x, j) => (j === i ? { ...x, rol: e.target.value as Rol } : x)))}>
                  {ROLES.map(([v, l]) => <option key={v} value={v}>{l}</option>)}
                </select>
                <button className={botonSec} onClick={() => setInvs(invs.filter((_, j) => j !== i))}>Quitar</button>
              </div>
            ))}
            <button className={botonSec} onClick={() => setInvs([...invs, { correo: "", rol: "residente" }])}>Agregar persona</button>
          </div>
        )}

        {clasif && paso >= 1 && (
          <p className="rounded-[6px] bg-bg px-3 py-2 text-text-muted">
            Con estos datos le aplican <span className="tabular font-semibold text-text">{aplicables}</span> criterios del catálogo NOM-031
            (borrador). Las obras de clientes solo reciben los criterios que la especialista ya validó.
          </p>
        )}
        {error && <p className="text-danger">{error}</p>}
      </div>

      <div className="flex justify-between border-t border-border px-5 py-3">
        <button className={botonSec} disabled={paso === 0 || pendiente} onClick={() => setPaso(paso - 1)}>Atrás</button>
        {paso < PASOS.length - 1 ? (
          <button className={boton} disabled={!pasoValido} onClick={() => setPaso(paso + 1)}>Siguiente</button>
        ) : (
          <button className={boton} disabled={!pasoValido || pendiente} onClick={terminar}>{pendiente ? "Creando…" : "Crear obra"}</button>
        )}
      </div>
    </div>
  );
}
