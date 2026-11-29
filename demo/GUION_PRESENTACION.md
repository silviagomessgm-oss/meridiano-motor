# Guion de la defensa · Meridiano: demostración del sistema construido (v3, 29-nov-2026, online)

**Enfoque:** el trabajo consiste en construir algo que funcione, así que la defensa es una **demostración del sistema
funcionando**, no un recorrido por las diapositivas. Las diapositivas solo enmarcan (al principio) y cierran (al final);
las de diseño (nodos, SDD, backlog, auditorías) quedan como **anexo para las preguntas**.

Duración: unos 22 minutos. ✂ = recortable si el tiempo es menor.
En cada paso se enseña **qué hace** el sistema (el resultado, en el panel o en el buzón) y **cómo lo hace** (la pieza
que lo resuelve: el flujo de n8n, la tabla o la regla de Supabase, el código en GitHub). El «cómo» dura 20–30 segundos
por paso: se enseña, no se explica línea a línea.
Formato: lo que depende de n8n en local va en vídeo (V1, V1b, V2, V3); Lovable, Supabase y GitHub, en directo.

**Cómo ensayarlo:** en cada paso hay tres cosas: **qué enseñas**, **qué dices** y **qué demuestra**. Si te quedas en
blanco, di solo «qué demuestra» y pasa al siguiente paso: es la frase que el tribunal tiene que llevarse.

## Montaje de pantalla (presentación online)

1. **Comparte la pantalla entera**, no una ventana: así puedes saltar entre el navegador, los vídeos y las diapositivas
   sin volver a compartir. Si la herramienta lo permite, marca «compartir el audio del ordenador» para los vídeos.
2. **Un solo navegador con las pestañas en el orden de uso:**
   1. diapositivas (o PowerPoint aparte, en modo ventana, no a pantalla completa);
   2. GitHub: la ejecución del motor del 29-nov · `modelo_churn/puntuar.py` · `n8n/codigo/w1_validador.js`;
   3. n8n: W0 · W1 · W5 · W2 (solo para enseñar el lienzo; si n8n no está abierto, usa las capturas);
   4. panel **comercial** (Lovable);
   5. panel **dirección** (otra ventana o perfil del navegador, con su sesión);
   6. Supabase: Table Editor y SQL Editor con las consultas guardadas.
3. **Vídeos** abiertos en el reproductor, en una carpeta con los clips numerados en el orden de uso (01_V1, 02_V1b…).
4. **Zoom del navegador al 125 %** y letra grande en el SQL Editor: en una videollamada la imagen se comprime.
5. **Silencia las notificaciones** (Windows: «No molestar») y cierra el correo personal, WhatsApp y Slack.
6. **Nada secreto en pantalla:** en n8n no abras «Configuración» ni los nodos de credenciales (Claude, GitHub,
   Supabase, Gmail); en Supabase no abras «Project Settings → API» ni «Database → Webhooks» (muestra la URL del
   túnel); en GitHub no abras «Settings».
7. **n8n el día de la defensa:** tiene tareas programadas (lunes 7:00, 8:15 y 21:00; martes 7:00). Si la defensa
   coincide con esas horas, no lo abras y usa capturas de los lienzos (hazlas ahora). Para enseñar un lienzo no hace
   falta ejecutar nada.
8. Ten una segunda pantalla o el móvil con este guion abierto: en pantalla compartida no lo pueden ver.

---

## 0 · Encuadre (2 min) · diapositivas 1, 6 y 25

**Diapositiva 1 · Portada (20 s)**
> «Meridiano es un medio digital ficticio para el público senior que vive de sus anunciantes y pierde casi un tercio
> cada año. He construido un sistema que detecta a tiempo qué anunciantes se van y ayuda al equipo comercial a
> actuar. No os voy a contar cómo lo diseñé: os lo voy a enseñar funcionando. Los datos y contactos son ficticios.»

**Diapositiva 6 · Proceso objetivo (50 s)**
> «Este es el proceso que vais a ver, en este orden: el sistema detecta y prepara, el comercial decide (la única
> casilla oscura: nada sale sin su aprobación), el sistema envía y sigue, y al cerrar se mide. Iré diciendo en qué
> punto estamos.»

**Diapositiva 25 · Arquitectura (50 s)**
> «Estas son las piezas que vais a ver: la hoja de Google con los datos; n8n, que orquesta los flujos; el modelo de
> abandono, que corre en GitHub; Claude, que redacta; Supabase, la base de datos donde viven las reglas; Lovable, el
> panel del comercial y de dirección; y Gmail, que envía. Cada pieza deja su resultado en Supabase y eso pone en
> marcha la siguiente.»

