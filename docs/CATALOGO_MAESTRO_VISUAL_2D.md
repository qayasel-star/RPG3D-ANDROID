# Catálogo maestro de producción visual 2D — AEVARYN

**Proyecto:** AEVARYN — El legado de los seis sellos  
**Ámbito:** Juego 2D cenital para Android, Godot 4.3  
**Estado:** Especificación de producción; no certifica recursos como terminados.

Este documento complementa ART_DIRECTION_2D.md, VISUAL_COMPLETION.md, WORLD_ATLAS.md y CREATURE_BESTIARY.md. Define el inventario visual completo, los criterios de producción y la forma de verificar cada recurso.

---

## 1. Propósito y reglas

El catálogo abarca identidad artística, regiones, biomas, escenarios, arquitectura, protagonistas, NPC, criaturas, fauna, objetos, equipo, efectos, interfaz, cámara, animación, señalización, accesibilidad y optimización Android.

Reglas obligatorias:

1. Identidad completamente original. No copiar personajes, mapas, vestuario, símbolos, interfaz, escenas, nombres, música ni diseños distintivos de otras franquicias.
2. La silueta debe permitir reconocer personajes, criaturas, objetos y peligros a escala de teléfono.
3. Cada región tendrá una identidad geográfica, cultural, cromática, arquitectónica y biológica propia.
4. El movimiento debe comunicar peso, personalidad, estado y respuesta.
5. Los materiales deben diferenciarse por forma, textura, sombreado y reflejo.
6. Los recursos se organizarán por región, bioma, familia y función, con arquitectura modular.
7. Priorizar legibilidad, coherencia y rendimiento móvil sin rebajar calidad por estimaciones.
8. Una escena que carga no equivale a arte final. Todo recurso necesita inspección visual real.
9. Las cinco regiones principales son un límite estructural exacto. Cada una contendrá varias ciudades, pueblos y zonas de exploración. El Bloque 01 es solo el prólogo y la primera zona jugable.
10. No generar APK de entrega hasta terminar y revisar integralmente arte, animación, interfaz, controles, jugabilidad y rendimiento.

### Estados oficiales

| Estado | Definición |
|---|---|
| Concepto | Descripción o diseño; no existe como recurso final. |
| Prototipo | Geometría temporal, dibujo procedural o arte de baja fidelidad. |
| En producción | Arte o animación en desarrollo. |
| Integrado | Recurso presente en el proyecto y cargado. |
| Validación | En revisión de legibilidad, escala, animación, oclusión y rendimiento. |
| Aprobado | Supera todos los criterios y puede usarse como recurso final. |
| Retirado | Sustituido o descartado. |

Un elemento descrito en un documento no cuenta como integrado. Un prototipo integrado no cuenta como arte aprobado.

---

## 2. Identidad visual global

### 2.1 Lenguaje artístico
- Fantasía ilustrada 2D cenital, con acabado artesanal y cuidado.
- Formas orgánicas, contornos limpios y detalles legibles en móvil.
- Fondos por capas con profundidad, variación de escala y composición dirigida.
- Personajes expresivos, reconocibles y con vestuario coherente.
- Estilo compartido entre regiones, pero sin uniformar sus culturas.
- Evitar que protagonistas, NPC, criaturas y edificios principales se representen finalmente con primitivas geométricas.

### 2.2 Paleta y color
Definir paleta maestra con colores base, sombras, luces, acentos, materiales, interacción, peligro, curación, protección, rarezas y facciones. Los estados no dependerán exclusivamente del color: combinar color con forma, icono, animación o texto. Garantizar contraste en pantallas pequeñas.

### 2.3 Línea, textura e iluminación
- Grosor de línea coherente con escala y distancia de cámara.
- Fuente de luz consistente por escena.
- Sombras que fijen actores y objetos al suelo.
- Texturas distintas para madera, piedra, metal, tela, cuero, agua, cristal y vegetación.
- Brillos intensos reservados para magia, objetos importantes y señales de peligro.
- Evitar ruido visual, patrones repetitivos obvios y exceso de transparencias.

