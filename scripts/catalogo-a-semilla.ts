/**
 * Convierte el catálogo oficial de criterios (docs/catalogo-nom031-v04.xlsx,
 * hoja "Catálogo", 446 criterios) en la semilla seed/normas/nom031.json.
 * Uso: npm run semilla:generar
 *
 * Solo es publicable un criterio con "Validación Maricruz" = "Validado".
 * La revisión técnica de IA NO es una validación: se guarda como nota.
 */
import ExcelJS from "exceljs";
import { writeFileSync } from "node:fs";
import { resolve } from "node:path";

const ENTRADA = resolve("docs/catalogo-nom031-v04.xlsx");
const SALIDA = resolve("seed/normas/nom031.json");
const VERSION = "v0.4";

// Actividades o condiciones que el usuario declara en la obra (clave estable → nombre visible).
const ACTIVIDADES: Record<string, string> = {
  contratistas: "Contratistas, subcontratistas o proveedores en la obra",
  campamento: "Alojamiento o campamento para trabajadores",
  visitantes: "Ingreso de visitantes",
  unidad_verificacion: "Contratación de unidad de verificación",
  excavaciones: "Excavaciones y zanjas",
  espacios_confinados: "Espacios confinados",
  soldadura_espacios_confinados: "Soldadura o corte en espacios confinados",
  soldadura_electrica: "Soldadura eléctrica",
  corte_oxiacetileno: "Corte con oxiacetileno",
  trabajos_altura: "Trabajos en altura",
  andamios_suspendidos: "Andamios suspendidos",
  andamios_torre: "Andamios tipo torre o estructura",
  escaleras_moviles: "Escaleras móviles",
  plataformas_elevacion: "Plataformas de elevación",
  transporte_materiales: "Transporte de materiales y circulación de vehículos",
  conductos_escombro: "Conductos de escombro",
  demolicion: "Demolición",
  enladrillado_losa: "Enladrillado de losa",
  cimbra: "Fabricación y manejo de cimbra",
  hincado_pilotes: "Hincado de pilotes",
  redes_electricas: "Instalación de redes eléctricas",
  tuberias_sanitarias: "Instalación de tuberías sanitarias",
  instalacion_vidrios: "Instalación de vidrios",
  chorro_arena: "Limpieza con chorro de arena (sandblasteo)",
  concreto: "Manejo y colocación de concreto",
  equipos_energizados: "Manipulación de equipos o instalaciones energizadas",
  pintura_disolventes: "Pintura, barnizado o recubrimiento a base de disolventes",
  pintura_pistola: "Pintura, barnizado o recubrimiento con pistola",
  trabajos_no_previstos: "Trabajos específicos no previstos en la norma",
  maquinaria: "Operación o mantenimiento de maquinaria y equipo",
  gruas: "Grúas",
  compresores: "Compresores de aire",
  generadores_electricos: "Generadores eléctricos",
  motores_combustion: "Motores de combustión interna",
  recipientes_presion: "Recipientes a presión o generadores de vapor",
  herramientas_manuales: "Herramientas manuales",
  herramientas_electricas: "Herramientas eléctricas",
  herramientas_neumaticas: "Herramientas neumáticas",
  herramientas_corte: "Herramientas de corte",
  herramientas_combustible: "Herramientas de combustible líquido",
};

const PELIGROSAS = [
  "trabajos_altura", "espacios_confinados", "soldadura_electrica", "corte_oxiacetileno",
  "soldadura_espacios_confinados", "excavaciones", "demolicion", "equipos_energizados",
];

// Criterios "SA" cuya condición no está escrita en la columna de aplicabilidad.
const SA_POR_ID: Record<string, string[]> = {
  "R-011": ["contratistas"],
  "R-013": ["campamento"],
  "R-025": PELIGROSAS,
  "R-059": PELIGROSAS,
  "R-069": ["maquinaria"],
  "R-070": ["recipientes_presion"],
};

