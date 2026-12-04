-- Pruebas de reglas de negocio y RLS. Se detiene en el primer fallo.
\set ON_ERROR_STOP on
set client_min_messages = warning;

-- Usuarios
insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-000000000001', 'super@demo.mx'),
  ('00000000-0000-0000-0000-00000000000a', 'admin.a@demo.mx'),
  ('00000000-0000-0000-0000-00000000000b', 'lector.a@demo.mx'),
  ('00000000-0000-0000-0000-00000000000c', 'residente.a@demo.mx'),
  ('00000000-0000-0000-0000-00000000000d', 'sst.a@demo.mx'),
  ('00000000-0000-0000-0000-00000000000e', 'admin.b@demo.mx'),
  ('00000000-0000-0000-0000-00000000000f', 'auditor.vencido@demo.mx');

insert into public.organizaciones (id, nombre) values ('10000000-0000-0000-0000-000000000001', 'CRECÍ');
insert into public.empresas (id, organizacion_id, razon_social) values
  ('20000000-0000-0000-0000-00000000000a', '10000000-0000-0000-0000-000000000001', 'Constructora A'),
  ('20000000-0000-0000-0000-00000000000b', '10000000-0000-0000-0000-000000000001', 'Constructora B');
insert into public.obras (id, empresa_id, nombre, superficie_m2, altura_m) values
  ('30000000-0000-0000-0000-0000000000a1', '20000000-0000-0000-0000-00000000000a', 'Torre A', 4200, 18),
  ('30000000-0000-0000-0000-0000000000b1', '20000000-0000-0000-0000-00000000000b', 'Casa B', 200, 5);
insert into public.obra_norma (obra_id, norma_id, empresa_id)
select o.id, n.id, o.empresa_id from public.obras o, public.normas n where n.clave = 'NOM-031-STPS-2011';

insert into public.membresias (usuario_id, rol, alcance_tipo, alcance_id, expira_en) values
  ('00000000-0000-0000-0000-000000000001', 'super_admin', 'plataforma', null, null),
  ('00000000-0000-0000-0000-00000000000a', 'admin_empresa', 'empresa', '20000000-0000-0000-0000-00000000000a', null),
  ('00000000-0000-0000-0000-00000000000b', 'lector', 'obra', '30000000-0000-0000-0000-0000000000a1', null),
  ('00000000-0000-0000-0000-00000000000c', 'residente', 'obra', '30000000-0000-0000-0000-0000000000a1', null),
  ('00000000-0000-0000-0000-00000000000d', 'responsable_sst_obra', 'obra', '30000000-0000-0000-0000-0000000000a1', null),
  ('00000000-0000-0000-0000-00000000000e', 'admin_empresa', 'empresa', '20000000-0000-0000-0000-00000000000b', null),
  ('00000000-0000-0000-0000-00000000000f', 'auditor', 'obra', '30000000-0000-0000-0000-0000000000a1', now() - interval '1 day');

-- 0. Ningún criterio validado: una empresa real no recibe nada; una demo recibe todo marcado sin validar.
do $$ begin
  assert (select count(*) from public.requisitos where publicable) = 0, 'la semilla no trae nada validado';
  assert (select count(*) from public.cumplimiento_requisito) = 0, 'obras reales sin criterios validados quedan vacías';
end $$;
update public.empresas set es_demo = true where razon_social = 'Constructora B';
select public.sincronizar_requisitos_obra('30000000-0000-0000-0000-0000000000b1');
do $$ begin
  assert (select count(*) from public.cumplimiento_requisito where obra_id = '30000000-0000-0000-0000-0000000000b1') > 0,
    'la empresa demo sí recibe criterios sin validar';
end $$;
-- Para el resto de las pruebas se simula que la especialista validó todo.
update public.requisitos set publicable = true, validacion = 'Validado';
select public.resincronizar_todas_las_obras();

