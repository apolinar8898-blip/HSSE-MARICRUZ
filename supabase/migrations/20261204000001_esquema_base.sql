-- =====================================================================
-- Plataforma de cumplimiento normativo — esquema base
-- Catálogo multi-norma (normas, carpetas, requisitos) + instancias por
-- empresa y obra, con aislamiento por RLS.
-- Unidades SI: superficie en m², altura en m, tamaño de archivo en bytes.
-- Zona horaria de negocio: America/Mexico_City.
-- =====================================================================

create extension if not exists pgcrypto;

-- ---------------------------------------------------------------------
-- Tipos
-- ---------------------------------------------------------------------
create type public.clasificacion_obra as enum ('pequena', 'mediana', 'grande');

create type public.rol_usuario as enum (
  'super_admin',          -- CRECÍ, toda la plataforma
  'consultor_sst',        -- empresas asignadas
  'admin_empresa',        -- su empresa
  'responsable_sst_obra', -- sus obras
  'residente',            -- residente / supervisor de obra
  'comision_seh',         -- integrante de Comisión de Seguridad e Higiene
  'contratista',          -- su frente de trabajo
  'auditor',              -- obras compartidas, con expiración
  'lector'                -- dirección / cliente final
);

create type public.alcance_tipo as enum ('plataforma', 'organizacion', 'empresa', 'obra');

create type public.accion_permiso as enum (
  'ver', 'subir', 'editar', 'editar_propio', 'aprobar', 'eliminar',
  'gestionar_usuarios', 'configurar_plantilla', 'descargar_original'
);

create type public.estado_cumplimiento as enum ('pendiente', 'cumple', 'no_cumple', 'no_aplica');

create type public.estado_documento as enum (
  'borrador', 'en_revision', 'aprobado', 'vigente', 'vencido', 'obsoleto', 'rechazado'
);

create type public.decision_aprobacion as enum ('aprobado', 'rechazado');

-- ---------------------------------------------------------------------
-- Columnas comunes: id, created_at, updated_at, created_by, deleted_at
-- ---------------------------------------------------------------------
create or replace function public.tg_set_updated_at() returns trigger
language plpgsql as $$
begin
  new.updated_at := now();
  return new;
end $$;

-- ---------------------------------------------------------------------
-- CATÁLOGO NORMATIVO (igual para todos los clientes)
-- ---------------------------------------------------------------------
create table public.normas (
  id uuid primary key default gen_random_uuid(),
  clave text not null,                  -- p. ej. NOM-031-STPS-2011
  titulo text not null,
  fecha_dof date,
  fuente text,
  version_semilla text not null,        -- versión del archivo semilla cargado
  reglas_aplicabilidad jsonb not null default '{}'::jsonb,
  activa boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  created_by uuid,
  deleted_at timestamptz,
  unique (clave, version_semilla)
);

create table public.carpetas (
  id uuid primary key default gen_random_uuid(),
  norma_id uuid not null references public.normas(id) on delete cascade,
  clave text not null,                  -- 00, 05, 08…, nom-relacionadas
  titulo text not null,
  orden int not null,
  roles_permitidos public.rol_usuario[], -- null = sin restricción extra
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  created_by uuid,
  deleted_at timestamptz,
  unique (norma_id, clave)
);

create table public.actividades_riesgo (
  norma_id uuid not null references public.normas(id) on delete cascade,
  clave text not null,
  nombre text not null,
  primary key (norma_id, clave)
);

create table public.requisitos (
  id uuid primary key default gen_random_uuid(),
  norma_id uuid not null references public.normas(id) on delete cascade,
  carpeta_id uuid not null references public.carpetas(id) on delete cascade,
  codigo text not null,                 -- D-001…
  numeral text,
  texto text not null,
  tipo text,
  -- {"tamanos": ["P","M","G"], "actividades": ["excavaciones"]}
  aplicabilidad jsonb not null,
  -- {"tipo": "unica|evento|periodica|permanente", "cada_dias": 365, "texto": "..."}
  periodicidad jsonb not null,
  fuente_periodicidad text,
  elabora_sugerido text,
  aprueba_sugerido text,
  evidencia_esperada text,
  notas text,
  todo_validar boolean not null default false,
  validacion text not null default 'Pendiente',
  publicable boolean not null default false, -- solo lo Validado llega a clientes
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  created_by uuid,
  deleted_at timestamptz,
  unique (norma_id, codigo)
);