/** Texto de condición ("excavación", "grúas"…) → actividades. El orden importa. */
const MAPA: [RegExp, string[]][] = [
  [/soldadura\/corte en espacio confinado/, ["soldadura_espacios_confinados"]],
  [/espacio confinado/, ["espacios_confinados"]],
  [/excavaci|zanja/, ["excavaciones"]],
  [/soldadura\/corte/, ["soldadura_electrica", "corte_oxiacetileno"]],
  [/soldadura el/, ["soldadura_electrica"]],
  [/oxiacetileno/, ["corte_oxiacetileno"]],
  [/andamio suspendido/, ["andamios_suspendidos"]],
  [/andamio tipo torre/, ["andamios_torre"]],
  [/escalera m/, ["escaleras_moviles"]],
  [/plataforma de elevaci/, ["plataformas_elevacion"]],
  [/altura|arn[eé]s/, ["trabajos_altura"]],
  [/transporte|veh[ií]culos|volteo/, ["transporte_materiales"]],
  [/conductos de escombro/, ["conductos_escombro"]],
  [/demolici/, ["demolicion"]],
  [/enladrillado/, ["enladrillado_losa"]],
  [/cimbra/, ["cimbra"]],
  [/pilotes/, ["hincado_pilotes"]],
  [/redes el/, ["redes_electricas"]],
  [/tuber[ií]as sanitarias/, ["tuberias_sanitarias"]],
  [/vidrios/, ["instalacion_vidrios"]],
  [/chorro de arena|sandblast/, ["chorro_arena"]],
  [/concreto/, ["concreto"]],
  [/energizad/, ["equipos_energizados"]],
  [/disolventes/, ["pintura_disolventes"]],
  [/pistola/, ["pintura_pistola"]],
  [/no previstos/, ["trabajos_no_previstos"]],
  [/compresores/, ["compresores"]],
  [/generadores el/, ["generadores_electricos"]],
  [/gr[uú]as/, ["gruas"]],
  [/motores de combusti/, ["motores_combustion"]],
  [/maquinaria/, ["maquinaria"]],
  [/combustible l/, ["herramientas_combustible"]],
  [/herramientas de corte/, ["herramientas_corte"]],
  [/herramientas el/, ["herramientas_electricas"]],
  [/herramientas neum/, ["herramientas_neumaticas"]],
  [/herramientas manuales/, ["herramientas_manuales"]],
  [/visitantes/, ["visitantes"]],
  [/opcional/, ["unidad_verificacion"]],
];

function texto(v: ExcelJS.CellValue): string | null {
  if (v === null || v === undefined) return null;
  if (typeof v === "object" && "richText" in v) return v.richText.map((r) => r.text).join("").trim() || null;
  return String(v).trim() || null;
}

function aplicabilidadDe(id: string, aplicaA: string, recomendada: string | null) {
  const segmentos = aplicaA.split("·").map((s) => s.trim());
  if (/no se califica/i.test(aplicaA)) return { tamanos: [], actividades: [], plataforma: true };
  const tamanos = [...new Set(segmentos[0].match(/[PMG]/g) ?? [])] as ("P" | "M" | "G")[];
  // "(P sin documental*)": la obra pequeña también debe cumplir en campo.
  if (/P sin documental/.test(aplicaA) && !tamanos.includes("P")) tamanos.unshift("P");
  const condicional = /\bSA\b|opcional/.test(aplicaA);
  if (!condicional) return { tamanos, actividades: [], plataforma: false };
  if (SA_POR_ID[id]) return { tamanos, actividades: SA_POR_ID[id], plataforma: false };
  const condicion = (recomendada ?? "").split("·").slice(1).join(" ").toLowerCase() || aplicaA.toLowerCase();
  for (const [re, acts] of MAPA) if (re.test(condicion)) return { tamanos, actividades: acts, plataforma: false };
  return { tamanos, actividades: [], plataforma: false, sinCondicion: true };
}

const claveCarpeta = (capitulo: string) => capitulo.match(/^(\d{2}(?:-\d{2})?)\s/)![1];