-- 1. Clasificación automática (7.1 y 7.2)
do $$ begin
  assert (select clasificacion from public.obras where nombre = 'Torre A') = 'grande', '4200 m² y 18 m debe ser grande';
  assert (select clasificacion from public.obras where nombre = 'Casa B') = 'pequena', '200 m² y 5 m debe ser pequeña';
  assert public.clasificar_obra(350, 0) = 'mediana' and public.clasificar_obra(0, 16.5) = 'mediana'
     and public.clasificar_obra(10000.01, 0) = 'grande', 'umbrales de la Tabla 1';
end $$;

-- 2. Requisitos aplicables y recálculo al cambiar actividades o tamaño
do $$
declare antes int; con_excavacion int; pequena int;
begin
  select count(*) into antes from public.cumplimiento_requisito
    where obra_id = '30000000-0000-0000-0000-0000000000a1' and aplica;
  assert antes = (select count(*) from public.requisitos where deleted_at is null and aplicabilidad->'tamanos' ? 'G'
    and jsonb_array_length(aplicabilidad->'actividades') = 0), 'aplicables de obra grande sin actividades';
  update public.obras set actividades_riesgo = array['excavaciones'] where nombre = 'Torre A';
  select count(*) into con_excavacion from public.cumplimiento_requisito
    where obra_id = '30000000-0000-0000-0000-0000000000a1' and aplica;
  assert con_excavacion = antes + (select count(*) from public.requisitos
    where deleted_at is null and aplicabilidad->'actividades' ? 'excavaciones' and aplicabilidad->'tamanos' ? 'G'),
    'declarar excavaciones activa sus requisitos';
  assert not public.requisito_aplica('{"tamanos":["M","G"],"actividades":["gruas"]}', 'pequena', array['gruas']),
    'MG · SA no aplica a obra pequeña aunque declare la actividad';
  assert not public.requisito_aplica('{"tamanos":[],"actividades":[]}', 'grande', '{}'),
    'reglas de la plataforma no aplican';
  update public.obras set superficie_m2 = 100, altura_m = 3 where nombre = 'Torre A';
  select count(*) into pequena from public.cumplimiento_requisito
    where obra_id = '30000000-0000-0000-0000-0000000000a1' and aplica;
  assert (select clasificacion from public.obras where nombre = 'Torre A') = 'pequena', 'reclasifica a pequeña';
  assert pequena < con_excavacion, 'una obra pequeña tiene menos requisitos';
  update public.obras set superficie_m2 = 4200, altura_m = 18 where nombre = 'Torre A';
  raise notice 'Requisitos aplicables: grande %, grande + excavación %, pequeña + excavación %', antes, con_excavacion, pequena;
end $$;

-- 3. Aislamiento entre empresas
set role authenticated;
set request.jwt.claim.sub = '00000000-0000-0000-0000-00000000000e';
do $$ begin
  assert (select count(*) from public.obras) = 1, 'admin B solo ve su obra';
  assert (select count(*) from public.empresas) = 1, 'admin B solo ve su empresa';
  assert (select count(*) from public.cumplimiento_requisito
          where obra_id = '30000000-0000-0000-0000-0000000000a1') = 0, 'admin B no ve checklist de A';
end $$;

-- 4. Lector no puede subir
set request.jwt.claim.sub = '00000000-0000-0000-0000-00000000000b';
do $$ begin
  assert (select count(*) from public.obras) = 1, 'lector ve su obra';
  begin
    insert into public.documentos (empresa_id, obra_id, norma_id, carpeta_id, titulo)
    select '20000000-0000-0000-0000-00000000000a', '30000000-0000-0000-0000-0000000000a1', c.norma_id, c.id, 'x'
    from public.carpetas c where c.clave = '09';
    assert false, 'el lector no debe poder subir';
  exception when insufficient_privilege then null;
  end;
end $$;

-- 5. Auditor con acceso vencido no ve nada
set request.jwt.claim.sub = '00000000-0000-0000-0000-00000000000f';
do $$ begin
  assert (select count(*) from public.obras) = 0, 'auditor vencido no ve obras';
