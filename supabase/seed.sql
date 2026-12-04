-- Generado por scripts/semilla-a-sql.ts. No editar a mano.
begin;

-- NOM-031-STPS-2011 (nom031.json, versión 2026-12-04)
insert into public.normas (clave, titulo, fecha_dof, fuente, version_semilla, reglas_aplicabilidad)
values ('NOM-031-STPS-2011', 'Construcción – Condiciones de seguridad y salud en el trabajo', '2011-05-04', 'https://dof.gob.mx/nota_detalle_popup.php?codigo=5188292', '2026-12-04', '{"tipo":"clasificacion_por_umbral","variables":[{"clave":"superficie_m2","unidad":"m²","umbrales":{"M":350,"G":10000},"mayor_estricto_para":"G"},{"clave":"altura_m","unidad":"m","umbrales":{"M":10.5,"G":16.5},"mayor_estricto_para":"G"}],"combinacion":"maximo","referencia":"NOM-031-STPS-2011, numerales 7.1 y 7.2"}'::jsonb)
on conflict (clave, version_semilla) do update set titulo = excluded.titulo, fuente = excluded.fuente,
  reglas_aplicabilidad = excluded.reglas_aplicabilidad;
insert into public.actividades_riesgo (norma_id, clave, nombre) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'excavaciones', 'Excavaciones')
on conflict (norma_id, clave) do update set nombre = excluded.nombre;
insert into public.actividades_riesgo (norma_id, clave, nombre) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'espacios_confinados', 'Espacios confinados')
on conflict (norma_id, clave) do update set nombre = excluded.nombre;
insert into public.actividades_riesgo (norma_id, clave, nombre) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'soldadura_corte', 'Soldadura y corte')
on conflict (norma_id, clave) do update set nombre = excluded.nombre;
insert into public.actividades_riesgo (norma_id, clave, nombre) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'soldadura_espacios_cerrados', 'Soldadura en espacios cerrados')
on conflict (norma_id, clave) do update set nombre = excluded.nombre;
insert into public.actividades_riesgo (norma_id, clave, nombre) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'trabajos_altura', 'Trabajos en altura (≥ 1.8 m)')
on conflict (norma_id, clave) do update set nombre = excluded.nombre;
insert into public.actividades_riesgo (norma_id, clave, nombre) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'andamios_suspendidos', 'Andamios suspendidos')
on conflict (norma_id, clave) do update set nombre = excluded.nombre;
insert into public.actividades_riesgo (norma_id, clave, nombre) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'plataformas_elevacion', 'Plataformas de elevación')
on conflict (norma_id, clave) do update set nombre = excluded.nombre;
insert into public.actividades_riesgo (norma_id, clave, nombre) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'transporte_materiales', 'Transporte de materiales')
on conflict (norma_id, clave) do update set nombre = excluded.nombre;
insert into public.actividades_riesgo (norma_id, clave, nombre) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'sandblasteo', 'Sandblasteo')
on conflict (norma_id, clave) do update set nombre = excluded.nombre;
insert into public.actividades_riesgo (norma_id, clave, nombre) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'pintura_quimicos', 'Pintura, sandblasteo, sustancias químicas')
on conflict (norma_id, clave) do update set nombre = excluded.nombre;
insert into public.actividades_riesgo (norma_id, clave, nombre) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'uso_maquinaria', 'Uso de maquinaria')
on conflict (norma_id, clave) do update set nombre = excluded.nombre;
insert into public.actividades_riesgo (norma_id, clave, nombre) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'instalaciones_electricas', 'Instalaciones eléctricas')
on conflict (norma_id, clave) do update set nombre = excluded.nombre;
insert into public.actividades_riesgo (norma_id, clave, nombre) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'bombeo_concreto', 'Bombeo de concreto / equipos con mangueras')
on conflict (norma_id, clave) do update set nombre = excluded.nombre;
insert into public.actividades_riesgo (norma_id, clave, nombre) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'generadores_electricos', 'Generadores eléctricos')
on conflict (norma_id, clave) do update set nombre = excluded.nombre;
insert into public.actividades_riesgo (norma_id, clave, nombre) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'gruas', 'Grúas')
on conflict (norma_id, clave) do update set nombre = excluded.nombre;
insert into public.actividades_riesgo (norma_id, clave, nombre) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'recipientes_presion', 'Recipientes a presión / compresores')
on conflict (norma_id, clave) do update set nombre = excluded.nombre;
insert into public.actividades_riesgo (norma_id, clave, nombre) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'herramientas_corte', 'Herramientas de corte')
on conflict (norma_id, clave) do update set nombre = excluded.nombre;
insert into public.actividades_riesgo (norma_id, clave, nombre) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'campamento', 'Campamento o alojamiento')
on conflict (norma_id, clave) do update set nombre = excluded.nombre;
insert into public.actividades_riesgo (norma_id, clave, nombre) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'servicios_externos', 'Servicios preventivos contratados')
on conflict (norma_id, clave) do update set nombre = excluded.nombre;
insert into public.actividades_riesgo (norma_id, clave, nombre) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'trabajos_especificos', 'Trabajos específicos (demolición, pilotes, cimbra, etc.)')
on conflict (norma_id, clave) do update set nombre = excluded.nombre;
insert into public.carpetas (norma_id, clave, titulo, orden) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), '00', '00 Datos generales', 1)
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;
insert into public.carpetas (norma_id, clave, titulo, orden) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), '05', '05 Obligaciones del patrón', 2)
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;
insert into public.carpetas (norma_id, clave, titulo, orden) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), '06', '06 Obligaciones de los trabajadores', 3)
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;
insert into public.carpetas (norma_id, clave, titulo, orden) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), '08', '08 Análisis de riesgos', 4)
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;
insert into public.carpetas (norma_id, clave, titulo, orden) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), '09', '09 Sistema de SST', 5)
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;
insert into public.carpetas (norma_id, clave, titulo, orden) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), '10', '10 EPP', 6)
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;
insert into public.carpetas (norma_id, clave, titulo, orden) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), '11', '11 Excavaciones', 7)
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;
insert into public.carpetas (norma_id, clave, titulo, orden) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), '12', '12 Espacios confinados', 8)
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;
insert into public.carpetas (norma_id, clave, titulo, orden) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), '13', '13 Soldadura y corte', 9)
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;
insert into public.carpetas (norma_id, clave, titulo, orden) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), '14', '14 Trabajos en altura', 10)
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;
insert into public.carpetas (norma_id, clave, titulo, orden) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), '15', '15 Transporte de materiales', 11)
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;
insert into public.carpetas (norma_id, clave, titulo, orden) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), '16', '16 Trabajos específicos', 12)
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;
insert into public.carpetas (norma_id, clave, titulo, orden) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), '17', '17 Maquinaria y equipo', 13)
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;
insert into public.carpetas (norma_id, clave, titulo, orden) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), '18', '18 Herramientas', 14)
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;
insert into public.carpetas (norma_id, clave, titulo, orden) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), '19', '19 Emergencias', 15)
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;
insert into public.carpetas (norma_id, clave, titulo, orden) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), '20', '20 Capacitación', 16)
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;
insert into public.carpetas (norma_id, clave, titulo, orden) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), '21', '21 Accidentes', 17)
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;
insert into public.carpetas (norma_id, clave, titulo, orden) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), '22-23', '22–23 Evaluación de la conformidad', 18)
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;
insert into public.carpetas (norma_id, clave, titulo, orden) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'nom-relacionadas', 'NOM relacionadas', 19)
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;
insert into public.carpetas (norma_id, clave, titulo, orden) values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), 'servicios-para-el-personal', 'Servicios para el personal', 20)
on conflict (norma_id, clave) do update set titulo = excluded.titulo, orden = excluded.orden;
update public.normas set activa = (version_semilla = '2026-12-04') where clave = 'NOM-031-STPS-2011';
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '00'), 'D-001', '5.1 / 7.1 / 7.2', 'Clasificación del tamaño de la obra (superficie en m² y altura en m, Tabla 1)', 'Documento', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Al alta de la obra; actualizar si cambia superficie o altura"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de la obra (residente)', 'Patrón / representante legal',
  'Ficha de obra con superficie (m²), altura (m) y clasificación resultante', 'Si las variables caen en categorías distintas, se toma la mayor (7.2). Evidencia exigida en 23.3.', false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '00'), 'D-002', '5.28', 'Expediente documental disponible para la autoridad laboral', 'Evidencia', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"permanente","cada_dias":null,"texto":"Permanente, durante toda la obra"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Patrón / representante legal',
  'Carpeta STPS exportable (ZIP + índice PDF)', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '00'), 'D-003', '—', 'Licencia de construcción, registro patronal IMSS de la obra, planos y relación de contratistas', 'Documento', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"unica","cada_dias":null,"texto":"Al alta de la obra"}'::jsonb, 'Recomendación CRECÍ (TODO-VALIDAR)', 'Responsable de la obra (residente)', 'Patrón / representante legal',
  'Copias digitalizadas', 'No los exige la NOM-031; útiles para el expediente. TODO-VALIDAR.', true, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '05'), 'D-004', '5.2', 'Descripción de actividades, riesgos y medidas de seguridad antes y durante la obra', 'Documento', '{"tamanos":["P"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de iniciar y actualizar durante la ejecución"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de la obra (residente)', 'Patrón / representante legal',
  'Documento descriptivo firmado', 'Solo obra pequeña (en mediana y grande lo sustituye el análisis de riesgos).', false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '08'), 'D-005', '5.3 a) / 8.1 / 8.3', 'Análisis de riesgos potenciales de la obra: actividades y oficios, condiciones de instalaciones, estado de maquinaria y herramientas, peligros, exposición, jerarquización y medidas', 'Documento', '{"tamanos":["M"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de iniciar; actualizar al cambiar actividades"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Análisis firmado por el responsable de la obra', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '08'), 'D-006', '5.3 b) / 8.2 / 8.3', 'Análisis de riesgos potenciales por cada etapa de la obra (incluye instructivos, causas posibles, exposición, jerarquización y medidas)', 'Documento', '{"tamanos":["G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Uno por etapa, antes de iniciarla"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Patrón / representante legal o Responsable de SST (servicios preventivos)',
  'Un análisis firmado por etapa', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '08'), 'D-007', '8.3 / 8.3.1', 'Matriz de jerarquización frecuencia (A–E) × severidad (I–IV), Tablas 2 a 4; riesgos graves atendidos primero', 'Registro', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Con cada análisis de riesgos"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Matriz anexa al análisis', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '09'), 'D-008', '5.4 / 9.1', 'Política de seguridad y salud en el trabajo de la obra', 'Documento', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"unica","cada_dias":null,"texto":"Antes de iniciar la obra"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Patrón / representante legal',
  'Política firmada y difundida', '9.1 a) a f) se exigen antes del inicio de la obra.', false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '09'), 'D-009', '9.1', 'Programa de seguridad y salud en la obra con medidas de control por riesgo', 'Programa', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de iniciar; revisar por etapa"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Patrón / representante legal',
  'Programa firmado', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '09'), 'D-010', '9.2 a) / 9.3', 'Información sobre medidas de control e instructivos de seguridad por actividad', 'Instructivo', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de cada actividad"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Instructivos aprobados', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '09'), 'D-011', '9.2 / 9.3', 'Programa de supervisión de seguridad en la obra (por etapa en obra grande)', 'Programa', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de iniciar; por etapa en obra grande"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Programa y registros de recorridos', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '09'), 'D-012', '9.2 / 9.3', 'Instructivo de acceso y control de personal: horarios, entrada y salida, EPP, rutas de evacuación (trabajadores, subcontratistas, proveedores, visitantes)', 'Instructivo', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de iniciar"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Instructivo y registro diario de accesos', 'El registro diario de accesos es recomendación; la norma pide el instructivo.', false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '09'), 'D-013', '9.2 / 9.3', 'Manual de primeros auxilios', 'Documento', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de iniciar"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Manual aprobado', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '09'), 'D-014', '9.3', 'Descripción de la obra: superficie total (m²), proyecto ejecutivo, ubicación, entorno e instalaciones provisionales', 'Documento', '{"tamanos":["G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de iniciar"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de la obra (residente)', 'Patrón / representante legal',
  'Documento descriptivo', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '09'), 'D-015', '9.3', 'Organigrama de la obra con responsabilidades en seguridad y salud', 'Documento', '{"tamanos":["G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de iniciar; actualizar con cambios de personal"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de la obra (residente)', 'Patrón / representante legal',
  'Organigrama vigente', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '09'), 'D-016', '5.21 / 9.4', 'Autorización por escrito para trabajos peligrosos: trabajador, tipo de trabajo y lugar, fecha y hora de inicio y término, medidas de seguridad, nombre y firma de quien autoriza', 'Autorización', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de cada trabajo peligroso"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente) o Patrón / representante legal',
  'Permiso digital firmado (módulo 9.4)', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '09'), 'D-017', '5.5', 'Programa de revisión y mantenimiento preventivo de maquinaria y equipo', 'Programa', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"periodica","cada_dias":365,"texto":"Anual o por duración de obra, con fechas por unidad"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de la obra (residente)', 'Responsable de SST (servicios preventivos)',
  'Programa vigente', 'Ver también 17.2.', false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '09'), 'D-018', '5.6 a)', 'Procedimiento de seguridad para revisión y mantenimiento de herramientas y equipos', 'Procedimiento', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de iniciar"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Procedimiento aprobado', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '09'), 'D-019', '5.6 b)', 'Procedimiento de seguridad para instalación, uso y mantenimiento de instalaciones eléctricas provisionales y permanentes', 'Procedimiento', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de iniciar"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Procedimiento aprobado', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '09'), 'D-020', '5.7 a)', 'Instrucciones de seguridad para relleno y compactación, cimbra y manejo de concreto', 'Instructivo', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de cada actividad"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Instructivos aprobados', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '09'), 'D-021', '5.7 b)', 'Instrucciones de seguridad para trabajos peligrosos', 'Instructivo', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de cada trabajo peligroso"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Instructivos aprobados', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '10'), 'D-022', '5.8 / 10.1 / 10.2', 'Matriz de EPP básico por puesto (Tabla 5) y específico por trabajo peligroso (o análisis conforme a NOM-017)', 'Documento', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Al inicio; actualizar al cambiar puestos o riesgos"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Matriz de EPP por puesto', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '10'), 'D-023', '5.9', 'Procedimiento de uso, revisión, reposición, limpieza, mantenimiento, resguardo y disposición final del EPP', 'Procedimiento', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de iniciar"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Procedimiento aprobado', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '10'), 'D-024', '5.8 / NOM-017', 'Registro de entrega de EPP firmado por cada trabajador', 'Registro', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"En cada entrega y reposición"}'::jsonb, 'Norma relacionada', 'Responsable de SST (servicios preventivos)', 'Trabajador (acuse)',
  'Formatos de entrega firmados', 'Práctica derivada de NOM-017-STPS-2008. TODO-VALIDAR.', true, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '10'), 'D-025', '5.10', 'Supervisión del uso de EPP', 'Registro', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"permanente","cada_dias":null,"texto":"Continua; registro en recorridos"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Checklist de inspección de EPP con fotos', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '10'), 'D-026', '5.10 / 10', 'Instructivo de EPP para visitantes (casco como mínimo, más EPP según exposición)', 'Instructivo', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de iniciar"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Instructivo de visitantes y registro de entrega', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '10'), 'D-027', '10.3', 'Certificados de EPP (organismo acreditado) o garantía del fabricante', 'Evidencia', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Por cada modelo de EPP adquirido"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', '—',
  'Certificados o fichas técnicas', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '11'), 'D-028', '11.1 a)', 'Estudio de mecánica de suelos', 'Documento', '{"tamanos":[],"actividades":["excavaciones"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de excavar"}'::jsonb, 'NOM-031 (explícita)', 'Especialista externo', 'Responsable de la obra (residente)',
  'Estudio firmado', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '11'), 'D-029', '11.1', 'Análisis de riesgos de excavación: servicios cercanos, clima, profundidad, estabilización de taludes, equipo, explosivos, extracción y acarreo', 'Documento', '{"tamanos":[],"actividades":["excavaciones"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de excavar"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Análisis firmado (según 8.1 u 8.2)', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '11'), 'D-030', '11.2 o)', 'Estudio de distancia de seguridad al borde de la zanja', 'Documento', '{"tamanos":[],"actividades":["excavaciones"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de excavar"}'::jsonb, 'NOM-031 (explícita)', 'Especialista externo', 'Responsable de la obra (residente)',
  'Estudio', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '11'), 'D-031', '11.2 a) b)', 'Inspección del sitio, taludes y sistemas de estabilización (ademes)', 'Registro', '{"tamanos":[],"actividades":["excavaciones"]}'::jsonb,
  '{"tipo":"periodica","cada_dias":1,"texto":"Al iniciar y terminar cada jornada; tras lluvia intensa, paso de maquinaria pesada o evento de riesgo"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Checklist de inspección con fotos', 'La norma exige la inspección, no un formato; el registro es para demostrarla.', false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '12'), 'D-032', '12.1', 'Análisis de riesgos de la actividad en espacio confinado (incluye efectos de la concentración de O₂)', 'Documento', '{"tamanos":[],"actividades":["espacios_confinados"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de cada trabajo"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Análisis firmado', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '12'), 'D-033', '12.2 a)', 'Procedimientos de seguridad para actividades, equipos y herramientas en el espacio confinado', 'Procedimiento', '{"tamanos":[],"actividades":["espacios_confinados"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de iniciar"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Procedimiento aprobado', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '12'), 'D-034', '12.2 b) / n)', 'Procedimiento de muestreo de atmósfera y registro de mediciones (O₂ en %, inflamables, tóxicos)', 'Registro', '{"tamanos":[],"actividades":["espacios_confinados"]}'::jsonb,
  '{"tipo":"permanente","cada_dias":null,"texto":"Antes de entrar y de forma continua durante el trabajo"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Registro de mediciones', 'Equipo con suministro de aire si O₂ ≤ 19.5 % (12.2).', false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '12'), 'D-035', '12.2 c)', 'Plan de trabajo específico para condiciones atmosféricas adversas', 'Plan', '{"tamanos":[],"actividades":["espacios_confinados"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de iniciar"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Plan aprobado', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '12'), 'D-036', '12.2 d) / 12.4', 'Plan de rescate, analizado con el personal que entra y con el de relevo', 'Plan', '{"tamanos":[],"actividades":["espacios_confinados"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de cada trabajo"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Plan y lista de asistencia de su revisión', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '12'), 'D-037', '12.2 l) / 12.3', 'Autorización de entrada: lugar, fecha, nombres y firmas de quienes entran, responsable del área y quien autoriza', 'Autorización', '{"tamanos":[],"actividades":["espacios_confinados"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Cada entrada"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Autorización firmada', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '12'), 'D-038', '12.2 m)', 'Registro de tiempos de permanencia de cada trabajador', 'Registro', '{"tamanos":[],"actividades":["espacios_confinados"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Cada entrada y salida"}'::jsonb, 'NOM-031 (explícita)', 'Vigía en el exterior', 'Responsable de SST (servicios preventivos)',
  'Bitácora de entrada y salida', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '13'), 'D-039', '5.11 / 13', 'Cumplimiento de NOM-027-STPS-2008 (análisis de riesgos, procedimientos, autorización de trabajos en caliente)', 'Autorización', '{"tamanos":[],"actividades":["soldadura_corte"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de cada trabajo en caliente"}'::jsonb, 'Norma relacionada', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Permisos de trabajo en caliente', 'NOM-031 remite a NOM-027.', false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '13'), 'D-040', '13.1.2 h)', 'Monitoreo de atmósfera con explosímetro en espacios cerrados', 'Registro', '{"tamanos":[],"actividades":["soldadura_espacios_cerrados"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes y durante el trabajo"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Registro de mediciones', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '13'), 'D-041', '13', 'Inspección de cilindros, mangueras, reguladores y equipo de soldar', 'Registro', '{"tamanos":[],"actividades":["soldadura_corte"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de cada uso"}'::jsonb, 'Recomendación CRECÍ (TODO-VALIDAR)', 'Operador / trabajador designado', 'Responsable de SST (servicios preventivos)',
  'Checklist', 'TODO-VALIDAR periodicidad.', true, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '14'), 'D-042', '5.11 / 14.1', 'Cumplimiento de NOM-009-STPS-2011 y designación de supervisor capacitado en protección contra caídas', 'Documento', '{"tamanos":[],"actividades":["trabajos_altura"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de iniciar"}'::jsonb, 'Norma relacionada', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Designación y constancia del supervisor', 'La altura de 1.8 m viene de NOM-009. TODO-VALIDAR.', true, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '14'), 'D-043', '14.1.1 d)', 'Registro de daños o desperfectos en sistemas y equipos de protección contra caídas, con reporte inmediato', 'Registro', '{"tamanos":[],"actividades":["trabajos_altura"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Inmediato, al detectar el daño"}'::jsonb, 'NOM-031 (explícita)', 'Operador / trabajador designado', 'Responsable de SST (servicios preventivos)',
  'Reporte con fotos', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '14'), 'D-044', '14.1.1 e)', 'Registros de revisiones de andamios, anclajes, líneas de vida y arneses, disponibles en obra', 'Registro', '{"tamanos":[],"actividades":["trabajos_altura"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de cada uso (TODO-VALIDAR)"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Checklists de inspección', 'La norma pide el registro sin fijar periodicidad.', true, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '14'), 'D-045', '14.1.3 a)', 'Prueba de carga de andamios suspendidos', 'Registro', '{"tamanos":[],"actividades":["andamios_suspendidos"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de iniciar trabajos en cada andamio"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Registro de la prueba (carga en kg)', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '14'), 'D-046', '14.1.5 b)', 'Tarjeta de condición de uso de plataformas de elevación (fecha y nombre de quien revisó)', 'Registro', '{"tamanos":[],"actividades":["plataformas_elevacion"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"En cada revisión"}'::jsonb, 'NOM-031 (explícita)', 'Operador / trabajador designado', 'Responsable de SST (servicios preventivos)',
  'Foto de la tarjeta', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '14'), 'D-047', '14.1.5', 'Constancia de capacitación de operadores de plataformas de elevación', 'Constancia', '{"tamanos":[],"actividades":["plataformas_elevacion"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de operar"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de capacitación', 'Responsable de SST (servicios preventivos)',
  'DC-3', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '15'), 'D-048', '15.1', 'Control de permisos de trabajo para transporte de materiales', 'Autorización', '{"tamanos":[],"actividades":["transporte_materiales"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Por cada transportista o maniobra"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Permisos emitidos', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '15'), 'D-049', '15.2 c)', 'Manual del usuario en español a bordo del vehículo (carga, descarga, maniobras)', 'Evidencia', '{"tamanos":[],"actividades":["transporte_materiales"]}'::jsonb,
  '{"tipo":"permanente","cada_dias":null,"texto":"Permanente, a bordo"}'::jsonb, 'NOM-031 (explícita)', 'Contratista / subcontratista', 'Responsable de SST (servicios preventivos)',
  'Foto o copia del manual', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '15'), 'D-050', '15.2 g)', 'Bitácora de revisión de mecánica, frenos, luces, llantas y dispositivos de seguridad', 'Bitácora', '{"tamanos":[],"actividades":["transporte_materiales"]}'::jsonb,
  '{"tipo":"periodica","cada_dias":1,"texto":"Periódica (TODO-VALIDAR: sugerido diaria antes de operar)"}'::jsonb, 'NOM-031 (explícita)', 'Operador / trabajador designado', 'Responsable de SST (servicios preventivos)',
  'Bitácora por vehículo', null, true, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '15'), 'D-051', '15.5', 'Programa de revisión y mantenimiento de vehículos y equipos de transporte', 'Programa', '{"tamanos":[],"actividades":["transporte_materiales"]}'::jsonb,
  '{"tipo":"periodica","cada_dias":365,"texto":"Anual o por duración de obra"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de la obra (residente)', 'Responsable de SST (servicios preventivos)',
  'Programa y registros', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '15'), 'D-052', '15', 'Licencias vigentes de los operadores', 'Evidencia', '{"tamanos":[],"actividades":["transporte_materiales"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Al ingreso y al vencer"}'::jsonb, 'Recomendación CRECÍ (TODO-VALIDAR)', 'Contratista / subcontratista', 'Responsable de SST (servicios preventivos)',
  'Copia de licencia', 'TODO-VALIDAR.', true, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '16'), 'D-053', '16 / 5.7', 'Instructivos por trabajo específico (demolición, pilotes, cimbra, concreto, albañilería, pintura, sandblasteo, vidrios, instalaciones eléctricas)', 'Instructivo', '{"tamanos":[],"actividades":["trabajos_especificos"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de cada actividad"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Instructivos aprobados', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '16'), 'D-054', '16.6 d)', 'Procedimiento de bloqueo de energía con tarjetas y candados', 'Procedimiento', '{"tamanos":[],"actividades":["instalaciones_electricas"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de intervenir"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Procedimiento y registro de bloqueos', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '16'), 'D-055', '16.10 a)', 'Relación actualizada del personal que maneja equipo de chorro de arena', 'Registro', '{"tamanos":[],"actividades":["sandblasteo"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Actualizar con cada alta o baja"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Listado', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '16'), 'D-056', '16.10 b)', 'Revisión y prueba del equipo de chorro de arena', 'Registro', '{"tamanos":[],"actividades":["sandblasteo"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de cada uso"}'::jsonb, 'NOM-031 (explícita)', 'Operador / trabajador designado', 'Responsable de SST (servicios preventivos)',
  'Checklist', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '16'), 'D-057', '16.10 d.5) / 16.11 b)', 'Hojas de datos de seguridad (HDS) de pinturas, solventes y sustancias, e información a trabajadores', 'Documento', '{"tamanos":[],"actividades":["pintura_quimicos"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Al ingresar cada sustancia"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'HDS y lista de asistencia', 'Formato de HDS según NOM-018-STPS-2015.', false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '16'), 'D-058', '16.12 b)', 'Revisión de mangueras antes de abrir la válvula', 'Registro', '{"tamanos":[],"actividades":["bombeo_concreto"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de cada operación"}'::jsonb, 'NOM-031 (explícita)', 'Operador / trabajador designado', 'Responsable de SST (servicios preventivos)',
  'Checklist', 'TODO-VALIDAR el alcance de 16.12.', true, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '17'), 'D-059', '17.1', 'Inventario actualizado de maquinaria y equipo por unidad: identificación, uso, riesgos y controles, zona de trabajo, combustible o energía', 'Registro', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Al ingreso o salida de cada unidad"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de la obra (residente)', 'Responsable de SST (servicios preventivos)',
  'Inventario', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '17'), 'D-060', '17.2', 'Programa de mantenimiento por unidad con fechas y rutinas, incluidos dispositivos de seguridad, firmado', 'Programa', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Según programa del fabricante; registro por cada servicio"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de la obra (residente)', 'Responsable de SST (servicios preventivos)',
  'Programa y registros firmados', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '17'), 'D-061', '17.3', 'Procedimientos de mantenimiento con bloqueo y etiquetado de energía y autorización por escrito', 'Procedimiento', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de cada mantenimiento"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Procedimiento y autorizaciones', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '17'), 'D-062', '17.4.1 t)', 'Autorización por escrito a cada operador de maquinaria', 'Autorización', '{"tamanos":[],"actividades":["uso_maquinaria"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Por operador, antes de operar"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de la obra (residente)', 'Patrón / representante legal',
  'Autorización firmada', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '17'), 'D-063', '17.4.1 d)', 'Revisión de neumáticos (abombamientos, grietas, presión)', 'Registro', '{"tamanos":[],"actividades":["uso_maquinaria"]}'::jsonb,
  '{"tipo":"periodica","cada_dias":1,"texto":"Al inicio de cada jornada"}'::jsonb, 'NOM-031 (explícita)', 'Operador / trabajador designado', 'Responsable de SST (servicios preventivos)',
  'Checklist diario', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '17'), 'D-064', '17.4.3', 'Verificación de generadores: bloqueo antes de arrancar, puesta a tierra, diferencial de 300 mA, acceso restringido a tableros', 'Registro', '{"tamanos":[],"actividades":["generadores_electricos"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de arrancar"}'::jsonb, 'NOM-031 (explícita)', 'Operador / trabajador designado', 'Responsable de SST (servicios preventivos)',
  'Checklist', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '17'), 'D-065', '17.4.5 h) l)', 'Código de señales para maniobras de grúa y prueba de equilibrio (izar la carga 0.10 a 0.15 m)', 'Procedimiento', '{"tamanos":[],"actividades":["gruas"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de cada maniobra"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Procedimiento y registro de maniobra', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '17'), 'D-066', '5.13 / 5.14', 'Protecciones de maquinaria (NOM-004) y autorizaciones de recipientes a presión y generadores de vapor (NOM-020)', 'Evidencia', '{"tamanos":[],"actividades":["recipientes_presion"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Según NOM-020"}'::jsonb, 'Norma relacionada', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Autorizaciones y fotos de guardas', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '18'), 'D-067', '18.1 a)', 'Instrucciones de uso, revisión, mantenimiento y resguardo de herramientas', 'Instructivo', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de iniciar"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Instructivo aprobado', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '18'), 'D-068', '18.1 r)', 'Programa escrito de inspección y registro del mantenimiento de herramientas', 'Programa', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Según programa; registro por inspección"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Programa y registros', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '18'), 'D-069', '18.3 d)', 'Prueba de resonancia de discos de corte', 'Registro', '{"tamanos":[],"actividades":["herramientas_corte"]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de montar cada disco"}'::jsonb, 'NOM-031 (explícita)', 'Operador / trabajador designado', 'Responsable de SST (servicios preventivos)',
  'Checklist', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '19'), 'D-070', '5.16 a) / 19.1', 'Plan de emergencia: acciones (incluye primeros auxilios), responsable, recursos (botiquín) y teléfonos de bomberos, hospitales, policía y rescate', 'Plan', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de iniciar; actualizar por etapa"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Plan y directorio visible', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '19'), 'D-071', '5.16 b) / 19.2', 'Procedimiento de comunicación interna y externa, directorio del responsable, instrucciones de evacuación, combate de incendios y primeros auxilios', 'Procedimiento', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de iniciar"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Plan aprobado', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '19'), 'D-072', '5.16 c) / 19.3', 'Plan de emergencia por etapa: alcance, responsables, recursos, capacitación, EPP de emergencia, evaluación del plan', 'Plan', '{"tamanos":["G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Por etapa"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Patrón / representante legal',
  'Plan aprobado', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '19'), 'D-073', '19.3', 'Análisis de riesgos internos y externos (incluidos fenómenos naturales), rutas de evacuación, puntos de reunión y zonas de seguridad', 'Documento', '{"tamanos":["G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Por etapa"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Análisis y plano', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '19'), 'D-074', '19.3', 'Procedimientos de alertamiento, paro de maquinaria, evacuación, evaluación de daños y retorno a la operación', 'Procedimiento', '{"tamanos":["G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Por etapa"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Procedimientos aprobados', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '19'), 'D-075', '19.3', 'Constitución de brigadas (evacuación, primeros auxilios, incendios) con puestos y responsabilidades', 'Registro', '{"tamanos":["G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Al inicio y con cambios de personal"}'::jsonb, 'NOM-031 (explícita)', 'Coordinador de brigadas', 'Responsable de la obra (residente)',
  'Acta de brigadas y constancias', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '19'), 'D-076', '19.3', 'Simulacros: periodicidad y tipo definidos en el plan; reporte de cada simulacro', 'Registro', '{"tamanos":["G"],"actividades":[]}'::jsonb,
  '{"tipo":"periodica","cada_dias":365,"texto":"Según el plan; al menos 1 al año (NOM-002)"}'::jsonb, 'Norma relacionada', 'Coordinador de brigadas', 'Responsable de SST (servicios preventivos)',
  'Reporte con fotos y tiempos', 'Periodicidad mínima tomada de NOM-002-STPS-2010. TODO-VALIDAR.', true, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '19'), 'D-077', '5.12 / NOM-002', 'Inventario y ubicación de extintores, y revisión mensual', 'Registro', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"periodica","cada_dias":365,"texto":"Revisión mensual; mantenimiento anual"}'::jsonb, 'Norma relacionada', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Inventario, plano y checklist mensual', 'Periodicidades de NOM-002-STPS-2010. TODO-VALIDAR.', true, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '20'), 'D-078', '5.17 / 20.1 / 20.2', 'Programa de capacitación por etapa: riesgos, manejo seguro de maquinaria, herramientas y sustancias, medidas de seguridad y EPP (NOM-017 cap. 7)', 'Programa', '{"tamanos":["G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Por etapa"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de capacitación', 'Patrón / representante legal',
  'Programa, listas de asistencia y DC-3', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '20'), 'D-079', '20.3', 'Información a trabajadores sobre trabajos peligrosos antes de iniciarlos', 'Registro', '{"tamanos":["M"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Antes de cada trabajo peligroso"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Lista de asistencia', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '20'), 'D-080', '20.4', 'Pláticas de prevención, protección y control, e instructivos por actividad', 'Registro', '{"tamanos":["M"],"actividades":[]}'::jsonb,
  '{"tipo":"periodica","cada_dias":7,"texto":"Periódica (TODO-VALIDAR: sugerido semanal)"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Listas de asistencia', null, true, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '20'), 'D-081', '5.18', 'Información a contratistas, subcontratistas y proveedores sobre los riesgos de su etapa', 'Constancia', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Al ingreso de cada contratista y por etapa"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Contratista / subcontratista',
  'Constancias firmadas', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '20'), 'D-082', '—', 'Constancias de competencias DC-3 por trabajador y curso', 'Constancia', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Por curso"}'::jsonb, 'Recomendación CRECÍ (TODO-VALIDAR)', 'Responsable de capacitación', 'Agente capacitador',
  'DC-3 digitalizadas', 'Formato de la STPS para capacitación; no lo exige la NOM-031 por nombre. TODO-VALIDAR.', true, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '06'), 'D-083', '6', 'Constancia de que el trabajador conoce y acepta las reglas de seguridad de la obra', 'Constancia', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Al ingreso"}'::jsonb, 'Recomendación CRECÍ (TODO-VALIDAR)', 'Responsable de SST (servicios preventivos)', 'Trabajador',
  'Constancia firmada', 'El cap. 6 fija obligaciones; la constancia es para demostrarlas. TODO-VALIDAR.', true, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '21'), 'D-084', '5.26 / NOM-021', 'Aviso de accidentes y enfermedades de trabajo a la STPS', 'Registro', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Por evento, en el plazo de NOM-021 (TODO-VALIDAR: 72 h)"}'::jsonb, 'Norma relacionada', 'Responsable de SST (servicios preventivos)', 'Patrón / representante legal',
  'Avisos presentados (ST-7 o equivalente)', null, true, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '21'), 'D-085', '5.27 / 21.1', 'Registro de accidentes: tipo, índices de frecuencia y gravedad, comportamiento por actividad y etapa, seguimiento de medidas', 'Registro', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"periodica","cada_dias":30,"texto":"Por evento; consolidado mensual"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Registro y estadísticas', '5.27 lo limita a M y G; TODO-VALIDAR si aplica también a P.', true, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '21'), 'D-086', '21.2', 'Investigación de cada accidente: datos del accidentado, causas (actos y condiciones), consecuencias, secuencia, evaluación, antecedentes, resultado y propuestas', 'Documento', '{"tamanos":["M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Por evento"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Investigación firmada', 'TODO-VALIDAR aplicabilidad.', true, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = 'nom-relacionadas'), 'D-087', '5.19 / NOM-019', 'Acta de integración de la Comisión de Seguridad e Higiene', 'Documento', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Al iniciar la obra; actualizar con cambios de integrantes"}'::jsonb, 'Norma relacionada', 'Comisión de Seguridad e Higiene', 'Patrón / representante legal',
  'Acta firmada', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = 'nom-relacionadas'), 'D-088', '5.19 / NOM-019', 'Programa anual de recorridos y actas de recorridos de verificación', 'Registro', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"periodica","cada_dias":90,"texto":"Recorridos al menos cada 3 meses"}'::jsonb, 'Norma relacionada', 'Comisión de Seguridad e Higiene', 'Patrón / representante legal',
  'Programa y actas', 'Periodicidad de NOM-019-STPS-2011. TODO-VALIDAR para obras cortas.', true, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = 'nom-relacionadas'), 'D-089', '5.20 / NOM-030', 'Designación del responsable de servicios preventivos, diagnóstico y programa de SST', 'Documento', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"periodica","cada_dias":365,"texto":"Al iniciar; programa anual"}'::jsonb, 'Norma relacionada', 'Responsable de SST (servicios preventivos)', 'Patrón / representante legal',
  'Designación, diagnóstico y programa', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = 'nom-relacionadas'), 'D-090', '5.15 / NOM-026', 'Señalización de seguridad por etapa y de uso de EPP', 'Evidencia', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Al iniciar cada etapa"}'::jsonb, 'Norma relacionada', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Plano de señalización y fotos', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = 'nom-relacionadas'), 'D-091', '5.22', 'Permisos de trabajo a contratistas, subcontratistas y proveedores', 'Autorización', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Al ingreso de cada contratista"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de SST (servicios preventivos)', 'Responsable de la obra (residente)',
  'Permisos emitidos', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = 'servicios-para-el-personal'), 'D-092', '5.23', 'Lugar higiénico para consumir alimentos', 'Evidencia', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Al iniciar; verificar en recorridos"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de la obra (residente)', 'Responsable de SST (servicios preventivos)',
  'Fotos e inspección', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = 'servicios-para-el-personal'), 'D-093', '5.24', 'Agua potable y servicios sanitarios provisionales', 'Evidencia', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Al iniciar; verificar en recorridos"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de la obra (residente)', 'Responsable de SST (servicios preventivos)',
  'Fotos, contrato de sanitarios e inspección', 'Cantidad de sanitarios por trabajador: no la fija la NOM-031. TODO-VALIDAR.', true, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = 'servicios-para-el-personal'), 'D-094', '5.25', 'Alojamiento o campamento conforme a normas de salud, si existe', 'Evidencia', '{"tamanos":["G"],"actividades":[]}'::jsonb,
  '{"tipo":"evento","cada_dias":null,"texto":"Al iniciar; verificar en recorridos"}'::jsonb, 'NOM-031 (explícita)', 'Responsable de la obra (residente)', 'Responsable de SST (servicios preventivos)',
  'Fotos e inspección', null, false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '22-23'), 'D-095', '22.4 / 22.5 / 23.2', 'Dictamen de unidad de verificación (opcional), vigencia de 2 años o la duración de la obra si es menor', 'Evidencia', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"periodica","cada_dias":730,"texto":"Cada 2 años o una vez por obra"}'::jsonb, 'NOM-031 (explícita)', 'Unidad de verificación (opcional)', 'Patrón / representante legal',
  'Dictamen vigente', 'La verificación por tercero es voluntaria (22.1).', false, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
