/** true cuando hay llaves de Supabase; sin ellas la app funciona en modo catálogo (sin datos de clientes). */
export const supabaseConfigurado = Boolean(
  process.env.NEXT_PUBLIC_SUPABASE_URL && process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY,
);
