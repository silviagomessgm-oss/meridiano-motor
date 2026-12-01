-- =====================================================================================================================
-- Meridiano · Preparar la toma de AMPLIACIÓN (W4) para el vídeo (1-dic-2026)
-- W4 no repite las ampliaciones de un lunes si ya existen (es idempotente). Para que en el vídeo se vea a W4 crearlas
-- desde cero, este script borra las propuestas de AMPLIACIÓN del lunes de esta semana (el que usa W4 al ejecutarlo a
-- mano), con sus eventos y versiones de texto. No toca las de riesgo, los leads ni ninguna otra semana.
-- Ejecutar en el SQL Editor de Supabase, entero, DESPUÉS de limpiar_grabacion.sql y ANTES de ejecutar W4.
-- Se puede repetir. Lo que borra no se puede deshacer, pero W4 lo vuelve a crear igual.
-- =====================================================================================================================

-- 0. Vista previa (no cambia nada): lunes que usará W4 y propuestas de ampliación que se borrarán
select date_trunc('week', now() at time zone 'Europe/Madrid')::date as lunes_de_w4,
       (select count(*) from propuestas where etiqueta = 'ampliacion'
          and fecha_corte = date_trunc('week', now() at time zone 'Europe/Madrid')::date) as ampliaciones_a_borrar;

-- 1. Borrar las ampliaciones de ese lunes, con su historial
delete from eventos_propuesta
where propuesta_id in (select id from propuestas where etiqueta = 'ampliacion'
                         and fecha_corte = date_trunc('week', now() at time zone 'Europe/Madrid')::date);
delete from material_versiones
where propuesta_id in (select id from propuestas where etiqueta = 'ampliacion'
                         and fecha_corte = date_trunc('week', now() at time zone 'Europe/Madrid')::date);
delete from propuestas
where etiqueta = 'ampliacion' and fecha_corte = date_trunc('week', now() at time zone 'Europe/Madrid')::date;

-- 2. Comprobación (debe devolver 0)
select count(*) as ampliaciones_del_lunes from propuestas
where etiqueta = 'ampliacion' and fecha_corte = date_trunc('week', now() at time zone 'Europe/Madrid')::date;
