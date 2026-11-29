# Guion de la defensa · Meridiano: demostración en directo del sistema construido (v4, 29-nov-2026)

**Enfoque:** el trabajo consiste en construir algo que funcione, así que la defensa es una **demostración en directo**,
compartiendo pantalla, sin vídeos. Las diapositivas solo enmarcan al principio y cierran al final; las de diseño
(nodos, SDD, backlog, auditorías) quedan como anexo para las preguntas.

Duración: unos 22 minutos. ✂ = recortable si el tiempo es menor.
En cada paso se enseña **qué hace** el sistema (el resultado, en el panel o en el buzón) y **cómo lo hace** (la pieza que
lo resuelve: el flujo de n8n, la tabla o la regla de Supabase, el código en GitHub), en 20–30 segundos.

**Para ensayar:** cada paso tiene **qué haces**, **qué dices**, **cómo está hecho** y **qué demuestra**. Si te quedas en
blanco, di solo «qué demuestra» y pasa al siguiente.

---

## Preparación

**La víspera**
1. Ensayo completo en directo, de principio a fin, a la misma hora del día que la defensa.
2. Capturas de reserva (por si algo no responde): lienzos de W0, W1, W2 y W5; el cuadro de mando del motor en GitHub;
   el correo de envío y la alerta en el buzón; el panel de dirección; la consulta de trazabilidad.

**30 minutos antes**
1. Arranca n8n en local y el túnel ngrok. Comprueba que W0, W1, W2 y W5 están publicados y activos.
2. En Supabase: `limpiar_grabacion.sql` (seis ceros) y `cargar_simulacro.sql`.
3. Abre el buzón demo (meridiano.pres@gmail.com).
4. Elige en el panel del comercial una **ampliación** (para aprobar y ganar) y otra propuesta con contacto `.example`
   (para la baja).

**Montaje de pantalla**
1. Comparte la **pantalla entera**, no una ventana, para saltar entre aplicaciones sin volver a compartir.
2. Un navegador con las pestañas en el orden de uso:
   diapositivas · hoja de Google · n8n (W0, W1, W5, W2) · GitHub (Actions, `modelo_churn/puntuar.py` y
   `n8n/codigo/w1_validador.js`) · panel **comercial** · buzón demo · panel **dirección** (otra ventana o perfil) ·
   Supabase (Table Editor y SQL Editor con las consultas guardadas).
3. Zoom del navegador al 125 % y letra grande en el SQL Editor.
4. Notificaciones en silencio; cierra el correo personal y la mensajería.
5. **Nada secreto en pantalla:** en n8n no abras «Configuración» ni los nodos con credenciales (Claude, GitHub,
   Supabase, Gmail); en Supabase no abras «Project Settings → API» ni «Database → Webhooks»; en GitHub no abras
   «Settings».
6. **Horas a evitar:** n8n tiene tareas programadas los lunes (7:00, 8:15 y 21:00) y los martes (7:00). No arranques
   n8n a esas horas, para que no se lance nada por su cuenta antes de la defensa.
7. El guion, en el móvil o en una segunda pantalla: en la compartida no lo pueden ver.

---

## 0 · Encuadre (2 min) · diapositivas 1, 6 y 25

**Diapositiva 1 · Portada (20 s)**
> «Meridiano es un medio digital ficticio para el público senior que vive de sus anunciantes y pierde casi un tercio
> cada año. He construido un sistema que detecta a tiempo qué anunciantes se van y ayuda al equipo comercial a
> actuar. No os voy a contar cómo lo diseñé: os lo voy a enseñar funcionando, en directo. Los datos y contactos son
> ficticios.»

**Diapositiva 6 · Proceso objetivo (50 s)**
> «Este es el proceso que vais a ver, en este orden: el sistema detecta y prepara, el comercial decide (la única
> casilla oscura: nada sale sin su aprobación), el sistema envía y sigue, y al cerrar se mide.»

**Diapositiva 25 · Arquitectura (50 s)**
> «Las piezas: la hoja de Google con los datos; n8n, que orquesta los flujos; el modelo de abandono, que corre en
> GitHub; Claude, que redacta; Supabase, la base de datos donde viven las reglas; Lovable, el panel; y Gmail, que
> envía. Cada pieza deja su resultado en Supabase y eso pone en marcha la siguiente.»

Transición: «Empiezo por donde empieza la semana: los datos.»

