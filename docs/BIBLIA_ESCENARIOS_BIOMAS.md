# Biblia de escenarios, biomas y asentamientos — AEVARYN

**Mundo:** exactamente cinco regiones principales.  
**Primera entrega de contenido:** prólogo y primera zona jugable del Valle Esmeralda.  
**Estado:** especificación de arte y construcción de escenas; no certifica mapas futuros como implementados.

## 1. Reglas de composición de escenarios

Cada escena debe leerse como un lugar habitable, no como una colección de props. La composición guía al jugador con caminos, luz, siluetas, arquitectura, vegetación y puntos de interés.

### Capas de producción
1. Base de terreno.
2. Variaciones de suelo y transición de bioma.
3. Caminos, puentes y accesos.
4. Vegetación baja y detalles.
5. Rocas, troncos y props medianos.
6. Arquitectura y estructuras.
7. Actores ordenados por Y.
8. Elementos altos con oclusión frontal.
9. Agua, clima, iluminación y partículas.
10. Objetos interactivos, colisiones y navegación.

Las colisiones y áreas de interacción son independientes del sprite. El punto de apoyo determina Y-sort. Tejados, copas y columnas necesitan capa frontal separada cuando el jugador pueda pasar detrás.

## 2. Región I — Valle Esmeralda

### Identidad global
Valle fértil con praderas, bosque templado, laguna, lomas y claros húmedos. La luz es cálida, filtrada por árboles y con reflejos suaves en el agua. La arquitectura utiliza madera, piedra local, techos de teja o paja y textiles artesanales.

**Paleta:** verdes musgo/esmeralda, tierra cálida, madera tostada, agua turquesa apagada, crema y acentos dorados.  
**Materiales:** hierba, corteza, piedra erosionada, madera, lino, cuero y cristal natural.  
**Sensación:** refugio y curiosidad al inicio; gradualmente aparecen señales de que el equilibrio natural está alterado.

### 2.1 Pradera Esmeralda
**Composición:** terreno ondulado, claros abiertos y líneas de visión amplias. Caminos suaves conectan Greenhollow con bosque, laguna y lomas.  
**Suelo:** hierba corta con parches altos, tierra, flores dispersas y piedras pequeñas. Evitar distribución uniforme en cuadrícula.  
**Vegetación:** árboles separados, arbustos bajos, flores silvestres y hierbas recolectables.  
**Elementos:** cercas, postes, troncos, señales de camino, piedras de lindero y pequeños montículos.  
**Fauna:** Saltahoja, Musguito, Ciervo Lunaclara y gallinas cerca de la aldea.  
**Iluminación:** sol cálido, sombras blandas y cielo reflejado en pequeñas charcas.  
**Puntos de interés:** entrada al valle, bifurcación, mirador y acceso a Greenhollow.  
**Ritmo:** zona segura para enseñar movimiento, interacción y recolección.

### 2.2 Bosque del Robledal
**Composición:** árboles de copas superpuestas que crean corredores y claros. Mantener caminos legibles; la densidad nunca debe ocultar por completo al jugador.  
**Suelo:** tierra húmeda, raíces, hojas, musgo, piedras y madera caída.  
**Vegetación:** robles de distintas edades, helechos, arbustos, zarzas, hongos y raíces expuestas.  
**Arquitectura/props:** mojones antiguos, refugios de guardabosques, troncos puente y restos de senderos.  
**Fauna:** Cortezudo, Hongo Errante, Saltahoja, Lobo del Ocaso, Zorro Zarzal y Colmillo Ceniza en sectores más peligrosos.  
**Luz:** haces de luz filtrada, sombras verdes y bruma ligera en zonas profundas.  
**Puntos de interés:** árbol monumental, claro de rastros, campamento abandonado y ruina cubierta de raíces.  
**Profundidad:** copas y troncos en capas; ramas altas pueden atenuarse al ocultar al protagonista.

