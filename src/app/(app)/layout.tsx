import { Suspense } from "react";
import Link from "next/link";
import { ClipboardCheck, FolderTree, Gauge, HardHat, LogOut, Ruler } from "lucide-react";
import { supabaseConfigurado } from "@/lib/supabase/configurado";
import { usuarioActual } from "@/lib/datos";
import { cerrarSesion } from "@/lib/acciones/sesion";

const NAV_PUBLICA = [
  { href: "/catalogo", label: "Catálogo NOM-031", icon: FolderTree },
  { href: "/clasificar", label: "Clasificar obra", icon: Ruler },
];
const NAV_DATOS = [
  { href: "/obras", label: "Obras", icon: HardHat },
  { href: "/aprobaciones", label: "Aprobaciones", icon: ClipboardCheck },
];
const estiloLink = "flex items-center gap-2 rounded-[6px] px-3 py-2 text-sm text-white/85 hover:bg-primary-hover hover:text-white";

export default function AppLayout({ children }: { children: React.ReactNode }) {
  return (
    <div className="flex min-h-screen">
      <aside className="w-60 shrink-0 bg-primary text-white">
        <div className="px-5 py-5 text-base font-semibold">HSSE Maricruz</div>
        <nav className="flex flex-col gap-1 px-3">
          <Link href="/" className={estiloLink}><Gauge size={16} strokeWidth={1.5} /> Panel</Link>
          <Suspense fallback={null}><NavConSesion /></Suspense>
          {NAV_PUBLICA.map(({ href, label, icon: Icon }) => (
            <Link key={href} href={href} className={estiloLink}><Icon size={16} strokeWidth={1.5} /> {label}</Link>
          ))}
        </nav>
      </aside>
      <div className="flex-1">
        <header className="flex h-14 items-center justify-between border-b border-border bg-surface px-6 text-sm text-text-muted">
          <span>{supabaseConfigurado ? "Plataforma de cumplimiento normativo" : "Modo catálogo (sin base de datos conectada)"}</span>
          <Suspense fallback={null}><UsuarioSesion /></Suspense>
        </header>
        <main className="p-6">{children}</main>
      </div>
    </div>
  );
}

async function NavConSesion() {
  if (!supabaseConfigurado || !(await usuarioActual())) return null;
  return NAV_DATOS.map(({ href, label, icon: Icon }) => (
    <Link key={href} href={href} className={estiloLink}><Icon size={16} strokeWidth={1.5} /> {label}</Link>
  ));
}

async function UsuarioSesion() {
  const usuario = supabaseConfigurado ? await usuarioActual() : null;
  if (!usuario) return null;
  return (
    <form action={cerrarSesion} className="flex items-center gap-3">
      <span>{usuario.email}</span>
      <button className="inline-flex items-center gap-1 hover:text-text" title="Cerrar sesión">
        <LogOut size={16} strokeWidth={1.5} /> Salir
      </button>
    </form>
  );
}