---

## 1 · Demostración en directo (17 min)

### Paso 1 · Los datos entran solos · N1 · W0 (≈ 1,5 min)
- **Haces:** hoja de Google (recorre las pestañas) → n8n, W0 → **Ejecutar** → los nodos se ponen en verde → abre
  «Resumen de la carga».
- **Dices:** «Cada lunes por la noche, W0 lee la hoja, comprueba tipos, claves y referencias, y carga en la base de
  datos. Si una fila está mal, la rechaza y avisa; si falla más del 5 %, se para y no carga nada.»
- **Cómo está hecho:** el propio lienzo: «leer → preparar y validar → cargar por lotes → registrar → avisar». En
  Supabase, Table Editor → `fact_campanas`: «aquí están, ya en tablas».
- **Demuestra:** **los datos llegan validados y sin intervención manual; con datos malos el sistema se para.**

### Paso 2 · El modelo elige las cuentas · N2 · W1 + GitHub (≈ 3 min)
- **Haces:** n8n, W1 → **Ejecutar** → GitHub, Actions → la ejecución del motor que acaba de empezar.
- **Mientras el motor trabaja (≈ 1–2 min), enseña el cómo:** en GitHub, `modelo_churn/puntuar.py`: «este es el modelo
  que se ejecuta cada martes, una regresión logística; usa recencia, frecuencia, inversión y señales como el cambio de
  interlocutor».
- **Cuando termine:** el paso «Ciclo semanal» → busca «Cuadro de mando» en el registro (propuestas de la semana,
  aplazadas, grupo de control) → Supabase, la consulta de la decisión del modelo.
- **Dices:** «No elige solo por riesgo: calcula el valor esperado de actuar, probabilidad por valor de la cuenta, y se
  queda con las doce que más compensan, cuatro por comercial. Unas cuantas se reservan como grupo de control, sin
  acción, para medir el efecto. Aquí está la decisión, cuenta por cuenta.»
- **Demuestra:** **el modelo corre de verdad y su decisión queda guardada y explicada.**
- Si preguntan por la calidad: AUC 0,883 en fechas que no vio, frente a 0,731 de la mejor regla sencilla.

### Paso 3 · La IA redacta y un validador la controla · N4 (≈ 1,5 min)
- **Haces:** vuelve a n8n, W1 terminado en verde → panel del comercial → la lista de la semana → abre una propuesta
  de riesgo → «Por qué está aquí» → el texto de Claude.
- **Dices:** «W1 ha pedido a Claude el texto de cada propuesta. Antes de guardarlo, un validador lo revisa: si trae
  una cifra que no está en los datos, un descuento o menciona el riesgo de abandono, se descarta y queda la plantilla.»
- **Cómo está hecho:** en el lienzo de W1, «Claude: redactar material» → «Validador (sensor Govern)»; en GitHub, las
  primeras líneas de `n8n/codigo/w1_validador.js`. No abras el nodo de Claude (lleva la credencial).
- **Demuestra:** **la IA solo redacta, y lo que redacta pasa un control automático.**

### Paso 4 · El comercial decide · N5 (≈ 1 min)
- **Haces:** corrige una frase → Guardar → «Ver versiones».
- **Dices:** «El comercial tiene la última palabra, y cada versión queda guardada con su autor.»
- **Cómo está hecho:** Supabase → `material_versiones` (la fila de Claude y la tuya) → Database → Functions →
  `accion_panel`: «el panel no escribe en las tablas: solo puede llamar a esta función, que comprueba permisos y deja
  la traza».
- **Demuestra:** **la decisión es humana y ninguna corrección se pierde.**

### Paso 5 · Se envía exactamente lo aprobado · N6 · W5 (≈ 1 min)
- **Haces:** en la ampliación elegida, **Aceptar y enviar** → «Enviando» → «En seguimiento» → buzón demo: el correo.
- **Dices:** «Al aprobar, W5 envía en segundos, con exactamente el texto aprobado. Sin consentimiento o con baja, la
  base de datos no deja enviarlo. En la demo, los correos van a un buzón de pruebas.»
- **Cómo está hecho:** lienzo de W5 y su última ejecución en verde: «aviso de Supabase → reservar el envío (así no
  puede salir dos veces) → Gmail → registrar el envío».
- **Demuestra:** **nada sale sin aprobación y lo enviado coincide con lo aprobado.**

