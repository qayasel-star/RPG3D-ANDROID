# Guía de dirección de arte 2D — AEVARYN

## Objetivo visual
AEVARYN debe sentirse como un RPG de fantasía dibujado a mano, cálido y aventurero, con lectura clara en teléfono horizontal. La ambición de inmersión puede inspirarse en grandes RPG, pero la identidad visual, diseños y recursos serán originales.

## Lenguaje visual
- **Entorno:** ilustración 2D cenital de fantasía, formas orgánicas y siluetas reconocibles. Evitar el aspecto de prototipo geométrico.
- **Materiales:** madera envejecida, piedra con variación tonal, tejados de teja o paja, vegetación por capas, agua con reflejos discretos y caminos integrados en el terreno.
- **Paleta del Valle Esmeralda:** verdes musgo y esmeralda, tierras cálidas, madera tostada, agua turquesa apagada y acentos de luz dorada.
- **Luz:** iluminación ambiental suave; magia y objetos interactivos pueden usar acentos luminosos controlados.
- **Siluetas:** protagonista, NPC y criaturas deben distinguirse a tamaño móvil por contorno, proporción y animación, no solo por color.
- **Interfaz:** paneles compactos, tipografía legible, iconografía consistente, áreas táctiles amplias y jerarquía clara.

## Cámara y escala
- Cámara cenital 2D con desplazamiento suave y límites definidos por zona.
- Mantener escala coherente entre protagonista, NPC, puertas, mobiliario, vegetación y criaturas.
- La base actual del mundo de prueba es 2200 × 1500 unidades; es escala de prototipo, no límite de futuras regiones.
- Los elementos esenciales deben conservar legibilidad en distintas resoluciones y relaciones de aspecto Android.

## Reglas de sprites y animación
- El punto de apoyo será el centro inferior de los pies/base de contacto, no el centro visual del cuerpo.
- Animaciones direccionales mínimas: reposo y desplazamiento en cuatro direcciones; añadir ataque, daño, esquiva y derrota según cada actor.
- Los ciclos deben conservar escala, encuadre, iluminación y posición del punto de apoyo.
- Los efectos no deben ocultar la silueta ni tapar señales de peligro.
- Los NPC importantes requieren rasgos, vestuario y paleta propios; no basta con cambiar el color de una figura genérica.

## Profundidad y oclusión
- El orden visual de actores dependerá de la coordenada Y de su punto de apoyo.
- Un actor detrás de un árbol, edificio u objeto alto debe quedar oculto por su capa frontal; delante debe dibujarse por encima.
- Separar terreno, decoración de fondo, cuerpos/actores y primer plano de objetos altos. No usar un único índice Z fijo para todos los actores.
- Las zonas de colisión e interacción deben ser independientes de la imagen.
- Validar cruces delante/detrás de árboles, NPC y edificios, no solo posiciones estáticas.

## Arquitectura de recursos
- Tiles, objetos, actores y efectos serán recursos reutilizables agrupados por región.
- Mantener separadas las capas de terreno, decoración, colisión, interacción y oclusión.
- Evitar referencias cruzadas entre contenido regional y sistemas globales; los datos de NPC, criaturas, objetos y misiones deben ser ampliables.
- Preferir atlas optimizados y texturas adecuadas para Android; medir tamaño y memoria en auditoría, sin asumir cifras.

## Criterio de aceptación visual
Un recurso no se considera final por estar integrado o cargar sin errores. Debe revisarse a escala real de teléfono, con fondo, iluminación y animación. No se aceptarán primitivas geométricas como representación final de protagonistas, NPC, criaturas ni edificios del recorrido principal.

## Estado de implementación
Esta guía define el objetivo y criterios, no certifica que el prototipo actual ya los cumpla. El escenario, actores, profundidad Y y parte de las animaciones siguen pendientes de sustitución y auditoría durante el Bloque 01A.
