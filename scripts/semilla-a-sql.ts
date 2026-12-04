/**
 * Convierte las semillas de seed/normas/*.json en supabase/seed.sql
 * (inserciones idempotentes). Supabase CLI lo ejecuta en `supabase db reset`;
 * en producción se corre una vez con psql o el editor SQL.
 * Uso: npm run semilla:sql
 */
import { readdirSync, readFileSync, writeFileSync } from "node:fs";
import { join, resolve } from "node:path";

const DIR = resolve("seed/normas");
const SALIDA = resolve("supabase/seed.sql");

const q = (v: unknown): string =>
  v === null || v === undefined ? "null" : `'${String(v).replace(/'/g, "''")}'`;
const j = (v: unknown): string => `${q(JSON.stringify(v))}::jsonb`;

interface Semilla {
  norma: { clave: string; titulo: string; fecha_dof: string; fuente: string; version_semilla: string };
  reglas_aplicabilidad: unknown;
  actividades: { clave: string; nombre: string }[];
  carpetas: { clave: string; titulo: string; orden: number }[];
  requisitos: Record<string, unknown> & { codigo: string; carpeta: string };
}

const partes: string[] = [
  "-- Generado por scripts/semilla-a-sql.ts. No editar a mano.",
  "begin;",
];

for (const archivo of readdirSync(DIR).filter((f) => f.endsWith(".json")).sort()) {
  const s = JSON.parse(readFileSync(join(DIR, archivo), "utf8")) as Semilla & {
    requisitos: (Record<string, unknown> & { codigo: string; carpeta: string })[];
  };
  const n = s.norma;
  const normaId = `(select id from public.normas where clave = ${q(n.clave)} and version_semilla = ${q(n.version_semilla)})`;
  partes.push(`\n-- ${n.clave} (${archivo}, versión ${n.version_semilla})`);
  partes.push(
    `insert into public.normas (clave, titulo, fecha_dof, fuente, version_semilla, reglas_aplicabilidad)
values (${q(n.clave)}, ${q(n.titulo)}, ${q(n.fecha_dof)}, ${q(n.fuente)}, ${q(n.version_semilla)}, ${j(s.reglas_aplicabilidad)})
on conflict (clave, version_semilla) do update set titulo = excluded.titulo, fuente = excluded.fuente,
  reglas_aplicabilidad = excluded.reglas_aplicabilidad;`,
  );
  for (const a of s.actividades)
    partes.push(
      `insert into public.actividades_riesgo (norma_id, clave, nombre) values (${normaId}, ${q(a.clave)}, ${q(a.nombre)})
on conflict (norma_id, clave) do update set nombre = excluded.nombre;`,
    );
  for (const c of s.carpetas)
    partes.push(
      `insert into public.carpetas (norma_id, clave, titulo, orden) values (${normaId}, ${q(c.clave)}, ${q(c.titulo)}, ${c.orden})
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;`,
    );
  // Una sola versión activa por norma: las anteriores se desactivan (las obras existentes las conservan).
  partes.push(
    `update public.normas set activa = (version_semilla = ${q(n.version_semilla)}) where clave = ${q(n.clave)};`,
  );
  // Un solo insert con todas las filas: el archivo queda pequeño para pegarlo en el editor SQL.
  const filas = s.requisitos.map((r) =>
    `(${q(r.carpeta)}, ${q(r.codigo)}, ${q(r.numeral)}, ${q(r.texto)}, ${q(r.tipo)}, ${j(r.aplicabilidad)}, ${j(r.periodicidad)},
  ${q(r.fuente_periodicidad)}, ${q(r.elabora_sugerido)}, ${q(r.aprueba_sugerido)}, ${q(r.evidencia_esperada)}, ${q(r.notas)},
  ${r.todo_validar ? "true" : "false"}, ${q(r.validacion)}, ${r.publicable ? "true" : "false"}, ${q(r.metodo_pec)}, ${q(r.capitulo)})`,
  );
  partes.push(
    `insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
select c.norma_id, c.id, v.codigo, v.numeral, v.texto, v.tipo, v.aplicabilidad, v.periodicidad, v.fuente_periodicidad,
  v.elabora_sugerido, v.aprueba_sugerido, v.evidencia_esperada, v.notas, v.todo_validar, v.validacion, v.publicable,
  v.metodo_pec, v.capitulo
from (values
${filas.join(",\n")}
) as v(carpeta, codigo, numeral, texto, tipo, aplicabilidad, periodicidad, fuente_periodicidad, elabora_sugerido,
  aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable, metodo_pec, capitulo)
join public.carpetas c on c.norma_id = ${normaId} and c.clave = v.carpeta
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;`,
  );
  // Criterios y carpetas que ya no están en la semilla: baja lógica, y dejan de aplicar en las obras.
  const codigos = s.requisitos.map((r) => q(r.codigo)).join(", ");
  const claves = s.carpetas.map((c) => q(c.clave)).join(", ");
  partes.push(
    `update public.requisitos set deleted_at = now(), publicable = false
where norma_id = ${normaId} and deleted_at is null and codigo not in (${codigos});`,
    `update public.carpetas set deleted_at = now()
where norma_id = ${normaId} and deleted_at is null and clave not in (${claves});`,
    `update public.cumplimiento_requisito c set aplica = false
from public.requisitos r where r.id = c.requisito_id and r.deleted_at is not null and c.aplica;`,
  );
}

partes.push("\nselect public.resincronizar_todas_las_obras();");
partes.push("commit;\n");
writeFileSync(SALIDA, partes.join("\n"));
console.log(`SQL escrito: ${SALIDA}`);
