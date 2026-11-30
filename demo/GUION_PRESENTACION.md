# Guion de la defensa · Meridiano: demostración en directo en 12 minutos (v5, 30-nov-2026)

**Enfoque:** demostrar en directo, compartiendo pantalla, que el sistema funciona de punta a punta. Una sola
diapositiva para enmarcar (la 6, proceso objetivo) y la misma para cerrar. El resto de diapositivas, solo si preguntan.

**El truco para que quepa en 12 minutos:** lanzar el motor (W1) al principio y, **mientras trabaja en GitHub**, hacer
todo el recorrido de la propuesta de ampliación (corregir, aprobar, enviar, ganar). Cuando terminas, el motor ya ha
acabado y enseñas su resultado.

| Minuto | Bloque |
|---|---|
| 0:00 – 1:00 | Encuadre con la diapositiva 6 |
| 1:00 – 2:00 | Datos (W0) y lanzar el motor (W1) |
| 2:00 – 5:30 | Mientras el motor trabaja: ampliación corregida, aprobada, enviada y ganada |
| 5:30 – 7:30 | Resultado del motor y propuesta de riesgo redactada por Claude |
| 7:30 – 9:00 | Panel de dirección |
| 9:00 – 10:00 | Trazabilidad |
| 10:00 – 12:00 | Cierre: medido, supuesto y limitaciones |

En cada bloque: **haces**, **dices** y **demuestra** (la frase que el tribunal tiene que llevarse; si te quedas en
blanco, di solo esa y sigue).

---

## Preparación (30 minutos antes)

1. n8n y ngrok arrancados; W0, W1, W2 y W5 publicados.
2. Supabase: `limpiar_grabacion.sql` (seis ceros) y `cargar_simulacro.sql`.
3. Elegida en el panel del comercial una **ampliación** pendiente (la usarás de principio a fin).
4. Pestañas en este orden: diapositiva 6 · n8n W0 · n8n W1 · GitHub Actions · panel comercial · buzón demo · panel
   dirección · Supabase SQL Editor (consulta de trazabilidad guardada).
5. Compartir la pantalla entera, zoom al 125 %, notificaciones en silencio.
6. Nada secreto en pantalla: en n8n no abras «Configuración» ni nodos con credenciales; en Supabase, ni «Settings → API»
   ni «Database → Webhooks».

---

## 0:00 · Encuadre (1 min) · diapositiva 6

> «Meridiano es un medio ficticio para el público senior que vive de sus anunciantes y pierde casi un tercio cada año.
> He construido un sistema que detecta a tiempo quién se va y ayuda al equipo comercial a actuar, y os lo voy a
> enseñar funcionando en directo. Este es el proceso: el sistema detecta y prepara, el comercial decide (nada sale sin
> su aprobación), el sistema envía y sigue, y al cerrar se mide. Las piezas son una hoja de Google, n8n para los
> flujos, el modelo en GitHub, Claude para redactar, Supabase como base de datos y Lovable como panel. Los datos son
> ficticios.»

## 1:00 · Datos y motor (1 min)

- **Haces:** n8n, W0 → **Ejecutar** → nodos en verde (unos segundos) → n8n, W1 → **Ejecutar** → GitHub Actions: la
  ejecución del motor arrancando.
- **Dices:** «Cada lunes, W0 carga la hoja validando cada fila: si los datos están mal, se para. Y cada martes W1 lanza
  el modelo de abandono en GitHub. Tarda un par de minutos; mientras, os enseño lo que hace el comercial.»
- **Demuestra:** **los datos entran validados y el modelo se lanza solo.**

## 2:00 · Mientras el motor trabaja: una propuesta de principio a fin (3,5 min)

**Corregir (1 min)**
- **Haces:** panel comercial → la ampliación → el texto redactado por Claude → corriges una frase → Guardar → «Ver
  versiones».
- **Dices:** «Claude redacta cada propuesta con los datos de la cuenta. El comercial tiene la última palabra y cada
  versión queda guardada con su autor. El panel no escribe en las tablas: solo puede llamar a una función de la base
  de datos que comprueba permisos y lo registra.»

**Aprobar y enviar (1 min)**
- **Haces:** **Aceptar y enviar** → «En seguimiento» → buzón demo: el correo.
- **Dices:** «Al aprobar, W5 envía en segundos exactamente el texto aprobado. Sin consentimiento o con baja, la base de
  datos no deja enviarlo. Los correos de la demo van a un buzón de pruebas.»

**Cerrar como ganada (1,5 min)**
- **Haces:** «Registrar respuesta» → «Cerrar» → Ganada → el importe aparece relleno → lo cambias → cerrar → el
  contador «Ganadas» sube.
- **Dices:** «Para cerrar es obligatorio el resultado. Si se gana, el importe se rellena con el de la propuesta y se
  ajusta si el pedido fue distinto. Si se pierde una cuenta clave, dirección recibe una alerta en el momento, y si el
  contacto pide la baja, sus propuestas se cierran solas.»
- **Demuestra:** **nada sale sin aprobación, se envía lo aprobado y cada propuesta acaba en un resultado medible.**

