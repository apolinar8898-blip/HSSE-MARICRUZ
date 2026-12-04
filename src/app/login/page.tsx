"use client";
import { useState } from "react";
import { supabaseNavegador } from "@/lib/supabase/navegador";

export default function Login() {
  const [correo, setCorreo] = useState("");
  const [estado, setEstado] = useState<"" | "enviando" | "enviado" | "error">("");

  async function enviar(e: React.FormEvent) {
    e.preventDefault();
    setEstado("enviando");
    const { error } = await supabaseNavegador().auth.signInWithOtp({
      email: correo,
      options: { emailRedirectTo: `${location.origin}/auth/callback`, shouldCreateUser: false },
    });
    setEstado(error ? "error" : "enviado");
  }

  return (
    <div className="flex min-h-screen items-center justify-center bg-bg">
      <form onSubmit={enviar} className="w-full max-w-sm space-y-4 rounded-[8px] border border-border bg-surface p-6 shadow-[var(--shadow-card)]">
        <h1 className="text-xl font-semibold text-primary">HSSE Maricruz</h1>
        <label className="block space-y-1">
          <span className="text-text-muted">Correo</span>
          <input type="email" required value={correo} onChange={(e) => setCorreo(e.target.value)}
            className="w-full rounded-[6px] border border-border px-3 py-2" />
        </label>
        <button disabled={estado === "enviando"} className="w-full rounded-[6px] bg-primary py-2 text-white hover:bg-primary-hover">
          Enviar enlace de acceso
        </button>
        {estado === "enviado" && <p className="text-success">Revisa tu correo para entrar.</p>}
        {estado === "error" && <p className="text-danger">No se pudo enviar el enlace. Verifica que tu usuario esté invitado.</p>}
      </form>
    </div>
  );
}
