import { createServerClient } from "@supabase/ssr";
import { NextResponse, type NextRequest } from "next/server";

const PUBLICAS = ["/login", "/auth", "/catalogo", "/clasificar"];

/** Refresca la sesión de Supabase y manda a /login a quien no la tiene. La autorización real está en RLS. */
export async function proxy(request: NextRequest) {
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const anon = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;
  if (!url || !anon) {
    // Modo catálogo: sin base de datos, las rutas de datos regresan al panel.
    const ruta = request.nextUrl.pathname;
    if (ruta.startsWith("/obras") || ruta.startsWith("/aprobaciones")) return NextResponse.redirect(new URL("/", request.url));
    return NextResponse.next();
  }

  let respuesta = NextResponse.next({ request });
  const supabase = createServerClient(url, anon, {
    cookies: {
      getAll: () => request.cookies.getAll(),
      setAll: (lista) => {
        lista.forEach(({ name, value }) => request.cookies.set(name, value));
        respuesta = NextResponse.next({ request });
        lista.forEach(({ name, value, options }) => respuesta.cookies.set(name, value, options));
      },
    },
  });

  const { data } = await supabase.auth.getUser();
  const ruta = request.nextUrl.pathname;
  if (!data.user && !PUBLICAS.some((p) => ruta.startsWith(p))) {
    const login = request.nextUrl.clone();
    login.pathname = "/login";
    return NextResponse.redirect(login);
  }
  return respuesta;
}

export const config = {
  matcher: ["/((?!_next/static|_next/image|favicon.ico|.*\\.(?:svg|png|jpg|jpeg|webp)$).*)"],
};
