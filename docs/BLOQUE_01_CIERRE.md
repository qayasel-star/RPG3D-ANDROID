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
