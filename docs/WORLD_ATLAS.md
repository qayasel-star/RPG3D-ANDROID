# Atlas del mundo — RPG3D-ANDROID

## Principios de mundo
El mundo se ampliará desde el Valle Esmeralda mediante regiones conectadas, asentamientos con identidad propia y biomas que cambian gradualmente. La primera entrega debe ser compacta y funcionar sin conexión; las ciudades y regiones futuras se incorporarán como contenido modular sin exigir que estén todas instaladas desde el inicio.

## Zona inicial: Valle Esmeralda
### Biomas y subzonas
- **Pradera Esmeralda:** zona de inicio, terreno ondulado, flores, hierbas y claros para explorar.
- **Bosque del Robledal:** arbolado más denso, arbustos, helechos, fauna y recursos vegetales.
- **Laguna de los Ecos:** humedal alrededor del agua, juncos, piedras húmedas y señales antiguas.
- **Lomas Pedregosas:** afloramientos, rocas y vetas minerales; transición hacia terrenos más altos.
- **Claro de Hongos:** rincón umbrío con hongos, troncos caídos y vegetación de sotobosque.

Las subzonas se distinguen por paleta de suelo, densidad y silueta de vegetación, recursos, fauna y puntos de interés. Evitar fronteras artificiales duras: los biomas deben mezclarse mediante franjas de transición.

### Aldea Greenhollow
Pequeño asentamiento de inicio junto a la pradera, con tres casas, pozo, tablón de avisos, puesto de mercado, huerto, bancos, barriles, faroles cálidos y residentes. Es un punto de orientación y descanso narrativo, no una ciudad completa.

NPC visuales de la primera aldea:
- **Maela — Guardiana del valle:** introduce el misterio y protege a los habitantes.
- **Taren — Cartógrafo:** registra rutas, ruinas y anomalías.
- **Iria — Aprendiz de herborista:** estudia plantas, hongos y cambios provocados por la Quietud.
- **Eldo — Artesano:** futuro punto de acceso a reparaciones y fabricación.
- **Nima — Vecina:** aporta vida cotidiana y encargos locales.

Los ocho NPC incorporan microanimaciones ambientales de reposo y variaciones de vestuario y accesorios según su oficio (hombreras de guardia, mochila de cartógrafo, bolsa de herborista, delantal de artesano, capucha de comerciante). En esta capa los NPC son modelos visuales con nombre, rol e ID estable. Aún no tienen navegación, rutinas, diálogos, comercio, misiones ni interacción funcional.

## Red de asentamientos a desarrollar
Las siguientes ubicaciones son objetivos de diseño y no se consideran implementadas:
- **Greenhollow:** aldea inicial, casas dispersas y servicios básicos que se desbloquearán por etapas.
- **Villa de las Campanas:** asentamiento rural del siguiente capítulo, con plaza, campanario, granero y conflicto ligado a la Quietud.
- **Puerto de Velas Grises:** ciudad portuaria con muelles, mercado, astillero, taberna, almacenes y acceso a rutas marítimas.
- **Bastión de Alba:** ciudad fortificada de montaña, con murallas, talleres, cuartel y santuario.
- **Ciudadela de Ceniza:** gran núcleo minero e industrial de una expansión posterior, con distritos y zonas subterráneas.

Una ciudad grande debe dividirse en distritos y sectores cargados de forma progresiva. Las aldeas deben ser compactas y legibles, con edificios funcionales y NPC relacionados con su economía y cultura.

## Catálogo y arquitectura de NPC
Cada NPC tendrá un ID estable, nombre, rol, región, facción opcional, perfil visual, agenda, diálogos, misiones, servicios y estado narrativo. Separar datos y presentación para que el número de personajes pueda crecer sin reescribir la escena principal.

Roles previstos: guardianes, cartógrafos, comerciantes, artesanos, herboristas, agricultores, pescadores, mineros, exploradores, viajeros, sanadores, instructores, guardias y personajes de historia. Evitar que todos los habitantes compartan la misma silueta, ropa o paleta.

## Reglas de construcción de regiones
Cada región nueva debe declarar:
1. ID de región, nombre, bioma principal y nivel recomendado.
2. Accesos, límites y conexiones con regiones vecinas.
3. Asentamientos, distritos, puntos de interés y mazmorras.
4. NPC, criaturas, recursos y actividades locales.
5. Misiones, recompensas y cambios persistentes.
6. Perfil visual, audio, iluminación y presupuesto de rendimiento móvil.
7. Dependencias y paquete de contenido requerido.

## Estado de implementación
La escena inicial incluye una primera maqueta visual de Greenhollow: tres edificios sencillos, pozo, tablón, postes de cerca y ocho NPC de baja complejidad con rótulos de nombre. También se incorporaron manchas de terreno y elementos ambientales para sugerir pradera, humedal, lomas pedregosas, bosque y claro de hongos. Estos elementos no constituyen todavía un sistema completo de biomas ni asentamientos interactivos.

No están implementadas ciudades completas, interiores, caminos urbanos, navegación de NPC, horarios, diálogos, comercio, servicios, misiones conectadas, cambio dinámico de bioma ni streaming de regiones. Las ubicaciones adicionales de este atlas son diseño para futuras ampliaciones.

