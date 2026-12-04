import semilla from "../../../seed/normas/nom031.json";
import type { Aplicabilidad } from "./clasificacion";

export interface Requisito {
  codigo: string;
  carpeta: string;
  numeral: string | null;
  texto: string;
  tipo: string | null;
  aplicabilidad: Aplicabilidad;
  periodicidad: { tipo: string; cada_dias: number | null; texto: string } | null;
  metodo_pec: string | null;
  capitulo: string;
  evidencia_esperada: string | null;
  publicable: boolean;
  todo_validar: boolean;
}

export const NOM031 = semilla as unknown as {
  norma: { clave: string; titulo: string; fecha_dof: string; fuente: string; version_semilla: string };
  actividades: { clave: string; nombre: string }[];
  carpetas: { clave: string; titulo: string; orden: number }[];
  requisitos: Requisito[];
};
