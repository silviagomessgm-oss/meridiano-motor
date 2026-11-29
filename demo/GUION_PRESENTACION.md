# Guion para ensayar la presentación · Meridiano (29-nov-2026)

Duración total: unos 22 minutos. Si el tiempo de defensa es menor, recorta primero lo marcado con ✂.
Formato: diapositivas y panel en directo; tres vídeos (V1 datos y motor, V1b modelo, V2 envío, V3 alerta) para lo que
depende de n8n en local. La diapositiva 26 (checklist) no se presenta: ocúltala.

**Cómo usar este guion:** no lo memorices palabra por palabra. Memoriza la **idea clave** de cada bloque (en negrita
al final) y las frases de transición. Si te quedas en blanco, di la idea clave y pasa a la siguiente diapositiva.

---

## Bloque 1 · Apertura (1,5 min) · diapositivas 1 y 2

**Diapositiva 1 · Portada**
> «Buenos días. Meridiano es un medio digital para el público senior que vive de sus anunciantes, y cada año pierde casi
> un tercio de ellos. Mi proyecto es un sistema con IA que detecta a tiempo qué anunciantes se van a ir y ayuda al
> equipo comercial a actuar antes. Os lo voy a enseñar funcionando. Todo es ficticio: el medio, los datos y los
> contactos.»

**Diapositiva 2 · Ficha**
> «El objetivo es pasar de una retención del 62,6 % a cerca del 66 %, que equivale a conservar cinco anunciantes más al
> año. He seguido la metodología FORGEN en sus ocho pasos, y la solución está desplegada: base de datos, motor y panel en
> la nube, y los flujos de automatización en local durante el piloto.»

Idea clave: **un medio pierde un tercio de sus anunciantes; el sistema los detecta antes y el comercial actúa.**

Transición: «Antes de construir nada, seguí un camino con una regla: no se construye hasta demostrar que es viable.»

## Bloque 2 · Método (30 s) · diapositiva 3 ✂

> «Primero entender y diseñar, después construir, y en dos momentos un segundo modelo de IA revisa lo hecho. La
> viabilidad era la puerta: si no salía positiva, no se construía.»

Idea clave: **diseñar, comprobar viabilidad, construir y que otro modelo lo audite.**

## Bloque 3 · El problema y el proceso (2,5 min) · diapositivas 4, 5 y 6

**Diapositiva 4 · Proceso y objetivos**
> «Hoy la retención es del 62,6 %: cada año se pierde casi un tercio de los anunciantes y solo se compensa captando
> otros tantos. En los datos hay señales que avisan antes de que se vayan: compran una sola familia de producto, bajan
> la inversión, sus campañas rinden poco o cambian de interlocutor.»

**Diapositiva 5 · Proceso actual**
> «El proceso actual tiene tres fugas, en rojo: se detecta tarde, cuando el anunciante ya no renueva; no se hace
> seguimiento; y no queda registrado. Todo vive en el correo personal, en Word y en Excel.»

**Diapositiva 6 · Proceso objetivo** (la diapositiva más importante: tómate tu tiempo)
> «Este es el proceso que he automatizado. Arriba, para qué sirve: que ningún anunciante se pierda sin verlo a tiempo.
> En rojo, lo que falla hoy en cada fase, y debajo cómo se resuelve. El sistema detecta y prepara la propuesta; la
> única casilla oscura es la decisión del comercial: nada sale sin su aprobación. Después el sistema envía, avisa del
> seguimiento, y al cerrar se mide. Y todo queda registrado.»

Idea clave: **tres fugas hoy (tarde, sin seguimiento, sin registro); el sistema prepara y el comercial decide.**

Transición: «¿Merece la pena construirlo?»

## Bloque 4 · Viabilidad (1 min) · diapositiva 7

> «Sale viable con condiciones. El primer año cuesta unos 7.700 euros, entre la construcción y la operación. Si se
> retienen cinco anunciantes más al año, que es el supuesto, se recupera la inversión en abril de 2027. Las condiciones
> son cuatro: nada se envía sin aprobación, la IA no inventa cifras, sin consentimiento no sale ningún correo, y el
> efecto se mide con un grupo de control antes de darlo por bueno.»

Idea clave: **viable con condiciones; el retorno es un supuesto que el grupo de control medirá.**

## Bloque 5 · Diseño (2 min) · diapositivas 8 a 11

**Diapositivas 8 y 9 · Nodos** ✂ (puedes pasar la 9 rápido)
> «Dividí el proceso en nueve piezas, cada una con una entrada y una salida claras, y decidí quién hace cada una: los
> flujos, el modelo predictivo, reglas en la base de datos, Claude para redactar y el comercial para decidir.»

**Diapositiva 10 · Diagrama**
> «Hay dos cadenas. Arriba, la que prepara: carga los datos, elige las cuentas y redacta. Abajo, la que decide y mide:
> el comercial aprueba, se envía, se sigue y se cierra. Y esta flecha de vuelta es el aprendizaje: lo que confirma el
> comercial al cerrar sirve para comprobar si el modelo acierta.»

