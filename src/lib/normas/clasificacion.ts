/**
 * Clasificación de la obra según la NOM-031-STPS-2011, numeral 7 (Tabla 1).
 * Si superficie y altura caen en categorías distintas, se toma la mayor (7.2).
 * Unidades SI: superficie en m², altura en m.
 */
export type Clasificacion = "pequena" | "mediana" | "grande";

const ORDEN: Clasificacion[] = ["pequena", "mediana", "grande"];

export const UMBRALES_NOM031 = {
  superficieM2: { mediana: 350, grande: 10_000 },
  alturaM: { mediana: 10.5, grande: 16.5 },
} as const;

function nivelSuperficie(m2: number): number {
  if (m2 > UMBRALES_NOM031.superficieM2.grande) return 2;
  if (m2 >= UMBRALES_NOM031.superficieM2.mediana) return 1;
  return 0;
}

function nivelAltura(m: number): number {
  if (m > UMBRALES_NOM031.alturaM.grande) return 2;
  if (m >= UMBRALES_NOM031.alturaM.mediana) return 1;
  return 0;
}

export function clasificarObra(superficieM2: number, alturaM: number): Clasificacion {
  if (!Number.isFinite(superficieM2) || superficieM2 < 0) throw new Error("Superficie inválida (m²)");
  if (!Number.isFinite(alturaM) || alturaM < 0) throw new Error("Altura inválida (m)");
  return ORDEN[Math.max(nivelSuperficie(superficieM2), nivelAltura(alturaM))];
}

/** Código corto usado en la matriz: P, M o G. */
export const CODIGO_CLASIFICACION: Record<Clasificacion, "P" | "M" | "G"> = {
  pequena: "P",
  mediana: "M",
  grande: "G",
};

export const ETIQUETA_CLASIFICACION: Record<Clasificacion, string> = {
  pequena: "Pequeña",
  mediana: "Mediana",
  grande: "Grande",
};

export interface Aplicabilidad {
  tamanos: ("P" | "M" | "G")[];
  actividades: string[]; // vacío = no depende de actividad
}

/** ¿Un requisito aplica a una obra con esta clasificación y actividades declaradas? */
export function requisitoAplica(
  ap: Aplicabilidad,
  clasificacion: Clasificacion,
  actividadesObra: string[],
): boolean {
  if (ap.actividades.length > 0) {
    return ap.actividades.some((a) => actividadesObra.includes(a));
  }
  return ap.tamanos.includes(CODIGO_CLASIFICACION[clasificacion]);
}