async function main() {
  const wb = new ExcelJS.Workbook();
  await wb.xlsx.readFile(ENTRADA);
  const ws = wb.getWorksheet("Catálogo");
  if (!ws) throw new Error("No existe la hoja Catálogo");

  const encabezados = (ws.getRow(1).values as ExcelJS.CellValue[]).map((v) => texto(v));
  const col = (nombre: string) => {
    const i = encabezados.findIndex((h) => h === nombre);
    if (i < 0) throw new Error(`Falta la columna ${nombre}`);
    return i;
  };
  const C = {
    id: col("ID"), numeral: col("Numeral"), criterio: col("Criterio"), aplica: col("Aplica a"),
    validacion: col("Validación Maricruz"), comentario: col("Comentarios Maricruz"), metodo: col("Método PEC"),
    evidencia: col("Evidencia sugerida"), capitulo: col("Capítulo"), revision: col("Revisión técnica"),
    iaValidacion: col("Validación técnica IA v0.4"), observacion: col("Observación / corrección propuesta"),
    apRecomendada: col("Aplicabilidad recomendada"), metRecomendado: col("Método recomendado"),
    evRecomendada: col("Evidencia recomendada"),
  };

  const carpetas = new Map<string, { clave: string; titulo: string; orden: number }>();
  const requisitos: Record<string, unknown>[] = [];
  const sinCondicion: string[] = [];

  ws.eachRow((row, n) => {
    if (n === 1) return;
    const v = row.values as ExcelJS.CellValue[];
    const id = texto(v[C.id]);
    if (!id) return;
    const capitulo = texto(v[C.capitulo])!;
    const clave = claveCarpeta(capitulo);
    if (!carpetas.has(clave)) carpetas.set(clave, { clave, titulo: capitulo, orden: 0 });

    const aplicaA = texto(v[C.aplica]) ?? "";
    const apRec = texto(v[C.apRecomendada]);
    const ap = aplicabilidadDe(id, aplicaA, apRec);
    if ("sinCondicion" in ap) sinCondicion.push(id);

    const ia = texto(v[C.iaValidacion]);
    const notas = [
      `Aplica a (catálogo): ${aplicaA}.`,
      ap.plataforma ? "Regla de la plataforma: no se califica en la obra." : null,
      "sinCondicion" in ap ? "TODO-VALIDAR: condición SA sin actividad específica; se aplica por tamaño." : null,
      ia ? `Revisión técnica IA v0.4: ${ia}.` : null,
      texto(v[C.observacion]),
      apRec && apRec !== aplicaA ? `Aplicabilidad recomendada: ${apRec}.` : null,
      texto(v[C.metRecomendado]) && texto(v[C.metRecomendado]) !== texto(v[C.metodo])
        ? `Método recomendado: ${texto(v[C.metRecomendado])}.` : null,
      texto(v[C.evRecomendada]) ? `Evidencia recomendada: ${texto(v[C.evRecomendada])}` : null,
    ].filter(Boolean).join(" ");

    const validacion = texto(v[C.validacion]) ?? "Pendiente";
    requisitos.push({
      codigo: id,
      carpeta: clave,
      numeral: texto(v[C.numeral]),
      texto: texto(v[C.criterio]),
      tipo: ap.plataforma ? "Plataforma" : null,
      aplicabilidad: { tamanos: ap.tamanos, actividades: ap.actividades },
      periodicidad: /evento/.test(aplicaA) ? { tipo: "evento", cada_dias: null, texto: "Ante cada ocurrencia" } : null,
      fuente_periodicidad: null,
      elabora_sugerido: null,
      aprueba_sugerido: null,
      evidencia_esperada: texto(v[C.evidencia]),
      metodo_pec: texto(v[C.metodo]) === "—" ? null : texto(v[C.metodo]),
      capitulo,
      notas,
      todo_validar: /\*/.test(aplicaA) || ia === "Corregir" || "sinCondicion" in ap,
      validacion,
      comentario_especialista: texto(v[C.comentario]),
      publicable: validacion === "Validado",
    });
  });

  const orden = [...carpetas.values()].sort((a, b) => parseInt(a.clave, 10) - parseInt(b.clave, 10))
    .map((c, i) => ({ ...c, orden: i + 1 }));

  const semilla = {
    norma: {
      clave: "NOM-031-STPS-2011",
      titulo: "Construcción – Condiciones de seguridad y salud en el trabajo",
      fecha_dof: "2011-05-04",
      fuente: "https://dof.gob.mx/nota_detalle_popup.php?codigo=5188292",
      version_semilla: VERSION,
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
    carpetas: orden,
    requisitos,
  };

  const usadas = new Set(requisitos.flatMap((r) => (r.aplicabilidad as { actividades: string[] }).actividades));
  const sobrantes = Object.keys(ACTIVIDADES).filter((a) => !usadas.has(a));
  if (sobrantes.length) throw new Error(`Actividades sin criterios: ${sobrantes.join(", ")}`);

  writeFileSync(SALIDA, JSON.stringify(semilla, null, 2) + "\n");
  const pub = requisitos.filter((r) => r.publicable).length;
  console.log(`Semilla escrita: ${SALIDA}
  carpetas: ${carpetas.size}
  requisitos: ${requisitos.length} (publicables: ${pub})
  por actividad: ${requisitos.filter((r) => (r.aplicabilidad as { actividades: string[] }).actividades.length).length}
  SA sin condición específica: ${sinCondicion.join(", ") || "ninguno"}`);
}

main().catch((e) => {
  console.error(e);
  process.exit(1);
});