end $$;

-- 6. Flujo: residente sube, SST aprueba; quien sube no aprueba
set request.jwt.claim.sub = '00000000-0000-0000-0000-00000000000c';
insert into public.documentos (id, empresa_id, obra_id, norma_id, carpeta_id, titulo, vigencia_hasta)
select '40000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-00000000000a',
       '30000000-0000-0000-0000-0000000000a1', c.norma_id, c.id, 'Política de SST', current_date + 365
from public.carpetas c where c.clave = '09';
insert into public.documento_versiones (id, documento_id, empresa_id, obra_id, version, storage_path, sha256, tamano_bytes, mime)
values ('50000000-0000-0000-0000-000000000001', '40000000-0000-0000-0000-000000000001',
        '20000000-0000-0000-0000-00000000000a', '30000000-0000-0000-0000-0000000000a1', 1,
        '20000000-0000-0000-0000-00000000000a/30000000-0000-0000-0000-0000000000a1/nom031/09/politica.pdf',
        repeat('a', 64), 1048576, 'application/pdf');
insert into public.evidencia_requisito (cumplimiento_id, documento_id, empresa_id, obra_id)
select c.id, '40000000-0000-0000-0000-000000000001', c.empresa_id, c.obra_id
from public.cumplimiento_requisito c join public.requisitos r on r.id = c.requisito_id
where c.obra_id = '30000000-0000-0000-0000-0000000000a1' and r.codigo = (
  select codigo from public.requisitos where texto ilike '%política%' order by codigo limit 1);
select public.enviar_a_revision('50000000-0000-0000-0000-000000000001');

do $$ begin
  begin
    insert into public.aprobaciones (documento_version_id, decision)
    values ('50000000-0000-0000-0000-000000000001', 'aprobado');
    assert false, 'el residente no tiene permiso de aprobar';
  exception when insufficient_privilege then null;
  end;
end $$;

-- SST sube su propia versión y no puede aprobarla
set request.jwt.claim.sub = '00000000-0000-0000-0000-00000000000d';
insert into public.documento_versiones (id, documento_id, empresa_id, obra_id, version, storage_path, sha256, tamano_bytes, mime)
values ('50000000-0000-0000-0000-000000000002', '40000000-0000-0000-0000-000000000001',
        '20000000-0000-0000-0000-00000000000a', '30000000-0000-0000-0000-0000000000a1', 2, 'x/y/z/a.pdf',
        repeat('b', 64), 2048, 'application/pdf');
select public.enviar_a_revision('50000000-0000-0000-0000-000000000002');
do $$ begin
  begin
    insert into public.aprobaciones (documento_version_id, decision)
    values ('50000000-0000-0000-0000-000000000002', 'aprobado');
    assert false, 'quien sube no puede aprobar';
  exception when insufficient_privilege then null;
  end;
end $$;

-- SST aprueba la versión del residente
insert into public.aprobaciones (documento_version_id, decision, comentario)
values ('50000000-0000-0000-0000-000000000001', 'aprobado', 'Conforme');
do $$ begin
  assert (select estado from public.documentos where id = '40000000-0000-0000-0000-000000000001') = 'vigente', 'documento vigente';
  assert (select count(*) from public.cumplimiento_requisito where estado = 'cumple') = 1, 'requisito pasa a Cumple';
  assert (select porcentaje from public.v_cumplimiento_obra where obra_id = '30000000-0000-0000-0000-0000000000a1') > 0, '% > 0';
  raise notice '%% de cumplimiento Torre A: %', (select porcentaje from public.v_cumplimiento_obra
    where obra_id = '30000000-0000-0000-0000-0000000000a1');
end $$;

-- 7. Las versiones no se sobrescriben
do $$ begin
  begin
    update public.documento_versiones set sha256 = repeat('c', 64) where id = '50000000-0000-0000-0000-000000000001';
    assert not found, 'no se puede modificar una versión';
  exception when insufficient_privilege then null;
  end;
