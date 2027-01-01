# Diseño de jugabilidad y progresión — RPG3D-ANDROID

Este documento fija la dirección de diseño para que los sistemas futuros encajen con el mundo, la interfaz y los recursos visuales existentes. No declara implementadas mecánicas que todavía son solo diseño.

## Dirección narrativa
La historia y su estructura modular se especifican en `docs/STORY_CHRONICLES.md`. El mundo debe admitir capítulos y regiones añadidos posteriormente sin reescribir el contenido ya publicado.

## Bucle principal de juego
1. Explorar el valle y descubrir puntos de interés.
2. Hablar con NPC y aceptar objetivos.
3. Completar tareas de exploración, combate, recolección o descubrimiento.
4. Recibir experiencia, monedas y objetos.
5. Subir de nivel, mejorar atributos y desbloquear habilidades.
6. Prepararse para retos y zonas de mayor dificultad.

## Misiones
- **Principales:** progresan la historia y desbloquean nuevas zonas.
- **Secundarias:** amplían personajes, lugares y trasfondo.
- **Encargos:** objetivos repetibles de combate, recolección o entrega, con límites y recompensas equilibradas.
- Cada misión tendrá ID estable, NPC emisor, requisitos, objetivos por etapas, estado, marcadores, recompensa y condiciones de desbloqueo.
- Estados previstos: bloqueada, disponible, aceptada, en progreso, completada y reclamada.
- Evitar objetivos ambiguos: mostrar progreso y una indicación clara del siguiente paso.

## Experiencia y niveles
- La experiencia se obtiene de misiones, descubrimiento, exploración y derrotar enemigos.
- Cada nivel concede progreso medible y puede otorgar puntos de atributo o recompensas en hitos.
- La curva de experiencia debe crecer gradualmente, con límites contra la repetición abusiva de actividades.
- Los atributos previstos son salud, energía, fuerza, defensa y precisión/maestría; sus fórmulas se equilibrarán al implementar combate.
- Las habilidades se desbloquean por nivel, hitos o requisitos de misión. No todas deben depender únicamente del nivel.

## Clases jugables

La selección inicial ofrece dos clases:

- **Paladín:** arquetipo de primera línea con espada y escudo, énfasis en salud, defensa, golpes físicos, protección y magia sagrada/curación.
- **Mago:** arquetipo de distancia con bastón, énfasis en energía, maestría mágica, proyectiles y control elemental de fuego, hielo y energía.

Cada clase tendrá identidad visual propia: silueta, equipo, paleta, postura, animaciones de reposo y movimiento, animaciones de ataque y efectos de habilidades. La primera capa de equipo visual añade coraza, escudo y espada con acentos dorados al Paladín; el Mago recibe manto arcano, bastón y cristal azul luminoso. Son accesorios visuales iniciales, no armas funcionales ni combate implementado. Sus habilidades, estadísticas y progresión deberán equilibrarse por separado, sin bloquear la ampliación futura de clases. La selección inicial se conserva en los datos del personaje. La pantalla de elección y el registro de la clase son una primera capa visual/de datos; el combate y las diferencias funcionales se implementarán y validarán después.

## Habilidades y recursos
- Familias visuales iniciales: físico, fuego, hielo, naturaleza, luz y energía.
- Cada habilidad tendrá icono, color, animación de activación, trayectoria si corresponde, impacto, partículas y señal de audio.
- Los efectos deben ser legibles en pantallas pequeñas y distinguir aliados, enemigos, daño, curación y estados.
- Presupuestar variantes de calidad y limitar partículas, luces dinámicas y transparencias para Android.

## Interfaz
- HUD: salud, energía, nivel, experiencia, objetivo activo y cuatro accesos rápidos iniciales.
- Diario: misiones principales/secundarias, descripción, etapas y recompensas.
- Personaje: atributos, puntos disponibles y resumen del equipo.
- Habilidades: árbol por familias, requisitos, coste y descripción.
- Inventario: categorías, rareza, cantidad, comparación y espacio para recursos.
- Los paneles deben escalar a distintas relaciones de pantalla y mantener controles táctiles cómodos.

## Reglas de arquitectura
- Separar datos de misiones, tablas de experiencia, habilidades, recompensas y presentación.
- Usar IDs estables para misiones, habilidades, objetos y NPC.
- Preparar guardado local de progreso y estados de misión.
- Mantener el contenido ampliable por zonas sin rehacer los sistemas base.
- Implementar y balancear las mecánicas después de cerrar la fase visual; validar en Godot antes de considerar cualquier sistema terminado.

## Estado de esta entrega
Se añade al HUD una placa visual de nivel/experiencia y cuatro espacios reservados para habilidades. Son elementos de presentación con valores ilustrativos; todavía no conceden experiencia, suben niveles ni activan habilidades.


## Primera capa de efectos visuales de habilidades

