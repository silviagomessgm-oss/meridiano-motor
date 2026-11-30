-- =====================================================================================================================
-- Reglas de la ampliación preventiva (nodo N3) · función preparar_lunes de Supabase
-- Extracto literal de supabase/esquema_desplegado.sql (la versión desplegada en Supabase), para entregarlo junto al
-- JSON de W4. W4 no contiene estas reglas: su nodo «Supabase: preparar propuestas» llama a
-- POST /rest/v1/rpc/preparar_lunes con { p_fecha } y recibe las propuestas ya creadas para redactarlas con Claude.
--
-- Reglas del bloque 1b (ampliación de cartera):
--   Candidato: campaña en los últimos 180 días · facturación de los últimos 6 meses >= 70 % de los 6 anteriores ·
--              sin propuestas en 90 días ni abiertas · fuera del plan de retención de los últimos 90 días.
--   Cuántos:   2 por comercial (p_ampliaciones_por_comercial), los de mayor facturación en 12 meses; idempotente.
--   Producto:  disponible el mes siguiente · no contratado por el cliente en 12 meses · con capacidad libre ·
--              el más contratado por su sector en 12 meses (empate: el de menor tarifa).
--   Salida:    correo, plazo de 14 días, importe = tarifa base, texto de plantilla que W4 pasa a Claude y al validador.
-- El bloque 1a prepara los leads nuevos (captación, fuera del alcance del TFP) y el 1c devuelve a W4 lo que debe
-- redactar Claude.
-- =====================================================================================================================

CREATE OR REPLACE FUNCTION public.preparar_lunes(p_fecha date, p_ampliaciones_por_comercial integer DEFAULT 2)
 RETURNS SETOF jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
declare
  v_mes_sig text := to_char(p_fecha + 30, 'YYYY-MM');
  v_num_mes int := extract(month from p_fecha + 30)::int;
