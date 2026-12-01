# Voz en off · vídeo «Video_Proyecto_IA (1)» (7:26) · 1-dic-2026

Texto ajustado a las escenas reales del vídeo (sin audio, con subtítulos propios). Ritmo de lectura: unas 130 palabras
por minuto; cada bloque cabe en su escena con pausas. Narrado en primera persona del plural.

| Tiempo | Escena en pantalla |
|---|---|
| 0:00 – 0:05 | Diapositiva «Proceso objetivo» |
| 0:05 – 0:30 | Hoja de Google con las tablas |
| 0:30 – 0:40 | n8n: lista de flujos |
| 0:40 – 1:25 | W0 ejecutándose y resultado de la carga |
| 1:25 – 1:35 | Supabase: registro de la carga |
| 1:35 – 3:00 | W1 ejecutándose (motor y Claude) |
| 3:00 – 3:40 | Gmail: «4 cuentas nuevas en tu plan de retención» |
| 3:40 – 4:05 | Panel: acceso y «Mi panel» |
| 4:05 – 5:05 | Propuesta de riesgo: texto de Claude, notas, «Por qué está aquí», ficha |
| 5:05 – 5:40 | En seguimiento: respuesta del cliente e historial |
| 5:40 – 6:00 | Cierre como «Perdido» de una cuenta clave |
| 6:00 – 6:25 | W4: ampliación de cartera |
| 6:25 – 6:40 | Gmail: alerta «cuenta clave perdida» |
| 6:40 – 7:26 | GitHub: ejecución del motor y cuadro de mando |

---

**[0:00 – 0:30] · Diapositiva y hoja de datos** (≈ 60 palabras)
Meridiano vive de sus anunciantes y cada año pierde casi un tercio. El abandono se detectaba tarde, no había
seguimiento y no quedaba registro de nada. Hemos construido un sistema que se adelanta: detecta quién se va a ir,
refuerza a quien está bien y deja que el comercial decida. Todo parte de estas tablas: clientes, campañas, facturas y
contactos.

**[0:30 – 0:40] · Lista de flujos de n8n** (≈ 20 palabras)
Sobre esos datos hemos creado una serie de flujos automáticos que conectan cada pieza: la carga, el cálculo, el envío y
las alertas.

**[0:40 – 1:25] · W0, la carga** (≈ 90 palabras)
El primero es la carga. Cada lunes a las nueve de la noche, el flujo lee la hoja, valida cada fila y la guarda en la
base de datos. Si una fila tiene errores, la rechaza y avisa al responsable de datos; si los errores superan el cinco
por ciento, se detiene y no carga nada. Aquí vemos el resultado: las filas leídas, las válidas y las cargadas por
tabla. Está pensado para que nada se duplique, y si alguien borra un cliente de la hoja, el sistema lo detecta.

**[1:25 – 1:35] · Registro en Supabase** (≈ 20 palabras)
Cada carga queda registrada en Supabase. Si no ha sido correcta, ningún otro flujo arranca: preferimos parar a trabajar
con datos malos.

**[1:35 – 3:00] · W1, el motor de retención** (≈ 175 palabras)
Con los datos cargados, cada martes a las siete de la mañana se lanza el ciclo de retención. Primero comprueba que la
carga está al día y después pone en marcha el motor en GitHub. El motor es un modelo de regresión logística que puntúa a
todos los anunciantes según su historia: el tiempo sin contacto comercial, la evolución de su facturación o si han
cambiado de interlocutor. Lo evaluamos en fechas que no intervinieron en el entrenamiento y alcanza un AUC de 0,883,
frente a 0,731 de la mejor regla sencilla.
Pero no elige solo por riesgo. Calcula el valor de actuar, la probabilidad de abandono por lo que factura cada cuenta, y
selecciona las doce que más compensan, cuatro por comercial. Algunas se reservan como grupo de control, sin acción, para
poder medir el efecto real.
Cuando el motor termina, Claude redacta una propuesta para cada cuenta y un validador la revisa: si incluye una cifra
que no está en los datos, un descuento o menciona el riesgo de abandono, se descarta y queda la plantilla.

**[3:00 – 3:40] · Correo a los comerciales** (≈ 80 palabras)
Al terminar, cada comercial recibe un correo con sus cuatro cuentas nuevas de la semana, por orden de prioridad. El
correo es interno: no se ha enviado nada a ningún anunciante. Solo les dice qué cuentas trabajar y les lleva al panel,
donde tienen toda la información. Si una cuenta es clave para el negocio, dirección recibe además su propio aviso. Y
si el motor fallara, dirección recibiría el motivo: el sistema no falla en silencio.

**[3:40 – 4:05] · Acceso y «Mi panel»** (≈ 50 palabras)
El panel separa la información por permisos: cada comercial solo ve lo suyo. Arriba, sus contadores: pendientes, en
seguimiento, cerradas y ganadas. Y en la lista conviven las dos etiquetas: las cuentas en riesgo de abandono y las
propuestas de ampliación para los clientes que están bien.

