"use client";
import { Suspense, useEffect, useState } from "react";
import { useRouter, useSearchParams } from "next/navigation";
import { createClient } from "@supabase/supabase-js";
import { supabaseNavegador } from "@/lib/supabase/navegador";

/**
 * Cliente solo para pedir el correo, con flujo "implicit": el enlace de la plantilla por defecto de
 * Supabase regresa los tokens en la URL y funciona aunque se abra en otro dispositivo. (El flujo PKCE
 * solo funciona en el navegador que pidió el correo, y en el plan gratis no se puede editar la plantilla.)
 */
const clienteCorreo = () =>
  createClient(process.env.NEXT_PUBLIC_SUPABASE_URL!, process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!, {
    auth: { flowType: "implicit", persistSession: false, autoRefreshToken: false, detectSessionInUrl: false },
  });

export default function Login() {
  return <Suspense><FormularioLogin /></Suspense>;
}

function FormularioLogin() {
  const router = useRouter();
  const errorEnlace = useSearchParams().get("error") === "enlace";

  // Si Supabase regresó al sitio sin pasar por /auth/entrar (Redirect URLs sin esa ruta), los tokens
  // llegan aquí en el fragmento: se reenvían a /auth/entrar.
  useEffect(() => {
    if (window.location.hash.includes("access_token=")) router.replace(`/auth/entrar${window.location.hash}`);
  }, [router]);
  const [correo, setCorreo] = useState("");
  const [codigo, setCodigo] = useState("");
  const [paso, setPaso] = useState<"correo" | "enviado" | "codigo">("correo");
  const [ocupado, setOcupado] = useState(false);
  const [mensaje, setMensaje] = useState<{ tipo: "ok" | "error"; texto: string } | null>(
    errorEnlace ? { tipo: "error", texto: "El enlace no fue válido o ya se usó. Pide uno nuevo o entra con el código del correo." } : null,
  );

  async function enviar(e: React.FormEvent) {
    e.preventDefault();
    setOcupado(true);
    const { error } = await clienteCorreo().auth.signInWithOtp({
      email: correo,
      options: { emailRedirectTo: `${location.origin}/auth/entrar`, shouldCreateUser: false },
    });
    setOcupado(false);
    if (error) {
      setMensaje({ tipo: "error", texto: "No se pudo enviar el correo. Verifica que tu usuario esté invitado." });
      return;
    }
    setPaso("enviado");
    setMensaje(null);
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
        ) : paso === "enviado" ? (
          <div className="space-y-3">
            <p className="text-success">Te enviamos un correo a {correo}.</p>
            <p>Abre el enlace &quot;Sign in&quot; del correo, en esta computadora o en tu celular. Ya puedes cerrar esta pestaña.</p>
            <button type="button" className="text-accent hover:underline" onClick={() => setPaso("correo")}>No me llegó: enviar de nuevo</button>
            <button type="button" className="block text-sm text-text-muted hover:underline" onClick={() => setPaso("codigo")}>Mi correo trae un código de 6 dígitos</button>
          </div>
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
