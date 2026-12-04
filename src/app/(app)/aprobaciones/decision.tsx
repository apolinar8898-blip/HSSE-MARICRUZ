"use client";
import { useState, useTransition } from "react";
import { decidir, urlArchivo } from "@/lib/acciones/documentos";
import { campo } from "@/components/tarjeta";

export function Decision({ versionId }: { versionId: string }) {
  const [comentario, setComentario] = useState("");
  const [error, setError] = useState("");
  const [pendiente, iniciar] = useTransition();
  const ejecutar = (d: "aprobado" | "rechazado") => iniciar(async () => {
    setError("");
    const r = await decidir(versionId, d, comentario);
    if (!r.ok) setError(r.error);
  });
  const ver = () => iniciar(async () => {
    const r = await urlArchivo(versionId);
    if (r.ok) window.open(r.datos.url, "_blank", "noopener"); else setError(r.error);
  });
  return (
    <div className="space-y-2 py-2">
      <input className={campo} placeholder="Comentario (obligatorio al rechazar)" value={comentario} onChange={(e) => setComentario(e.target.value)} />
      <div className="flex gap-3">
        <button className="text-accent hover:underline" disabled={pendiente} onClick={ver}>Ver archivo</button>
        <button className="text-success hover:underline" disabled={pendiente} onClick={() => ejecutar("aprobado")}>Aprobar</button>
        <button className="text-danger hover:underline" disabled={pendiente} onClick={() => ejecutar("rechazado")}>Rechazar</button>
      </div>
      {error && <p className="text-danger">{error}</p>}
    </div>
  );
}
