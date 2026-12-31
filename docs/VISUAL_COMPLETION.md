# Cierre de fase visual y control de calidad — RPG3D-ANDROID

## Objetivo

Cerrar la primera zona visual del Valle Esmeralda antes de iniciar la validación de ejecución. Este documento distingue entre contenido presente en el repositorio, sistemas que solo tienen presentación visual y comprobaciones que aún requieren Godot.

## Inventario visual presente en la escena

### Entorno
- Terreno ondulado procedural de 48 × 48 unidades y colisión.
- Camino de tierra, laguna con material animado, rocas, arco/ruinas y zonas ambientales diferenciadas.
- Bosque, árboles con variaciones, arbustos, hierbas, helechos, flores, hongos, juncos y troncos.
- Cielo procedural, iluminación cálida, niebla, nubes móviles, luciérnagas, mariposas, polen y hojas.
- Shaders de terreno, agua y vegetación.

### Laguna y fauna
- Peces ornamentales, tortugas, libélulas, patinadores de agua, ranas, renacuajos y nenúfares.
- Animaciones ambientales procedurales de nado, aleteo, desplazamiento, balanceo y flotación.

### Criaturas
- Seis prototipos fantásticos iniciales.
- Cuatro criaturas pequeñas adicionales y tres criaturas medianas.
- Las criaturas enumeradas son prototipos visuales; no deben considerarse enemigos jugables ni IA terminada.

### Aldea y personajes
- Greenhollow: tres casas, pozo, tablón, mercado, huerto, bancos, barriles y faroles.
- Ocho NPC con nombre, rol, ID y accesorios visuales diferenciados.
- Microanimaciones de reposo. No hay todavía rutinas, navegación ni diálogos funcionales.

### Protagonista e interfaz
- Protagonista procedural con cámara de tercera persona y animación corporal.
- Controles táctiles y soporte de teclado.
- Pantalla de selección Paladín/Mago, HUD, barras, accesos visuales, diario e inventario.
- El diario, el inventario y los espacios de habilidades son actualmente presentación/prototipo; no equivalen a sistemas de juego completos.

## Criterios para declarar cerrada la fase visual

La fase visual no se declara terminada únicamente por tener modelos y código guardados. Antes de pasar a la validación se debe revisar:

1. Que el proyecto abra en Godot 4 sin errores de parseo ni recursos ausentes.
2. Que la escena principal cargue y todos los nodos se creen sin errores en tiempo de ejecución.
3. Que el personaje, cámara, controles táctiles y selección de clase funcionen en la escena.
4. Que los paneles de HUD, diario e inventario se vean correctamente en proporciones móviles y no tapen controles.
5. Que terreno, agua, vegetación, fauna, NPC y criaturas se rendericen sin intersecciones graves, elementos flotantes ni posiciones fuera de zona.
6. Que las animaciones ambientales no produzcan saltos, rotaciones erráticas ni desplazamientos fuera de sus hábitats.
7. Que el rendimiento sea aceptable en un dispositivo Android de gama de entrada y que no se creen demasiados nodos o materiales innecesarios.
8. Que se comprueben orientación, escala de interfaz, legibilidad y zonas seguras de pantalla en Android.

## Primera interacción jugable incorporada

- Botón contextual táctil y tecla E para interactuar.
- Detección de proximidad con los ocho NPC y diálogos breves rotativos por personaje.
- Recolección de ocho depósitos de recursos; cada depósito se recoge una vez por sesión y sus cantidades se mantienen en memoria durante esa ejecución.
- La mochila visual todavía no refleja esas cantidades y no existe guardado persistente.
- La validación de GitHub Actions para esta incorporación terminó correctamente.

## Estado de validación

- Código y recursos: presentes en la rama principal según el estado actual del repositorio.
- Ejecución headless y smoke test de escena en GitHub Actions: superados para la última incorporación.
- Ejecución interactiva en el editor Godot: pendiente de revisión manual.
- Prueba en dispositivo Android: pendiente.
- APK: no generado.
- No se debe afirmar que el proyecto está probado hasta completar estas comprobaciones.

## Siguiente bloque técnico

Una vez revisado el inventario visual, preparar una validación automatizada de Godot separada del flujo de exportación Android. La validación debe importar el proyecto, ejecutar una comprobación headless y guardar logs/artifacts de diagnóstico. El flujo de APK debe permanecer manual y desactivado hasta que la fase visual esté cerrada y exista autorización expresa para compilar.