-- ---------------------------------------------------------------------
-- INSTANCIAS (por cliente)
-- ---------------------------------------------------------------------
create table public.organizaciones (
  id uuid primary key default gen_random_uuid(),
  nombre text not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  created_by uuid,
  deleted_at timestamptz
);

create table public.empresas (
  id uuid primary key default gen_random_uuid(),
  organizacion_id uuid not null references public.organizaciones(id),
  razon_social text not null,
  rfc text,
  registro_patronal_imss text,
  logo_path text,
  es_demo boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  created_by uuid,
  deleted_at timestamptz
);

create table public.obras (
  id uuid primary key default gen_random_uuid(),
  empresa_id uuid not null references public.empresas(id),
  nombre text not null,
  domicilio text,
  superficie_m2 numeric(12,2) not null check (superficie_m2 >= 0),
  altura_m numeric(8,2) not null check (altura_m >= 0),
  clasificacion public.clasificacion_obra not null default 'pequena', -- la calcula un trigger
  etapa text,
  fecha_inicio date,
  fecha_fin date,
  actividades_riesgo text[] not null default '{}',
  archivada boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  created_by uuid,
  deleted_at timestamptz
);

create table public.obra_norma (
  obra_id uuid not null references public.obras(id) on delete cascade,
  norma_id uuid not null references public.normas(id),
  empresa_id uuid not null references public.empresas(id),
  adoptada_en timestamptz not null default now(),
  primary key (obra_id, norma_id)
);

