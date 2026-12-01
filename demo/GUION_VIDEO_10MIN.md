# Vídeo de 10 minutos · Meridiano: el sistema de principio a fin (1-dic-2026)

**Qué cuenta:** todo el proceso construido, en el orden en que funciona una semana, incluida la **ampliación de
cartera (W4)**, y en cada paso **qué problema resuelve**. Todo es real salvo lo marcado como [simulacro]; los datos son
sintéticos y los correos van a un buzón de pruebas.

**La idea que tiene que quedar:** hoy Meridiano pierde anunciantes sin verlo y solo actúa cuando hay un problema; el
sistema hace dos cosas cada semana, **retener** a quien se va a ir y **crecer** con quien está contento, con la IA
preparando y el comercial decidiendo, y lo mide todo.

---

## Escaleta (10:00)

| Minuto | Toma | Qué se ve | Qué soluciona |
|---|---|---|---|
| 0:00 – 0:50 | A | Diapositiva 6 (proceso objetivo) | Planteamiento: las tres fugas |
| 0:50 – 1:20 | B | Diapositiva 25 (arquitectura) | Las piezas |
| 1:20 – 2:10 | C | W0: la hoja entra en Supabase | Datos dispersos y sin revisar |
| 2:10 – 3:30 | D | W1 + motor en GitHub + decisión en Supabase | El abandono se ve tarde |
| 3:30 – 4:50 | E | **W4: ampliación de cartera** | Solo se actúa cuando hay un problema |
| 4:50 – 6:00 | F | Panel: por qué, texto de Claude, validador, corrección | Cada propuesta se escribe desde cero |
| 6:00 – 6:45 | G | Aprobar y enviar (W5) | No consta qué se envió ni quién lo aprobó |
| 6:45 – 7:45 | H | Cerrar como ganada con importe · baja · alerta (W2) | El seguimiento depende de la memoria |
| 7:45 – 8:40 | I | Panel de dirección | No se sabe qué funciona ni cuánto vende cada uno |
| 8:40 – 9:10 | J | Trazabilidad | Nada queda registrado |
| 9:10 – 10:00 | K | Diapositiva 6: cierre | Medido, supuesto y limitaciones |

Narración: unas 1.300 palabras, a ritmo tranquilo. Si una toma se alarga, se recorta la espera en el montaje, no la
explicación.

---

## Preparación (antes de grabar, en este orden)

1. n8n y ngrok arrancados; W0, W1, W2, W4 y W5 publicados (si publicaste el cambio de rechazos de W2, comprueba que el
   nodo se llama «Solo cierres»).
2. Supabase, SQL Editor:
   1. `limpiar_grabacion.sql` → seis ceros;
   2. `preparar_video_ampliacion.sql` → 0 (para que W4 cree las ampliaciones delante de la cámara);
   3. `cargar_simulacro.sql`.
3. Pestañas: diapositivas · hoja de Google · n8n (W0, W1, W4, W5, W2) · GitHub (Actions, `modelo_churn/puntuar.py`,
   `n8n/codigo/w1_validador.js`) · Supabase (Table Editor, SQL Editor con consultas guardadas, Database → Functions)
   · panel comercial · buzón demo · panel dirección.
4. Pantalla a 1080p, zoom 125 %, notificaciones desactivadas. Nada secreto en pantalla (ni «Configuración» de n8n, ni
   nodos con credenciales, ni «Settings» de Supabase o GitHub, ni «Database → Webhooks»).

**Orden de grabación:** C → D → E → F → G → H → I → J (cambian datos, van en orden). A, B y K se graban cuando quieras.
Si una toma de C a H sale mal: repite la preparación (paso 2) y vuelve a grabar desde C.

---

## Tomas con narración

### A · 0:00 – 0:50 · El problema · diapositiva 6
> «Meridiano es un medio digital para el público senior que vive de sus anunciantes, y cada año pierde casi un tercio.
> El problema tiene tres fugas: el abandono se detecta tarde, cuando el anunciante ya no renueva; no hay seguimiento;
> y no queda registro de nada. Además, solo se actúa cuando algo va mal: a los clientes contentos nadie les propone
> crecer. He construido un sistema que, cada semana, hace dos cosas: retener a quien se va a ir y crecer con quien está
> satisfecho. El sistema prepara, el comercial decide, y todo se mide. Os lo enseño funcionando, de principio a fin.»

Rótulo: «Datos sintéticos · correos desviados a un buzón de pruebas».

### B · 0:50 – 1:20 · Las piezas · diapositiva 25
> «Las piezas: una hoja de Google con los datos comerciales; n8n, que orquesta los flujos; un modelo de abandono que
> corre en GitHub; Claude, que redacta; Supabase, la base de datos donde viven las reglas; Lovable, el panel; y Gmail,
> que envía. Cada pieza deja su resultado en la base de datos y eso pone en marcha la siguiente.»

