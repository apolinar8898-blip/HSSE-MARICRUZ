-- Perfil automático al crear un usuario en Supabase Auth.
create or replace function public.tg_nuevo_usuario() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  insert into public.perfiles (id, correo, nombre)
  values (new.id, new.email, coalesce(new.raw_user_meta_data->>'nombre', split_part(new.email, '@', 1)))
  on conflict (id) do nothing;
  return new;
end $$;

drop trigger if exists nuevo_usuario on auth.users;
create trigger nuevo_usuario after insert on auth.users
  for each row execute function public.tg_nuevo_usuario();

-- Bandeja "Pendientes de mi revisión": versiones en revisión que el usuario puede aprobar
-- y que no subió él mismo.
create or replace view public.v_pendientes_revision with (security_invoker = true) as
select v.id as version_id, v.documento_id, v.version, v.enviado_revision_en, v.subido_por, v.comentario,
       d.titulo, d.codigo, d.obra_id, d.empresa_id, d.carpeta_id, o.nombre as obra
from public.documento_versiones v
join public.documentos d on d.id = v.documento_id and d.deleted_at is null
join public.obras o on o.id = d.obra_id
where v.estado = 'en_revision'
  and v.subido_por <> auth.uid()
  and public.puede_en_obra(d.obra_id, 'aprobar');

grant select on public.v_pendientes_revision to authenticated;

-- Permisos del usuario actual en una obra (para mostrar u ocultar botones; la regla real está en RLS).
create or replace function public.mis_permisos_obra(p_obra_id uuid)
returns setof public.accion_permiso
language sql stable security definer set search_path = public as $$
  select distinct rp.accion
  from public.roles_en_obra(p_obra_id) r
  join public.rol_permiso rp on rp.rol = r
$$;

-- ¿Puede el usuario crear empresas? (super_admin o consultor de una organización)
create or replace function public.puedo_crear_empresas()
returns table (organizacion_id uuid, nombre text)
language sql stable security definer set search_path = public as $$
  select o.id, o.nombre from public.organizaciones o
  where public.es_super_admin()
     or exists (select 1 from public.membresias_vigentes() m
                where m.rol = 'consultor_sst' and m.alcance_tipo = 'organizacion' and m.alcance_id = o.id)
$$;

grant execute on function public.mis_permisos_obra(uuid), public.puedo_crear_empresas() to authenticated;

-- La organización CRECÍ existe desde el inicio.
insert into public.organizaciones (id, nombre)
values ('00000000-0000-4000-8000-000000000001', 'CRECÍ')
on conflict (id) do nothing;
