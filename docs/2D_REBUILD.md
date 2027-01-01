# Reconstruccion 2D — Valle Esmeralda

## Vision creativa

Construir un RPG de fantasia 2D cenital para Android con la ambicion de inmersion, aventura, progresion y fuerza emocional de los grandes RPG de fantasia. Sword Art Online puede servir unicamente como referencia general de ambicion y sensacion de aventura; el juego debe conservar una identidad completamente original.

No copiar personajes, nombres, diseños, vestuario, escenarios, mapas, escenas, interfaz, musica, historia, sistemas distintivos ni recursos protegidos de SAO u otras franquicias. El universo, su mitologia, personajes, criaturas, arte, musica y mecanicas deben ser propios.

## Pilares de experiencia

- Mundo vivo: regiones con identidad geografica, clima, ciclos ambientales, asentamientos, rutas, secretos, ruinas y mazmorras.
- Exploracion gratificante: descubrimientos, tesoros, recursos, historias ambientales, atajos y peligros que recompensen la curiosidad.
- Combate activo y legible: movimiento responsivo, esquiva, ataques encadenados, habilidades con identidad de clase, telegráficos claros, enemigos con patrones y jefes memorables.
- Progresion significativa: atributos, niveles, equipo, habilidades, especializaciones y decisiones de desarrollo con consecuencias jugables.
- Narrativa emocional: NPC con motivaciones, rutinas, relaciones, memoria de acciones del jugador, misiones ramificadas y consecuencias persistentes.
- Fantasia visual coherente: escenarios dibujados, siluetas reconocibles, animaciones fluidas, efectos expresivos y una interfaz elegante que funcione en pantallas tactiles.
- Accesibilidad y rendimiento: controles configurables, lectura clara, opciones de asistencia y rendimiento estable en Android.

## Identidad del proyecto

- Titulo de trabajo narrativo: Las Cronicas del Cristal Eterno.
- Mitologia propia: los Seis Custodios, el Cristal Eterno y la Quietud.
- Primera zona: Valle Esmeralda y la aldea Greenhollow.
- Clases iniciales: Paladin y Mago; ampliar solo cuando las clases actuales tengan identidad y profundidad.
- No hay compañeros reclutables de aventura. Se mantienen el personaje del jugador, mascotas y monturas.
- Catalogo inicial de 100 NPC unicos, con arquitectura preparada para crecer a 150.
- Mundo y contenido escalables por regiones, sin limitar la variedad de criaturas, mazmorras y actividades.

## Decision tecnica

El proyecto deja de iniciar en 3D. La escena principal oficial es `scenes/main_2d.tscn`, basada en `Node2D`, y el renderizado usa el flujo 2D de Godot. Los scripts, shaders y escenas 3D anteriores quedan fuera del flujo de ejecucion y no deben ampliarse mientras esta reconstruccion siga activa.

- Camara cenital 2D, orientacion horizontal y lectura clara en pantallas pequenas.
- Sustituir progresivamente primitivas de prototipo por arte 2D original: tilesets, escenarios por capas, sprites de personajes y criaturas, animaciones direccionales y efectos.
- Separar actores y elementos del escenario para ordenar profundidad correctamente por posicion Y.
- Mantener sistemas desacoplados y ampliables; evitar scripts monoliticos cuando se incorporen mas regiones y actores.
- Objetivo de paquete Android instalado inferior a 1 GB, sujeto a medicion de una compilacion final real.

## Primera zona jugable

- Valle de 2200 x 1500 unidades con laguna, senderos, bosque y aldea Greenhollow.
- Protagonista controlable con teclado y joystick tactil.
- Ocho habitantes identificados por nombre y ocupacion, con interacciones contextuales.
- Cuatro tipos de recursos recolectables.
- Diario con objetivo inicial de conocer a los habitantes.
- Boton de interaccion y tecla E/Enter/Espacio.

## Bucle de juego objetivo

1. Explorar y orientarse por el valle.
2. Hablar con habitantes, conocer sus historias y descubrir rumores.
3. Recolectar, fabricar y administrar recursos.
4. Investigar ruinas y rastros de la Quietud.
5. Combatir criaturas con habilidades, esquivas y decisiones tacticas.
6. Completar misiones, obtener recompensas y desarrollar al personaje.
7. Descubrir nuevas zonas, mazmorras, jefes y fragmentos de la historia.

## Sistemas que no deben considerarse terminados

- Arte final, spritesheets, animaciones por direccion, efectos y tilesets.
- Profundidad visual por eje Y, colisiones detalladas y navegacion de NPC/criaturas.
- Combate, IA enemiga, habilidades de Paladin y Mago, esquiva y jefes.
- Misiones ramificadas, inventario, equipo, fabricacion y progresion.
- Rutinas, relaciones y memoria de NPC.
- Sonido, musica original, accesibilidad, optimizacion y pruebas en distintos telefonos.

## Criterios de calidad

- El jugador y cada actor se distinguen claramente y se integran con el escenario.
- El orden de profundidad es natural: los actores pueden pasar delante y detras de objetos.
- Las animaciones de movimiento, ataque, impacto, habilidad y derrota tienen continuidad y respuesta.
- Los controles tactiles permiten mover, esquivar, atacar e interactuar sin interferencias.
- Las colisiones son coherentes y no atrapan al jugador.
- El HUD es legible y adaptable a distintas resoluciones y relaciones de aspecto.
- Cada sistema se prueba en Godot 4.3; la compilacion no equivale a calidad visual o jugable.
- La calidad se revisa en conjunto antes de declarar el juego terminado.

## Politica de compilacion

No generar ni entregar APK de prueba durante la reconstruccion. Se permiten validaciones internas de carga y pruebas automatizadas de Godot, pero la compilacion Android se reserva hasta completar y revisar arte, escenarios, personajes, criaturas, animaciones, controles, combate, interfaz, contenido y rendimiento. Antes de publicar se medira el tamano real del paquete instalado.

## Estado actual

La escena 2D esta conectada como escena de inicio. La prueba automatica de Godot 4.3 comprueba la carga de esta escena y el marcador `2D_SCENE_READY`. El prototipo actual sigue siendo una base funcional, no una version visual ni jugablemente terminada.