### Paso 6 · Seguimiento y cierre con resultado e importe · N7–N8 (≈ 1,5 min)
- **Haces:** en esa ampliación: «Registrar respuesta» → «Cerrar» → Ganada → el importe aparece relleno → lo cambias →
  cerrar. El contador «Ganadas» sube.
- **Dices:** «El sistema avisa cuándo toca el seguimiento. Para cerrar hay que indicar el resultado; si se gana, el
  importe se rellena con el de la propuesta y se ajusta si el pedido fue distinto. En las cuentas en riesgo, el
  comercial confirma además si el diagnóstico era correcto: es el dato que dice si el modelo acierta.»
- **Cómo está hecho:** Supabase → la fila en `propuestas`: `desenlace`, `importe_ganado_eur`, `importe_ganado_origen`.
  «Sin resultado, la base de datos no deja cerrar: lo impone una regla, no la pantalla.»
- **Demuestra:** **cada propuesta termina con un resultado medible, que vuelve al modelo.**

### Paso 7 · Baja de un contacto (≈ 40 s) ✂
- **Haces:** otra propuesta → «Dar de baja» → pasa a «Cerradas o rechazadas» con el distintivo de baja.
- **Dices:** «Si un contacto pide la baja, sus propuestas abiertas se cierran solas y no se le vuelve a proponer nada.»
- **Cómo está hecho:** Table Editor → `exclusiones`: el correo dado de baja; al insertarse, una regla cierra sus
  propuestas e impide crear nuevas.
- **Demuestra:** **la baja se cumple automáticamente.**

### Paso 8 · Alerta a dirección · W2 (≈ 1 min)
- **Haces:** una propuesta de riesgo con «Cuenta clave» o «Escalar a dirección» → Aprobar llamada → Cerrar como
  «Perdido» con motivo y diagnóstico → buzón demo: la alerta.
- **Dices:** «Si se pierde una cuenta clave, dirección recibe el aviso en el momento, con el motivo.»
- **Cómo está hecho:** lienzo de W2 y su ejecución: «cada acción registrada en Supabase avisa a este flujo; filtra los
  cierres, lee la propuesta y decide si avisar».
- **Demuestra:** **lo importante llega a dirección sin que nadie tenga que avisar.**

### Paso 9 · El panel de dirección · N9 (≈ 1,5 min)
- **Haces:** ventana de dirección → resumen del equipo (facturación aprobada y ganada) → «Qué mejorar» → embudo → por
  comercial.
- **Dices:** «Dirección no ve clientes: ve cómo trabaja el equipo. La venta que acabo de cerrar ya suma aquí, y el
  sistema le dice qué conviene cambiar.» Lee un aviso en voz alta.
- **Cómo está hecho:** Supabase, vistas `equipo_semana` y `recomendaciones_direccion`: «el panel no calcula nada; lee
  estas vistas, y los avisos son reglas fijas, no opiniones de la IA».
- **Demuestra:** **el resultado se mide solo y se convierte en decisiones de gestión.**

### Paso 10 · Todo queda registrado (≈ 1 min)
- **Haces:** SQL Editor → la consulta de trazabilidad guardada (y la de versiones si da tiempo).
- **Dices:** «Todo lo que acabamos de hacer está aquí: quién, cuándo, qué cambió y con qué detalle. El panel solo puede
  escribir a través de una función que lo registra en la misma operación.»
- **Cómo está hecho:** es la tabla `eventos_propuesta`, cruzada con `propuestas` para mostrar la empresa.
- **Demuestra:** **trazabilidad completa y no manipulable desde la pantalla.**

### Paso 11 · Cuando algo falla, avisa (≈ 40 s) ✂
- **Haces:** buzón demo → el correo «el ciclo semanal de retención ha fallado» del 29-nov → lienzo de W1, la rama
  «Solo si falla el motor».
- **Dices:** «Un sistema que funciona también tiene que avisar cuando no funciona. Cuando el motor falló, el flujo se
  detuvo, no publicó nada a medias y dirección recibió el motivo y el enlace. Además, W9 avisa de un error en
  cualquier flujo.»
- **Demuestra:** **el sistema no falla en silencio: es operable.**

---

## 2 · Cierre (2 min) · diapositiva 6 (o 7 para las cifras)

