# Auditoría visual del Bloque 01 — AEVARYN

## Alcance real de la escena 2D

La escena principal activa es `scenes/main_2d.tscn`, controlada por `scripts/main_2d.gd`. La presentación actual es un prototipo cenital 2D dibujado principalmente mediante `_draw()` y nodos visuales ligeros. Este documento describe lo que existe en esta rama; no declara el arte como final.

## Entorno y composición

- Mundo de prueba de 2200 × 1500 unidades, con terreno verde, variación de hierba y detalles de suelo deterministas.
- Laguna ovalada con varias capas de agua, reflejos sencillos y juncos de ribera.
- Camino de tierra que conecta la zona de la laguna con Greenhollow y el borde del valle.
- Bosque perimetral con árboles de varias escalas, sombras y sotobosque de rocas/arbustos.
- Aldea con cuatro volúmenes de vivienda, pozo, puesto, huerto, leña, faroles, flores y señal de entrada.
- Depósitos de hierbas, cristales, setas y mineral, con siluetas y colores diferenciados.

**Limitación:** gran parte del escenario sigue construido con primitivas 2D. No equivale todavía a un tileset ilustrado, fondos pintados, props con textura ni capas de oclusión artísticas finales. Los árboles y edificios requieren sprites propios y revisión de profundidad.

## Personajes y criaturas

- Protagonista: atlas 2D de 32 × 32 por celda con cuatro direcciones y ciclos de caminar/reposo configurados.
- Ocho NPC con nombres, roles, colores, ropa por capas y pequeños accesorios asociados a su oficio.
- Dos variantes hostiles presentes: Limo errante y Limo sombrío. Sus siluetas, rasgos, brillos, barras de vida y estados de anticipación/impacto difieren.
- El render de NPC y enemigos está separado en `scripts/actor_visual_2d.gd` y se ordena con una capa Y-sort.

**Limitación:** los NPC y limos aún son dibujos procedurales, no spritesheets ilustrados de alta calidad. No hay conjuntos completos de animación de ataque, daño, derrota o interacción para todos los actores. Las cinco criaturas ambientales y familias del bestiario no deben considerarse implementadas en esta escena por estar documentadas.

## Efectos y presentación

- Efectos de ataque físico y magia, Nova arcana, Guardia radiante y esquiva.
- Señales visuales de windup, recuperación e impacto para enemigos.
- HUD, diálogo, botones táctiles, joystick, diario y mochila de prototipo.

**Limitación:** los efectos son geométricos y ligeros. La interfaz necesita una pasada de diseño visual consistente, escalado y pruebas en varias resoluciones móviles.

## Criterios pendientes para cerrar el arte del Bloque 01

1. Sustituir el terreno, árboles, edificios, props y recursos geométricos por tiles y sprites ilustrados coherentes.
2. Crear spritesheets originales del protagonista: reposo, caminar, correr/esquivar, ataques, daño y derrota en cuatro direcciones.
3. Crear hojas de sprites individuales para cada NPC importante, con ropa, rostro, accesorios y animaciones propias.
4. Crear arte final de criaturas con siluetas legibles, animaciones de reposo, desplazamiento, ataque, impacto y derrota.
5. Añadir capas de primer plano/oclusiones para árboles, tejados y objetos altos, además de comprobar la ordenación Y en movimiento.
6. Rediseñar la interfaz con paneles, iconos, tipografía y barras consistentes, conservando áreas táctiles cómodas.
7. Revisar legibilidad a escala real en móvil, animación, contraste, composición, rendimiento y memoria.
8. Realizar una revisión visual manual dentro de Godot y una prueba en dispositivo Android.

## Validación técnica conocida

- La automatización de Godot 4.3 importa los recursos y ejecuta un smoke test de la escena principal.
- Ese smoke test verifica carga básica; no certifica la calidad artística ni sustituye la revisión visual interactiva.
- La prueba manual en teléfono, la auditoría de rendimiento y la revisión de la APK instalada siguen pendientes.
- Se ha autorizado una APK beta temprana para pruebas de instalación y jugabilidad, aunque el arte y parte del contenido sigan provisionales. La compilación automatizada se ejecuta por separado y debe confirmarse como exitosa antes de distribuir el archivo. La beta no representa el cierre visual ni la versión final.

## Regla de aceptación

Ningún recurso se marcará como arte final solo por dibujarse o cargar correctamente. La aceptación requiere inspección a tamaño de pantalla, coherencia con la dirección de arte de AEVARYN, animación legible, buena oclusión y rendimiento estable.