end $$;

-- 8. No aplica exige justificación
do $$ begin
  begin
    update public.cumplimiento_requisito set estado = 'no_aplica', justificacion = null
    where obra_id = '30000000-0000-0000-0000-0000000000a1' and estado = 'pendiente';
    assert false, 'No aplica sin justificación debe fallar';
  exception when check_violation then null;
  end;
end $$;

-- 9. Lector no descarga originales del almacenamiento
reset role;
insert into storage.objects (bucket_id, name) values ('documentos',
  '20000000-0000-0000-0000-00000000000a/30000000-0000-0000-0000-0000000000a1/nom031/09/politica.pdf');
set role authenticated;
set request.jwt.claim.sub = '00000000-0000-0000-0000-00000000000b';
do $$ begin
  assert (select count(*) from storage.objects) = 0, 'lector no lee el original';
end $$;
set request.jwt.claim.sub = '00000000-0000-0000-0000-00000000000c';
do $$ begin
  assert (select count(*) from storage.objects) = 1, 'residente sí lee el original';
end $$;

-- 9b. Bandeja de revisión: nadie ve lo propio; el administrador de A sí lo ve
set request.jwt.claim.sub = '00000000-0000-0000-0000-00000000000d';
do $$ begin
  assert (select count(*) from public.v_pendientes_revision) = 0, 'SST no ve su propia versión en la bandeja';
end $$;
set request.jwt.claim.sub = '00000000-0000-0000-0000-00000000000a';
do $$ begin
  assert (select count(*) from public.v_pendientes_revision) = 1, 'admin A ve la versión de SST pendiente';
  assert 'aprobar' = any(array(select public.mis_permisos_obra('30000000-0000-0000-0000-0000000000a1'))), 'admin A puede aprobar';
end $$;
set request.jwt.claim.sub = '00000000-0000-0000-0000-00000000000e';
do $$ begin
  assert (select count(*) from public.v_pendientes_revision) = 0, 'admin B no ve pendientes de A';
end $$;

-- 9c. Perfil automático al crear usuario
reset role;
insert into auth.users (id, email) values ('00000000-0000-0000-0000-000000000099', 'nuevo@demo.mx');
do $$ begin
  assert exists (select 1 from public.perfiles where correo = 'nuevo@demo.mx'), 'se crea el perfil';
end $$;

-- 10. Bitácora inmutable, incluso para el dueño de la base
reset role;
do $$ begin
  assert (select count(*) from public.bitacora_auditoria) > 0, 'hay registros en bitácora';
  begin
    delete from public.bitacora_auditoria;
    assert false, 'la bitácora no se borra';
  exception when raise_exception then null;
  end;
end $$;

-- 99. Alta guiada como la hace la app: super_admin crea empresa, obra y norma (sin RETURNING).
set role authenticated;
set request.jwt.claim.sub = '00000000-0000-0000-0000-000000000001';
insert into public.empresas (id, organizacion_id, razon_social, es_demo)
values ('20000000-0000-0000-0000-000000000099', '10000000-0000-0000-0000-000000000001', 'Alta guiada', true);
insert into public.obras (id, empresa_id, nombre, superficie_m2, altura_m)
values ('30000000-0000-0000-0000-000000000099', '20000000-0000-0000-0000-000000000099', 'Obra alta', 400, 5);
insert into public.obra_norma (obra_id, norma_id, empresa_id)
select '30000000-0000-0000-0000-000000000099', id, '20000000-0000-0000-0000-000000000099'
from public.normas where activa;
do $$ begin
  assert (select count(*) from public.cumplimiento_requisito
          where obra_id = '30000000-0000-0000-0000-000000000099' and aplica) > 0, 'la obra nueva recibe su checklist';
end $$;
reset role;

select 'OK: todas las pruebas pasaron' as resultado;
