# Bloque 01 — Plan de cierre y criterios de entrega

## Objetivo de aceptación

El Bloque 01 termina cuando el prólogo del Valle Esmeralda puede jugarse de principio a fin en Android: llegada del protagonista, presentación de Greenhollow, investigación de la anomalía, exploración, combate, acceso a las ruinas, resolución del primer conflicto y guardado persistente. La beta temprana actual no equivale a este cierre.

## Contenido que ya existe en la rama principal

- Escena 2D cenital de 2200 × 1500 con Greenhollow, bosque, laguna, caminos, casas, vegetación y detalles ambientales.
- Protagonista con atlas direccional básico, movimiento, cámara, colisiones y esquiva.
- Clases Paladín y Mago, ataques diferenciados, habilidad propia, enfriamientos, vida, experiencia y niveles.
- Tres limos con persecución, aviso de ataque, golpe, retroceso, aturdimiento y recuperación.
- Ocho habitantes con identidad visual diferenciada, diálogo contextual y marcadores de interacción/misión.
- Cuatro nodos de recolección, mochila básica y persistencia de objetos, visitas, enemigos y estado del jugador.
- Diario inicial de Greenhollow y recompensa de 30 EXP al conocer a los ocho habitantes.
- Validación automatizada Godot 4.3 y exportación Android debug.

## Trabajo pendiente para cerrar el bloque

### P0 — Jugabilidad y narrativa completa
1. Convertir el prólogo en una cadena de misiones con IDs estables y estados bloqueada/disponible/activa/completada/reclamada.
2. Crear la llegada del protagonista y la primera escena narrativa jugable, con introducción breve que pueda omitirse.
3. Conectar los ocho NPC a objetivos y diálogos que evolucionen según la misión.
4. Crear la investigación de la laguna y el acceso a una cámara de ruinas; incluir mecanismo o acertijo legible.
5. Diseñar un guardián menor original con fases, ataques telegrafiados, vulnerabilidades y recompensa.
6. Cerrar el capítulo con una revelación sobre la Quietud y una transición narrativa hacia el Bloque 02.
7. Asegurar que todas las etapas, decisiones, recompensas y estados se guardan y restauran.

### P0 — Arte y presentación
1. Sustituir el terreno, árboles, casas, recursos y actores geométricos del recorrido principal por tilesets/sprites 2D cenitales coherentes.
2. Completar animaciones del protagonista: reposo, caminar, ataque, esquiva, recibir impacto, habilidad y derrota; ambas clases deben tener lectura visual propia.
3. Crear sprites y ciclos de NPC con siluetas, vestuario, paletas y accesorios diferenciados.
4. Crear animaciones completas para limos y el guardián; eliminar el aspecto de figuras dibujadas por código en el recorrido final.
5. Rediseñar HUD, diario, mochila, diálogo y avisos con tipografía, iconografía, paneles y estados visuales consistentes.
6. Añadir sonido original/licenciado: ambiente, pasos, interfaz, interacción, combate, magia y música de Greenhollow.
7. Revisar oclusión Y, capas de primer plano, iluminación, legibilidad y escala real en móvil.

### P1 — Sistemas y contenido
- Inventario con categorías, descripción, rareza, límites de pila y protección de objetos de misión.
- Equipo inicial funcional de Paladín y Mago, con atributos y estadísticas comprensibles.
- Botín de criaturas, consumibles y recompensas de misiones.
- Rutinas simples de NPC y cambios visibles de Greenhollow según el avance.
- Tutorial contextual de movimiento, interacción, esquiva y combate.
- Opciones de accesibilidad: volumen, tamaño/contraste de interfaz y sensibilidad de controles.

### P0 — Calidad y rendimiento
- Probar en teléfonos Android de gama baja, media y alta cuando haya dispositivos disponibles.
- Medir FPS, memoria, consumo, temperatura, tiempos de carga y tamaño de instalación.
- Comprobar rotación/orientación horizontal, safe areas, escalado y zonas táctiles.
- Probar guardado/carga, interrupciones de aplicación, reinicio y migración de partidas.
- Resolver errores críticos, warnings relevantes y regresiones; realizar una partida completa de principio a fin.
- Publicar una beta candidata solo después de exportar, instalar y comprobar el APK en un dispositivo real.

## Definición de terminado