**[4:05 – 5:05] · La propuesta de riesgo** (≈ 125 palabras)
Abrimos una cuenta en riesgo. La propuesta llega redactada por Claude y validada, y el comercial puede corregirla:
cada versión queda guardada con su autor. Debajo, unas notas internas que nunca se envían al cliente, con los datos que
explican el caso.
En «Por qué está aquí» tiene todo lo que necesita sin navegar entre hojas: la facturación en riesgo, el valor de la
cuenta, el motivo principal y el secundario, la acción sugerida y el producto recomendado. Y al lado, el contacto, sus
últimas campañas, las interacciones y las facturas pendientes.
Desde aquí decide: aceptar, corregir o rechazar. Nada sale sin su aprobación, y al aceptar, el sistema envía
exactamente el texto aprobado.

**[5:05 – 5:40] · Seguimiento e historial** (≈ 70 palabras)
Las propuestas enviadas pasan a seguimiento. El sistema avisa cuándo toca volver a contactar, y el comercial registra
la respuesta del cliente o cierra la propuesta: ganada, perdida o descartada, con su importe si se gana. Todo queda en
el historial: quién la aceptó, quién corrigió el texto y cuándo. Ninguna corrección se pierde, y cada cierre sirve para
comprobar si el modelo acierta.

**[5:40 – 6:00] · Cierre como «Perdido»** (≈ 40 palabras)
Cerrar es obligatorio, y hay que explicar qué ha pasado: el estado del cliente, el motivo, si el diagnóstico del
modelo era correcto y un comentario. Esta es una cuenta clave, y la damos por perdida.

**[6:00 – 6:25] · W4, ampliación: adelantarnos al abandono** (≈ 55 palabras)
Y aquí está el otro movimiento: adelantarnos. Cada lunes, el flujo de ampliación busca a los clientes que están bien
—activos, con facturación estable y fuera del plan de retención— y les propone el producto que más compra su sector y
que ellos aún no tienen. Reforzamos la relación antes de que aparezcan las señales de abandono.

**[6:25 – 6:40] · Alerta a dirección** (≈ 30 palabras)
Volviendo a la cuenta clave perdida: dirección recibe la alerta en el momento, con el motivo, el diagnóstico y la
facturación en riesgo, para decidir cómo compensar esa inversión.

**[6:40 – 7:26] · El motor en GitHub y cierre** (≈ 95 palabras)
Y cada ejecución del motor queda registrada: qué datos leyó, qué modelo usó y cuántas propuestas generó. Esta semana,
doce propuestas, veinticuatro cuentas aplazadas por capacidad y tres en el grupo de control.
En resumen: el sistema retiene a quien ya está en riesgo y, con la ampliación, se adelanta para que los clientes
satisfechos no lleguen a ese punto. Lo medido es que el modelo sabe dónde mirar; lo que demostrará el grupo de control
en el piloto es cuánto abandono evitamos. Los datos son sintéticos y n8n sigue en local, pero el sistema funciona hoy,
de punta a punta.

---

## Ajustes recomendados en el montaje

1. **La diapositiva inicial dura 5 segundos.** Con la voz, el primer bloque empieza sobre la diapositiva y sigue sobre la
   hoja. Si puedes, alárgala a 15–20 segundos: es la que explica qué solucionamos.
2. **La espera de W1 (1:35–3:00).** Es el bloque más largo de narración y está bien aprovechado. Si recortas la espera,
   recorta también el segundo párrafo de ese bloque.
3. **Orden de W4 y la alerta.** Ahora va «cierre como Perdido → W4 → alerta». Queda más claro «cierre → alerta → W4 →
   GitHub», porque la alerta es consecuencia directa del cierre y la ampliación enlaza con el mensaje final. Si lo
   cambias, intercambia los bloques de 6:00 y 6:25 (y en el de la alerta quita «Volviendo a la cuenta clave perdida»).
4. **W4 en 25 segundos.** El bloque está al límite. Si quieres desarrollar las reglas de la ampliación, alarga ese
   clip unos segundos o añade la imagen de una propuesta de ampliación del panel (en 3:50 se ven «Duero Capital»,
   «Mirador Óptica» y «Sierra Mayores»).

## Subtítulos del vídeo que conviene corregir

- **5:40 · «Cuando se registra una acción como perdida, llega un correo a dirección».** No pasa con todas: solo con
  cuentas clave, cuentas marcadas para dirección o pérdidas por reclamación. Propuesta: «Si se pierde una cuenta clave,
  llega un correo a dirección…».
- **6:40 · «El motor recoge cada acción ejecutada a través del sistema».** Lo que se ve es el registro de una ejecución
  del motor (datos leídos, modelo, propuestas), no las acciones del panel, que se registran en Supabase. Propuesta:
  «Cada ejecución del motor queda registrada: qué datos leyó, qué modelo usó y qué propuestas generó».
- **4:05 – 5:05 · «Una vez seleccionamos la cuenta…».** Correcto; solo falta indicar que es una cuenta en riesgo.
