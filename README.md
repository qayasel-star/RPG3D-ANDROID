# RPG3D-ANDROID

Proyecto independiente de RPG 3D para Android desarrollado con Godot 4.3.

## Estado actual

La rama `main` contiene una primera zona 3D del Valle Esmeralda, protagonista en tercera persona, selección de clase, joystick táctil, fauna ambiental, aldea y criaturas prototipo.

### Acciones que ya se pueden probar
- Mover al personaje con joystick táctil o teclado WASD/flechas.
- Elegir Paladín o Mago al iniciar.
- Acercarse a los ocho habitantes de Greenhollow y hablar con ellos mediante el botón contextual o la tecla **E**.
- Recoger depósitos de cristales, minerales, hierbas y hongos mediante el botón contextual o **E**. Cada depósito se recoge una sola vez por sesión.
- Abrir el diario con **J** y la mochila con **B** (estas pantallas siguen siendo prototipos visuales).
- Activar efectos visuales de habilidades con los botones de la interfaz o las teclas **1–4**.

## Validación

El workflow de GitHub Actions importa el proyecto y ejecuta una prueba de carga de escena en Godot 4.3 con renderizador Compatibility. La validación más reciente de la primera interacción terminó correctamente.

Esta prueba automatizada no sustituye una revisión visual en un dispositivo Android. Todavía no hay APK publicado ni se ha certificado el rendimiento en móviles. El combate, la IA enemiga, las misiones con progreso, el guardado persistente y el inventario completo siguen pendientes.

## Cómo ejecutar en Godot

1. Descarga o clona este repositorio.
2. Abre Godot 4.3.
3. Importa el proyecto seleccionando la carpeta raíz que contiene `project.godot`.
4. Espera a que termine la importación y ejecuta el proyecto con **F6/F5** o el botón de ejecutar proyecto.

La exportación Android se mantiene separada de la validación automática.