Transición: «Empiezo por donde empieza la semana: los datos.»

---

## 1 · Demostración (17 min)

Tener abiertos antes de empezar: los vídeos, el panel con el usuario **comercial**, el panel con **dirección** (otra
ventana), el SQL Editor con las consultas guardadas y GitHub en la ejecución del motor.

### Paso 1 · Los datos entran solos · N1 · vídeo V1 (primera parte, ≈ 1 min)
- **Enseñas:** la hoja de Google → W0 en n8n ejecutándose, nodos en verde → resultado «carga correcta» → Supabase.
- **Dices:** «Cada lunes por la noche, W0 lee la hoja, comprueba tipos, claves y referencias, y carga en la base de
  datos. Si una fila está mal la rechaza y avisa; si falla más del 5 %, se para y no carga nada.»
- **Demuestra:** **los datos llegan validados y sin intervención manual; con datos malos el sistema se para.**
- **Cómo está hecho (25 s):** lienzo de W0 en n8n: «lee la hoja → prepara y valida → carga por lotes → registra → avisa». En Supabase, Table Editor → `fact_campanas`: «aquí están, ya en tablas». No abras el nodo «Configuración».

### Paso 2 · El modelo elige las cuentas · N2 · vídeo V1 (segunda parte) + V1b (≈ 2 min)
- **Enseñas:** W1 lanzando el motor → la ejecución en GitHub en verde → el cuadro de mando (12 propuestas, grupo de
  control) → en Supabase, la consulta con la decisión del modelo.
- **Dices:** «El martes, W1 lanza el modelo, una regresión logística que puntúa a todos los anunciantes. No elige
  solo por riesgo: calcula el valor esperado de actuar, probabilidad por valor de la cuenta, y se queda con las
  doce que más compensan, cuatro por comercial. Tres cuentas se reservan como grupo de control, para medir el
  efecto. Aquí está la decisión, cuenta por cuenta.»
- **Demuestra:** **el modelo corre de verdad cada semana y su decisión queda guardada y explicada.**
- **Cómo está hecho (30 s):** en GitHub, `modelo_churn/puntuar.py`: «este es el modelo que se ejecuta cada martes; las variables son recencia, frecuencia, inversión y señales como el cambio de interlocutor». En la ejecución de Actions, los pasos en verde. En Supabase, las columnas `prob_abandono` y `valor_esperado_accion` de `propuestas`.
- Si preguntan por la calidad: AUC 0,883 en fechas que no vio, frente a 0,731 de la mejor regla sencilla.

### Paso 3 · La IA redacta y un validador la controla · N4 · panel en directo (≈ 1,5 min)
- **Enseñas:** panel del comercial → la lista de la semana → abre una propuesta de riesgo → «Por qué está aquí» →
  el texto redactado por Claude.
- **Dices:** «Cada propuesta llega con el motivo, el tipo de riesgo y la facturación en riesgo. El texto lo redacta
  Claude con los datos de la cuenta. Antes de guardarlo, un validador lo revisa: si trae una cifra que no está en
  los datos, un descuento o menciona el riesgo de abandono, se descarta y queda la plantilla.»
- **Demuestra:** **la IA solo redacta, y lo que redacta pasa un control automático.**
- **Cómo está hecho (25 s):** lienzo de W1: «Claude: redactar material» → «Validador (sensor Govern)». En GitHub, `n8n/codigo/w1_validador.js`, las primeras líneas: «toda cifra debe estar en los datos; ninguna condición económica; ninguna mención al riesgo». No abras el nodo de Claude (lleva la credencial).

### Paso 4 · El comercial decide · N5 · panel en directo (≈ 1 min)
- **Enseñas:** corriges una frase → Guardar → «Ver versiones» (plantilla o IA, y tu corrección con tu nombre).
- **Dices:** «El comercial tiene la última palabra. Corrijo el texto y queda guardada cada versión, con quién la
  hizo. Las reglas están en la base de datos, no en la pantalla: lo que no las cumple, no se guarda.»
- **Demuestra:** **la decisión es humana y ninguna corrección se pierde.**
- **Cómo está hecho (25 s):** en Supabase, Table Editor → `material_versiones`: la fila de Claude y la tuya. Después, Database → Functions → `accion_panel`: «el panel no escribe en las tablas: solo puede llamar a esta función, que comprueba permisos y deja la traza».