begin
  perform set_config('meridiano.usuario', 'n8n · lunes', true);

  -- 1a. Leads nuevos
  insert into propuestas (fecha_corte, etiqueta, id_lead, comercial_asignado, comercial_nombre, razon_social, categoria,
                          accion_id, canal, id_contacto, id_producto_propuesto, producto_sugerido_nombre, importe_propuesto_eur,
                          fecha_limite, justificacion, ficha_cuenta, material_titulo, asunto_email, material_cuerpo, fuente_material)
  select p_fecha, 'lead_nuevo', l.id_lead, l.comercial_asignado, dc.nombre, l.razon_social, l.categoria,
         case when envia then 'presentacion_lead' else 'llamada_presentacion' end,
         case when envia then 'email' else 'llamada' end,
         ct.id_contacto, pr.id_producto, pr.nombre, pr.tarifa_base_eur, p_fecha + 7,
         'Lead ' || case l.origen when 'formulario_web' then 'del formulario web' else 'de puerta fría' end
           || ' dado de alta el ' || to_char(l.creado_en, 'DD/MM/YYYY')
           || case when envia then '' else '. Sin consentimiento o sin correo: primer contacto por teléfono' end || '.',
         concat_ws(E'\n',
           'Empresa: ' || l.razon_social || coalesce(' (' || l.categoria || ')', ''),
           'Contacto: ' || coalesce(ct.nombre, 'sin contacto') || coalesce(', ' || ct.cargo, ''),
           'Mensaje del lead: ' || nullif(btrim(l.mensaje), ''),
           'Producto de entrada propuesto: ' || pr.nombre || ' (' || pr.familia || ')',
           'Anunciantes de su sector que lo contrataron en el último año: ' || pr.n_sector),
         'Presentación de Meridiano',
         'Meridiano · ' || coalesce(pr.nombre, 'propuesta') || ' para ' || l.razon_social,
         case when envia then
           'Estimado/a ' || coalesce(split_part(ct.nombre, ' ', 1), '') || E':\n\nGracias por su interés en Meridiano, el medio de referencia para el público senior. '
           || 'Para empezar le proponemos ' || coalesce(pr.nombre, 'un formato de entrada') || ', el formato de entrada más elegido por los anunciantes de su sector. '
           || E'¿Le parece que lo comentemos en una llamada breve esta semana?\n\nUn saludo,\n' || dc.nombre
         else
           'Guion de llamada para ' || coalesce(ct.nombre, 'el contacto') || ' (' || l.razon_social || E'):\n'
           || E'1. Presentarse y agradecer el interés en Meridiano.\n'
           || '2. Preguntar por sus objetivos con el público senior.' || E'\n'
           || '3. Proponer ' || coalesce(pr.nombre, 'un formato de entrada') || E' como primer paso.\n'
           || '4. Pedir permiso para enviar información comercial por correo y registrarlo en el panel.'
         end,
         'plantilla'
  from leads l
  join dim_comercial dc on dc.id_comercial = l.comercial_asignado
  left join lateral (select * from contactos c where c.id_lead = l.id_lead order by principal desc, id_contacto limit 1) ct on true
  left join lateral (
    select d.id_producto, d.nombre, d.familia, d.tarifa_base_eur,
           count(distinct f.id_cliente) filter (where cl.categoria = l.categoria) as n_sector
    from dim_productos d
    left join fact_campanas f on f.id_producto = d.id_producto and f.fecha_emision >= p_fecha - 365 and f.fecha_emision < p_fecha
    left join dim_clientes cl on cl.id_cliente = f.id_cliente
    where d.es_producto_entrada
    group by d.id_producto, d.nombre, d.familia, d.tarifa_base_eur
    order by 5 desc, count(distinct f.id_cliente) desc, d.tarifa_base_eur
    limit 1) pr on true
  cross join lateral (select (l.consentimiento_comercial and coalesce(ct.email, '') <> '') as envia) x
  where l.estado = 'nuevo' and not exists (select 1 from propuestas p where p.id_lead = l.id_lead)
  on conflict do nothing;

  -- 1b. Ampliación de cartera: siguiente mejor oferta para clientes activos y sanos
  insert into propuestas (fecha_corte, etiqueta, id_cliente, comercial_asignado, comercial_nombre, orden_comercial, razon_social,
                          categoria, valor_cuenta, accion_id, canal, id_producto_propuesto, producto_sugerido_nombre,
                          importe_propuesto_eur, fecha_limite, justificacion, ficha_cuenta, material_titulo, asunto_email,
                          material_cuerpo, fuente_material)
  select p_fecha, 'ampliacion', c.id_cliente, c.comercial_asignado, dc.nombre, c.orden, c.razon_social, c.categoria, c.fac12,
         'propuesta_ampliacion', 'email', nb.id_producto, nb.nombre, nb.tarifa_base_eur, p_fecha + 14,
         'Cliente activo y estable que no ha contratado ' || nb.nombre || ' en el último año; ' || nb.n_sector || ' de '
           || c.activos_sector || ' anunciantes activos de su sector sí lo hicieron.',
         concat_ws(E'\n',
           'Empresa: ' || c.razon_social || ' (' || c.categoria || ')',
           'Contacto: ' || coalesce(ct.nombre, 'sin contacto') || coalesce(', ' || ct.cargo, ''),
           'Campañas emitidas en los últimos 12 meses: ' || c.n12,
           'Producto que más contrata: ' || c.principal,
           'Producto propuesto: ' || nb.nombre || ' (' || nb.familia || '), disponible el mes que viene',
           'Anunciantes de su sector que lo contrataron en el último año: ' || nb.n_sector || ' de ' || c.activos_sector),
         'Propuesta de ampliación: ' || nb.nombre,
         'Meridiano · una idea para sus próximas campañas',
         'Estimado/a ' || coalesce(split_part(ct.nombre, ' ', 1), 'cliente') || E':\n\nGracias por seguir confiando en Meridiano para llegar al público senior. '
           || 'Varios anunciantes de su sector están obteniendo buenos resultados con ' || nb.nombre
           || ', un formato que complementa bien lo que ya hace con ' || c.principal || '. '
           || E'¿Le parece que le presente el formato y las fechas disponibles en una reunión breve?\n\nUn saludo,\n' || dc.nombre,
         'plantilla'
  from (
    select cand.*, row_number() over (partition by cand.comercial_asignado order by cand.fac12 desc, cand.id_cliente) as orden
    from (
      select cl.id_cliente, cl.razon_social, cl.categoria, cl.comercial_asignado, a.fac12, a.n12,
             (select d.nombre from fact_campanas f2 join dim_productos d using (id_producto)
               where f2.id_cliente = cl.id_cliente and f2.fecha_emision >= p_fecha - 365 and f2.fecha_emision < p_fecha
               group by d.nombre order by count(*) desc, d.nombre limit 1) as principal,
             (select count(distinct f3.id_cliente) from fact_campanas f3 join dim_clientes c3 using (id_cliente)
               where c3.categoria = cl.categoria and f3.fecha_emision >= p_fecha - 365 and f3.fecha_emision < p_fecha) as activos_sector
      from dim_clientes cl
      join (select id_cliente,
                   sum(importe_eur) filter (where fecha_emision >= p_fecha - 365) as fac12,
                   count(distinct id_campana) filter (where fecha_emision >= p_fecha - 365) as n12,
                   coalesce(sum(importe_eur) filter (where fecha_emision >= p_fecha - 180), 0) as fac6,
                   coalesce(sum(importe_eur) filter (where fecha_emision >= p_fecha - 360 and fecha_emision < p_fecha - 180), 0) as fac6p,
                   max(fecha_emision) as ultima
            from fact_campanas where fecha_emision < p_fecha group by id_cliente) a using (id_cliente)
      where a.ultima >= p_fecha - 180 and a.fac6 >= 0.7 * a.fac6p
        and not exists (select 1 from propuestas p where p.id_cliente = cl.id_cliente
                        and (p.fecha_corte >= p_fecha - 90 or p.estado_tarea <> 'cerrada'))
        and not exists (select 1 from asignaciones_ciclo s where s.id_cliente = cl.id_cliente and s.fecha_corte >= p_fecha - 90)
    ) cand
    where exists (select 1 from fact_campanas f where f.id_cliente = cand.id_cliente)
  ) c
  join dim_comercial dc on dc.id_comercial = c.comercial_asignado
  cross join lateral (
    select d.id_producto, d.nombre, d.familia, d.tarifa_base_eur, count(distinct f.id_cliente) as n_sector
    from dim_productos d
    join fact_campanas f on f.id_producto = d.id_producto and f.fecha_emision >= p_fecha - 365 and f.fecha_emision < p_fecha
    join dim_clientes cl2 on cl2.id_cliente = f.id_cliente and cl2.categoria = c.categoria
    where (',' || replace(d.meses_disponible, ' ', '') || ',') like '%,' || v_num_mes || ',%'
      and not exists (select 1 from fact_campanas f2 where f2.id_cliente = c.id_cliente and f2.id_producto = d.id_producto
                      and f2.fecha_emision >= p_fecha - 365)
      and (select count(*) from fact_campanas f4 where f4.id_producto = d.id_producto and f4.mes_emision = v_mes_sig)
          < coalesce(d.capacidad_mensual, 0)
    group by d.id_producto, d.nombre, d.familia, d.tarifa_base_eur
    order by 5 desc, d.tarifa_base_eur
    limit 1) nb
  left join lateral (select * from contactos ct where ct.id_cliente = c.id_cliente order by principal desc, id_contacto limit 1) ct on true
  where c.orden <= p_ampliaciones_por_comercial
    -- idempotente: si el lunes ya preparó las ampliaciones de este comercial, no añade más al volver a ejecutarlo
    and not exists (select 1 from propuestas e where e.fecha_corte = p_fecha and e.etiqueta = 'ampliacion'
                    and e.comercial_asignado = c.comercial_asignado)
  on conflict do nothing;

  -- 1c. Lo que n8n tiene que pasar por Claude: propuestas del lunes sin texto de la IA (plantilla o IA descartada en un
  --     intento anterior) y sin tocar por el comercial. Volver a ejecutar W4 reintenta solo esas.
  return query
  select jsonb_build_object(
    'id', p.id, 'fecha_corte', p.fecha_corte, 'etiqueta', p.etiqueta, 'canal', p.canal,
    'id_cliente', p.id_cliente, 'id_lead', p.id_lead, 'razon_social', p.razon_social,
    'comercial_asignado', p.comercial_asignado, 'comercial_nombre', p.comercial_nombre, 'correo_comercial', dc.correo,
    'material_cuerpo', p.material_cuerpo,
    'contexto_ia',
      case p.etiqueta when 'lead_nuevo' then 'Tipo: primer contacto con un lead nuevo. '
                      else 'Tipo: propuesta de ampliación a un cliente actual satisfecho. ' end
      || case p.canal when 'email' then 'Formato: correo breve al contacto, que termine proponiendo una llamada o reunión. '
                      else 'Formato: guion de llamada en 4 pasos para el comercial, que termine pidiendo permiso para enviar información por correo. ' end
      || 'Firma: ' || p.comercial_nombre || E'.\n' || p.ficha_cuenta || E'\n' || p.justificacion)
  from propuestas p join dim_comercial dc on dc.id_comercial = p.comercial_asignado
  where p.fecha_corte = p_fecha and p.etiqueta in ('lead_nuevo', 'ampliacion')
    and coalesce(p.fuente_material, '') <> 'llm' and p.estado = 'pendiente_aprobacion' and p.material_editado is null
  order by p.comercial_asignado, p.etiqueta, p.id;
end $function$;