> «Resumo lo que habéis visto funcionando en directo: los datos entran validados, el modelo elige las cuentas, la IA
> redacta con control, el comercial decide, se envía lo aprobado, se cierra con resultado e importe, dirección lo mide y
> todo queda registrado.
>
> Separo lo medido de lo supuesto. Medido: el modelo sabe dónde mirar, con un AUC de 0,883 en fechas que no vio.
> Supuesto: cuántas cuentas salva una acción; por eso el sistema reserva un grupo de control, y un piloto de dos
> trimestres dirá en julio de 2027 si actuar compensa. Con cinco anunciantes más al año, la inversión se recupera en
> abril de 2027.
>
> Limitaciones: datos sintéticos, pocos anunciantes, el grupo de control solo en riesgo medio, n8n todavía en local y
> el tratamiento de contactos sin relación previa pendiente de validación legal.
>
> Es un sistema que funciona hoy, de punta a punta, y preparado para medir su propio efecto. Gracias.»

---

## Si algo falla en directo

| Falla | Qué haces |
|---|---|
| W0 o W1 en rojo | Abre la ejecución, lee el error en voz alta («así es como lo diagnostico») y enseña la captura de la ejecución correcta. Sigue con el paso siguiente |
| El motor tarda más de 3 minutos | Sigue con los pasos 4 y 5 usando la ampliación (no depende del motor) y vuelve al cuadro de mando después |
| Al aprobar, se queda en «Enviando» | El túnel no responde. Enseña la captura del correo enviado y sigue |
| No llega la alerta | Enseña la ejecución de W2 en n8n y la captura de la alerta |
| Lovable o Supabase no cargan | Capturas del panel y de la consulta |

No intentes arreglar nada en directo más de 30 segundos. Que algo falle y lo expliques con calma también demuestra que
el sistema es operable.

## Preguntas probables (respuestas cortas)

| Pregunta | Respuesta |
|---|---|
| ¿Esto funciona de verdad o es un prototipo? | Funciona de punta a punta con datos sintéticos: lo habéis visto cargar, calcular, redactar, enviar, cerrar y medir en directo. Solo n8n está en local durante el piloto; su paso a la nube está documentado. |
| ¿Por qué no envía la IA sola? | La relación con el anunciante es del comercial y un error cuesta caro. La IA prepara; la persona decide. |
| ¿Cómo sabe que el modelo funciona? | Evaluado con fechas que no vio: AUC 0,883 frente a 0,731; acierta el 92 % del 25 % de más riesgo. Y cada cierre lo vuelve a comprobar. |
| ¿Y si el modelo empieza a fallar? | Si en 30 cierres el acuerdo con el comercial baja del 70 %, el sistema vuelve solo a la regla simple. |
| ¿Cómo evita que la IA invente? | Un validador revisa cada texto antes de guardarlo; si no pasa, queda la plantilla. |
| ¿Cómo lo ha probado? | Con pruebas automáticas en el repositorio (más de 140, sobre la base de datos y los flujos) y con un segundo modelo de IA que auditó el diseño y la solución. |
| ¿El retorno es real? | No, es un supuesto. Lo medirá el grupo de control en el piloto. |
| ¿Qué ha hecho la IA y qué usted? | Claude Code me ayudó a construir; yo tomé las decisiones de diseño, elegí el modelo y validé las pruebas, y otro modelo auditó el resultado. |
| ¿Cómo puedo verlo yo? | El código, el esquema y los flujos están en el repositorio de GitHub, y puedo dar acceso al panel. |

Si no sabes la respuesta: «No lo he medido; sería lo siguiente que comprobaría en el piloto.»

## Plan de ensayo

1. **Día 1:** demo completa en directo leyendo el guion. Cronometra cada paso, sobre todo el 2 (el motor).
2. **Día 2:** repite sin leer, diciendo solo «qué demuestra»; recorta lo marcado con ✂ si te pasas.
3. **Día 3:** ensayo como el día de la defensa, compartiendo pantalla en una videollamada de prueba con alguien.
4. **El día:** repasa solo «qué demuestra», la tabla de fallos y la de preguntas.

Antes de cada ensayo: `limpiar_grabacion.sql`, para empezar siempre desde el mismo estado.

Memoriza la primera frase («Meridiano es un medio digital ficticio…») y la última («Es un sistema que funciona hoy,
de punta a punta… Gracias»). El resto lo sostiene la propia demostración.
