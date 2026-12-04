const ZONA = "America/Mexico_City";

/** Fecha en formato DD/MM/AAAA, zona horaria de Ciudad de México. */
export function fecha(valor: string | Date | null | undefined): string {
  if (!valor) return "—";
  // Las fechas sin hora (AAAA-MM-DD) son de calendario: no se convierten de zona.
  if (typeof valor === "string" && /^\d{4}-\d{2}-\d{2}$/.test(valor)) return valor.split("-").reverse().join("/");
  return new Intl.DateTimeFormat("es-MX", { timeZone: ZONA, day: "2-digit", month: "2-digit", year: "numeric" }).format(
    new Date(valor),
  );
}

export function fechaHora(valor: string | Date | null | undefined): string {
  if (!valor) return "—";
  return new Intl.DateTimeFormat("es-MX", {
    timeZone: ZONA, day: "2-digit", month: "2-digit", year: "numeric", hour: "2-digit", minute: "2-digit", hour12: false,
  }).format(new Date(valor));
}

export function porcentaje(valor: number | null | undefined): string {
  return valor === null || valor === undefined ? "—" : `${Number(valor).toLocaleString("es-MX", { maximumFractionDigits: 1 })} %`;
}

export function tamanoArchivo(bytes: number): string {
  if (bytes < 1024 * 1024) return `${(bytes / 1024).toLocaleString("es-MX", { maximumFractionDigits: 0 })} kB`;
  return `${(bytes / 1024 / 1024).toLocaleString("es-MX", { maximumFractionDigits: 1 })} MB`;
}

/** Semáforo de cumplimiento: verde ≥ 90 %, ámbar 70–89 %, rojo < 70 %. */
export function tonoCumplimiento(valor: number | null | undefined): "ok" | "alerta" | "peligro" | "neutro" {
  if (valor === null || valor === undefined) return "neutro";
  if (valor >= 90) return "ok";
  if (valor >= 70) return "alerta";
  return "peligro";
}

/** Días completos transcurridos desde una fecha hasta ahora. */
export function diasDesde(valor: string | Date): number {
  return Math.floor((Date.now() - new Date(valor).getTime()) / 86_400_000);
}