## 5:30 · Lo que ha decidido el modelo (2 min)

- **Haces:** GitHub → la ejecución en verde → en el registro, busca «Cuadro de mando» → panel comercial → la lista
  con las nuevas propuestas de riesgo → abre una → «Por qué está aquí» y el texto de Claude.
- **Dices:** «El modelo, una regresión logística, ha puntuado a todos los anunciantes y no elige solo por riesgo:
  calcula el valor de actuar y se queda con las doce cuentas que más compensan, cuatro por comercial. Unas cuantas se
  reservan como grupo de control, sin acción, para medir el efecto. Cada propuesta llega con el motivo y la facturación
  en riesgo, y el texto de Claude ha pasado un validador: si trae una cifra que no está en los datos, un descuento o
  menciona el riesgo, se descarta.»
- **Demuestra:** **el modelo corre de verdad, explica su decisión y la IA solo redacta, con control.**

## 7:30 · Panel de dirección (1,5 min)

- **Haces:** ventana de dirección → resumen del equipo (facturación aprobada y ganada) → «Qué mejorar» → por
  comercial.
- **Dices:** «Dirección no ve clientes: ve cómo trabaja el equipo. La venta que acabo de cerrar ya suma aquí. Y el
  sistema le dice qué conviene cambiar, con reglas fijas.» Lee un aviso en voz alta.
- **Demuestra:** **el resultado se mide solo y se convierte en decisiones de gestión.**

## 9:00 · Trazabilidad (1 min)

- **Haces:** Supabase SQL Editor → la consulta guardada → Run.
- **Dices:** «Todo lo que acabáis de ver está registrado: quién, cuándo, qué cambió y el importe. No se puede saltar
  desde la pantalla.»
- **Demuestra:** **trazabilidad completa.**

## 10:00 · Cierre (2 min) · diapositiva 6

> «Habéis visto el sistema funcionando: los datos entran validados, el modelo elige, la IA redacta con control, el
> comercial decide, se envía lo aprobado, se cierra con resultado e importe, dirección lo mide y todo queda registrado.
>
> Lo medido: el modelo sabe dónde mirar, con un AUC de 0,883 en fechas que no vio, frente a 0,731 de una regla
> sencilla. Lo supuesto: cuántas cuentas salva una acción. Por eso el sistema reserva un grupo de control, y un piloto
> de dos trimestres dirá si actuar compensa; con cinco anunciantes más al año, la inversión se recupera en abril de
> 2027.
>
> Limitaciones: datos sintéticos, pocos anunciantes y n8n todavía en local. Es un sistema que funciona hoy, de punta a
> punta, y preparado para medir su propio efecto. Gracias.»

---

## Control del tiempo

- **Si a los 5:30 el motor no ha terminado:** pasa al panel de dirección (7:30) y vuelve al motor al final.
- **Si vas tarde a los 7:30:** recorta dirección a «resumen del equipo» y un aviso (45 s).
- **Si vas muy tarde:** quita la trazabilidad y menciónala en el cierre («y todo queda registrado en una tabla de
  auditoría»).
- **Nunca recortes el cierre:** es lo que el tribunal se lleva.

## Si algo falla

| Falla | Qué haces |
|---|---|
| W0 o W1 en rojo | Lee el error en voz alta, di que el sistema avisa a dirección cuando falla y sigue con la ampliación |
| El envío se queda en «Enviando» | El túnel no responde: di que el envío queda pendiente y se reintenta, y sigue con el cierre |
| Lovable o Supabase no cargan | Capturas de reserva |

Máximo 30 segundos con cualquier fallo.

## Preguntas probables (respuestas cortas)

| Pregunta | Respuesta |
|---|---|
| ¿Funciona de verdad o es un prototipo? | Funciona de punta a punta, lo habéis visto en directo; solo n8n está en local durante el piloto. |
| ¿Por qué no envía la IA sola? | La relación es del comercial y un error cuesta caro: la IA prepara, la persona decide. |
| ¿Cómo sabe que el modelo funciona? | AUC 0,883 en fechas que no vio, frente a 0,731; y cada cierre del comercial lo vuelve a comprobar. |
| ¿Y si el modelo falla? | Si en 30 cierres el acuerdo con el comercial baja del 70 %, vuelve solo a la regla simple. |
| ¿Cómo evita que la IA invente? | Un validador revisa cada texto; si no pasa, queda la plantilla. |
| ¿Cómo lo ha probado? | Más de 140 pruebas automáticas en el repositorio y un segundo modelo de IA que auditó diseño y solución. |
| ¿El retorno es real? | Es un supuesto; lo medirá el grupo de control. |
| ¿Qué ha hecho la IA y qué usted? | Claude Code me ayudó a construir; las decisiones, el modelo elegido y la validación son míos, y otro modelo lo auditó. |

## Ensayo

Tres pasadas cronometradas, con `limpiar_grabacion.sql` antes de cada una:
1. leyendo el guion;
2. sin leer, solo con las frases «demuestra»;
3. compartiendo pantalla en una videollamada de prueba.

Memoriza la primera frase y la última. El resto lo sostiene la demostración.