### C · 1:20 – 2:10 · Los datos entran solos · W0
**Pantalla:** la hoja (pestañas) → n8n, W0 → Ejecutar → nodos en verde → «Resumen de la carga» → Supabase,
`dim_clientes`.
> «Todo empieza con los datos: clientes, campañas, facturas, contactos y oportunidades. Cada lunes por la noche W0 los
> lee, valida tipos, claves y referencias, y los carga. Si una fila está mal, la rechaza y avisa al responsable; si
> falla más del 5 %, se para y no carga nada. Y si la carga no fue correcta, ningún otro flujo arranca: mejor parar que
> trabajar con datos malos.»

Rótulo: «Hoy: datos dispersos en Excel → Ahora: una carga validada cada semana».

### D · 2:10 – 3:30 · Retener: el modelo elige a quién llamar · W1 + motor
**Pantalla:** n8n, W1 → Ejecutar → GitHub Actions arrancando → (corte en el montaje) → ejecución en verde → registro,
«Cuadro de mando» → Supabase, consulta de la decisión del modelo.
> «Primer movimiento: retener. Cada martes, W1 lanza el modelo de abandono en GitHub. Es una regresión logística que
> puntúa a todos los anunciantes con su historia: cuánto tiempo llevan sin contacto, cómo evoluciona su facturación,
> si han cambiado de interlocutor. Lo evalué en fechas que no intervinieron en el entrenamiento: AUC de 0,883, frente
> a 0,731 de la mejor regla sencilla. Pero no elige solo por riesgo: calcula el valor de actuar, probabilidad por lo
> que factura la cuenta, y se queda con las doce que más compensan, cuatro por comercial. Unas cuantas se reservan
> como grupo de control, sin acción, para poder medir el efecto. Aquí está la decisión, cuenta por cuenta.»

Rótulo: «Hoy: el abandono se ve cuando ya no renueva → Ahora: aviso semanal y priorizado».

### E · 3:30 – 4:50 · Crecer: ampliación de cartera · W4
**Pantalla:** n8n, W4 → lienzo (señalar «Supabase: preparar propuestas» → «Claude» → «Validador del lunes») →
Ejecutar → nodos en verde → Supabase, Database → Functions → `preparar_lunes` (o `reglas_ampliacion.sql` en GitHub),
desplazándose hasta el bloque «1b. Ampliación de cartera» → panel comercial: las nuevas propuestas «Ampliación» → abrir
una: la justificación y la ficha.
> «Segundo movimiento: crecer. Cada lunes, W4 busca entre los clientes que están bien una oportunidad de venderles más.
> Las reglas están en la base de datos, no en el flujo: un cliente es candidato si ha tenido campaña en los últimos seis
> meses, si su facturación no cae, si no ha recibido otra propuesta en tres meses y si no está en el plan de
> retención, para que nadie reciba dos mensajes descoordinados. Para cada uno elige el producto que más han contratado
> los anunciantes de su mismo sector en el último año, que él todavía no tiene, disponible el mes que viene y con
> plazas libres. Dos por comercial, los de más facturación. Claude redacta la propuesta y el validador la revisa. Y el
> comercial la recibe con su porqué: "ocho de quince anunciantes de su sector lo contrataron".»

Rótulo: «Hoy: solo se actúa cuando hay un problema → Ahora: cada lunes, una oferta para los clientes que están bien».

### F · 4:50 – 6:00 · La IA redacta, el validador controla, el comercial corrige
**Pantalla:** panel comercial → una propuesta de riesgo → «Por qué está aquí» → texto de Claude → GitHub,
`w1_validador.js` (primeras líneas) → volver al panel: corregir una frase → Guardar → «Ver versiones».
> «Cada propuesta, de retención o de ampliación, llega al comercial con el motivo, la ficha de la cuenta y un texto
> redactado por Claude. La IA solo redacta. Antes de guardar, un validador lo revisa: si el texto trae una cifra que
> no está en los datos, un descuento o menciona que el cliente está en riesgo, se descarta y queda la plantilla. El
> comercial tiene la última palabra: corrijo una frase y queda guardada cada versión, la de la IA y la mía, con mi
> nombre.»

Rótulo: «Hoy: cada propuesta se escribe desde cero → Ahora: redactada con datos, controlada y corregible».

### G · 6:00 – 6:45 · Aprobar y enviar · W5
**Pantalla:** la ampliación → **Aceptar y enviar** → «En seguimiento» → buzón demo: el correo → n8n, W5: la ejecución
en verde.
> «Nada sale sin aprobación. Al aceptar, W5 reserva el envío, para que no pueda salir dos veces, y envía exactamente el
> texto aprobado. Si el contacto no ha dado su consentimiento o se ha dado de baja, la base de datos no deja enviarlo.»

Rótulo: «Hoy: no consta qué se envió ni quién lo aprobó → Ahora: se envía lo aprobado y queda registrado».