**Diapositiva 11 · Flujos**
> «En la práctica son flujos de n8n. El central es W1, que cada martes lanza el modelo de riesgo. W0 carga los datos el
> lunes, W5 envía en cuanto el comercial aprueba y W2 avisa a dirección. La IA solo aparece en las cajas azules, y
> siempre pasa por un validador.»

Idea clave: **nueve piezas; la IA solo redacta y siempre pasa por un validador; el cierre vuelve al modelo.**

## Bloque 6 · Las piezas (3 min) · diapositivas 12 a 18 (unos 25 segundos cada una)

- **12 · N1 Carga:** «Es la puerta de datos. Si la carga falla, no arranca nada más: mejor parar que trabajar con datos malos.»
- **13 · N2 Riesgo:** «El modelo es una regresión logística. Lo evalué con fechas que no vio al entrenar: AUC de 0,883,
  frente a 0,731 de la mejor regla sencilla. Y si algún día falla, el sistema vuelve solo a la regla simple.»
- **14 · N3 Ampliación** ✂: «No solo se actúa con quien se va: a los clientes estables se les ofrece lo que su sector ya compra.»
- **15 · N4 Redacción:** «Claude solo redacta. Un validador rechaza el texto si trae una cifra que no está en los datos,
  un descuento o una mención al riesgo; entonces queda la plantilla.»
- **16 · N5–N6 Aprobar y enviar:** «La única puerta humana. Las reglas están en la base de datos, no en la pantalla:
  lo que no cumple, no se guarda.»
- **17 · N7–N8 Seguir y cerrar:** «El sistema avisa del seguimiento y el cierre es obligatorio, con motivo e importe.
  Ese cierre es el dato que mide si el modelo acierta.»
- **18 · N9 Balance** ✂: «Cada lunes, comerciales y dirección reciben el balance de la semana.»

Idea clave: **cada pieza arregla una fuga concreta; la base de datos impone las reglas.**

## Bloque 7 · Auditoría, tecnología y backlog (2 min) · diapositivas 19 a 23

**19 · Auditoría del diseño**
> «Un segundo modelo, más capaz que el que generó el diseño, lo auditó con una rúbrica fija. Encontró dos fallos graves:
> que una propuesta se pudiera enviar dos veces y que no hubiera forma de darse de baja. Se corrigieron, y en la segunda
> pasada no quedó ninguno grave.»

**20 · Tecnología** ✂
> «n8n para orquestar, Lovable para el panel, Claude Code para construir, y Supabase como base: las reglas viven ahí,
> así que ninguna pantalla puede saltárselas.»

**21 y 22 · Backlog** ✂ (pasa las dos juntas)
> «Cuatro épicas y trece historias, cada una con un criterio que se puede comprobar y su test.»

**23 · Auditoría final y despliegue**
> «La misma auditora revisó el backlog y la solución. La prueba no es que salgan cero hallazgos, sino que ningún fallo
> grave corregido vuelva a aparecer. Y ahora, mejor que contarlo, os lo enseño.»

Idea clave: **otro modelo audita y los fallos graves se corrigieron; ahora, la demo.**

---

## Bloque 8 · Demostración (8 min)

Antes de empezar, tener abiertos: el vídeo V1, el panel con el usuario comercial, el panel con dirección, el SQL
Editor con la consulta guardada y los vídeos V2 y V3.

**1 · V1 Datos y motor (vídeo, ≈ 2,5 min)** · narra encima o deja que suene
> «Empiezo por los datos: la hoja con clientes, campañas y facturas. W0 los valida y los carga en la base de datos; si
> una fila está mal, la rechaza y avisa. Después W1 lanza el motor, que calcula el riesgo de cada anunciante y elige las
> doce cuentas de la semana, cuatro por comercial. Claude redacta cada propuesta y llega el aviso al equipo.»

**2 · V1b El modelo (vídeo, ≈ 1,5 min)**
> «Este es el modelo corriendo en GitHub: puntúa a todos los anunciantes y elige las doce cuentas que más compensan.
> Tres se reservan como grupo de control, sin acción, para poder medir el efecto. Aquí, en la base de datos, la
> decisión: probabilidad de abandono, facturación en riesgo y valor esperado de actuar.»

**3 · Panel del comercial (en directo, ≈ 1,5 min)**
- Abre una propuesta de riesgo: «Por qué está aquí: el motivo, el tipo de riesgo y cuánto factura.»
- El texto de Claude: corrige una frase y guarda. «Ver versiones: la de la IA y la mía, con mi nombre.»
> «La IA propone, pero el comercial tiene la última palabra, y cada corrección queda guardada.»

**4 · V2 Envío (vídeo, ≈ 40 s)**
> «Apruebo la propuesta de ampliación y en segundos llega el correo, con exactamente el texto aprobado. En la demo,
> todos los correos van a un buzón de pruebas.»

**5 · Seguimiento y cierre (en directo, ≈ 1 min)**
- En esa misma ampliación: registra la respuesta y **cierra como ganada**.
> «El importe ganado se rellena solo con el de la propuesta; si el pedido fue distinto, lo cambio.»
- Otra propuesta: **dar de baja**.
> «Si un contacto pide la baja, sus propuestas se cierran y el sistema no le vuelve a proponer nada.»

