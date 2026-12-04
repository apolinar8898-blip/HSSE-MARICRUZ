import "server-only";
import { createClient } from "@supabase/supabase-js";

/** Cliente con service role: ignora RLS. Úsalo solo después de verificar permisos del usuario. */
export function supabaseAdmin() {
  const llave = process.env.SUPABASE_SERVICE_ROLE_KEY;
  if (!llave) throw new Error("Falta SUPABASE_SERVICE_ROLE_KEY");
  return createClient(process.env.NEXT_PUBLIC_SUPABASE_URL!, llave, { auth: { persistSession: false } });
}