Se incorpora una previsualización visual local para los cuatro espacios de habilidad, sin daño, objetivos, coste de energía ni enfriamientos:
- Paladín: destellos de luz dorada, pulso circular y núcleo luminoso; las cuatro ranuras usan variaciones cromáticas para golpe, llama sagrada, escudo y curación.
- Mago: núcleo arcano luminoso y tres motas orbitantes; las ranuras diferencian energía, fuego, protección y magia de apoyo.
- Los efectos usan mallas simples y materiales emisivos, se expanden y desaparecen automáticamente para mantener un coste moderado.
- En escritorio, I, O, P y K muestran la previsualización de las ranuras 1–4 después de elegir clase.
- Esta es una demostración visual; las habilidades de combate reales y sus controles táctiles quedan pendientes.

## Diario de aventuras — maqueta visual

Se incorpora un panel de diario accesible desde el botón táctil «DIARIO» y con la tecla J en escritorio. Presenta ejemplos de misión principal, misión secundaria y encargo, además de una franja de recompensas previstas. El panel es exclusivamente de presentación: no existe todavía seguimiento persistente, aceptación, progreso, finalización ni concesión de recompensas. Los textos son muestras iniciales para la primera zona.
## Inventario y equipo — diseño del sistema

El inventario será una colección de datos independiente de la interfaz, con IDs estables y cantidades enteras. La mochila inicial tendrá 30 espacios de objeto, ampliables mediante hitos, mejoras o recompensas. Los objetos apilables comparten espacio hasta su límite; el equipo no apilable ocupa un espacio por unidad. Se prioriza capacidad por espacios y no peso, para evitar microgestión en móvil.

### Categorías y equipamiento
- **Equipo:** arma principal, mano secundaria/escudo, cabeza, pecho, manos, piernas, pies y accesorio. El Paladín podrá usar espada y escudo; el Mago, bastón y foco arcano. Las restricciones se definen por clase y tipo de objeto.
- **Recursos:** madera, piedra, minerales, fibras, hierbas, flores, hongos, pieles, semillas, cristales y esencias.
- **Consumibles:** pociones, comida, tónicos y objetos de utilidad.
- **Materiales especiales y miscelánea:** llaves, reliquias, objetos de misión y componentes raros.
- Cada definición de objeto incluye `item_id`, nombre, descripción, categoría, rareza, icono, valor, límite de pila y etiquetas. El estado de durabilidad se reserva para equipo que lo necesite.
- Rarezas previstas: común, poco común, raro, épico y legendario. Color, marco y efectos deben comunicar rareza sin depender únicamente del color.
- El inventario debe permitir filtrar, ordenar, inspeccionar, comparar equipo, equipar, usar, dividir pilas y descartar con confirmación. Los objetos de misión protegidos no se podrán descartar.

## Recolección de recursos — diseño del sistema

### Fuentes y herramientas
- **Vegetación:** árboles (madera, ramas, resina), arbustos (fibras, bayas), flores y hierbas (ingredientes), hongos (alquimia), juncos (fibras).
- **Geología:** vetas de piedra y minerales, cristales y depósitos especiales.
- **Fauna:** recursos obtenidos de criaturas mediante reglas de botín; evitar convertir toda fauna ambiental en objetivos de caza.
- **Hallazgos:** cofres, restos, ruinas, nodos ocultos y recompensas de exploración.
- Hacha para madera, pico para piedra/mineral y herramienta de recolección para plantas. Los recursos básicos pueden recogerse sin herramienta; nodos avanzados exigen herramienta o nivel adecuado.

### Flujo de recolección
1. El jugador se acerca a un nodo y aparece una indicación contextual de nombre, recurso y herramienta requerida.
2. Toca el botón de interacción; se reproduce una animación breve de herramienta o recogida, con sonido, partículas y barra de progreso.
3. Se valida distancia, estado del nodo, herramienta, requisitos y espacio libre en inventario.
4. Se añade la cantidad al inventario y se muestra una notificación breve; si no hay espacio, el nodo no se consume y se explica el motivo.
5. El nodo entra en agotamiento y reaparece tras un tiempo configurable, o se repone al cambiar de ciclo/instancia cuando el diseño lo justifique.

### Reglas y equilibrio
- Cada nodo usa `node_id`, `resource_id`, cantidad mínima/máxima, herramienta, nivel/requisito, tiempo de interacción, tiempo de reaparición, estado y región.
- Los nodos tienen estados disponible, en uso, agotado y reapareciendo. La recolección debe ser atómica para impedir duplicados cuando se añada multijugador.
- La cantidad y calidad pueden variar por región, rareza del nodo, herramienta y habilidades de recolección; evitar azar extremo y mostrar expectativas comprensibles.
- Evitar puntos de aparición explotables: distribuir nodos por bioma, mantener límites de densidad y aplicar tiempos de reaparición.
- Los recursos regionales desbloquean recetas y fomentan explorar nuevos escenarios. Las expansiones añaden definiciones y tablas de aparición sin modificar el núcleo.
- Los datos de objetos, recetas y nodos deben estar separados de la lógica y de la presentación, con IDs estables y migraciones de guardado.

