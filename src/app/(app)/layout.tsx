import Link from "next/link";
import { FolderTree, Gauge, Ruler } from "lucide-react";

const NAV = [
  { href: "/", label: "Panel", icon: Gauge },
  { href: "/catalogo", label: "Catálogo NOM-031", icon: FolderTree },
  { href: "/clasificar", label: "Clasificar obra", icon: Ruler },
];

export default function AppLayout({ children }: { children: React.ReactNode }) {
  return (
    <div className="flex min-h-screen">
      <aside className="w-60 shrink-0 bg-primary text-white">
        <div className="px-5 py-5 text-base font-semibold">HSSE Maricruz</div>
        <nav className="flex flex-col gap-1 px-3">
          {NAV.map(({ href, label, icon: Icon }) => (
            <Link key={href} href={href}
              className="flex items-center gap-2 rounded-[6px] px-3 py-2 text-sm text-white/85 hover:bg-primary-hover hover:text-white">
              <Icon size={16} strokeWidth={1.5} /> {label}
            </Link>
          ))}
        </nav>
      </aside>
      <div className="flex-1">
        <header className="flex h-14 items-center border-b border-border bg-surface px-6 text-sm text-text-muted">
          Constructora Demo, S.A. de C.V.
        </header>
        <main className="p-6">{children}</main>
      </div>
    </div>
  );
}