### 2.4 Escala
Crear una hoja de referencia con protagonista, NPC, criatura pequeña y grande, puerta, casa, árbol, mesa, recurso y mobiliario. Revisar proporciones en pantalla real de teléfono.

---

## 3. Catálogo de escenarios y mundo

### 3.1 Capas de cada escenario
1. Terreno base y variaciones.
2. Transiciones entre biomas.
3. Caminos, puentes, escaleras y senderos.
4. Vegetación baja y decoración de suelo.
5. Rocas, troncos, ruinas y elementos medianos.
6. Edificios y estructuras.
7. Actores y objetos ordenados por profundidad.
8. Primer plano y capas de oclusión.
9. Efectos ambientales.
10. Elementos interactivos y señales de navegación.
11. Fondos lejanos y límites del mapa.
12. Colisiones y zonas de interacción independientes del dibujo.

### 3.2 Terrenos y superficies
Hierba corta, alta, seca y húmeda; tierra, barro, arena, grava; piedra, roca fracturada y suelo mineral; hojas, musgo, raíces y hojarasca; nieve, hielo, escarcha, ceniza y terreno alterado; suelos interiores de madera, losa, baldosa y alfombra. Cada kit incluirá centro, bordes, esquinas, transiciones y variantes.

### 3.3 Agua
Agua tranquila y corriente, charcos, zonas profundas, orillas, espuma, reflejos, juncos, ondas, salpicaduras, cascadas, riachuelos, hielo superficial y agua afectada por la Quietud. Las animaciones deben ser sutiles y no ocultar fauna ni objetos.

### 3.4 Vegetación
- Árboles por especie, bioma y tamaño; copas, troncos, raíces, variantes, árboles caídos y tocones.
- Arbustos, helechos, flores, hierbas altas, plantas medicinales, espinas, enredaderas y plantas mágicas.
- Juncos, nenúfares, algas y vegetación flotante.
- Hojas, pétalos, semillas, piñas, ramas, hongos, raíces y piedras pequeñas.
- Variantes de forma y escala para evitar repeticiones evidentes.
- Diferenciar claramente plantas recolectables de decoración.

### 3.5 Geología
Guijarros, rocas medianas y grandes, paredes, vetas, minerales, cristales, geodas, acantilados, grietas, cuevas, estalactitas, estalagmitas, ruinas enterradas y formaciones erosionadas. Incluir variantes húmedas, agrietadas, nevadas o alteradas.

### 3.6 Clima y atmósfera
Niebla, bruma, lluvia, charcos, nieve, ventisca, polvo, ceniza, hojas arrastradas, viento, rayos de luz, polvo flotante y cambios relacionados con la Quietud. Todos los efectos deben poder limitarse para proteger rendimiento y comodidad visual.

---

## 4. Las cinco regiones principales

El mundo contiene exactamente cinco regiones principales. Cada región necesita biblia visual, kits de recursos, arquitectura, fauna, asentamientos y paleta propios. Se desarrolla por bloques.

### Región I — Valle Esmeralda
Identidad: naturaleza fértil, luz cálida, caminos antiguos, agua y primeras señales del misterio.

Subzonas y kits:
- Pradera Esmeralda: hierba, flores, árboles dispersos, caminos y claros.
- Bosque del Robledal: copas densas, raíces, sotobosque, troncos y sombras.
- Laguna de los Ecos: orillas, juncos, nenúfares, reflejos y fauna acuática.
- Lomas Pedregosas: roca, minerales, senderos y vegetación resistente.
- Claro de Hongos: troncos caídos, setas, musgo y luz filtrada.
- Greenhollow: viviendas, pozo, tablón, mercado, huerto, cercas, faroles y mobiliario.
- Ruinas y señales antiguas relacionadas con la Quietud.

Paleta: verdes musgo y esmeralda, tierra cálida, madera tostada, turquesa apagado y luz dorada.

### Regiones II, III, IV y V
Sus identidades visuales detalladas se definirán antes de producir recursos. Cada una tendrá clima, relieve, materiales, arquitectura, vegetación, fauna, vestuario, cultura, ciudades, pueblos, mazmorras, símbolos y efectos propios. No serán recolores del Valle Esmeralda.