### Fabricación y progresión futura
- Banco de trabajo para herramientas/equipo, fogón o cocina para alimentos, mesa de alquimia para pociones y estación arcana para componentes mágicos.
- Recetas con ingredientes, cantidades, estación, requisitos, resultado y posibles variantes de calidad.
- Recolección y fabricación pueden tener maestría propia, desbloqueando eficiencia o recetas, pero sin hacer obligatoria la repetición excesiva.
- Los materiales de misión se distinguen y no se pierden al descartar objetos comunes.

### Presentación visual y accesibilidad
- Nodos reconocibles a distancia mediante silueta, color, brillo moderado y pequeños indicadores; no llenar el mundo de marcadores permanentes.
- Animación específica por tipo: tala, minería, corte de hierbas y recogida. Efectos breves, sonido y texto de cantidad obtenida.
- Interfaz táctil con botones grandes, información breve y panel de detalle; compatible con pantallas estrechas.
- Presupuesto Android: reutilizar mallas/materiales, agrupar decoraciones estáticas, limitar partículas y luces, y activar efectos solo cerca del jugador.


### Prototipo visual de recursos del Valle Esmeralda
- Se incorporaron ocho agrupaciones de recursos distribuidas por el valle: dos nodos de cristal, dos vetas minerales, dos grupos de hierbas y dos conjuntos de hongos.
- Cada familia tiene silueta, materiales y color propios; los cristales incluyen núcleo emisivo pulsante y giro ambiental muy lento.
- Los nodos guardan metadatos de tipo y cantidad de muestra para facilitar su futura conexión al sistema de recolección.
- **Estado:** son elementos visuales de escenario. Todavía no tienen interacción, herramientas requeridas, agotamiento, reaparición ni entrega real al inventario.

## Estado de implementación — inventario y recolección

Se ha añadido una maqueta visual del inventario con botón «MOCHILA», tecla B, categorías, 12 espacios de ejemplo y contador ilustrativo de capacidad 08/30. Los objetos y cantidades son muestras estáticas. No existe todavía almacenamiento real, equipamiento, consumo, fabricación, nodos interactivos, recolección ni reaparición. La especificación anterior define el comportamiento que deberá implementarse y probarse posteriormente.

## Auditoría de implementación vigente — prototipo 2D Android

Esta sección prevalece sobre cualquier nota de estado anterior que describa exclusivamente maquetas visuales. Refleja el código de `scripts/main_2d.gd` y `scripts/actor_visual_2d.gd` en la rama `main`.

### Implementado y conectado
- **Movimiento:** joystick táctil y teclado, movimiento en ocho direcciones, colisiones, deslizamiento junto a obstáculos y cámara con límites.
- **Esquiva:** desplazamiento rápido direccional, ventana breve de invulnerabilidad y enfriamiento con feedback visual.
- **Clases:** cambio entre Paladín y Mago. El Paladín golpea a corta distancia y usa Guardia radiante; el Mago ataca a distancia y usa Nova arcana.
- **Combate:** selección de objetivo frontal, daño, enfriamiento, salud de enemigos, retroceso, aturdimiento, avisos de ataque, persecución y retorno al punto de origen.
- **Progresión:** experiencia por derrotas, subida de nivel, curación parcial al subir y visualización de clase/nivel/EXP.
- **NPC:** ocho habitantes de Greenhollow con diálogos propios, registro persistente de visitas e indicadores de misión/proximidad.
- **Misión inicial:** conocer a los ocho habitantes; al completar el objetivo se concede una sola recompensa de 30 EXP. El diario lista habitantes conocidos y pendientes. El estado de recompensa se guarda y se migra para impedir duplicaciones en partidas existentes.
- **Recolección:** cuatro nodos interactivos de muestra (hierba luminosa, cristal verde, setas azules y mineral de cobre), entrega de cantidades a una mochila de diccionario y persistencia de nodos consumidos.
- **Guardado:** posición, salud, clase, nivel, EXP, visitas, progreso de misión, inventario, nodos recolectados y estado/posición/salud de enemigos.

### Parcial o provisional
- La misión de conocer habitantes es una misión jugable inicial, pero no constituye la cadena narrativa completa del prólogo.
- El inventario conserva cantidades, pero no tiene todavía panel funcional de 30 espacios, equipamiento, uso/consumo, rarezas, división de pilas ni fabricación.
- El combate funciona, pero faltan animaciones dedicadas completas, botín, estadísticas ampliadas, estados alterados y más patrones de criaturas.
- Los actores tienen identidades y estados visuales, pero se dibujan parcialmente mediante código; no son spritesheets finales.
- El escenario tiene composición, detalles y atmósfera, pero el terreno, árboles, edificios y varios efectos siguen siendo dibujo procedural, no un tileset final.
- No están implementadas todavía la cámara de ruinas, el acertijo, el guardián menor ni el cierre narrativo del prólogo.
- No se ha realizado prueba manual en teléfono físico ni auditoría de rendimiento en dispositivos reales.

### Próximos sistemas que no deben confundirse con contenido existente
Árbol de habilidades, equipo funcional, atributos completos, economía/comercio, rutinas diarias de NPC, misiones ramificadas, crafting, mascotas/monturas, mazmorra y jefe menor siguen pendientes de implementación en este bloque o en bloques posteriores según su prioridad.