### Vida cotidiana de Greenhollow
- Se añadió un pequeño grupo de cinco gallinas de corral, con variaciones de plumaje y animaciones ambientales de picoteo, giro y movimiento suave.
- La bandada usa mallas simples y animación procedural ligera para mantener bajo el coste de renderizado en Android.
- Son fauna ambiental decorativa: no tienen todavía interacción, alimentación, reproducción, drops ni sistema de crianza.


## Catálogo inicial de criaturas del Valle Esmeralda
La primera muestra visual incorpora seis criaturas fantásticas con siluetas, materiales y hábitats diferenciados:
- **Musguito** — pequeño ser vegetal de pradera y bosque.
- **Escarabajo Brasa** — insecto acorazado de tonos cálidos, asociado a lomas pedregosas.
- **Lobo del Ocaso** — depredador de pelaje gris, propio de los límites del bosque.
- **Luz de Cristal** — entidad flotante luminosa vinculada a zonas de energía mineral.
- **Hongo Errante** — criatura fúngica de claros húmedos y sombríos.
- **Sapo Espinaviva** — anfibio robusto con protuberancias defensivas, asociado a humedales y lomas.

Los seis prototipos tienen movimiento ambiental ligero y posiciones de referencia. Por ahora son modelos visuales: no tienen IA de combate, navegación, daño, botín, niveles ni comportamiento de grupo. El catálogo se plantea como base ampliable con variantes por región, edad/tamaño, rareza y afinidades elementales, sin repetir simplemente el mismo modelo con otro color.



### Nuevas criaturas visuales del Valle Esmeralda
Se añadieron cuatro prototipos ambientales distintos: Saltahoja (pequeña criatura saltadora), Cortezudo (ser de corteza), Polilla de Rocío (insecto de alas anchas) y Cangrejo de Guijarros (habitante de ribera con pinzas asimétricas). Sus IDs están definidos en la escena y sus movimientos son ambientales. No se consideran enemigos funcionales ni disponen todavía de IA, combate, interacción o recompensas.


### Fauna mediana incorporada
El Valle Esmeralda incluye ahora tres prototipos ambientales adicionales: Jabalí Zarzal (colmillos y cresta dorsal), Ciervo Lunaclara (cornamenta ramificada) y Zancudo de la Laguna (cuello y patas largos). Sus modelos y balanceo de patas están en la escena, pero todavía no tienen IA, combate ni interacción.

## Bestiario ampliado
La guía `docs/CREATURE_BESTIARY.md` reúne familias adicionales de criaturas, siluetas, hábitats, animaciones distintivas, efectos y un plan de producción. Sus 18 conceptos nuevos son diseño pendiente; no deben contabilizarse como modelos implementados. El documento identifica por separado los seis prototipos visuales que sí están presentes en la escena.


### Vida acuática de la Laguna de los Ecos
Se incorporaron cuatro peces ornamentales procedurales de pequeño tamaño, con variaciones de color y proporción. Nadan en trayectorias elípticas suaves bajo la superficie, con oscilación de cola y aleta dorsal para dar movimiento a la laguna y reforzar su identidad como humedal vivo.

**Estado:** fauna ambiental visual. Todavía no incluye captura, pesca, colisiones individuales, cardúmenes inteligentes, interacción, reproducción ni recompensas. Su integración no implica que se haya validado la escena en ejecución.


### Tortugas musgosas de la laguna
Se añadieron dos tortugas de ribera con caparazón abovedado, vientre diferenciado, cabeza y cuatro aletas/patas. Presentan pequeños desplazamientos, balanceo corporal y movimientos alternos de las extremidades para sugerir descanso y nado lento cerca de la orilla.

**Estado:** prototipos ambientales visuales. No incluyen navegación acuática, interacción, captura, alimentación, reproducción ni sistema de fauna funcional.


### Insectos de la Laguna de los Ecos
Se añadieron tres libélulas de tonos diferenciados que patrullan el borde del agua a distintas alturas, con aleteo rápido, oscilación de abdomen y trayectorias suaves. También se incorporaron tres patinadores de agua de cuerpo pequeño y seis patas articuladas, que se deslizan cerca de la superficie.

**Estado:** prototipos ambientales visuales de bajo coste, construidos con mallas procedurales. No incluyen captura, interacción, reproducción, IA ecológica ni recompensas. La escena y las animaciones aún requieren validación dentro de Godot.


### Anfibios de la Laguna de los Ecos
Se incorporaron tres ranas de ribera con tonos y marcas diferenciados, ojos prominentes, patas articuladas y microanimaciones de reposo. Cinco renacuajos nadan en una zona poco profunda bajo la superficie, con oscilación de cola y trayectorias cortas.

**Estado:** modelos ambientales procedurales. No tienen ciclo biológico, reproducción, captura, alimentación, interacción ni comportamiento ecológico simulado. La validación de ejecución queda pendiente.


### Vegetación flotante de la laguna
Se añadieron seis nenúfares de distintos tamaños, con muescas de hoja, dos tonos de flor y animación suave de balanceo y flotación. Se distribuyen en grupos para enmarcar visualmente peces, tortugas y anfibios sin cubrir toda la superficie.

**Estado:** decoración ambiental procedural sin colisión ni interacción. La posición final y el rendimiento deberán comprobarse en ejecución sobre Android.