### 2.3 Laguna de los Ecos
**Composición:** agua central con orillas irregulares, pequeñas penínsulas, juncales y piedras de paso. Debe haber espacio libre para leer fauna acuática.  
**Suelo:** barro, grava húmeda, hierba de ribera y piedra lisa.  
**Vegetación:** juncos, nenúfares, plantas acuáticas y sauces de ribera.  
**Fauna:** peces ornamentales, Tortuga Musgosa, libélulas, patinadores de agua, ranas, renacuajos, Garza de Bruma, Zancudo de la Laguna, Saltabarro y Cangrejo de Guijarros.  
**Agua:** capas de color, profundidad, reflejos, ondas, pequeñas burbujas y bordes de espuma.  
**Iluminación:** reflejos suaves y niebla baja ocasional.  
**Puntos de interés:** piedra con inscripción, embarcadero sencillo, charca poco profunda y entrada de una corriente subterránea.  
**Interacción:** recursos de ribera y señales antiguas; evitar que nenúfares tapen zonas navegables.

### 2.4 Lomas Pedregosas
**Composición:** terreno elevado sugerido por terrazas, taludes y afloramientos. Caminos serpentean entre rocas.  
**Suelo:** tierra seca, grava, piedra y parches de hierba resistente.  
**Geología:** vetas minerales, rocas estratificadas, pequeñas cuevas y bloques fracturados.  
**Vegetación:** arbustos duros, hierba baja y plantas resistentes al viento.  
**Fauna:** Escarabajo Brasa, Sapo Espinaviva, Jabalí Zarzal, Espaldacerco y Demoledor de Roca en sectores de riesgo.  
**Iluminación:** luz más directa, sombras definidas y polvo ambiental escaso.  
**Puntos de interés:** veta de cobre, mirador, grieta mineral y entrada a galería abandonada.  
**Lectura:** los recursos deben distinguirse del fondo por silueta y acento de color, sin brillar todos por igual.

### 2.5 Claro de Hongos
**Composición:** espacio reducido y protegido, rodeado de troncos caídos y vegetación densa. El centro debe tener un punto de interés claro.  
**Suelo:** humus oscuro, musgo, hojas y madera descompuesta.  
**Vegetación:** setas de distintos tamaños, hongos luminosos discretos, helechos y raíces.  
**Fauna:** Hongo Errante, Musguito, Polilla de Rocío y criaturas pequeñas del bosque.  
**Luz:** baja, verdosa y filtrada; bioluminiscencia muy contenida.  
**Puntos de interés:** árbol hueco, piedra cubierta de micelio y depósito de setas azules.  
**Atmósfera:** misteriosa pero no de terror; el jugador debe ver claramente suelo, recursos y actores.

## 3. Greenhollow — aldea inicial

### Silueta y distribución
Aldea compacta con cuatro volúmenes de vivienda del prototipo actual, plaza central, pozo, puesto de mercado, tablón, huerto, leña, faroles, cercas y señal de entrada. La distribución definitiva debe organizarse alrededor de una plaza legible y rutas sin callejones accidentales.

### Arquitectura
Casas de madera y piedra baja, tejados inclinados, ventanas cálidas, puertas reforzadas, chimeneas, aleros y detalles de oficio. Variar anchura, altura, color de pared y forma de techo. No duplicar el mismo edificio con recolor.

### Lugares funcionales previstos
- Plaza y pozo: centro visual, punto de reunión y orientación.
- Tablón: encargos y avisos.
- Puesto de Sella: comercio.
- Taller de Eldo: reparaciones y fabricación futura.
- Huerto de Borin: agricultura y corral.
- Casa/espacio de Nima: vida cotidiana.
- Punto de guardia: Maela y entrenamiento de Oren.
- Mesa cartográfica de Taren: mapas y rutas.
- Rincón de Iria: plantas, muestras y frascos.

### Ambiente
Faroles cálidos, ropa tendida, humo de chimeneas, gallinas, macetas, bancos, sacos, barriles, cestas y pequeños gestos de habitantes. La aldea debe parecer habitada, no abarrotada.