**6 · V3 Alerta (vídeo, ≈ 40 s)**
> «Si se pierde una cuenta clave, dirección recibe el aviso en el momento, con el motivo.»

**7 · Panel de dirección (en directo, ≈ 1 min)**
> «Dirección no ve clientes: ve cómo trabaja el equipo. Facturación aprobada y ganada, qué conviene mejorar, el embudo y
> cada comercial. La venta que acabo de cerrar ya suma aquí.»

**8 · Trazabilidad (en directo, ≈ 30 s)** · consulta guardada en el SQL Editor
> «Y todo lo que acabamos de hacer ha quedado registrado: quién, cuándo y qué cambió. El panel solo puede escribir a
> través de una función que lo registra.»

Idea clave de la demo: **el sistema prepara, el comercial decide, dirección mide, y todo queda registrado.**

Si algo falla en directo: «Lo tengo grabado» y pones el clip de reserva correspondiente. No intentes arreglarlo delante
del tribunal.

---

## Bloque 9 · Evolución y arquitectura (1,5 min) · diapositivas 24 y 25

**24 · Evolución** ✂
> «Lo que queda fuera de este primer despliegue: gobernar el sistema de forma más estricta, que aprenda solo y llevar
> los flujos a la nube. La base ya existe: una persona decide siempre y todo está registrado.»

**25 · Arquitectura**
> «En una vista: cada fase deja su resultado en Supabase y ese registro pone en marcha la siguiente. La carga habilita
> el cálculo, la aprobación dispara el envío y el cierre, la alerta.»

## Bloque 10 · Cierre (1,5 min) · vuelve a la diapositiva 6

> «Para terminar, separo lo medido de lo supuesto. Lo medido: el modelo sabe dónde mirar, con un AUC de 0,883 en fechas
> que no vio. Lo supuesto: cuántas cuentas salva una acción. Por eso el sistema reserva un grupo de control, y con un
> piloto de dos trimestres sabremos en julio de 2027 si actuar compensa.
>
> Las limitaciones: los datos son sintéticos, son pocos anunciantes, el grupo de control solo se sortea en riesgo medio
> y el tratamiento de contactos sin relación previa debe validarlo una asesoría legal.
>
> Viable con condiciones: decide siempre una persona, la IA no inventa cifras y el efecto se mide antes de darlo por
> bueno. Gracias.»

Idea clave: **lo medido es que sabe dónde mirar; lo que falta medir, el piloto lo dirá.**

---

## Preguntas probables del tribunal (respuestas cortas)

| Pregunta | Respuesta |
|---|---|
| ¿Por qué no deja que la IA envíe sola? | Porque el riesgo de equivocarse con un anunciante es alto y la relación es del comercial. La IA prepara; la persona decide. |
| ¿Cómo sabe que el modelo funciona? | Lo evalué con fechas que no vio al entrenar: AUC 0,883 frente a 0,731 de la regla sencilla, y acierta el 92 % del 25 % de más riesgo. |
| ¿Y si el modelo se equivoca? | El comercial confirma cada cierre; si en 30 casos el acuerdo baja del 70 %, el sistema vuelve solo a la regla simple. |
| ¿Cómo evita que la IA invente? | Un validador revisa cada texto: si trae cifras que no están en los datos, descuentos o habla del riesgo, se descarta y queda la plantilla. |
| ¿El retorno es real? | No, es un supuesto: cinco anunciantes más al año. Lo medirá el grupo de control en el piloto. |
| ¿Por qué n8n en local? | Decisión del piloto, por coste. El paso a la nube está documentado y no cambia nada más. |
| ¿Qué pasa con la protección de datos? | Sin consentimiento no sale ningún correo comercial; la baja cierra todo y no se vuelve a proponer. El caso de contactos sin relación previa lo validaría una asesoría legal. |
| ¿Qué ha hecho la IA y qué ha hecho usted? | Claude Code me ayudó a construir; las decisiones de diseño, el modelo elegido y las pruebas las tomé y validé yo, y otro modelo auditó el resultado. |

Si no sabes una respuesta: «Es una buena pregunta; no lo he medido, y sería lo siguiente que comprobaría en el piloto.»

## Plan de ensayo

1. **Día 1:** lee el guion en voz alta dos veces, con las diapositivas delante. Cronometra cada bloque.
2. **Día 2:** ensaya sin leer, solo con las ideas clave. Si un bloque se alarga, recorta lo marcado con ✂.
3. **Día 3:** ensayo completo con los vídeos y el panel, como si fuera el día. Grábate con el móvil y escúchate una vez.
4. **El día:** repasa solo las ideas clave y la tabla de preguntas.

Para los nervios: aprende de memoria solo la primera frase («Meridiano es un medio digital para el público senior…») y
la última («Viable con condiciones… Gracias»). Empezar y terminar seguros es lo que más tranquiliza; lo del medio lo
sostienen las diapositivas.