### Paso 5 · Se envía exactamente lo aprobado · N6 · vídeo V2 (≈ 45 s)
- **Enseñas:** apruebas la ampliación → «Enviando» → «En seguimiento» → el correo en el buzón.
- **Dices:** «Al aprobar, W5 envía en segundos, y el correo lleva exactamente el texto aprobado. Si el contacto no
  tiene consentimiento o se ha dado de baja, la base de datos no deja enviarlo. En la demo, todos los correos van a
  un buzón de pruebas.»
- **Demuestra:** **nada sale sin aprobación y lo enviado coincide con lo aprobado.**
- **Cómo está hecho (20 s):** lienzo de W5: «la aprobación en Supabase avisa a n8n → reserva el envío (así no puede salir dos veces) → Gmail → registra el envío».

### Paso 6 · Seguimiento y cierre con resultado e importe · N7–N8 · panel en directo (≈ 1,5 min)
- **Enseñas:** en esa misma ampliación: «Registrar respuesta» → «Cerrar» → Ganada → el importe aparece relleno →
  lo cambias → cerrar. El contador «Ganadas» sube.
- **Dices:** «El sistema avisa al comercial cuándo toca hacer seguimiento. Para cerrar es obligatorio indicar el
  resultado; si se gana, el importe se rellena con el de la propuesta y el comercial lo ajusta si el pedido fue
  distinto. En las cuentas en riesgo, además, confirma si el diagnóstico del modelo era correcto: ese es el dato
  que dice si el modelo acierta.»
- **Demuestra:** **cada propuesta termina con un resultado medible, y ese resultado vuelve al modelo.**
- **Cómo está hecho (20 s):** en Supabase, la fila de esa propuesta en `propuestas`: `desenlace = ganada`, `importe_ganado_eur` e `importe_ganado_origen`. «Si falta el resultado, la base de datos no deja cerrar: lo impone una regla, no la pantalla».

### Paso 7 · Baja de un contacto · panel en directo (≈ 40 s) ✂
- **Enseñas:** otra propuesta → «Dar de baja» → pasa a «Cerradas o rechazadas» con el distintivo de baja.
- **Dices:** «Si un contacto pide la baja, sus propuestas abiertas se cierran solas y el sistema no le vuelve a
  proponer nada.»
- **Demuestra:** **el sistema cumple la baja automáticamente, no depende de que alguien se acuerde.**
- **Cómo está hecho (15 s):** Table Editor → `exclusiones`: el correo dado de baja. «Al insertarse aquí, una regla cierra sus propuestas abiertas e impide crear nuevas».

### Paso 8 · Alerta a dirección · vídeo V3 (≈ 45 s)
- **Enseñas:** cierre de una cuenta clave como «Perdido» → la alerta en el buzón.
- **Dices:** «Si se pierde una cuenta clave, o se rechaza actuar sobre ella, dirección recibe el aviso en el momento,
  con el motivo.»
- **Demuestra:** **lo importante llega a dirección sin que nadie tenga que avisar.**
- **Cómo está hecho (15 s):** lienzo de W2: «cada acción registrada en Supabase avisa a este flujo; filtra los cierres y rechazos, lee la propuesta y decide si avisar».

### Paso 9 · El panel de dirección · N9 · panel en directo (≈ 1,5 min)
- **Enseñas:** de arriba abajo: resumen del equipo (facturación aprobada y ganada) → «Qué mejorar» → embudo → por
  comercial.
- **Dices:** «Dirección no ve clientes: ve cómo trabaja el equipo. La venta que acabo de cerrar ya suma aquí. Y el
  sistema le dice qué conviene cambiar: por ejemplo, propuestas sin decidir desde hace días o cuentas que se quedan
  sin plaza.» Lee un aviso en voz alta.
- **Demuestra:** **el resultado de la semana se mide solo y se convierte en decisiones de gestión.**
- **Cómo está hecho (20 s):** en Supabase, las vistas `equipo_semana` y `recomendaciones_direccion`: «el panel no calcula nada; lee estas vistas, y los avisos de «Qué mejorar» son reglas fijas, no opiniones de la IA».

