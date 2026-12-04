"use client";
import { Suspense, useState } from "react";
import { useRouter, useSearchParams } from "next/navigation";
import { supabaseNavegador } from "@/lib/supabase/navegador";

export default function Login() {
  return <Suspense><FormularioLogin /></Suspense>;
}

function FormularioLogin() {
  const router = useRouter();
  const errorEnlace = useSearchParams().get("error") === "enlace";
  const [correo, setCorreo] = useState("");
  const [codigo, setCodigo] = useState("");
  const [paso, setPaso] = useState<"correo" | "codigo">("correo");
  const [ocupado, setOcupado] = useState(false);
  const [mensaje, setMensaje] = useState<{ tipo: "ok" | "error"; texto: string } | null>(
    errorEnlace ? { tipo: "error", texto: "El enlace no fue válido o ya se usó. Pide uno nuevo o entra con el código del correo." } : null,
  );

  async function enviar(e: React.FormEvent) {
    e.preventDefault();
    setOcupado(true);
    const { error } = await supabaseNavegador().auth.signInWithOtp({
      email: correo,
      options: { emailRedirectTo: `${location.origin}/auth/callback`, shouldCreateUser: false },
    });
    setOcupado(false);
    if (error) {
      setMensaje({ tipo: "error", texto: "No se pudo enviar el correo. Verifica que tu usuario esté invitado." });
      return;
    }
    setPaso("codigo");
    setMensaje({ tipo: "ok", texto: "Te enviamos un correo. Abre el enlace en este mismo navegador o escribe aquí el código de 6 dígitos." });
  }

  async function verificar(e: React.FormEvent) {
    e.preventDefault();
    setOcupado(true);
    const { error } = await supabaseNavegador().auth.verifyOtp({ email: correo, token: codigo.trim(), type: "email" });
    setOcupado(false);
    if (error) { setMensaje({ tipo: "error", texto: "Código incorrecto o vencido. Pide uno nuevo." }); return; }
    router.replace("/");
    router.refresh();
  }

  const campo = "w-full rounded-[6px] border border-border px-3 py-2";
  const boton = "w-full rounded-[6px] bg-primary py-2 text-white hover:bg-primary-hover disabled:opacity-50";
  return (
    <div className="flex min-h-screen items-center justify-center bg-bg">
      <div className="w-full max-w-sm space-y-4 rounded-[8px] border border-border bg-surface p-6 shadow-[var(--shadow-card)]">
        <h1 className="text-xl font-semibold text-primary">HSSE Maricruz</h1>
        {paso === "correo" ? (
          <form onSubmit={enviar} className="space-y-4">
            <label className="block space-y-1"><span className="text-text-muted">Correo</span>
              <input type="email" required value={correo} onChange={(e) => setCorreo(e.target.value)} className={campo} /></label>
            <button disabled={ocupado} className={boton}>{ocupado ? "Enviando…" : "Enviar acceso por correo"}</button>
          </form>
        ) : (
          <form onSubmit={verificar} className="space-y-4">
            <label className="block space-y-1"><span className="text-text-muted">Código del correo</span>
              <input inputMode="numeric" autoComplete="one-time-code" required minLength={6} maxLength={10}
                value={codigo} onChange={(e) => setCodigo(e.target.value)} className={`${campo} tabular tracking-widest`} /></label>
            <button disabled={ocupado} className={boton}>{ocupado ? "Verificando…" : "Entrar"}</button>
            <button type="button" className="w-full text-accent hover:underline" onClick={() => { setPaso("correo"); setMensaje(null); }}>
              Usar otro correo o pedir un correo nuevo
            </button>
          </form>
        )}
        {mensaje && <p className={mensaje.tipo === "ok" ? "text-success" : "text-danger"}>{mensaje.texto}</p>}
      </div>
    </div>
  );
}
