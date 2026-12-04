/**
 * Convierte la matriz documental (docs/matriz-nom031.xlsx, hoja "Matriz")
 * en la semilla seed/normas/nom031.json.
 * Uso: npm run semilla:generar
 * Solo se marcan como publicables las filas con Validación = "Validado".
 */
import ExcelJS from "exceljs";
import { writeFileSync } from "node:fs";
import { resolve } from "node:path";

const ENTRADA = resolve("docs/matriz-nom031.xlsx");
const SALIDA = resolve("seed/normas/nom031.json");

// Actividades de riesgo declarables en la obra (clave estable → texto de la matriz).
const ACTIVIDADES: Record<string, string> = {
  excavaciones: "Excavaciones",
  espacios_confinados: "Espacios confinados",
  soldadura_corte: "Soldadura y corte",
  soldadura_espacios_cerrados: "Soldadura en espacios cerrados",
  trabajos_altura: "Trabajos en altura (≥ 1.8 m)",
  andamios_suspendidos: "Andamios suspendidos",
  plataformas_elevacion: "Plataformas de elevación",
  transporte_materiales: "Transporte de materiales",
  sandblasteo: "Sandblasteo",
  pintura_quimicos: "Pintura, sandblasteo, sustancias químicas",
  uso_maquinaria: "Uso de maquinaria",
  instalaciones_electricas: "Instalaciones eléctricas",
  bombeo_concreto: "Bombeo de concreto / equipos con mangueras",
  generadores_electricos: "Generadores eléctricos",
  gruas: "Grúas",
  recipientes_presion: "Recipientes a presión / compresores",
  herramientas_corte: "Herramientas de corte",
  campamento: "Campamento o alojamiento",
  servicios_externos: "Servicios preventivos contratados",
  trabajos_especificos: "Trabajos específicos (demolición, pilotes, cimbra, etc.)",
};

function actividadDe(texto: string | null): string[] {
  if (!texto) return [];
  const t = texto.toLowerCase();
  const mapa: [RegExp, string][] = [
    [/soldadura en espacios cerrados/, "soldadura_espacios_cerrados"],
    [/pintura/, "pintura_quimicos"],
    [/espacios confinados/, "espacios_confinados"],
    [/excavaci/, "excavaciones"],
    [/soldadura/, "soldadura_corte"],
    [/andamios suspendidos/, "andamios_suspendidos"],
    [/altura/, "trabajos_altura"],
    [/plataformas de elevaci/, "plataformas_elevacion"],
    [/transporte/, "transporte_materiales"],
    [/sandblast/, "sandblasteo"],
    [/maquinaria/, "uso_maquinaria"],
    [/instalaciones el/, "instalaciones_electricas"],
    [/bombeo/, "bombeo_concreto"],
    [/generadores/, "generadores_electricos"],
    [/gr[uú]as/, "gruas"],
    [/recipientes a presi/, "recipientes_presion"],
    [/herramientas de corte/, "herramientas_corte"],
    [/campamento/, "campamento"],
    [/se contrata/, "servicios_externos"],
    [/esas actividades|actividad declarada/, "trabajos_especificos"],
  ];
  for (const [re, clave] of mapa) if (re.test(t)) return [clave];
  throw new Error(`Actividad sin mapear: "${texto}"`);
}

type TipoPeriodicidad = "unica" | "evento" | "periodica" | "permanente";

/** Interpreta el texto de periodicidad; conserva siempre el texto original. */
function periodicidadDe(texto: string) {
  const t = texto.toLowerCase();
  const dias: [RegExp, number][] = [
    [/cada 2 años/, 730],
    [/anual|1 al año/, 365],
    [/trimestral|cada 3 meses/, 90],
    [/mensual/, 30],
    [/semanal/, 7],
    [/diaria|cada jornada|inicio de cada jornada/, 1],
  ];
  for (const [re, d] of dias) if (re.test(t)) return { tipo: "periodica" as TipoPeriodicidad, cada_dias: d, texto };
  if (/permanente|continua/.test(t)) return { tipo: "permanente" as TipoPeriodicidad, cada_dias: null, texto };
  if (/^(al alta|antes de iniciar la obra|al iniciar la obra)/.test(t) && !/actualizar|etapa/.test(t))
    return { tipo: "unica" as TipoPeriodicidad, cada_dias: null, texto };
  return { tipo: "evento" as TipoPeriodicidad, cada_dias: null, texto };
}

function claveCarpeta(nombre: string): string {
  const m = nombre.match(/^(\d{2}(?:–\d{2})?)\s/);
  if (m) return m[1].replace("–", "-");
  return nombre
    .toLowerCase()
    .normalize("NFD")
    .replace(/[̀-ͯ]/g, "")
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-|-$/g, "");
}

