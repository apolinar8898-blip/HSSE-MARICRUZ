-- Catálogo v0.4: un criterio "PMG · SA" o "MG · SA" aplica solo si la obra
-- tiene el tamaño indicado Y declara la actividad. Una lista de tamaños vacía
-- con actividades significa "cualquier tamaño" (formato de semillas anteriores).
-- Sin tamaños ni actividades (reglas de la plataforma) no aplica a ninguna obra.
create or replace function public.requisito_aplica(
  aplicabilidad jsonb, clasif public.clasificacion_obra, actividades text[])
returns boolean language sql immutable as $$
  select
    (jsonb_array_length(coalesce(aplicabilidad->'actividades', '[]')) = 0
      or exists (select 1 from jsonb_array_elements_text(aplicabilidad->'actividades') a
                 where a = any(actividades)))
    and
    (case
      when jsonb_array_length(coalesce(aplicabilidad->'tamanos', '[]')) = 0 then
        jsonb_array_length(coalesce(aplicabilidad->'actividades', '[]')) > 0
      else (aplicabilidad->'tamanos') ? (case clasif when 'pequena' then 'P' when 'mediana' then 'M' else 'G' end)
    end)
$$;