### Iluminación
Luz de tarde cálida como referencia principal. Variaciones horarias futuras deben alterar color de ventanas, sombras y actividad sin requerir rehacer los sprites.

## 4. Red de asentamientos documentada

Estas ubicaciones son objetivos de diseño registrados; su asignación definitiva a una de las otras cuatro regiones se decide en el diseño del mundo, no se inventa aquí.

### 4.1 Villa de las Campanas
**Identidad:** asentamiento rural articulado alrededor de un campanario, plaza y granero.  
**Composición:** plaza abierta, campanario vertical como hito, granero, viviendas, corrales y caminos agrícolas.  
**Materiales:** madera envejecida, piedra clara, tejas oscuras y metal de campana.  
**Ambiente:** campos cultivados, viento en banderines, polvo de cosecha y campanas como referencia narrativa.  
**Puntos de interés:** campanario, granero, plaza, molino o almacén agrícola, camino afectado por la Quietud.  
**NPC visuales:** campanero, agricultores, guardia local, comerciantes y familias. Diseños futuros deben reflejar trabajo rural, sin repetir a Borin.

### 4.2 Puerto de Velas Grises
**Identidad:** ciudad portuaria de actividad comercial y navegación.  
**Composición:** muelles en niveles, mercado de pescado, astillero, taberna, almacenes, plazas pequeñas y callejones de servicio.  
**Materiales:** madera salinizada, piedra húmeda, cuerdas, lona, hierro oscuro y velas grises.  
**Ambiente:** gaviotas, banderas, agua en movimiento, redes, cajas y reflejos de barcos.  
**Puntos de interés:** faro, muelle principal, astillero, mercado, taberna y almacén de rutas.  
**NPC visuales:** marineros, estibadores, pescadores, comerciantes, cartógrafos marítimos y guardia portuaria. Siluetas adaptadas a viento, sal y trabajo físico.

### 4.3 Bastión de Alba
**Identidad:** ciudad fortificada de montaña.  
**Composición:** murallas escalonadas, puerta monumental, patios, cuartel, talleres y santuario.  
**Materiales:** piedra clara, metal mate, madera robusta y estandartes resistentes al viento.  
**Ambiente:** viento, nubes bajas, nieve ocasional según región y luz fría con reflejos cálidos interiores.  
**Puntos de interés:** puerta, muralla, patio de entrenamiento, talleres, santuario y mirador.  
**NPC visuales:** guardias, herreros, instructores, sanadores y habitantes de montaña; equipo práctico, capas y protección climática.

### 4.4 Ciudadela de Ceniza
**Identidad:** núcleo minero e industrial con distritos y niveles subterráneos.  
**Composición:** terrazas de extracción, elevadores, fundiciones, viviendas de trabajadores, galerías y distrito central.  
**Materiales:** roca oscura, metal, ladrillo refractario, madera reforzada, vidrio grueso y señalización industrial.  
**Ambiente:** polvo mineral controlado, vapor, hornos, luces de trabajo y sombras profundas.  
**Puntos de interés:** fundición, pozo minero, elevador, plaza industrial, galerías y cámara antigua.  
**NPC visuales:** mineros, fundidores, ingenieros artesanos, comerciantes y supervisores; protección ocular, guantes y ropa resistente.

## 5. Regiones II–V: marco de diseño sin canon inventado

Los nombres, culturas, geografías y paletas definitivas de las otras cuatro regiones deben aprobarse en el atlas narrativo antes de crear assets masivos. Para cada una se producirá:
- Silueta geográfica reconocible en mapa.
- Dos o más biomas conectados por transiciones.
- Paleta e iluminación propias.
- Materiales y lenguaje arquitectónico regional.
- Ciudad principal, pueblos y zonas exteriores.
- Interiores, mazmorras y puntos de interés.
- Fauna neutral, criaturas hostiles, élites y jefe.
- Vestuario de población y facciones.
- Recursos, objetos y señalización narrativa.
- Presupuesto de atlas, memoria, partículas y streaming.