### H · 6:45 – 7:45 · Seguimiento, cierre, baja y alerta
**Pantalla:** en la ampliación enviada: «Registrar respuesta» → «Cerrar» → Ganada → importe relleno → cambiarlo →
cerrar → contador «Ganadas» → otra propuesta: «Dar de baja» → pasa a «Cerradas o rechazadas» → una cuenta clave de
riesgo: aprobar llamada → cerrar como «Perdido» → buzón: alerta a dirección.
> «El sistema avisa cuándo toca el seguimiento, y el cierre es obligatorio: hay que decir qué pasó. Si se gana, el
> importe se rellena con el de la propuesta y el comercial lo ajusta si el pedido fue distinto. En las cuentas en
> riesgo confirma además si el diagnóstico era correcto: ese dato es el que dice si el modelo acierta. Si un contacto
> pide la baja, sus propuestas se cierran solas. Y si se pierde una cuenta clave, dirección recibe el aviso en el
> momento.»

Rótulo: «Hoy: el seguimiento depende de la memoria → Ahora: avisos, cierre obligatorio y alertas».

### I · 7:45 – 8:40 · El panel de dirección
**Pantalla:** panel dirección → resumen del equipo (facturación aprobada y ganada) → «Qué mejorar» → embudo → por
comercial → «Resultado de las acciones» [simulacro].
> «Dirección no ve clientes: ve cómo trabaja el equipo. La venta que acabo de cerrar ya suma en la facturación ganada.
> El sistema le dice qué conviene cambiar, con reglas fijas: propuestas sin decidir desde hace días, cuentas que se
> quedan sin plaza, comerciales que se separan de la media. Y aquí se medirá el efecto real: cuentas con acción frente
> al grupo de control. Lo que veis ahora es un simulacro, porque el efecto necesita 210 días para medirse.»

Rótulo: «Hoy: no se sabe qué funciona → Ahora: medición semanal y frente a un grupo de control».

### J · 8:40 – 9:10 · Todo queda registrado
**Pantalla:** Supabase, SQL Editor → consulta de trazabilidad → Run.
> «Y todo lo que acabáis de ver está registrado: quién lo hizo, cuándo, qué cambió y el importe. El panel no puede
> escribir en las tablas: solo a través de una función que lo registra en la misma operación.»

Rótulo: «Hoy: nada queda registrado → Ahora: trazabilidad completa».

### K · 9:10 – 10:00 · Cierre · diapositiva 6
> «Resumo lo que resuelve: los datos entran validados; el sistema detecta a tiempo quién se va y propone crecer a quien
> está contento; la IA redacta con control; el comercial decide; se envía lo aprobado; cada propuesta termina con un
> resultado; dirección lo mide; y todo queda registrado.
> Lo medido: el modelo sabe dónde mirar. Lo supuesto: cuántas cuentas salva o hace crecer una acción; lo dirá el grupo
> de control en un piloto de dos trimestres. Las limitaciones: los datos son sintéticos, son pocos anunciantes y n8n
> sigue en local. Es un sistema que funciona hoy, de punta a punta, y que está preparado para medir su propio efecto.»

---

## Consultas guardadas para el vídeo

**Decisión del modelo (toma D)**
```sql
select razon_social, banda_riesgo, round(prob_abandono * 100) as prob_abandono_pct,
       facturacion_en_riesgo, round(valor_esperado_accion) as valor_esperado, motivo_principal
from propuestas
where etiqueta = 'riesgo' and fecha_corte = '2026-11-23'
order by valor_esperado_accion desc;
```

**Ampliaciones creadas por W4 (toma E, opcional)**
```sql
select razon_social, comercial_nombre, producto_sugerido_nombre, importe_propuesto_eur, justificacion
from propuestas
where etiqueta = 'ampliacion' and fecha_corte = date_trunc('week', now() at time zone 'Europe/Madrid')::date
order by comercial_nombre;
```

**Trazabilidad (toma J)**
```sql
select to_char(e.creado_en at time zone 'Europe/Madrid', 'HH24:MI') as hora,
       coalesce(p.razon_social, p.id_lead) as empresa, e.accion, e.usuario as quien,
       e.estado_antes || ' → ' || e.estado_despues as cambio,
       coalesce(e.datos ->> 'importe_ganado_eur', e.datos ->> 'desenlace', e.datos ->> 'motivo') as detalle
from eventos_propuesta e join propuestas p on p.id = e.propuesta_id
where e.creado_en >= current_date and e.usuario not in ('motor', 'n8n · lunes')
order by e.creado_en
limit 20;
```

## Comprobaciones antes de dar el vídeo por bueno

- Dura entre 9:30 y 10:15.
- Se ven los dos movimientos (retener y crecer) y cada rótulo «Hoy → Ahora».
- No aparece ninguna clave, token, URL del túnel ni pantalla de configuración.
- El bloque «Resultado de las acciones» lleva el rótulo [simulacro].
- No se dice que el sistema «salva» o «hace crecer» un porcentaje: es lo que medirá el piloto.

## Al terminar

`demo/salida/borrar_simulacro.sql` y, cuando todo esté cerrado, la auditoría final con W7.