insert into public.requisitos (norma_id, carpeta_id, codigo, numeral, texto, tipo, aplicabilidad, periodicidad,
  fuente_periodicidad, elabora_sugerido, aprueba_sugerido, evidencia_esperada, notas, todo_validar, validacion, publicable,
  metodo_pec, capitulo)
values ((select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04'), (select id from public.carpetas where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and clave = '22-23'), 'D-096', '—', 'Auditoría interna de cumplimiento NOM-031', 'Registro', '{"tamanos":["P","M","G"],"actividades":[]}'::jsonb,
  '{"tipo":"periodica","cada_dias":90,"texto":"Trimestral (sugerido)"}'::jsonb, 'Recomendación CRECÍ (TODO-VALIDAR)', 'Responsable de SST (servicios preventivos)', 'Patrón / representante legal',
  'Informe y plan de acciones', 'TODO-VALIDAR.', true, 'Pendiente', false,
  null, null)
on conflict (norma_id, codigo) do update set carpeta_id = excluded.carpeta_id, numeral = excluded.numeral,
  texto = excluded.texto, tipo = excluded.tipo, aplicabilidad = excluded.aplicabilidad,
  periodicidad = excluded.periodicidad, fuente_periodicidad = excluded.fuente_periodicidad,
  elabora_sugerido = excluded.elabora_sugerido, aprueba_sugerido = excluded.aprueba_sugerido,
  evidencia_esperada = excluded.evidencia_esperada, notas = excluded.notas, todo_validar = excluded.todo_validar,
  validacion = excluded.validacion, publicable = excluded.publicable,
  metodo_pec = excluded.metodo_pec, capitulo = excluded.capitulo;
update public.requisitos set deleted_at = now(), publicable = false
where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and deleted_at is null and codigo not in ('D-001', 'D-002', 'D-003', 'D-004', 'D-005', 'D-006', 'D-007', 'D-008', 'D-009', 'D-010', 'D-011', 'D-012', 'D-013', 'D-014', 'D-015', 'D-016', 'D-017', 'D-018', 'D-019', 'D-020', 'D-021', 'D-022', 'D-023', 'D-024', 'D-025', 'D-026', 'D-027', 'D-028', 'D-029', 'D-030', 'D-031', 'D-032', 'D-033', 'D-034', 'D-035', 'D-036', 'D-037', 'D-038', 'D-039', 'D-040', 'D-041', 'D-042', 'D-043', 'D-044', 'D-045', 'D-046', 'D-047', 'D-048', 'D-049', 'D-050', 'D-051', 'D-052', 'D-053', 'D-054', 'D-055', 'D-056', 'D-057', 'D-058', 'D-059', 'D-060', 'D-061', 'D-062', 'D-063', 'D-064', 'D-065', 'D-066', 'D-067', 'D-068', 'D-069', 'D-070', 'D-071', 'D-072', 'D-073', 'D-074', 'D-075', 'D-076', 'D-077', 'D-078', 'D-079', 'D-080', 'D-081', 'D-082', 'D-083', 'D-084', 'D-085', 'D-086', 'D-087', 'D-088', 'D-089', 'D-090', 'D-091', 'D-092', 'D-093', 'D-094', 'D-095', 'D-096');
update public.carpetas set deleted_at = now()
where norma_id = (select id from public.normas where clave = 'NOM-031-STPS-2011' and version_semilla = '2026-12-04') and deleted_at is null and clave not in ('00', '05', '06', '08', '09', '10', '11', '12', '13', '14', '15', '16', '17', '18', '19', '20', '21', '22-23', 'nom-relacionadas', 'servicios-para-el-personal');
update public.cumplimiento_requisito c set aplica = false
from public.requisitos r where r.id = c.requisito_id and r.deleted_at is not null and c.aplica;

select public.resincronizar_todas_las_obras();
commit;