/** Numerales en orden (00, 05, 06…, 22-23); los grupos sin número van al final en el orden de la matriz. */
function ordenarCarpetas<T extends { clave: string; orden: number }>(lista: T[]): T[] {
  const num = (c: T) => (/^\d/.test(c.clave) ? parseInt(c.clave, 10) : 1000 + c.orden);
  return [...lista].sort((a, b) => num(a) - num(b)).map((c, i) => ({ ...c, orden: i + 1 }));
}

function texto(v: ExcelJS.CellValue): string | null {
  if (v === null || v === undefined) return null;
  if (typeof v === "object" && "richText" in v) return v.richText.map((r) => r.text).join("").trim() || null;
  return String(v).trim() || null;
}

async function main() {
  const wb = new ExcelJS.Workbook();
  await wb.xlsx.readFile(ENTRADA);
  const ws = wb.getWorksheet("Matriz");
  if (!ws) throw new Error("No existe la hoja Matriz");

  const encabezados = (ws.getRow(1).values as ExcelJS.CellValue[]).map((v) => texto(v));
  const col = (nombre: string) => {
    const i = encabezados.findIndex((h) => h?.startsWith(nombre));
    if (i < 0) throw new Error(`Falta la columna ${nombre}`);
    return i;
  };
  const C = {
    id: col("ID"),
    carpeta: col("Carpeta"),
    numeral: col("Numeral"),
    documento: col("Documento"),
    tipo: col("Tipo"),
    aplica: col("Aplica a"),
    actividad: col("Actividad"),
    elabora: col("Elabora"),
    aprueba: col("Firma"),
    periodicidad: col("Periodicidad"),
    fuente: col("Fuente"),
    evidencia: col("Evidencia"),
    notas: col("Notas"),
    validacion: col("Validación"),
    comentario: col("Comentario"),
  };

  const carpetas = new Map<string, { clave: string; titulo: string; orden: number }>();
  const requisitos: unknown[] = [];

  ws.eachRow((row, n) => {
    if (n === 1) return;
    const v = row.values as ExcelJS.CellValue[];
    const id = texto(v[C.id]);
    if (!id) return;
    const carpeta = texto(v[C.carpeta])!;
    const clave = claveCarpeta(carpeta);
    if (!carpetas.has(clave)) carpetas.set(clave, { clave, titulo: carpeta, orden: carpetas.size + 1 });

    const aplica = texto(v[C.aplica]) ?? "";
    const siAplica = aplica.toLowerCase() === "si aplica";
    const tamanos = siAplica ? [] : (aplica.match(/[PMG]/g) ?? []);
    const actividades = siAplica ? actividadDe(texto(v[C.actividad])) : [];
    const notas = texto(v[C.notas]);
    const periodicidadTxt = texto(v[C.periodicidad]) ?? "";

    requisitos.push({
      codigo: id,
      carpeta: clave,
      numeral: texto(v[C.numeral]),
      texto: texto(v[C.documento]),
      tipo: texto(v[C.tipo]),
      aplicabilidad: { tamanos, actividades },
      periodicidad: periodicidadDe(periodicidadTxt),
      fuente_periodicidad: texto(v[C.fuente]),
      elabora_sugerido: texto(v[C.elabora]),
      aprueba_sugerido: texto(v[C.aprueba]),
      evidencia_esperada: texto(v[C.evidencia]),
      notas,
      todo_validar: /TODO-VALIDAR/.test(`${notas ?? ""} ${periodicidadTxt}`),
      validacion: texto(v[C.validacion]) ?? "Pendiente",
      comentario_especialista: texto(v[C.comentario]),
      publicable: texto(v[C.validacion]) === "Validado",
    });
  });

  const semilla = {
    norma: {
      clave: "NOM-031-STPS-2011",
      titulo: "Construcción – Condiciones de seguridad y salud en el trabajo",
      fecha_dof: "2011-05-04",
      fuente: "https://dof.gob.mx/nota_detalle_popup.php?codigo=5188292",
      version_semilla: new Date().toISOString().slice(0, 10),
    },
    reglas_aplicabilidad: {
      tipo: "clasificacion_por_umbral",
      variables: [
        { clave: "superficie_m2", unidad: "m²", umbrales: { M: 350, G: 10000 }, mayor_estricto_para: "G" },
        { clave: "altura_m", unidad: "m", umbrales: { M: 10.5, G: 16.5 }, mayor_estricto_para: "G" },
      ],
      combinacion: "maximo",
      referencia: "NOM-031-STPS-2011, numerales 7.1 y 7.2",
    },
    actividades: Object.entries(ACTIVIDADES).map(([clave, nombre]) => ({ clave, nombre })),
    carpetas: ordenarCarpetas([...carpetas.values()]),
    requisitos,
  };

  writeFileSync(SALIDA, JSON.stringify(semilla, null, 2) + "\n");
  const pub = requisitos.filter((r) => (r as { publicable: boolean }).publicable).length;
  console.log(`Semilla escrita: ${SALIDA}\n  carpetas: ${carpetas.size}\n  requisitos: ${requisitos.length} (publicables: ${pub})`);
}

main().catch((e) => {
  console.error(e);
  process.exit(1);
});