### Paso 10 · Todo queda registrado · Supabase en directo (≈ 1 min)
- **Enseñas:** la consulta de trazabilidad (y, si da tiempo, la de versiones).
- **Dices:** «Todo lo que acabamos de hacer está aquí: quién, cuándo, qué cambió y con qué detalle. El panel solo
  puede escribir a través de una función que lo registra en la misma operación: no hay forma de saltárselo.»
- **Demuestra:** **trazabilidad completa y no manipulable desde la pantalla.**
- **Cómo está hecho:** es la tabla `eventos_propuesta`; la consulta la cruza con `propuestas` para mostrar el nombre de la empresa.

### Paso 11 · Cuando algo falla, avisa · clips de fallo (≈ 40 s) ✂
- **Enseñas:** el clip de W1 con el motor fallando y el correo de fallo.
- **Dices:** «Un sistema que funciona también tiene que avisar cuando no funciona. Esta mañana el motor falló al
  guardar un dato; el flujo se detuvo, no publicó nada a medias y dirección recibió el motivo y el enlace. Se
  corrigió y se volvió a lanzar.»
- **Demuestra:** **el sistema no falla en silencio: es operable.**
- **Cómo está hecho (15 s):** lienzo de W1, la rama «Solo si falla el motor» → «Aviso a dirección: fallo del motor»; y W9, que avisa de un error en cualquier flujo.

---

## 2 · Cierre (2 min) · diapositiva 6 (o 7 para las cifras)

> «Resumo lo que habéis visto funcionando: los datos entran validados, el modelo elige las cuentas, la IA redacta con
> control, el comercial decide, se envía lo aprobado, se cierra con resultado e importe, dirección lo mide y todo
> queda registrado.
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
| Lovable no carga | «Lo tengo grabado» → clip de reserva del panel |
| Supabase no responde | Clip «Consulta de trazabilidad» |
| Un vídeo no se reproduce | Captura de la pantalla clave y lo cuentas |
| No aparece la propuesta esperada | Usa cualquier otra de la lista; el recorrido es el mismo |

No intentes arreglar nada delante del tribunal.

## Preguntas probables (respuestas cortas)

| Pregunta | Respuesta |
|---|---|
| ¿Esto funciona de verdad o es un prototipo? | Funciona de punta a punta con datos sintéticos: lo habéis visto cargar, calcular, redactar, enviar, cerrar y medir. Solo n8n está en local durante el piloto; su paso a la nube está documentado. |
| ¿Por qué no envía la IA sola? | Porque la relación con el anunciante es del comercial y un error cuesta caro. La IA prepara; la persona decide. |
| ¿Cómo sabe que el modelo funciona? | Evaluado con fechas que no vio: AUC 0,883 frente a 0,731; acierta el 92 % del 25 % de más riesgo. Y cada cierre del comercial lo vuelve a comprobar. |
| ¿Y si el modelo empieza a fallar? | Si en 30 cierres el acuerdo con el comercial baja del 70 %, el sistema vuelve solo a la regla simple. |
| ¿Cómo evita que la IA invente? | Un validador revisa cada texto antes de guardarlo; si no pasa, queda la plantilla. |
| ¿Cómo lo ha probado? | Con pruebas automáticas en el repositorio (más de 140, sobre la base de datos y los flujos) y con un segundo modelo de IA que auditó el diseño y la solución. |
| ¿El retorno es real? | No, es un supuesto. Lo medirá el grupo de control en el piloto. |
| ¿Qué ha hecho la IA y qué usted? | Claude Code me ayudó a construir; yo tomé las decisiones de diseño, elegí el modelo y validé las pruebas, y otro modelo auditó el resultado. |
| ¿Cómo puedo verlo yo? | El código, el esquema y los flujos están en el repositorio de GitHub, y puedo dar acceso al panel. |

Si no sabes la respuesta: «No lo he medido; sería lo siguiente que comprobaría en el piloto.»

## Plan de ensayo

1. **Día 1:** recorre la demo con el panel y los vídeos, leyendo el guion. Cronometra cada paso.
2. **Día 2:** repite sin leer, diciendo solo «qué demuestra» en cada paso; recorta lo marcado con ✂ si te pasas.
3. **Día 3:** ensayo completo como el día de la defensa, con las ventanas abiertas en el orden de uso. Grábate una vez.
4. **El día:** repasa solo la columna «qué demuestra» y la tabla de preguntas.

Memoriza la primera frase («Meridiano es un medio digital ficticio…») y la última («Es un sistema que funciona hoy,
de punta a punta… Gracias»). El resto lo sostiene la propia demostración.
