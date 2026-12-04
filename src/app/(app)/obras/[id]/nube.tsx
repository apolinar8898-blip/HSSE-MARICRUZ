"use client";
import { useMemo, useRef, useState, useTransition } from "react";
import { Download, Upload } from "lucide-react";
import type { Carpeta, Documento, FilaChecklist } from "@/lib/datos";
import { confirmarVersion, enviarARevision, MIME_PERMITIDOS, prepararCarga, urlArchivo } from "@/lib/acciones/documentos";
import { supabaseNavegador } from "@/lib/supabase/navegador";
import { sha256Archivo } from "@/lib/sha256";
import { EstadoDoc } from "@/components/estados";
import { boton, botonSec, campo, Tarjeta, Vacio } from "@/components/tarjeta";
import { fecha, fechaHora, tamanoArchivo } from "@/lib/formato";

const LIMITE = 50 * 1024 * 1024;

export function NubeDocumental({ obraId, carpetas, documentos, filas, puedeSubir, puedeDescargar }: {
  obraId: string; carpetas: Carpeta[]; documentos: Documento[]; filas: FilaChecklist[];
  puedeSubir: boolean; puedeDescargar: boolean;
}) {
  const [carpetaId, setCarpetaId] = useState(carpetas[0]?.id ?? "");
  const [cargando, setCargando] = useState<{ documento?: Documento } | null>(null);
  const [seleccion, setSeleccion] = useState<string | null>(null);
  const docsCarpeta = documentos.filter((d) => d.carpeta_id === carpetaId);
  const doc = documentos.find((d) => d.id === seleccion);

  return (
    <div className="grid grid-cols-[16rem_1fr] gap-4">
      <nav className="space-y-1">
        {carpetas.map((c) => {
          const n = documentos.filter((d) => d.carpeta_id === c.id).length;
          return (
            <button key={c.id} onClick={() => { setCarpetaId(c.id); setSeleccion(null); setCargando(null); }}
              className={`flex w-full justify-between rounded-[6px] px-3 py-2 text-left ${c.id === carpetaId ? "bg-primary text-white" : "hover:bg-surface"}`}>
              <span className="truncate">{c.titulo}</span><span className="tabular opacity-70">{n}</span>
            </button>
          );
        })}
      </nav>

      <div className="space-y-4">
        {cargando && (
          <FormularioCarga obraId={obraId} carpetaId={carpetaId} documento={cargando.documento}
            requisitos={filas.filter((f) => f.requisitos.carpeta_id === carpetaId)} onFin={() => setCargando(null)} />
        )}
        <Tarjeta titulo={carpetas.find((c) => c.id === carpetaId)?.titulo ?? "Documentos"}
          accion={puedeSubir && !cargando && <button className={boton} onClick={() => setCargando({})}><Upload size={16} /> Subir documento</button>}>
          {docsCarpeta.length === 0 ? <Vacio>Aún no hay documentos en esta carpeta.</Vacio> : (
            <table className="w-full text-left">
              <thead className="text-xs text-text-muted"><tr><th className="px-4 py-2">Código</th><th>Documento</th><th>Versión</th><th>Estado</th><th className="pr-4">Vigente hasta</th></tr></thead>
              <tbody>
                {docsCarpeta.map((d) => (
                  <tr key={d.id} onClick={() => setSeleccion(d.id)}
                    className={`cursor-pointer border-t border-border ${seleccion === d.id ? "bg-bg" : "hover:bg-bg"}`}>
                    <td className="px-4 py-2 tabular">{d.codigo ?? "—"}</td>
                    <td>{d.titulo}</td>
                    <td className="tabular">v{Math.max(0, ...d.documento_versiones.map((v) => v.version))}</td>
                    <td><EstadoDoc estado={d.estado} /></td>
                    <td className="pr-4">{fecha(d.vigencia_hasta)}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          )}
        </Tarjeta>
        {doc && <Historial obraId={obraId} doc={doc} puedeSubir={puedeSubir} puedeDescargar={puedeDescargar} onNuevaVersion={() => setCargando({ documento: doc })} />}
      </div>
    </div>
  );
}

function Historial({ obraId, doc, puedeSubir, puedeDescargar, onNuevaVersion }: {
  obraId: string; doc: Documento; puedeSubir: boolean; puedeDescargar: boolean; onNuevaVersion: () => void;
}) {
  const [error, setError] = useState("");
  const [pendiente, iniciar] = useTransition();
  const versiones = [...doc.documento_versiones].sort((a, b) => b.version - a.version);
  const abrir = (id: string) => iniciar(async () => {
    const r = await urlArchivo(id);
    if (r.ok) window.open(r.datos.url, "_blank", "noopener"); else setError(r.error);
  });
  const revisar = (id: string) => iniciar(async () => { const r = await enviarARevision(id, obraId); if (!r.ok) setError(r.error); });

  return (
    <Tarjeta titulo={`Historial de versiones · ${doc.titulo}`}
      accion={puedeSubir && <button className={botonSec} onClick={onNuevaVersion}>Nueva versión</button>}>
      <table className="w-full text-left">
        <thead className="text-xs text-text-muted"><tr><th className="px-4 py-2">Versión</th><th>Estado</th><th>Subida</th><th>Tamaño</th><th>SHA-256</th><th className="pr-4"></th></tr></thead>
        <tbody>
          {versiones.map((v) => (
            <tr key={v.id} className="border-t border-border">
              <td className="px-4 py-2 tabular">v{v.version}</td>
              <td><EstadoDoc estado={v.estado} /></td>
              <td>{fechaHora(v.created_at)}</td>
              <td className="tabular">{tamanoArchivo(v.tamano_bytes)}</td>
              <td className="font-mono text-xs text-text-muted" title={v.sha256}>{v.sha256.slice(0, 12)}…</td>
              <td className="space-x-3 pr-4 text-right">
                {(v.estado === "borrador" || v.estado === "rechazado") && puedeSubir &&
                  <button className="text-accent hover:underline" disabled={pendiente} onClick={() => revisar(v.id)}>Enviar a revisión</button>}
                {puedeDescargar && <button className="inline-flex items-center gap-1 text-accent hover:underline" disabled={pendiente} onClick={() => abrir(v.id)}><Download size={14} /> Abrir</button>}
              </td>
            </tr>
          ))}
        </tbody>
      </table>
      {error && <p className="px-4 pb-3 text-danger">{error}</p>}
    </Tarjeta>
  );
}

function FormularioCarga({ obraId, carpetaId, documento, requisitos, onFin }: {
  obraId: string; carpetaId: string; documento?: Documento; requisitos: FilaChecklist[]; onFin: () => void;
}) {
  const archivoRef = useRef<HTMLInputElement>(null);
  const [titulo, setTitulo] = useState(documento?.titulo ?? "");
  const [codigo, setCodigo] = useState(documento?.codigo ?? "");
  const [vigencia, setVigencia] = useState(documento?.vigencia_hasta ?? "");
  const [comentario, setComentario] = useState("");
  const [ligados, setLigados] = useState<string[]>([]);
  const [revision, setRevision] = useState(true);
  const [estado, setEstado] = useState("");
  const [error, setError] = useState("");
  const [pendiente, iniciar] = useTransition();
  const aceptar = useMemo(() => MIME_PERMITIDOS.join(","), []);

  function subir() {
    setError("");
    const archivo = archivoRef.current?.files?.[0];
    if (!archivo) { setError("Elige un archivo"); return; }
    if (archivo.size > LIMITE) { setError("El archivo pasa de 50 MB"); return; }
    const mime = (archivo.type || (archivo.name.toLowerCase().endsWith(".heic") ? "image/heic" : "")) as (typeof MIME_PERMITIDOS)[number];
    if (!MIME_PERMITIDOS.includes(mime)) { setError("Formato no permitido: PDF, DOCX, XLSX, JPG, PNG, HEIC o MP4"); return; }

    iniciar(async () => {
      setEstado("Calculando huella SHA-256…");
      const sha256 = await sha256Archivo(archivo);
      setEstado("Preparando…");
      const prep = await prepararCarga({
        obraId, carpetaId, documentoId: documento?.id, titulo, codigo, vigenciaHasta: vigencia, requisitos: ligados,
        archivo: { nombre: archivo.name, mime, bytes: archivo.size },
      });
      if (!prep.ok) { setError(prep.error); setEstado(""); return; }
      setEstado("Subiendo archivo…");
      const { error: eSubida } = await supabaseNavegador().storage.from("documentos")
        .upload(prep.datos.ruta, archivo, { contentType: mime, upsert: false });
      if (eSubida) { setError(`No se pudo subir: ${eSubida.message}`); setEstado(""); return; }
      setEstado("Registrando versión…");
      const conf = await confirmarVersion({
        obraId, documentoId: prep.datos.documentoId, version: prep.datos.version, ruta: prep.datos.ruta,
        sha256, bytes: archivo.size, mime, comentario, enviarARevision: revision, vigenciaHasta: vigencia,
      });
      if (!conf.ok) { setError(conf.error); setEstado(""); return; }
      onFin();
    });
  }

  return (
    <Tarjeta titulo={documento ? `Nueva versión de ${documento.titulo}` : "Subir documento"}>
      <div className="grid grid-cols-2 gap-4 p-4">
        {!documento && (
          <>
            <label className="col-span-2 space-y-1"><span className="text-text-muted">Título</span>
              <input className={campo} value={titulo} onChange={(e) => setTitulo(e.target.value)} /></label>
            <label className="space-y-1"><span className="text-text-muted">Código del documento</span>
              <input className={campo} value={codigo} onChange={(e) => setCodigo(e.target.value)} placeholder="SST-POL-001" /></label>
          </>
        )}
        <label className="space-y-1"><span className="text-text-muted">Vigente hasta</span>
          <input type="date" className={campo} value={vigencia} onChange={(e) => setVigencia(e.target.value)} /></label>
        <label className="col-span-2 space-y-1"><span className="text-text-muted">Archivo (máximo 50 MB)</span>
          <input ref={archivoRef} type="file" accept={`${aceptar},.heic`} className={campo} /></label>
        <label className="col-span-2 space-y-1"><span className="text-text-muted">Comentario de la versión</span>
          <input className={campo} value={comentario} onChange={(e) => setComentario(e.target.value)} /></label>
        {!documento && requisitos.length > 0 && (
          <fieldset className="col-span-2">
            <legend className="mb-1 text-text-muted">Requisitos que cubre este documento</legend>
            <div className="max-h-48 space-y-1 overflow-auto rounded-[6px] border border-border p-2">
              {requisitos.map((f) => (
                <label key={f.id} className="flex items-start gap-2">
                  <input type="checkbox" className="mt-1" checked={ligados.includes(f.id)}
                    onChange={(e) => setLigados((p) => (e.target.checked ? [...p, f.id] : p.filter((x) => x !== f.id)))} />
                  <span><span className="tabular text-text-muted">{f.requisitos.codigo}</span> {f.requisitos.texto}</span>
                </label>
              ))}
            </div>
          </fieldset>
        )}
        <label className="col-span-2 flex items-center gap-2">
          <input type="checkbox" checked={revision} onChange={(e) => setRevision(e.target.checked)} /> Enviar a revisión al terminar
        </label>
      </div>
      <div className="flex items-center gap-3 border-t border-border px-4 py-3">
        <button className={boton} disabled={pendiente || (!documento && titulo.trim().length < 2)} onClick={subir}>{pendiente ? estado || "Subiendo…" : "Subir"}</button>
        <button className={botonSec} disabled={pendiente} onClick={onFin}>Cancelar</button>
        {error && <span className="text-danger">{error}</span>}
      </div>
    </Tarjeta>
  );
}
