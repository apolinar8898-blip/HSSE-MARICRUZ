import { supabaseServidor } from "@/lib/supabase/servidor";
import { NOM031 } from "@/lib/normas/catalogo";
import { AsistenteAlta } from "./asistente";

export default async function NuevaObra() {
  const supabase = await supabaseServidor();
  const [{ data: empresas }, { data: organizaciones, error: errorPermisos }] = await Promise.all([
    supabase.from("empresas").select("id, razon_social").order("razon_social"),
    supabase.rpc("puedo_crear_empresas"),
  ]);
  return (
    <div className="max-w-3xl space-y-4">
      <div>
        <h1 className="text-2xl font-semibold">Alta guiada de obra</h1>
        <p className="text-text-muted">Cuatro pasos. Al terminar, la nube de la obra queda armada con sus requisitos aplicables.</p>
      </div>
      <AsistenteAlta
        empresas={(empresas ?? []) as { id: string; razon_social: string }[]}
        organizaciones={(organizaciones ?? []) as { organizacion_id: string; nombre: string }[]}
        actividades={NOM031.actividades}
        errorPermisos={errorPermisos ? `${errorPermisos.code ?? ""} ${errorPermisos.message}`.trim() : null}
      />
    </div>
  );
}
