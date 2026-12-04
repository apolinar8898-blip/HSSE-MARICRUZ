"use client";
import { useEffect, useState } from "react";
import { useRouter } from "next/navigation";
import { supabaseNavegador } from "@/lib/supabase/navegador";

/**
 * Destino del enlace con la plantilla por defecto de Supabase (flujo implicit): los tokens llegan en el
 * fragmento de la URL (#access_token=…), que nunca se envía al servidor. Se guardan como sesión en
 * cookies y se borran de la barra de direcciones.
 */
export default function Entrar() {
  const router = useRouter();
  const [error, setError] = useState("");

  useEffect(() => {
    const datos = new URLSearchParams(window.location.hash.slice(1));
    history.replaceState(null, "", window.location.pathname);
    const access_token = datos.get("access_token");
    const refresh_token = datos.get("refresh_token");
    if (!access_token || !refresh_token) {
      const motivo = datos.get("error_description");
      router.replace(`/login?error=enlace${motivo ? `&motivo=${encodeURIComponent(motivo)}` : ""}`);
      return;
    }
    supabaseNavegador().auth.setSession({ access_token, refresh_token }).then(({ error: e }) => {
      if (e) { setError("No se pudo iniciar la sesión. Pide un enlace nuevo."); return; }
      router.replace("/");
      router.refresh();
    });
  }, [router]);

  return (
    <div className="flex min-h-screen items-center justify-center bg-bg">
      <p className={error ? "text-danger" : "text-text-muted"}>{error || "Entrando…"}</p>
    </div>
  );
}
