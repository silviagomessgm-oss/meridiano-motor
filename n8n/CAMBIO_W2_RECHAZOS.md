# W2 · Aviso a dirección al rechazar una cuenta clave o marcada para dirección (29-nov-2026)

Cambio en el flujo **Meridiano · W2 Alertas de cierre** ya desplegado. Son tres cambios dentro de n8n; no hay que
importar nada ni tocar credenciales, Supabase ni Lovable.

1. Nodo **«Solo cierres»** → borrar todo el código y pegar el bloque A.
2. Nodo **«Supabase: propuesta cerrada»** → en la URL, añadir `,motivo_rechazo` al final (después de `facturacion_en_riesgo`).
3. Nodo **«Alertas de cierre»** → borrar todo el código y pegar el bloque B.
4. Guardar y **publicar** W2.

Comprobación: rechazar en el panel una propuesta con «Cuenta clave» o «Escalar a dirección» → en el buzón demo llega
«Meridiano · propuesta rechazada en una cuenta clave: …» con el motivo del rechazo. Rechazar una propuesta normal no
envía nada, y los cierres siguen avisando igual que antes.

## Bloque A · Solo cierres

```javascript
// Webhook de base de datos de Supabase: { type, table, record } por cada fila nueva de eventos_propuesta.
// La traza ya está guardada en Supabase; aquí solo interesan los cierres y los rechazos, para avisar a dirección si procede.
return $('Evento registrado en Supabase').all()
  .map(i => i.json.body || i.json)
  .filter(b => b.table === 'eventos_propuesta' && b.type === 'INSERT' && b.record && ['cerrar', 'rechazar'].includes(b.record.accion))
  .map(b => ({ json: { propuesta_id: b.record.propuesta_id, accion: b.record.accion, usuario: b.record.usuario, fecha: b.record.creado_en } }));
```

## Bloque B · Alertas de cierre

```javascript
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
```