No usar los asentamientos nombrados como prueba de que una región nueva ya está definida. Son destinos del atlas pendientes de ubicación y desarrollo.

## 6. Mazmorras, ruinas y espacios interiores

### 6.1 Ruinas del prólogo
**Objetivo:** primer contacto visual con la antigüedad del Cristal Eterno y la Quietud.  
**Composición:** entrada semienterrada, pasillo con columnas rotas, cámara de inscripción y sala del mecanismo.  
**Materiales:** piedra verde grisácea, cristal antiguo, raíces y metal corroído.  
**Luz:** haces de luz desde grietas, puntos de energía y zonas de sombra legibles.  
**Puzzles visuales:** símbolos, ranuras, placas y mecanismos con estados claro/activo/inactivo.  
**Amenaza:** señales de Quietud en bordes, partículas que se apagan y geometría alterada.  
**Requisito:** no llenar la sala de partículas oscuras; el jugador debe ver plataformas, trampas y enemigos.

### 6.2 Mazmorras futuras
Cada mazmorra tendrá tema, silueta, paleta, kit modular, puertas, salas, corredores, cámaras especiales, trampas, mecanismos, puntos de guardado, jefe y recompensa visual. Diferenciar zonas de combate, exploración y narrativa.

### 6.3 Interiores de edificios
Definir suelos, paredes, techo/oclusor, muebles, iluminación, zonas navegables y salidas. El techo puede ocultarse o atenuarse al entrar, pero la solución debe ser consistente.

## 7. Objetos ambientales y puntos de interés

Cada bioma tendrá un kit de props: troncos, piedras, señales, bancos, vallas, faroles, cestas, herramientas, ruinas, cofres, estatuas, fuentes, barriles, sacos, carros y objetos culturales. Los props repetidos tendrán variantes de escala, rotación y desgaste.

Los puntos de interés deben usar jerarquía de tamaño, contraste y composición. No destacar todos los objetos a la vez. Los elementos interactivos tendrán un tratamiento de foco discreto y coherente.

## 8. Clima, hora y animación del entorno

- Viento: hierba, copas, banderas, telas y partículas responden con amplitudes distintas.
- Lluvia: capas de gotas, salpicaduras y charcos; reducir partículas en móvil.
- Niebla: capas locales que no ocultan peligros.
- Amanecer/tarde/noche: cambios graduales de temperatura de color y ventanas.
- Agua: reflejos y ondas suaves.
- Fuego: llama contenida, luz y humo.
- Quietud: pérdida de movimiento/sonido ambiental como recurso narrativo; no saturar con filtros oscuros.

## 9. Requisitos técnicos de escena Godot

- Una escena por zona o sector, con recursos compartidos referenciados.
- Separar terreno, decoración, colisión, interacción, actores, oclusión y VFX.
- Y-sort de actores por punto de apoyo.
- Oclusores frontales independientes de los fondos.
- LOD visual o simplificación para elementos lejanos si las pruebas lo justifican.
- Activar fauna y animaciones ambientales cerca de cámara; pausar o reducir fuera de pantalla.
- Cargar por sectores y liberar recursos no necesarios.
- Datos de puntos de interés separados del arte.
- Pruebas automatizadas de carga y revisión manual de navegación, cámara y oclusión.

## 10. Estado y criterios de aceptación

La escena 2D actual documentada contiene un prototipo del Valle Esmeralda y Greenhollow, dibujado en gran parte mediante primitivas. No es un tileset ilustrado final. Las otras ubicaciones y regiones se consideran diseño, no mapas implementados.

Una escena se acepta cuando:
- Su silueta y rutas se entienden en móvil.
- La paleta y arquitectura la distinguen de otras regiones.
- Los actores se ordenan correctamente delante/detrás.
- Los elementos interactivos se reconocen sin ruido.
- La cámara y colisiones no producen bloqueos visuales o funcionales.
- La iluminación y los efectos no reducen la legibilidad.
- El coste de memoria y rendimiento está medido.
- La escena se revisa en Godot y en dispositivo Android.