Para cada región se documentará:
- Nombre, ID, geografía, clima y nivel de progresión.
- Paleta, iluminación y materiales.
- Biomas y transiciones.
- Ciudades, distritos, pueblos y zonas de exploración.
- Arquitectura exterior e interior.
- NPC, vestuario, facciones y actividades.
- Fauna, monstruos, jefes y recursos.
- Puntos de interés, ruinas y señalización narrativa.
- Efectos ambientales, presupuesto de memoria y carga.

---

## 5. Arquitectura, asentamientos e interiores

### 5.1 Familias de edificios
Viviendas, talleres, tiendas, mercados, posadas, tabernas, cuarteles, puestos de guardia, murallas, templos, santuarios, graneros, establos, molinos, almacenes, muelles, astilleros, bibliotecas, escuelas, observatorios, minas, fundiciones, mazmorras, criptas, fortalezas y ruinas.

### 5.2 Piezas modulares
Paredes rectas, esquinas, uniones, fachadas, puertas, ventanas, marcos, tejados, aleros, cumbreras, chimeneas, escaleras, balcones, porches, columnas, vigas, arcos, pilares, muros, vallas, portones y barandillas. Añadir variantes intactas, envejecidas, dañadas y abandonadas. Los tejados y elementos altos tendrán capas de oclusión.

### 5.3 Interiores
Suelos, paredes, techos, iluminación, sombras, muebles, camas, mesas, sillas, estanterías, contenedores, decoración, puertas, pasillos, escaleras, mostradores, hornos y bancos de trabajo. Los interiores deben corresponder a su fachada, oficio, riqueza y cultura.

### 5.4 Mobiliario y utilería
Bancos, barriles, cajas, sacos, carros, carretas, faroles, antorchas, señales, tablones, fuentes, pozos, macetas, toldos, puestos, herramientas, cuerdas, redes, barreras, campanas, estandartes y decoración festiva.

---

## 6. Protagonista y clases jugables

Clases iniciales: Paladín y Mago. Deben compartir convenciones técnicas, pero tener siluetas, vestuario, armas, efectos y lectura de combate diferenciados.

### 6.1 Diseño del personaje
Hoja frontal, trasera, lateral y tres cuartos cuando proceda; proporciones, rostro, cabello, paleta, ropa base, capas, cinturones, botas, guantes, accesorios, armas y equipo. Diseñar variantes cosméticas sin romper la identidad.

### 6.2 Animaciones por dirección
Reposo, caminar, correr, esquivar, ataque básico, habilidad, recibir impacto, canalizar magia, interactuar, usar objeto cuando aplique, victoria si se incorpora y derrota. Mantener pivote en los pies, escala y encuadre estables. Cada ataque tendrá preparación, ejecución y recuperación.

### 6.3 Paladín
Armadura ligera o media, emblemas originales, arma y escudo legibles. Guardia radiante requiere activación, postura defensiva, aura, protección, señal de curación y fin del efecto. Ataques físicos con anticipación, trayectoria, contacto y recuperación.

### 6.4 Mago
Túnica, capas, cinturones, foco mágico y accesorios arcanos. Bastón, libro o foco según diseño aprobado. Nova arcana requiere canalización, núcleo, expansión, impacto, partículas y disipación. Proyectiles con preparación, trayectoria e impacto.

### 6.5 Equipo y personalización
Piezas de cabeza, torso, piernas, manos, pies, capa, armas, escudos, bastones, focos, accesorios y cosméticos. Preparar capas combinables, iconos y retratos de equipo. Evitar solapamientos que oculten rostro o silueta.

---

## 7. NPC y población

La arquitectura debe admitir 100 NPC únicos iniciales y ampliarse hasta 150 sin rehacer IDs ni sistemas.

### 7.1 Roles visuales
Guardianes, soldados, capitanes, patrullas, cartógrafos, exploradores, viajeros, comerciantes, artesanos, herreros, carpinteros, sastres, herboristas, alquimistas, sanadores, agricultores, ganaderos, pescadores, marineros, mineros, canteros, maestros, instructores, escribas, estudiosos, posaderos, cocineros, líderes y habitantes cotidianos.

