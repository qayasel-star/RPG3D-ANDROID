# Reestructuracion 2D — Valle Esmeralda

## Decision de direccion

El proyecto deja de iniciar en 3D. La escena principal oficial es `scenes/main_2d.tscn`, basada en `Node2D`, y el renderizado del proyecto usa el flujo 2D de Godot. Los scripts, shaders y escenas 3D anteriores quedan fuera del flujo de ejecucion y no deben ampliarse mientras esta reconstruccion siga activa.

## Direccion visual

- RPG de fantasia con camara cenital (top-down), orientacion horizontal y lectura clara en pantallas pequenas.
- Arte 2D estilizado, con siluetas limpias, paleta natural, contraste suficiente y animaciones cortas expresivas.
- El prototipo actual dibuja el escenario y los personajes mediante primitivas 2D para validar escala, distribucion, camara y legibilidad. No se considera arte final.
- Siguiente sustitucion visual: sprites originales por capas (suelo, caminos, agua, arboles, edificios, personajes, criaturas, efectos), con atlas y animaciones por direccion.
- Evitar volver a modelos 3D, camara 3D, shaders 3D o controles de tercera persona.

## Primera zona jugable

- Valle de 2200 x 1500 unidades con laguna, senderos, bosque y aldea Greenhollow.
- Protagonista controlable con teclado y joystick tactil.
- Ocho habitantes identificados por nombre y ocupacion, con interacciones contextuales.
- Cuatro puntos de recoleccion de recursos; los nodos recogidos desaparecen y actualizan la mochila durante la sesion.
- Diario con objetivo inicial de conocer a los habitantes.
- Boton de interaccion y tecla E/Enter/Espacio.

## Bucle de juego objetivo

1. Explorar el valle y descubrir puntos de interes.
2. Hablar con habitantes para recibir contexto, rumores y objetivos.
3. Recolectar recursos visibles y administrar la mochila.
4. Investigar ruinas y rastros de la Quietud.
5. Enfrentarse a criaturas mediante combate 2D legible y responsivo.
6. Completar misiones, obtener recompensas y desarrollar al personaje.

## Sistemas que aun no deben considerarse terminados

- Arte final, spritesheets, animaciones por direccion, efectos y tilesets.
- Colisiones detalladas y navegacion de NPC/criaturas.
- Combate, IA enemiga, habilidades de Paladin y Mago.
- Misiones ramificadas, inventario persistente, equipo, guardado/carga y progresion.
- Sonido, musica, accesibilidad, optimizacion y pruebas en distintos telefonos.

## Criterios de calidad antes de ampliar contenido

- El jugador se lee claramente en movimiento y nunca se pierde bajo el escenario.
- Los controles tactiles no bloquean el movimiento ni las acciones simultaneas.
- Interaccion contextual con distancia, indicacion visual y respuesta inmediata.
- Colisiones coherentes, sin quedar atrapado en edificios o decoracion.
- HUD legible en resoluciones y relaciones de aspecto distintas.
- Cada nueva funcion debe probarse en Godot y en un dispositivo Android real.
- No declarar una fase visual terminada solo porque el proyecto compila.

## Estado de migracion

La escena 2D esta conectada como escena de inicio. La validacion automatica de Godot comprueba la carga de esta escena y el marcador `2D_SCENE_READY`. Se ha exportado un APK de depuracion de esta primera base 2D; la prueba visual y tactil real en Android sigue pendiente.