create table public.perfiles (
  id uuid primary key references auth.users(id) on delete cascade,
  nombre text,
  correo text,
  terminos_version text,
  terminos_aceptados_en timestamptz,
  activo boolean not null default true,
  ultima_actividad timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.membresias (
  id uuid primary key default gen_random_uuid(),
  usuario_id uuid not null references auth.users(id) on delete cascade,
  rol public.rol_usuario not null,
  alcance_tipo public.alcance_tipo not null,
  alcance_id uuid,                      -- null solo cuando alcance_tipo = plataforma
  frente_trabajo text,                  -- para contratistas
  expira_en timestamptz,                -- auditor temporal
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  created_by uuid,
  deleted_at timestamptz,
  check ((alcance_tipo = 'plataforma') = (alcance_id is null))
);
create index on public.membresias (usuario_id) where deleted_at is null;

-- Matriz de permisos como datos (no en código).
create table public.rol_permiso (
  rol public.rol_usuario not null,
  accion public.accion_permiso not null,
  primary key (rol, accion)
);

insert into public.rol_permiso (rol, accion) values
  ('super_admin','ver'),('super_admin','subir'),('super_admin','editar'),('super_admin','aprobar'),
  ('super_admin','eliminar'),('super_admin','gestionar_usuarios'),('super_admin','configurar_plantilla'),
  ('super_admin','descargar_original'),
  ('consultor_sst','ver'),('consultor_sst','subir'),('consultor_sst','editar'),('consultor_sst','aprobar'),
  ('consultor_sst','descargar_original'),
  ('admin_empresa','ver'),('admin_empresa','subir'),('admin_empresa','editar'),('admin_empresa','aprobar'),
  ('admin_empresa','eliminar'),('admin_empresa','gestionar_usuarios'),('admin_empresa','descargar_original'),
  ('responsable_sst_obra','ver'),('responsable_sst_obra','subir'),('responsable_sst_obra','editar'),
  ('responsable_sst_obra','aprobar'),('responsable_sst_obra','gestionar_usuarios'),
  ('responsable_sst_obra','descargar_original'),
  ('residente','ver'),('residente','subir'),('residente','editar_propio'),('residente','descargar_original'),
  ('comision_seh','ver'),('comision_seh','subir'),('comision_seh','editar_propio'),('comision_seh','descargar_original'),
  ('contratista','ver'),('contratista','subir'),('contratista','editar_propio'),('contratista','descargar_original'),
  ('auditor','ver'),
  ('lector','ver');

create table public.cumplimiento_requisito (
  id uuid primary key default gen_random_uuid(),
  empresa_id uuid not null references public.empresas(id),
  obra_id uuid not null references public.obras(id) on delete cascade,
  requisito_id uuid not null references public.requisitos(id),
  aplica boolean not null,              -- calculado por clasificación y actividades
  estado public.estado_cumplimiento not null default 'pendiente',
  responsable_id uuid references auth.users(id),
  proximo_vencimiento date,
  justificacion text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  created_by uuid,
  deleted_at timestamptz,
  unique (obra_id, requisito_id),
  check (estado <> 'no_aplica' or coalesce(length(trim(justificacion)), 0) > 0)
);

create table public.documentos (
  id uuid primary key default gen_random_uuid(),
  empresa_id uuid not null references public.empresas(id),
  obra_id uuid not null references public.obras(id),
  norma_id uuid not null references public.normas(id),
  carpeta_id uuid not null references public.carpetas(id),
  codigo text,
  titulo text not null,
  tipo text,
  estado public.estado_documento not null default 'borrador',
  vigencia_hasta date,
  version_actual int not null default 0,
  responsable_id uuid references auth.users(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  created_by uuid default auth.uid(),
  deleted_at timestamptz
);

create table public.documento_versiones (
  id uuid primary key default gen_random_uuid(),
  documento_id uuid not null references public.documentos(id),
  empresa_id uuid not null references public.empresas(id),
  obra_id uuid not null references public.obras(id),
  version int not null,
  storage_path text not null,           -- empresa_id/obra_id/norma/carpeta/archivo
  sha256 text not null check (sha256 ~ '^[0-9a-f]{64}$'),
  tamano_bytes bigint not null check (tamano_bytes > 0 and tamano_bytes <= 52428800), -- 50 MB
  mime text not null check (mime in (
    'application/pdf',
    'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    'image/jpeg', 'image/png', 'image/heic', 'video/mp4')),
  comentario text,
  estado public.estado_documento not null default 'borrador',
  subido_por uuid not null default auth.uid() references auth.users(id),
  enviado_revision_en timestamptz,
  created_at timestamptz not null default now(),
  unique (documento_id, version)
);

create table public.evidencia_requisito (
  cumplimiento_id uuid not null references public.cumplimiento_requisito(id) on delete cascade,
  documento_id uuid not null references public.documentos(id),
  empresa_id uuid not null references public.empresas(id),
  obra_id uuid not null references public.obras(id),
  created_at timestamptz not null default now(),
  created_by uuid default auth.uid(),
  primary key (cumplimiento_id, documento_id)
);

create table public.aprobaciones (
  id uuid primary key default gen_random_uuid(),
  documento_version_id uuid not null references public.documento_versiones(id),
  empresa_id uuid not null references public.empresas(id),
  obra_id uuid not null references public.obras(id),
  aprobador_id uuid not null default auth.uid() references auth.users(id),
  decision public.decision_aprobacion not null,
  comentario text,
  firmado_en timestamptz not null default now(),
  check (decision = 'aprobado' or coalesce(length(trim(comentario)), 0) > 0)
);

create table public.bitacora_auditoria (
  id bigint generated always as identity primary key,
  ocurrido_en timestamptz not null default now(),
  usuario_id uuid,
  empresa_id uuid,
  obra_id uuid,
  accion text not null,                 -- insertar, actualizar, eliminar, ver, descargar, aprobar…
  entidad text not null,
  entidad_id text,
  ip inet,
  antes jsonb,
  despues jsonb
);
create index on public.bitacora_auditoria (empresa_id, ocurrido_en desc);

-- updated_at
do $$
declare t text;
begin
  foreach t in array array['normas','carpetas','requisitos','organizaciones','empresas','obras','perfiles',
                           'membresias','cumplimiento_requisito','documentos']
  loop
    execute format('create trigger set_updated_at before update on public.%I
                    for each row execute function public.tg_set_updated_at()', t);
  end loop;
end $$;

-- ---------------------------------------------------------------------
-- Clasificación de la obra (NOM-031, 7.1 y 7.2) y aplicabilidad
-- ---------------------------------------------------------------------
create or replace function public.clasificar_obra(superficie_m2 numeric, altura_m numeric)
returns public.clasificacion_obra
language sql immutable as $$
  select (array['pequena','mediana','grande']::public.clasificacion_obra[])[
    1 + greatest(
      case when superficie_m2 > 10000 then 2 when superficie_m2 >= 350 then 1 else 0 end,
      case when altura_m > 16.5 then 2 when altura_m >= 10.5 then 1 else 0 end)]
$$;

create or replace function public.requisito_aplica(
  aplicabilidad jsonb, clasif public.clasificacion_obra, actividades text[])
returns boolean language sql immutable as $$
  select case
    when jsonb_array_length(coalesce(aplicabilidad->'actividades', '[]')) > 0 then
      exists (select 1 from jsonb_array_elements_text(aplicabilidad->'actividades') a
              where a = any(actividades))
    else
      (aplicabilidad->'tamanos') ? (case clasif when 'pequena' then 'P' when 'mediana' then 'M' else 'G' end)
  end
$$;

-- Crea o actualiza las filas del checklist de una obra para todas sus normas.
create or replace function public.sincronizar_requisitos_obra(p_obra_id uuid)
returns void language plpgsql security definer set search_path = public as $$
declare o public.obras;
begin
  select * into o from public.obras where id = p_obra_id;
  if not found then return; end if;

  insert into public.cumplimiento_requisito (empresa_id, obra_id, requisito_id, aplica)
  select o.empresa_id, o.id, r.id, public.requisito_aplica(r.aplicabilidad, o.clasificacion, o.actividades_riesgo)
  from public.obra_norma onr
  join public.requisitos r on r.norma_id = onr.norma_id and r.publicable and r.deleted_at is null
  where onr.obra_id = o.id
  on conflict (obra_id, requisito_id) do update set aplica = excluded.aplica;
end $$;

create or replace function public.tg_obras_clasificar() returns trigger
language plpgsql as $$
begin
  new.clasificacion := public.clasificar_obra(new.superficie_m2, new.altura_m);
  return new;
end $$;

create trigger obras_clasificar before insert or update of superficie_m2, altura_m on public.obras
  for each row execute function public.tg_obras_clasificar();

create or replace function public.tg_obras_sincronizar() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  perform public.sincronizar_requisitos_obra(new.id);
  return null;
end $$;

create trigger obras_sincronizar after update of superficie_m2, altura_m, actividades_riesgo on public.obras
  for each row execute function public.tg_obras_sincronizar();

create or replace function public.tg_obra_norma_sincronizar() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  perform public.sincronizar_requisitos_obra(new.obra_id);
  return null;
end $$;

create trigger obra_norma_sincronizar after insert on public.obra_norma
  for each row execute function public.tg_obra_norma_sincronizar();

-- ---------------------------------------------------------------------
-- Funciones de acceso (usadas por RLS). security definer para no recursar.
-- ---------------------------------------------------------------------
create or replace function public.membresias_vigentes()
returns setof public.membresias
language sql stable security definer set search_path = public as $$
  select * from public.membresias
  where usuario_id = auth.uid() and deleted_at is null
    and (expira_en is null or expira_en > now())
$$;

create or replace function public.es_super_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.membresias_vigentes() m where m.rol = 'super_admin')
$$;

-- Roles que el usuario tiene sobre una obra (por obra, empresa u organización).
create or replace function public.roles_en_obra(p_obra_id uuid)
returns setof public.rol_usuario
language sql stable security definer set search_path = public as $$
  select m.rol
  from public.membresias_vigentes() m
  join public.obras o on o.id = p_obra_id
  join public.empresas e on e.id = o.empresa_id
  where m.alcance_tipo = 'plataforma'
     or (m.alcance_tipo = 'organizacion' and m.alcance_id = e.organizacion_id)
     or (m.alcance_tipo = 'empresa' and m.alcance_id = e.id)
     or (m.alcance_tipo = 'obra' and m.alcance_id = o.id)
$$;

create or replace function public.roles_en_empresa(p_empresa_id uuid)
returns setof public.rol_usuario
language sql stable security definer set search_path = public as $$
  select m.rol
  from public.membresias_vigentes() m
  join public.empresas e on e.id = p_empresa_id
  where m.alcance_tipo = 'plataforma'
     or (m.alcance_tipo = 'organizacion' and m.alcance_id = e.organizacion_id)
     or (m.alcance_tipo = 'empresa' and m.alcance_id = e.id)
$$;

create or replace function public.puede_en_obra(p_obra_id uuid, p_accion public.accion_permiso)
returns boolean language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from public.roles_en_obra(p_obra_id) r
    join public.rol_permiso rp on rp.rol = r and rp.accion = p_accion)
$$;

create or replace function public.puede_en_empresa(p_empresa_id uuid, p_accion public.accion_permiso)
returns boolean language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from public.roles_en_empresa(p_empresa_id) r
    join public.rol_permiso rp on rp.rol = r and rp.accion = p_accion)
$$;

-- Carpeta restringida: solo los roles listados (además de super_admin) la ven.
create or replace function public.carpeta_visible(p_carpeta_id uuid, p_obra_id uuid)
returns boolean language sql stable security definer set search_path = public as $$
  select coalesce((
    select c.roles_permitidos is null
        or public.es_super_admin()
        or exists (select 1 from public.roles_en_obra(p_obra_id) r where r = any(c.roles_permitidos))
    from public.carpetas c where c.id = p_carpeta_id), false)
$$;

-- ---------------------------------------------------------------------
-- RLS
-- ---------------------------------------------------------------------
alter table public.normas enable row level security;
alter table public.carpetas enable row level security;
alter table public.actividades_riesgo enable row level security;
alter table public.requisitos enable row level security;
alter table public.organizaciones enable row level security;
alter table public.empresas enable row level security;
alter table public.obras enable row level security;
alter table public.obra_norma enable row level security;
alter table public.perfiles enable row level security;
alter table public.membresias enable row level security;
alter table public.rol_permiso enable row level security;
alter table public.cumplimiento_requisito enable row level security;
alter table public.documentos enable row level security;
alter table public.documento_versiones enable row level security;
alter table public.evidencia_requisito enable row level security;
alter table public.aprobaciones enable row level security;
alter table public.bitacora_auditoria enable row level security;

-- Catálogo: lectura para usuarios autenticados (solo lo publicable); escritura solo super_admin.
create policy normas_leer on public.normas for select to authenticated using (deleted_at is null);
create policy normas_admin on public.normas for all to authenticated
  using (public.es_super_admin()) with check (public.es_super_admin());
create policy carpetas_leer on public.carpetas for select to authenticated using (deleted_at is null);
create policy carpetas_admin on public.carpetas for all to authenticated
  using (public.es_super_admin()) with check (public.es_super_admin());
create policy actividades_leer on public.actividades_riesgo for select to authenticated using (true);
create policy requisitos_leer on public.requisitos for select to authenticated
  using (deleted_at is null and (publicable or public.es_super_admin()));
create policy requisitos_admin on public.requisitos for all to authenticated
  using (public.es_super_admin()) with check (public.es_super_admin());
create policy rol_permiso_leer on public.rol_permiso for select to authenticated using (true);

-- Organizaciones y empresas
create policy organizaciones_leer on public.organizaciones for select to authenticated
  using (public.es_super_admin() or exists (
    select 1 from public.membresias_vigentes() m
    where m.alcance_tipo = 'organizacion' and m.alcance_id = organizaciones.id));
create policy organizaciones_admin on public.organizaciones for all to authenticated
  using (public.es_super_admin()) with check (public.es_super_admin());

create policy empresas_leer on public.empresas for select to authenticated
  using (deleted_at is null and (
    exists (select 1 from public.roles_en_empresa(id))
    or exists (select 1 from public.obras o where o.empresa_id = empresas.id
               and exists (select 1 from public.roles_en_obra(o.id)))));
create policy empresas_insertar on public.empresas for insert to authenticated
  with check (public.es_super_admin() or exists (
    select 1 from public.membresias_vigentes() m
    where m.rol = 'consultor_sst' and m.alcance_tipo = 'organizacion' and m.alcance_id = organizacion_id));
create policy empresas_editar on public.empresas for update to authenticated
  using (public.puede_en_empresa(id, 'gestionar_usuarios'))
  with check (public.puede_en_empresa(id, 'gestionar_usuarios'));

-- Obras
create policy obras_leer on public.obras for select to authenticated
  using (deleted_at is null and exists (select 1 from public.roles_en_obra(id)));
create policy obras_insertar on public.obras for insert to authenticated
  with check (public.puede_en_empresa(empresa_id, 'gestionar_usuarios')
              or public.puede_en_empresa(empresa_id, 'aprobar'));
create policy obras_editar on public.obras for update to authenticated
  using (public.puede_en_obra(id, 'editar')) with check (public.puede_en_obra(id, 'editar'));

create policy obra_norma_leer on public.obra_norma for select to authenticated
  using (exists (select 1 from public.roles_en_obra(obra_id)));
create policy obra_norma_insertar on public.obra_norma for insert to authenticated
  with check (public.puede_en_obra(obra_id, 'editar'));

-- Perfiles y membresías
create policy perfiles_propio on public.perfiles for all to authenticated
  using (id = auth.uid()) with check (id = auth.uid());
create policy perfiles_admin_leer on public.perfiles for select to authenticated
  using (public.es_super_admin() or exists (
    select 1 from public.membresias m
    where m.usuario_id = perfiles.id and m.deleted_at is null
      and m.alcance_tipo = 'empresa' and public.puede_en_empresa(m.alcance_id, 'gestionar_usuarios')));

create policy membresias_propias on public.membresias for select to authenticated
  using (usuario_id = auth.uid());
create policy membresias_gestion on public.membresias for all to authenticated
  using (public.es_super_admin()
         or (alcance_tipo = 'empresa' and public.puede_en_empresa(alcance_id, 'gestionar_usuarios'))
         or (alcance_tipo = 'obra' and public.puede_en_obra(alcance_id, 'gestionar_usuarios')))
  with check (
    -- nadie, salvo super_admin, puede otorgar super_admin ni alcance de plataforma u organización
    public.es_super_admin()
    or (rol not in ('super_admin', 'consultor_sst') and (
         (alcance_tipo = 'empresa' and public.puede_en_empresa(alcance_id, 'gestionar_usuarios'))
      or (alcance_tipo = 'obra' and public.puede_en_obra(alcance_id, 'gestionar_usuarios')))));

-- Checklist de cumplimiento
create policy cumplimiento_leer on public.cumplimiento_requisito for select to authenticated
  using (deleted_at is null and exists (select 1 from public.roles_en_obra(obra_id)));
create policy cumplimiento_editar on public.cumplimiento_requisito for update to authenticated
  using (public.puede_en_obra(obra_id, 'editar')) with check (public.puede_en_obra(obra_id, 'editar'));

-- Documentos
create policy documentos_leer on public.documentos for select to authenticated
  using (deleted_at is null
         and exists (select 1 from public.roles_en_obra(obra_id))
         and public.carpeta_visible(carpeta_id, obra_id));
create policy documentos_insertar on public.documentos for insert to authenticated
  with check (public.puede_en_obra(obra_id, 'subir') and public.carpeta_visible(carpeta_id, obra_id)
              and empresa_id = (select o.empresa_id from public.obras o where o.id = obra_id));
create policy documentos_editar on public.documentos for update to authenticated
  using (public.puede_en_obra(obra_id, 'editar')
         or (created_by = auth.uid() and public.puede_en_obra(obra_id, 'editar_propio')))
  with check (public.puede_en_obra(obra_id, 'editar')
         or (created_by = auth.uid() and public.puede_en_obra(obra_id, 'editar_propio')));
-- Sin política DELETE: la eliminación es lógica (deleted_at) mediante UPDATE.

create policy versiones_leer on public.documento_versiones for select to authenticated
  using (exists (select 1 from public.documentos d where d.id = documento_id));
create policy versiones_insertar on public.documento_versiones for insert to authenticated
  with check (subido_por = auth.uid() and public.puede_en_obra(obra_id, 'subir')
              and exists (select 1 from public.documentos d where d.id = documento_id and d.obra_id = obra_id));
-- Las versiones nunca se sobrescriben: sin UPDATE ni DELETE para usuarios.

create policy evidencia_leer on public.evidencia_requisito for select to authenticated
  using (exists (select 1 from public.roles_en_obra(obra_id)));
create policy evidencia_insertar on public.evidencia_requisito for insert to authenticated
  with check (public.puede_en_obra(obra_id, 'subir'));

create policy aprobaciones_leer on public.aprobaciones for select to authenticated
  using (exists (select 1 from public.roles_en_obra(obra_id)));
create policy aprobaciones_insertar on public.aprobaciones for insert to authenticated
  with check (aprobador_id = auth.uid() and public.puede_en_obra(obra_id, 'aprobar'));

-- Bitácora: solo lectura para administradores; nadie la modifica.
create policy bitacora_leer on public.bitacora_auditoria for select to authenticated
  using (public.es_super_admin()
         or (empresa_id is not null and exists (
               select 1 from public.roles_en_empresa(empresa_id) r where r = 'admin_empresa')));

-- ---------------------------------------------------------------------
-- Reglas del flujo de aprobación
-- ---------------------------------------------------------------------
-- Quien sube una versión no puede aprobarla (segregación de funciones).
create or replace function public.tg_aprobacion_validar() returns trigger
language plpgsql security definer set search_path = public as $$
declare v public.documento_versiones;
begin
  select * into v from public.documento_versiones where id = new.documento_version_id;
  if v.subido_por = new.aprobador_id then
    raise exception 'Quien sube una versión no puede aprobarla' using errcode = '42501';
  end if;
  if v.estado <> 'en_revision' then
    raise exception 'Solo se aprueba o rechaza una versión en revisión (estado actual: %)', v.estado;
  end if;
  new.empresa_id := v.empresa_id;
  new.obra_id := v.obra_id;
  return new;
end $$;

create trigger aprobaciones_validar before insert on public.aprobaciones
  for each row execute function public.tg_aprobacion_validar();

-- Al decidir: la versión pasa a vigente (o rechazada), la anterior a obsoleta
-- y el documento refleja el estado de su versión actual.
create or replace function public.tg_aprobacion_aplicar() returns trigger
language plpgsql security definer set search_path = public as $$
declare v public.documento_versiones; d public.documentos;
begin
  select * into v from public.documento_versiones where id = new.documento_version_id;
  select * into d from public.documentos where id = v.documento_id;
  if new.decision = 'rechazado' then
    update public.documento_versiones set estado = 'rechazado' where id = v.id;
    update public.documentos set estado = 'borrador' where id = d.id;
  else
    update public.documento_versiones set estado = 'obsoleto'
      where documento_id = d.id and id <> v.id and estado in ('vigente', 'aprobado', 'vencido');
    update public.documento_versiones set estado = 'vigente' where id = v.id;
    update public.documentos
      set estado = case when vigencia_hasta is not null and vigencia_hasta < current_date then 'vencido' else 'vigente' end::public.estado_documento,
          version_actual = v.version
      where id = d.id;
    -- Requisitos ligados a este documento pasan a Cumple.
    update public.cumplimiento_requisito c set estado = 'cumple'
      from public.evidencia_requisito e
      where e.documento_id = d.id and e.cumplimiento_id = c.id and c.estado in ('pendiente', 'no_cumple');
  end if;
  return null;
end $$;

create trigger aprobaciones_aplicar after insert on public.aprobaciones
  for each row execute function public.tg_aprobacion_aplicar();

-- Enviar a revisión (lo llama la app; registra la fecha para el KPI de tiempo de aprobación).
create or replace function public.enviar_a_revision(p_version_id uuid) returns void
language plpgsql security definer set search_path = public as $$
declare v public.documento_versiones;
begin
  select * into v from public.documento_versiones where id = p_version_id;
  if not found or not public.puede_en_obra(v.obra_id, 'subir') then
    raise exception 'Sin permiso' using errcode = '42501';
  end if;
  if v.estado not in ('borrador', 'rechazado') then
    raise exception 'La versión no está en borrador';
  end if;
  update public.documento_versiones set estado = 'en_revision', enviado_revision_en = now() where id = v.id;
  update public.documentos set estado = 'en_revision' where id = v.documento_id;
end $$;

-- Vencimientos diarios (programar con pg_cron a las 06:00 America/Mexico_City).
create or replace function public.marcar_vencidos() returns int
language plpgsql security definer set search_path = public as $$
declare n int;
begin
  with vencidos as (
    update public.documentos set estado = 'vencido'
    where estado = 'vigente' and vigencia_hasta < (now() at time zone 'America/Mexico_City')::date
    returning id)
  select count(*) into n from vencidos;
  -- Requisitos cuyo único respaldo vigente venció regresan a Pendiente.
  update public.cumplimiento_requisito c set estado = 'pendiente'
  where c.estado = 'cumple'
    and exists (select 1 from public.evidencia_requisito e where e.cumplimiento_id = c.id)
    and not exists (
      select 1 from public.evidencia_requisito e join public.documentos d on d.id = e.documento_id
      where e.cumplimiento_id = c.id and d.estado = 'vigente' and d.deleted_at is null);
  return n;
end $$;

-- ---------------------------------------------------------------------
-- Bitácora de auditoría inmutable
-- ---------------------------------------------------------------------
create or replace function public.tg_bitacora() returns trigger
language plpgsql security definer set search_path = public as $$
declare
  fila jsonb := to_jsonb(coalesce(new, old));
  ip_txt text := nullif(current_setting('request.headers', true)::jsonb->>'x-forwarded-for', '');
begin
  insert into public.bitacora_auditoria (usuario_id, empresa_id, obra_id, accion, entidad, entidad_id, ip, antes, despues)
  values (
    auth.uid(),
    nullif(fila->>'empresa_id', '')::uuid,
    nullif(fila->>'obra_id', '')::uuid,
    lower(tg_op),
    tg_table_name,
    fila->>'id',
    case when ip_txt is null then null else split_part(ip_txt, ',', 1)::inet end,
    case when tg_op in ('UPDATE', 'DELETE') then to_jsonb(old) end,
    case when tg_op in ('INSERT', 'UPDATE') then to_jsonb(new) end);
  return null;
end $$;

do $$
declare t text;
begin
  foreach t in array array['obras','membresias','cumplimiento_requisito','documentos','documento_versiones',
                           'evidencia_requisito','aprobaciones','empresas']
  loop
    execute format('create trigger bitacora after insert or update or delete on public.%I
                    for each row execute function public.tg_bitacora()', t);
  end loop;
end $$;

-- Ni siquiera un administrador puede modificar o borrar la bitácora.
create or replace function public.tg_bitacora_inmutable() returns trigger
language plpgsql as $$
begin
  raise exception 'La bitácora de auditoría es de solo inserción';
end $$;

create trigger bitacora_inmutable before update or delete on public.bitacora_auditoria
  for each row execute function public.tg_bitacora_inmutable();
create trigger bitacora_sin_truncate before truncate on public.bitacora_auditoria
  for each statement execute function public.tg_bitacora_inmutable();

-- Registro explícito de vistas y descargas (lo llama la API al servir un archivo).
create or replace function public.registrar_evento(p_accion text, p_entidad text, p_entidad_id text,
  p_empresa_id uuid, p_obra_id uuid) returns void
language sql security definer set search_path = public as $$
  insert into public.bitacora_auditoria (usuario_id, empresa_id, obra_id, accion, entidad, entidad_id)
  values (auth.uid(), p_empresa_id, p_obra_id, p_accion, p_entidad, p_entidad_id)
$$;

-- ---------------------------------------------------------------------
-- % de cumplimiento = Cumple ÷ (aplicables − No aplica) × 100
-- Vista con security_invoker para respetar RLS. Si el volumen lo pide,
-- se sustituye por una tabla resumen refrescada por trigger.
-- ---------------------------------------------------------------------
create view public.v_cumplimiento_carpeta with (security_invoker = true) as
select c.empresa_id, c.obra_id, r.norma_id, r.carpeta_id,
       count(*) filter (where c.aplica) as aplicables,
       count(*) filter (where c.aplica and c.estado = 'no_aplica') as no_aplica,
       count(*) filter (where c.aplica and c.estado = 'cumple') as cumple,
       round(100.0 * count(*) filter (where c.aplica and c.estado = 'cumple')
             / nullif(count(*) filter (where c.aplica and c.estado <> 'no_aplica'), 0), 1) as porcentaje
from public.cumplimiento_requisito c
join public.requisitos r on r.id = c.requisito_id
where c.deleted_at is null
group by c.empresa_id, c.obra_id, r.norma_id, r.carpeta_id;

create view public.v_cumplimiento_obra with (security_invoker = true) as
select c.empresa_id, c.obra_id, r.norma_id,
       count(*) filter (where c.aplica) as aplicables,
       count(*) filter (where c.aplica and c.estado = 'no_aplica') as no_aplica,
       count(*) filter (where c.aplica and c.estado = 'cumple') as cumple,
       round(100.0 * count(*) filter (where c.aplica and c.estado = 'cumple')
             / nullif(count(*) filter (where c.aplica and c.estado <> 'no_aplica'), 0), 1) as porcentaje
from public.cumplimiento_requisito c
join public.requisitos r on r.id = c.requisito_id
where c.deleted_at is null
group by c.empresa_id, c.obra_id, r.norma_id;

-- ---------------------------------------------------------------------
-- Almacenamiento: bucket privado; ruta = empresa_id/obra_id/norma/carpeta/archivo
-- ---------------------------------------------------------------------
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('documentos', 'documentos', false, 52428800, array[
  'application/pdf',
  'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
  'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
  'image/jpeg', 'image/png', 'image/heic', 'video/mp4'])
on conflict (id) do nothing;

create policy documentos_storage_subir on storage.objects for insert to authenticated
  with check (bucket_id = 'documentos'
              and public.puede_en_obra(((storage.foldername(name))[2])::uuid, 'subir')
              and ((storage.foldername(name))[1])::uuid =
                  (select o.empresa_id from public.obras o where o.id = ((storage.foldername(name))[2])::uuid));
-- Descarga directa del original solo con permiso; auditor y lector descargan por la API con marca de agua.
create policy documentos_storage_leer on storage.objects for select to authenticated
  using (bucket_id = 'documentos'
         and public.puede_en_obra(((storage.foldername(name))[2])::uuid, 'descargar_original'));
-- Sin UPDATE ni DELETE: los archivos nunca se sobrescriben.

-- Permisos de tabla para los roles de Supabase
grant usage on schema public to anon, authenticated;
grant select, insert, update on all tables in schema public to authenticated;
revoke insert, update on public.bitacora_auditoria from authenticated;
grant select on public.v_cumplimiento_carpeta, public.v_cumplimiento_obra to authenticated;
grant execute on all functions in schema public to authenticated;