### 7.2 Identidad individual
Cada NPC importante tendrá ID estable, nombre, retrato, edad aparente, proporciones, rostro, cabello, postura, silueta, vestuario por capas, paleta, accesorios, oficio, región y gestos. No basta con cambiar el color de una figura genérica.

### 7.3 Animaciones
Reposo con microgestos, caminar, girar, hablar, escuchar, trabajar, comer, descansar, leer, comerciar, reaccionar al peligro e interactuar. Añadir acciones propias del oficio y de la historia.

### 7.4 Retratos
Retrato de diálogo, perfil/diario, icono de mapa o misión y expresiones neutrales, alegres, preocupadas, enfadadas, tristes, sorprendidas y decididas.

---

## 8. Bestiario y fauna

Cubrir fauna ambiental, criaturas neutrales, enemigos comunes, élites, jefes y guardianes. Cada especie debe distinguirse por anatomía y comportamiento, no solo por color.

### 8.1 Familias
Criaturas vegetales, insectos, depredadores, fauna de pradera, fauna de montaña, fauna acuática, criaturas pétreas, minerales, ígneas, heladas, elementales, arcanas y afectadas por la Quietud.

### 8.2 Catálogo de referencia del Valle Esmeralda
Nombres ya registrados en los documentos del proyecto:
- Musguito, Escarabajo Brasa, Lobo del Ocaso, Luz de Cristal, Hongo Errante y Sapo Espinaviva.
- Saltahoja, Cortezudo, Polilla de Rocío y Cangrejo de Guijarros.
- Jabalí Zarzal, Ciervo Lunaclara y Zancudo de la Laguna.
- Peces ornamentales, tortugas musgosas, libélulas, patinadores de agua, ranas, renacuajos y nenúfares ambientales.
- Limos errantes y Limo sombrío como enemigos del prototipo de combate.

La lista mezcla prototipos y conceptos. La presencia de un nombre en el catálogo no demuestra que tenga arte final ni que esté integrado. Consultar CREATURE_BESTIARY.md y WORLD_ATLAS.md para el estado concreto.

### 8.3 Ficha de cada criatura
ID, nombre, familia, región, bioma, hábitat, rol, silueta, escala, anatomía, proporciones, materiales, marcas, paleta, variantes, personalidad, punto de apoyo, colisión, sombra, icono, retrato y presupuesto técnico.

### 8.4 Animaciones de criatura
Idle, desplazamiento propio de su anatomía, alerta, ataque, anticipación, impacto, aturdimiento, recuperación, huida y derrota. Añadir comportamiento ambiental distintivo. No aplicar una marcha universal a especies distintas.

### 8.5 Variantes y jefes
Variantes por tamaño, edad, hábitat, rareza, mutación, armadura natural y estado de la Quietud. Cada variante debe cambiar rasgos anatómicos, materiales, postura o animación. Los jefes necesitan silueta clara, fases, señales de peligro, cambios de estado, entrada, derrota y efectos integrados con el escenario.

---

## 9. Objetos, recursos y equipo

### Objetos del mundo
Plantas, hierbas, hongos, minerales, cristales, cofres, urnas, cajas, llaves, documentos, mapas, objetos de misión, reliquias, fragmentos, sellos, artefactos, materiales, consumibles, comida y coleccionables.

### Equipo
Armas, escudos, bastones, focos, cascos, capuchas, armaduras, túnicas, prendas, guantes, botas, cinturones, capas y accesorios.

### Estados visuales
En el mundo, disponible para recoger, enfocado, recogido, equipado, bloqueado, agotado, roto o transformado si el sistema lo contempla. Los objetos importantes tendrán icono legible, silueta clara y representación de mundo cuando corresponda.

---

## 10. Efectos visuales y feedback

### Combate
Golpe físico, corte, impacto contundente, bloqueo, proyectil, trayectoria, destello, partículas de contacto, anticipación enemiga, zona de peligro, impacto, recuperación, retroceso, aturdimiento, derrota, daño recibido, invulnerabilidad, curación, escudo y estados alterados futuros.

### Habilidades
Paladín: activación de Guardia radiante, aura, protección, curación y fin del efecto.  
Mago: canalización de Nova arcana, núcleo, expansión radial, impacto y disipación.

