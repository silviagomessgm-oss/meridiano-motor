// Avisos a dirección:
//  · cierres: cuenta clave perdida, cuenta marcada para dirección no recuperada, pérdida por reclamación;
//  · rechazos: el comercial descarta actuar sobre una cuenta clave o marcada para dirección.
const eventos = $('Solo cierres').all().map(i => i.json);
return $input.all().map((it, k) => {
  const r = ((it.json || {}).body || [])[0];
  if (!r) return null;
  const ev = eventos[k] || {};
  const quien = ev.usuario || 'Un comercial';
  const semana = String(r.fecha_corte).slice(0, 10);
  const motivos = [];
  if (ev.accion === 'rechazar') {
    if (r.cuenta_clave) motivos.push('propuesta rechazada en una cuenta clave');
    if (r.requiere_direccion) motivos.push('propuesta rechazada en una cuenta marcada para dirección');
    if (!motivos.length) return null;
    return { json: {
      asunto: `Meridiano · ${motivos.join(', ')}: ${r.razon_social}`,
      texto: `${quien} ha rechazado la propuesta de ${r.razon_social} (${r.id_cliente}), semana del ${semana}: no se actuará sobre esta cuenta esta semana.\n\n` +
        `Motivo del rechazo: ${r.motivo_rechazo || '—'}\nFacturación en riesgo: ${r.facturacion_en_riesgo ?? '—'} €\n\n` +
        `Si dirección no está de acuerdo, puede pedir al comercial que la reabra desde el panel. Aviso generado por: ${motivos.join('; ')}.`,
    } };
  }
  if (r.cuenta_clave && r.estado_confirmado_comercial === 'Perdido') motivos.push('cuenta clave perdida');
  if (r.requiere_direccion && r.estado_confirmado_comercial !== 'Activo') motivos.push('cuenta marcada para dirección sin recuperar');
  if (r.motivo_confirmado === 'servicio_reclamacion' && r.estado_confirmado_comercial === 'Perdido') motivos.push('pérdida por reclamación');
  if (!motivos.length) return null;
  return { json: {
    asunto: `Meridiano · ${motivos.join(', ')}: ${r.razon_social}`,
    texto: `${quien} ha cerrado la propuesta de ${r.razon_social} (${r.id_cliente}), semana del ${semana}.\n\n` +
      `Estado confirmado: ${r.estado_confirmado_comercial}\nMotivo confirmado: ${r.motivo_confirmado}\n` +
      `Diagnóstico del sistema correcto: ${r.diagnostico_correcto}\nFacturación en riesgo: ${r.facturacion_en_riesgo} €\n` +
      `Comentario: ${r.comentario_comercial || '—'}\n\nHistorial completo de la propuesta en el panel. Aviso generado por: ${motivos.join('; ')}.`,
  } };
}).filter(Boolean);