No se declarará terminado por tener documentación, escenas que cargan o una APK que exporta. Se exige:
- Una partida completa del prólogo, con inicio, objetivos, ruinas, jefe menor y cierre.
- Arte integrado y revisado en el juego, no solo arte conceptual o documentos.
- Misiones, inventario, recompensas y guardado probados.
- Controles táctiles cómodos y UI legible en móvil.
- Pruebas automatizadas correctas y prueba manual de dispositivo.
- Informe de limitaciones conocidas y tamaño real de la instalación.

## Restricciones permanentes

- El mundo completo mantiene exactamente cinco regiones principales; este bloque solo entrega el prólogo y la primera zona.
- La arquitectura de NPC debe admitir 100 iniciales y crecer a 150.
- No hay compañeros reclutables de aventura; solo jugador, mascotas y monturas.
- Mantener las clases iniciales Paladín y Mago.
- El APK instalado final debe permanecer por debajo de 1 GB, objetivo que se valida con mediciones reales.
- AEVARYN y su universo deben ser originales; ninguna franquicia existente se copia.

## Cadena narrativa propuesta para la implementación

Los siguientes IDs quedan reservados para el prólogo y no deben reutilizarse:

| ID | Misión | Emisor / inicio | Objetivo y conclusión |
|---|---|---|---|
| `B01_M01` | Una luz entre los árboles | Secuencia inicial junto al arco antiguo | Despertar, recuperar el control, hablar con Maela y aprender interacción. |
| `B01_M02` | Voces de Greenhollow | Maela | Conocer a los ocho habitantes. La recompensa de 30 EXP ya tiene una primera implementación jugable. |
| `B01_M03` | Lo que la laguna no refleja | Nima e Iria | Investigar luciérnagas, reunir muestras de hierba luminosa y setas azules, y examinar la orilla. |
| `B01_M04` | Metal que recuerda | Eldo y Taren | Recuperar mineral de cobre y cristal verde; Taren marca el acceso a la estructura antigua. |
| `B01_M05` | El sello bajo la piedra | Arco / cámara de ruinas | Activar un mecanismo con pistas descubiertas en el valle; abrir una ruta corta de exploración. |
| `B01_M06` | El guardián del eco | Cámara interior | Leer avisos de ataque, esquivar y vencer al guardián menor. |
| `B01_M07` | Seis señales, una ausencia | Primer fragmento / eco final | Resolver el misterio local, entregar la primera revelación y cerrar el prólogo. |

### Reglas de implementación de la cadena

- Una misión puede desbloquear la siguiente, pero el jugador conserva libertad para explorar Greenhollow y hablar con los NPC en cualquier orden cuando no exista una dependencia narrativa.
- Cada objetivo debe tener un verbo claro, un contador o un punto de interacción y una actualización inmediata del diario.
- Las misiones no se completan por visitar un NPC si falta una acción de mundo; hablar, recoger, examinar, activar y derrotar son objetivos distintos.
- Los diálogos cambian con el estado de misión y no repiten la primera línea como si nada hubiera ocurrido.
- Las recompensas se marcan como reclamadas en la misma operación persistente que concede los objetos/EXP.
- Si el jugador cierra la aplicación durante una misión, al volver debe conservar la etapa, los objetos, las criaturas derrotadas y los mecanismos activados.
- El guardián menor no debe ser una simple bolsa de vida: incluirá al menos dos patrones telegrafiados, una ventana segura de castigo y una fase de presión final.
- El cierre del prólogo debe completar el conflicto de la cámara local, pero dejar una pista de las otras regiones y del misterio mayor sin revelar toda la mitología.

### Contenido mínimo de la cámara de ruinas

- Umbral exterior reconocible desde el valle y entrada bloqueada hasta cumplir requisitos narrativos.
- Sala de acceso con inscripción breve y pista visual del mecanismo.
- Cámara central con mecanismo de activación y respuesta visual/sonora.
- Arena del guardián con espacio para movimiento, esquiva y lectura de ataques.
- Altar del fragmento con escena de revelación y punto de guardado/retorno.
- Salida y retorno claro a Greenhollow; no dejar al jugador atrapado tras completar el encuentro.

### Recompensas de cierre previstas

- EXP suficiente para reconocer el logro sin saltos excesivos de nivel.
- Una reliquia de misión no descartable que represente el primer eco del Cristal.
- Desbloqueo de una entrada de diario sobre los Seis Custodios.
- Cambio ambiental visible en la laguna y una reacción distinta de Maela, Taren, Iria y Nima.
- Una señal de ruta futura que anuncie el Bloque 02 sin desbloquear todavía regiones incompletas.