### Magia y mundo
Runas, sellos, portales, barreras, cristales activos/inactivos, energía ambiental, Quietud, restauración de zonas, reliquias y mecanismos.

### Interfaz y exploración
Selección, foco, pulsación, interacción disponible/no disponible, objeto recogido, misión iniciada/actualizada/completada, nivel subido, recompensa, error, confirmación, guardado y carga.

### Partículas
Bibliotecas reutilizables para polvo, hojas, pétalos, lluvia, burbujas, chispas, humo, ceniza, magia, escarcha, fragmentos y luz. Controlar cantidad, duración, tamaño y transparencia.

---

## 11. Interfaz de usuario y experiencia táctil

### HUD
Vida, recursos pertinentes, nivel, experiencia, clase, misión activa, mapa, inventario, diario, opciones, señales de interacción y notificaciones compactas.

### Controles
Joystick, ataque, esquiva, habilidad, interactuar y recoger. Estados: normal, pulsado, deshabilitado, enfriamiento y disponible. Zonas táctiles cómodas, sin solaparse con información esencial.

### Ventanas
Menú principal, pausa, inventario, equipo, estadísticas, diario, misiones, mapa, bestiario, habilidades, diálogos, comercio, fabricación, ajustes, accesibilidad y confirmaciones.

### Sistema de diseño
Tipografías, jerarquía, márgenes, espaciado, paneles, bordes, botones, pestañas, barras, listas, tooltips, iconos, estados de foco, selección y bloqueo, escalado, anclajes, contraste y localización. Evitar texto incrustado en imágenes si debe traducirse.

### Familias de iconos
Armas, armaduras, consumibles, materiales, misiones, habilidades, estados, clases, estadísticas, servicios, profesiones, regiones, lugares, rarezas, recompensas y ajustes. Deben funcionar en tamaños pequeños.

---

## 12. Cámara, composición, profundidad y navegación

- Cámara cenital con seguimiento suave y límites por zona.
- Escala y zoom que no desorienten.
- Composición guiada por caminos, luz, arquitectura y puntos de interés.
- Y-sort por coordenada Y del punto de apoyo.
- Oclusión frontal para árboles, tejados, columnas y objetos altos.
- Solución de transparencia temporal si un elemento oculta información crítica.
- Colisiones separadas de la geometría visual.
- Señales claras de puertas, salidas, accesos y cambios de zona.
- Límites del mapa integrados en el paisaje.

Probar cruces delante/detrás de objetos altos, interiores, puentes, escaleras y grupos de actores.

---

## 13. Animación ambiental y mundo vivo

Árboles y hierba responden al viento; agua y reflejos se mueven; banderas y telas oscilan; faroles y ventanas emiten luz; animales realizan acciones ambientales; NPC trabajan, conversan y descansan; objetos mágicos pulsan con ritmos propios.

Reglas: pivote consistente, ciclos controlados, transiciones suaves, variación de fase entre elementos repetidos y ausencia de movimiento constante sin motivo. Incluir opción para reducir movimiento, destellos y partículas.

---

## 14. Narrativa ambiental y señalización

Señales de caminos, nombres de lugares, marcas culturales y de facción, símbolos de los seis sellos, inscripciones, murales, estatuas, monumentos, ruinas, huellas, rastros, restos de criaturas, señales de secretos y elementos afectados por la Quietud. Cada símbolo tendrá significado y reglas de uso consistentes.

---

## 15. Pantallas y marca

Logotipo AEVARYN y subtítulo oficial, pantalla de inicio, carga, selección de clase, retratos, ilustraciones regionales, transiciones, victoria/derrota cuando corresponda, fondos de menú, icono de aplicación y recursos promocionales futuros. La identidad debe ser original. La disponibilidad legal/comercial del nombre se verifica por separado.

---

## 16. Accesibilidad visual

Texto ajustable, contraste suficiente, indicadores no dependientes solo del color, opción de reducir destellos y partículas, señales de peligro claras, botones táctiles cómodos, información esencial siempre visible, adaptación a distintas relaciones de aspecto, subtítulos y diálogos legibles.

---

## 17. Especificación técnica y organización

