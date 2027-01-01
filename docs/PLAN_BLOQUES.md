# Desarrollo por bloques — Las Crónicas del Cristal Eterno

## Método de trabajo

El juego se construirá en bloques de contenido jugables. Cada bloque tendrá una zona o capítulo reconocible, sistemas necesarios, contenido propio y criterios de aceptación. Un bloque no se considera terminado solo porque la escena cargue: debe superar revisión visual, jugable, técnica y de rendimiento.

Los bloques podrán ampliarse durante el desarrollo, pero no se empezará a producir en masa el siguiente bloque mientras el actual tenga defectos críticos en sus fundamentos. Los sistemas compartidos se diseñarán para reutilizarse sin repetir contenido ni acoplar regiones entre sí.

## Estructura del mundo: cinco regiones

El mundo principal estará formado por **exactamente cinco regiones principales**. Cada región contendrá varias ciudades, pueblos y zonas de exploración; no serán cinco mapas aislados ni cinco aldeas repetidas. La distribución concreta, nombres definitivos, culturas y conexiones se diseñarán durante los bloques narrativos y de mundo, sin improvisar ahora detalles que todavía no estén aprobados.

Cada región deberá tener:
- Una identidad geográfica y visual reconocible, con biomas, arquitectura, iluminación y clima propios.
- Una ciudad o núcleo urbano principal y varios pueblos, asentamientos o enclaves secundarios, según su escala.
- Zonas exteriores conectadas: caminos, naturaleza, ruinas, cuevas, mazmorras y lugares secretos.
- Criaturas, fauna, recursos y peligros característicos, con variantes justificadas por el ecosistema.
- NPC, culturas, economía, conflictos, historias y misiones propias.
- Rutas y conexiones lógicas con las demás regiones, desbloqueadas según la progresión narrativa.
- Contenido opcional que premie la exploración y permita descubrir historias fuera de la misión principal.

El diseño debe permitir viajar entre asentamientos y zonas de una misma región, y entre regiones cuando la historia y los sistemas de viaje lo permitan. Se mantendrán continuidad geográfica, escala comprensible y tiempos de desplazamiento razonables para el jugador.

**El Bloque 01 es solo el prólogo y la primera zona jugable del mundo; no representa la totalidad de las cinco regiones.** La arquitectura técnica debe admitir que las cinco regiones se incorporen gradualmente por bloques, con escenas y recursos modulares y sin duplicar sistemas compartidos.

## Mapa de bloques previsto

| Bloque | Contenido | Resultado esperado |
|---|---|---|
| 01 | Prólogo: El despertar del Valle Esmeralda | Primera experiencia completa, desde el inicio hasta el primer misterio resuelto. |
| 02 | Las rutas exteriores | Nuevas zonas naturales, fauna, campamentos, eventos y exploración avanzada. |
| 03 | Las primeras ruinas | Mazmorra completa, trampas, acertijos, élite y jefe original. |
| 04 | Greenhollow viva | Rutinas, relaciones, misiones ramificadas, comercio y cambios persistentes en la aldea. |
| 05 | Profundización del personaje | Habilidades, equipo, atributos, fabricación y especialización de Paladín y Mago. |
| 06+ | Nuevas regiones y capítulos | Expansión progresiva del mundo, sus culturas, criaturas, mazmorras y trama principal. |

Esta planificación es modular: el número y alcance de los bloques posteriores se ajustará según las necesidades reales del juego.

---

# Bloque 01 — Prólogo: El despertar del Valle Esmeralda

## Propósito

Convertir Greenhollow y su valle en una primera experiencia de RPG completa y convincente. El jugador debe comprender el mundo, conectar con algunos de sus habitantes, aprender a explorar y combatir, y descubrir que la Quietud está alterando algo mucho más antiguo que la aldea.

## Experiencia del jugador

1. Llegar al Valle Esmeralda mediante una introducción narrativa breve y visual.
2. Aprender el movimiento, la cámara y la interacción sin tutoriales invasivos.
3. Conocer a habitantes seleccionados de Greenhollow y recibir encargos con contexto.
4. Explorar caminos, bosque, laguna y puntos de interés; encontrar recursos y secretos.
5. Enfrentarse a criaturas con patrones legibles, aprender a atacar y esquivar.
6. Investigar el primer indicio de la Quietud y acceder a una pequeña zona de ruinas.
7. Resolver el misterio local y cerrar el prólogo con una revelación que impulse el siguiente bloque.

## Contenido propio del bloque

