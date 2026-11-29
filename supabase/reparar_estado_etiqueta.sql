-- =====================================================================================================================
-- Reparación: el motor (W1) falla con «Could not find the table 'public.estado_etiqueta' in the schema cache» (29-nov-2026)
-- Ejecutar en el SQL Editor de Supabase, entero. Se puede repetir y no borra nada.
--   · Si la tabla no existe, la crea igual que schema.sql (con su seguridad por fila: solo dirección la lee).
--   · Si existe, no la toca.
--   · En los dos casos pide a la API de Supabase que vuelva a leer el esquema (es lo que suele faltar tras varios cambios).
-- =====================================================================================================================

-- 0. Diagnóstico: ¿existe la tabla? (true = existe y el fallo era la caché de la API)
select to_regclass('public.estado_etiqueta') is not null as existia_antes;

create table if not exists estado_etiqueta (
  fecha_corte      date primary key,
  etiqueta_vigente text not null,
  estado           text,
  casos            int,
  acuerdo          numeric,
  calculado_en     timestamptz not null default now()
);
alter table estado_etiqueta enable row level security;
drop policy if exists etiqueta_ver on estado_etiqueta;
create policy etiqueta_ver on estado_etiqueta for select to authenticated using (es_direccion());

-- La API vuelve a leer el esquema
notify pgrst, 'reload schema';

-- Comprobación (debe devolver: true, true)
select to_regclass('public.estado_etiqueta') is not null as tabla,
       exists (select 1 from pg_policies where tablename = 'estado_etiqueta' and policyname = 'etiqueta_ver') as politica;