### IDs estables
Usar IDs descriptivos en minúsculas con guion bajo. Ejemplos: region_emerald_vale, biome_echo_lagoon, npc_maela, creature_wandering_slime, prop_greenhollow_well, ui_skill_radiant_guard y vfx_arcane_nova. El ID no cambia por modificar el nombre visible.

### Organización recomendada
- assets/art/characters/player
- assets/art/characters/npcs
- assets/art/characters/portraits
- assets/art/creatures/wildlife
- assets/art/creatures/enemies
- assets/art/creatures/bosses
- assets/art/regions/emerald_vale
- assets/art/regions/region_02 a region_05
- assets/art/items/equipment
- assets/art/items/resources
- assets/art/items/consumables
- assets/art/ui
- assets/art/vfx/combat
- assets/art/vfx/magic
- assets/art/vfx/environment
- assets/atlases
- assets/palettes

Adaptar esta estructura al repositorio existente sin duplicar recursos compartidos.

### Ficha técnica por recurso
ID, nombre, categoría, región, autoría y licencia, fuente editable, exportación, dimensiones, formato, transparencia, atlas/celda, pivote, animaciones/FPS, variantes, dependencias, colisión, oclusión, escena de uso, estado y resultado de pruebas.

### Atlas
Evitar sangrado entre celdas; mantener márgenes; separar atlas por familias y frecuencia de uso; evitar cargar recursos innecesarios; revisar filtrado, pixel snapping, compresión y artefactos. Elegir resoluciones según escala real y pruebas, no por una cifra universal.

---

## 18. Optimización Android

Carga por zonas, atlas optimizados, recursos compartidos, transparencias y partículas limitadas, luces controladas, número razonable de actores animados, actualización reducida fuera de pantalla, pruebas de memoria, carga y rendimiento en dispositivos de gama baja y media.

Objetivo obligatorio del proyecto: instalación Android completa inferior a 1 GB. Debe verificarse midiendo una compilación real; no se declara cumplido por estimación. No reducir calidad sin auditoría.

---

## 19. Matriz de aceptación

| Criterio | Prueba |
|---|---|
| Identidad | Recurso reconocible y original, no recolor genérico. |
| Coherencia | Encaja con región, cultura, materiales y estilo. |
| Silueta | Se identifica a escala móvil y con fondo complejo. |
| Color | Contraste suficiente y señales redundantes. |
| Animación | Fluida, con pivote estable y estados legibles. |
| Integración | Atlas, escala, colisión y oclusión correctos. |
| UX | No tapa controles, textos ni señales de peligro. |
| Rendimiento | Memoria, carga y coste visual medidos. |
| Accesibilidad | Texto y señales legibles. |
| Validación | Inspección Godot y prueba a escala de dispositivo. |

Un fallo crítico de silueta, oclusión, legibilidad, licencia o rendimiento impide aprobar el recurso.

---

## 20. Estado conocido del apartado visual

Este inventario resume la auditoría y los documentos consultados; no representa una nueva inspección de la escena ejecutándose.

### Integrado como prototipo o sistema básico
- Escena cenital del Valle Esmeralda de 2200 × 1500 unidades.
- Terreno, laguna, caminos, bosque y maqueta de Greenhollow.
- Detalles procedurales de suelo, flores, juncos, reflejos, huerto, leña, faroles y señal.
- Edificios y decoración construidos en buena parte con primitivas.
- Atlas del protagonista de 32 × 32 por celda con cuatro direcciones y ciclos básicos.
- Ocho NPC con nombre, rol y detalles procedurales de vestuario.
- Limos del prototipo de combate con siluetas diferenciadas.
- Efectos básicos de ataque, habilidad, esquiva, impacto y estados enemigos.
- HUD, diálogo, joystick, botones, mochila y diario de prototipo.
- Ordenación Y para actores y ajustes básicos de cámara/profundidad.

### No confundir con arte final
- NPC y criaturas dibujados proceduralmente.
- Terreno, árboles, edificios y efectos geométricos.
- Fauna ambiental y especies descritas en el bestiario.
- Animaciones de balanceo, movimiento básico o cambios de escala.
- Diseños de regiones futuras y asentamientos no desarrollados.