- Valle Esmeralda y aldea Greenhollow, con zonas interiores/exteriores diferenciadas.
- Protagonista con animaciones direccionales y estados de reposo, movimiento, ataque, daño y esquiva.
- Paladín y Mago con estilos de combate reconocibles, habilidades y respuesta visual distinta.
- NPC principales del prólogo con retratos o sprites diferenciados, diálogos contextualizados y objetivos claros.
- Criaturas regionales con siluetas, animaciones, comportamiento y patrones diferenciados.
- Una cadena de misiones con inicio, desarrollo, decisión o descubrimiento y conclusión.
- Un encuentro de élite o jefe menor diseñado para enseñar lectura de ataques y uso de habilidades.
- Inventario inicial, recompensas, experiencia, subida de nivel y guardado/carga coherentes.
- HUD táctil adaptado a Android horizontal, con controles configurables y zonas de toque cómodas.
- Sonido provisional original o efectos libres correctamente licenciados; no reutilizar audio de otras franquicias.

## Orden de producción

### 01A — Fundamentos visuales y de escena
- Definir dirección de arte 2D original: paleta, iluminación, formas, materiales y escala.
- Sustituir progresivamente las primitivas de prototipo por escenarios y recursos gráficos consistentes.
- Separar escenario, objetos interactivos y actores en escenas/nodos reutilizables.
- Resolver profundidad por eje Y y oclusión correcta entre jugador, NPC, árboles y edificios.
- Crear una guía visual para mantener coherencia en futuros bloques.

### 01B — Protagonista y controles
- Completar sprites y animaciones del protagonista.
- Movimiento con aceleración/respuesta controlada, colisiones y deslizamiento fiable.
- Esquiva con ventana de invulnerabilidad claramente indicada y enfriamiento equilibrado.
- Controles táctiles sin solapamientos; soporte de teclado para pruebas.

### 01C — Combate y criaturas
- Diferenciar ataques básicos, habilidades y recuperación de cada clase.
- Señales visuales/sonoras antes de ataques enemigos; impacto, daño y derrota.
- IA por estados y navegación sin atravesar obstáculos.
- Variantes regionales con comportamientos propios y un encuentro de élite.

### 01D — Greenhollow, NPC y misiones
- Diálogos con contexto y presentación visual coherente.
- Misiones con objetivos, progreso, recompensas y persistencia.
- NPC clave con identidad, motivaciones y reacciones a los acontecimientos del prólogo.
- Evitar que los habitantes sean simples marcadores repetidos.

### 01E — Cierre, guardado y auditoría
- Guardar/restaurar misión, inventario, progreso, posición y estado del mundo.
- Revisar accesibilidad, legibilidad, ritmo, dificultad y estabilidad.
- Probar el prólogo de principio a fin en Godot 4.3.
- Corregir defectos críticos y documentar lo que queda pendiente antes de iniciar el bloque 02.

## Criterios de aceptación del Bloque 01

El bloque solo se acepta cuando:
- La introducción y la cadena de misiones pueden completarse de principio a fin.
- No quedan actores dibujados como simples primitivas de depuración en el recorrido principal.
- El orden de profundidad funciona al pasar delante y detrás de objetos.
- Movimiento, colisiones, esquiva, ataques y habilidades responden de forma consistente.
- Las criaturas tienen animaciones y patrones distinguibles.
- Los diálogos, objetivos y recompensas son comprensibles y se guardan correctamente.
- La interfaz se puede usar cómodamente en pantalla horizontal de teléfono.
- La escena y los recursos superan pruebas automatizadas y una revisión visual/jugable.
- Se comprueba rendimiento en dispositivos objetivo cuando exista una compilación interna autorizada.

## Límites de calidad y originalidad

Sword Art Online es únicamente una referencia general de ambición, inmersión y emoción. No se copiarán su mundo, personajes, nombres, diseños, vestuario, mapas, escenas, interfaz, música, historia ni elementos distintivos. La mitología de los Seis Custodios, el Cristal Eterno y la Quietud se desarrollará con diseños y reglas propias.

No hay compañeros reclutables de aventura. Se mantienen el personaje del jugador, mascotas y monturas. La arquitectura de NPC debe admitir 100 personajes iniciales y ampliarse hasta 150 sin rehacer el sistema.

## Estado al iniciar el bloque

La escena 2D y el bucle básico de exploración/combatir/guardar ya existen como prototipo. El movimiento con deslizamiento de colisión y la prueba de humo de Godot 4.3 han pasado. El arte, la profundidad por eje Y, las animaciones completas, la IA, la narrativa jugable y la interfaz final siguen pendientes. No confundir el prototipo funcional con el bloque terminado.

**Regla de compilación:** no generar APK hasta completar todos los bloques previstos para la primera versión y realizar la auditoría integral de calidad. El objetivo de menos de 1 GB se verificará midiendo el paquete real, nunca por estimación.
