-- Ningún criterio está validado por la especialista todavía.
-- 1) Columnas del catálogo v0.5: método PEC y capítulo.
-- 2) Los criterios no publicables (sin validar) solo se cargan a obras de empresas demo,
--    y la interfaz los marca como "Sin validar". Los clientes reales solo reciben lo validado.

alter table public.requisitos add column if not exists metodo_pec text;
alter table public.requisitos add column if not exists capitulo text;

-- El contenido del catálogo no es confidencial: cualquier usuario autenticado lo lee;
-- la bandera publicable decide qué llega a las obras de clientes y cómo se etiqueta.
drop policy if exists requisitos_leer on public.requisitos;
create policy requisitos_leer on public.requisitos for select to authenticated using (deleted_at is null);

create or replace function public.sincronizar_requisitos_obra(p_obra_id uuid)
returns void language plpgsql security definer set search_path = public as $$
declare o public.obras; demo boolean;
begin
  select * into o from public.obras where id = p_obra_id;
  if not found then return; end if;
  select es_demo into demo from public.empresas where id = o.empresa_id;

  insert into public.cumplimiento_requisito (empresa_id, obra_id, requisito_id, aplica)
  select o.empresa_id, o.id, r.id, public.requisito_aplica(r.aplicabilidad, o.clasificacion, o.actividades_riesgo)
  from public.obra_norma onr
  join public.requisitos r on r.norma_id = onr.norma_id and r.deleted_at is null
                          and (r.publicable or coalesce(demo, false))
  where onr.obra_id = o.id
  on conflict (obra_id, requisito_id) do update set aplica = excluded.aplica;

  -- Si un criterio deja de ser publicable, en obras reales deja de aplicar.
  update public.cumplimiento_requisito c set aplica = false
  from public.requisitos r
  where c.obra_id = o.id and r.id = c.requisito_id and not r.publicable and not coalesce(demo, false);
end $$;

-- Volver a sincronizar todas las obras cuando cambia la publicación de un criterio.
create or replace function public.resincronizar_todas_las_obras() returns int
language plpgsql security definer set search_path = public as $$
declare n int := 0; o record;
begin
  for o in select id from public.obras where deleted_at is null loop
    perform public.sincronizar_requisitos_obra(o.id);
    n := n + 1;
  end loop;
  return n;
end $$;
revoke execute on function public.resincronizar_todas_las_obras() from authenticated;

-- El catálogo v0.5 no trae periodicidad para todos los criterios.
alter table public.requisitos alter column periodicidad drop not null;