### Pendiente de producción
- Tileset ilustrado completo del Valle.
- Sprites finales del protagonista para acciones y direcciones.
- Sprites individuales y animaciones completas de NPC.
- Spritesheets ilustrados de criaturas, enemigos, élites y jefes.
- Edificios, interiores, mobiliario y props finales.
- Capas de oclusión y revisión de profundidad.
- UI final, iconografía, tipografía y paneles.
- Efectos de combate y magia finales.
- Recursos visuales de las otras cuatro regiones, por bloques.
- Pantallas de presentación y marca.
- Pruebas de escala móvil, accesibilidad, rendimiento y memoria.
- Revisión manual completa en Godot y Android.

---

## 21. Orden de producción recomendado

### Fase A — Fundamentos
1. Cerrar paleta, línea, sombreado, escala y pivotes.
2. Crear plantilla de spritesheet.
3. Definir IDs, fichas y estructura de recursos.
4. Aprobar una escena de referencia del Valle.

### Fase B — Muestra de calidad
1. Protagonista Paladín y Mago con animaciones esenciales.
2. Un NPC representativo con retrato y animación.
3. Una criatura común con ciclo completo de combate.
4. Kit ilustrado de terreno, vegetación, árbol y edificio.
5. Interfaz funcional con estilo final.
6. Integración y pruebas de cámara, oclusión y rendimiento.

No multiplicar recursos de baja calidad antes de aprobar esta muestra.

### Fase C — Completar Bloque 01
Sustituir primitivas del recorrido principal; completar Greenhollow e interiores relevantes; producir fauna, enemigos, recursos, objetos, animaciones, VFX, iconos y retratos; validar exploración y combate con el arte integrado.

### Fase D — Ampliación regional
Crear kits independientes para las cuatro regiones restantes; producir ciudades, pueblos, interiores y zonas por bloques; completar NPC y criaturas regionales; validar transiciones y coherencia. Mantener exactamente cinco regiones principales.

### Fase E — Auditoría
Revisar inventario, legibilidad, oclusión, animación, interfaz, controles, accesibilidad, memoria y rendimiento en dispositivos reales. Solo después se podrá autorizar la compilación APK de entrega.

---

## 22. Criterio de cierre

El apartado visual solo se declara terminado cuando todos los recursos del alcance estén inventariados y aprobados; el recorrido principal no dependa de primitivas provisionales para protagonistas, NPC, criaturas o edificios; los actores tengan animaciones suficientes; los escenarios tengan composición y oclusión correctas; la UI sea legible y usable en Android; los efectos informen sin saturar; las cinco regiones tengan identidades diferenciadas; y las pruebas visuales y de rendimiento estén documentadas.

Este catálogo es la especificación maestra de producción. Su publicación no significa que todo lo descrito esté dibujado, animado o integrado. VISUAL_COMPLETION.md debe actualizarse a medida que se produzcan y validen recursos reales.


## 23. Biblias individuales de producción

Este catálogo se desarrolla en documentos especializados que detallan cada recurso individual:

- [Biblia visual del protagonista y clases jugables](BIBLIA_PROTAGONISTA_CLASES.md): Paladín, Mago, vestuario, armas, atlas y animaciones.
- [Biblia individual de personajes y NPC](BIBLIA_NPC_PERSONAJES.md): los ocho habitantes identificados de Greenhollow, sus rasgos, ropa, accesorios, retratos, gestos y rutinas previstas; arquitectura ampliable a 100–150 NPC.
- [Biblia individual de bestias y fauna](BIBLIA_BESTIAS_FAUNA.md): fichas anatómicas, siluetas, materiales, hábitats, conducta, ataques, animaciones y variantes de las criaturas registradas.
- [Biblia de escenarios, biomas y asentamientos](BIBLIA_ESCENARIOS_BIOMAS.md): Valle Esmeralda, cinco subzonas, Greenhollow, ruinas y asentamientos del atlas.

Los documentos especializados heredan las reglas de originalidad, modularidad, optimización Android y aceptación visual de este catálogo. Sus diseños no se consideran arte integrado hasta que existan archivos de recurso y superen validación dentro de Godot.
