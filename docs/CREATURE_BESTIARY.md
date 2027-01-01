# Bestiario visual — RPG3D-ANDROID

## Objetivo
Definir una fauna y monstruos con identidad visual propia para el Valle Esmeralda y las regiones futuras. Este documento es una guía de producción: una criatura descrita aquí no se considera modelada ni implementada hasta que exista en la escena y se valide en Godot.

## Reglas de identidad visual
- Cada familia debe reconocerse por silueta antes que por color.
- Las variantes cambian proporciones, anatomía, materiales, marcas y animación; no son simples recolores.
- Animaciones legibles en móvil: reposo, desplazamiento, reacción, ataque y derrota se diseñan como estados separados.
- Mantener mallas low-poly moderadas, materiales compartidos y pocos efectos transparentes simultáneos.
- Los enemigos deben comunicar peligro mediante postura, anticipación y señales visuales, sin depender solo del color.
- Fauna neutral y monstruos hostiles se distinguen por lenguaje corporal, distancia y efectos.

## Muestra visual ya incorporada
Los seis prototipos siguientes están en `scripts/main.gd` como modelos ambientales de prueba: Musguito, Escarabajo Brasa, Lobo del Ocaso, Luz de Cristal, Hongo Errante y Sapo Espinaviva. Tienen movimiento ambiental ligero, pero todavía no poseen combate, navegación, niveles, daño ni botín.

## Nuevas familias propuestas

### 1. Pequeñas criaturas del bosque
| ID | Nombre | Silueta y rasgos | Animación distintiva | Hábitat |
|---|---|---|---|---|
| `leaf_sprinter` | Saltahoja | Cuerpo compacto, patas traseras grandes y dos hojas en forma de orejas | Saltos cortos, pausa alerta y giro rápido | Pradera y sotobosque |
| `barkling` | Cortezudo | Tronco pequeño con corteza estriada, raíces como dedos y brote dorsal | Camina con pasos pesados; se repliega como tocón | Bosque del Robledal |
| `dew_moth` | Polilla de Rocío | Alas anchas translúcidas, antenas plumosas y abdomen luminoso | Aleteo irregular y planeo lento hacia luces | Laguna y claros |
| `pebble_crab` | Cangrejo de Guijarros | Caparazón asimétrico de piedra, pinzas de tamaños distintos | Desplazamiento lateral y pinzas defensivas | Orillas y lomas |

### 2. Depredadores y cazadores
| ID | Nombre | Silueta y rasgos | Animación distintiva | Hábitat |
|---|---|---|---|---|
| `bramble_fox` | Zorro Zarzal | Lomo arqueado, cola voluminosa con espinas vegetales y hocico fino | Acecho bajo, salto lateral y sacudida de cola | Bosque |
| `reed_stalker` | Acechajuncos | Cuerpo anfibio alargado, cuello bajo y placas de camuflaje | Se agazapa entre juncos y embiste en línea | Humedal |
| `ashfang` | Colmillo Ceniza | Canino robusto, melena corta de placas oscuras y cicatrices claras | Rodea al objetivo, gruñe y lanza una embestida | Límite del bosque |
| `thornback` | Espaldacerco | Cuadrúpedo pesado con placas dorsales y hombros altos | Avanza con inercia, golpea el suelo y gira lentamente | Lomas |

### 3. Criaturas mágicas y elementales
| ID | Nombre | Silueta y rasgos | Animación distintiva | Hábitat |
|---|---|---|---|---|
| `rune_wisp` | Fuego Fatuo Rúnico | Núcleo flotante rodeado de tres fragmentos orbitales | Órbita desigual, destello y pulso rúnico | Ruinas |
| `frost_bloom` | Flor de Escarcha | Flor cristalina móvil con pétalos afilados y tallo flotante | Pétalos se cierran y abren; exhala bruma fría | Cavidades húmedas |
| `ember_ram` | Carnero Ígneo | Carnero compacto, cuernos de roca incandescente y grietas cálidas | Rasca el suelo, baja la cabeza y carga | Lomas calientes |
| `hollow_sentinel` | Centinela Hueco | Armadura antigua sin cuerpo, placas suspendidas alrededor de un núcleo | Las piezas se separan al despertar y encajan al atacar | Santuarios |

### 4. Fauna acuática y de ribera
| ID | Nombre | Silueta y rasgos | Animación distintiva | Hábitat |
|---|---|---|---|---|
| `ribbon_fish` | Pez Cinta | Pez pequeño con aletas largas y cola ondulante | Giros rápidos y cardumen compacto | Laguna |
| `mudskipper` | Saltabarro | Pez anfibio con ojos elevados y aletas delanteras robustas | Salta entre charcos y se queda inmóvil | Orillas fangosas |
| `shell_turtle` | Tortuga Musgosa | Caparazón abovedado con musgo, patas cortas y pico suave | Camina despacio, retrae cabeza y descansa | Laguna |
| `mist_heron` | Garza de Bruma | Ave zancuda de cuello curvo y plumas largas | Acecha inmóvil, picotea y despega con batida amplia | Humedal |

### 5. Criaturas grandes y guardianes
| ID | Nombre | Silueta y rasgos | Animación distintiva | Hábitat |
|---|---|---|---|---|
| `root_colossus` | Coloso de Raíces | Gigante vegetal con brazos de raíz y tronco hueco | Se incorpora lentamente; raíces se tensan antes del golpe | Bosque antiguo |
| `crystal_stag` | Ciervo Prismático | Gran ciervo con astas facetadas y marcas luminosas | Sacude astas, pisa con solemnidad y emite destello | Claro arcano |
| `stone_mauler` | Demoledor de Roca | Bestia cuadrúpeda de placas pétreas y mandíbula ancha | Golpe de hombro con fragmentos que saltan | Lomas |
| `silence_warden` | Guardián de la Quietud | Figura alta, rostro velado y cintas oscuras suspendidas | Se descompone en motas silenciosas y reaparece | Zonas afectadas por la Quietud |


## Prototipos visuales añadidos — primera familia

Se incorporaron cuatro modelos procedurales low-poly a la escena inicial:
- **Saltahoja** (`leaf_sprinter`): cuerpo compacto, grandes cuartos traseros y apéndices foliares; pequeños saltos ambientales.
- **Cortezudo** (`barkling`): tronco robusto, raíces-patas y brote dorsal; balanceo sutil.
- **Polilla de Rocío** (`dew_moth`): cuerpo estrecho, alas anchas y antenas; aleteo procedural.
- **Cangrejo de Guijarros** (`pebble_crab`): caparazón bajo, seis patas y pinzas asimétricas; desplazamiento ambiental lateral simulado.

Cada modelo tiene ID y nombre propios, posición de referencia y parámetros de movimiento. Se construyen con mallas primitivas y materiales compartidos cuando es posible, sin texturas externas ni esqueletos importados.

**Estado:** son prototipos visuales ambientales. No tienen colisiones propias, navegación, IA, combate, daño, botín, interacción ni estados de ataque/huida. Las animaciones actuales son ambientales y no equivalen a un conjunto completo de clips.


## Segunda familia: criaturas medianas del valle

Se incorporaron tres prototipos 3D procedurales de escala media:
- **Jabalí Zarzal** (`brambleback`): cuerpo bajo y pesado, colmillos y cresta de espinas dorsales.
- **Ciervo Lunaclara** (`moonhorn`): silueta alta, cornamenta ramificada y pecho claro.
- **Zancudo de la Laguna** (`marshstrider`): cuello largo, patas estilizadas y pies anchos para el humedal.

Los tres tienen posiciones de hábitat, desplazamiento ambiental suave y balanceo alternado de patas. La implementación usa mallas low-poly primitivas y materiales compartidos para contener el coste en Android.

**Estado real:** modelos y animación ambiental básica incorporados al código; todavía no hay esqueletos ni clips de animación completos, colisiones individuales, navegación, IA, combate, botín o interacción. La cornamenta y los apéndices son geometría visual estática.

## Lenguaje de animación
Cada criatura debe recibir un conjunto de clips o animaciones procedurales equivalentes:
1. **Idle:** respiración, mirada, antenas/orejas/cola y microgestos.
2. **Move:** ciclo propio según anatomía; no reutilizar una marcha universal.
3. **Alert:** cambio de postura, orientación hacia el estímulo y pausa legible.
4. **Attack / flee:** anticipación breve, acción clara y recuperación.
5. **Hit / defeat:** reacción proporcional al peso y personalidad.
6. **Ambient special:** comportamiento no combativo que refuerza el hábitat.

## Efectos visuales y audio previstos
- Elementos vegetales: hojas sueltas, polen, fibras y polvo orgánico.
- Criaturas pétreas: polvo de roca y fragmentos pequeños, sin llenar la pantalla.
- Criaturas ígneas: brasas puntuales y distorsión térmica muy moderada.
- Criaturas de hielo: escarcha breve y vapor frío.
- Criaturas arcanas: glifos simples, motas y pulsos controlados.
- La Quietud: partículas que se apagan, bordes desaturados y silencios ambientales como señal narrativa.
- Cada familia tendrá una firma sonora propia: pasos, respiración, vocalización, alerta y ataque. No se incluyen archivos de audio todavía.

## Plan de producción visual
1. Terminar una criatura representativa de cada familia con malla, materiales y animaciones completas.
2. Crear variantes anatómicas a partir de la familia aprobada, no duplicados recoloreados.
3. Preparar iconos de bestiario, retratos, nombres y señales de peligro para la interfaz.
4. Integrar encuentros en puntos del mapa y revisar legibilidad desde la cámara de tercera persona.
5. Solo después conectar IA, combate, daño, niveles, botín y progresión.

## Estado honesto
Este archivo amplía el diseño visual y la planificación. Las 18 criaturas nuevas son conceptos documentados, no modelos añadidos al juego. Los seis prototipos anteriores siguen siendo los únicos monstruos visuales incorporados. No se ha ejecutado Godot ni compilado APK como parte de esta fase.


## IA y combate de criaturas — Bloque 01

Los tres limos del prólogo ya tienen un primer ciclo de combate funcional:
- Detección de jugador por radio de agresividad y persecución con velocidad propia.
- Retorno gradual a su posición territorial cuando el jugador escapa.
- Preparación del ataque con ventana de anticipación visible; el golpe se resuelve al terminar esa ventana.
- La esquiva y la invulnerabilidad del Paladín pueden evitar el impacto si se activan antes de la resolución.
- Enfriamiento individual por criatura, sin compartir un temporizador global.
- El Limo sombrío tiene mayor alcance de detección, velocidad, resistencia y daño que los limos errantes.
- Señal visual de preparación y recuperación; siluetas diferenciadas para Limo errante y Limo sombrío.

**Límites pendientes:** no hay navegación alrededor de obstáculos complejos, ataques a distancia, estados de grupo, botín, afinidades elementales ni animaciones dedicadas de ataque/impacto/derrota. La IA actual es una primera base jugable, no el comportamiento final del bestiario.


### Reacción a impactos — actualización

El combate del prólogo ahora incorpora:
- Retroceso al recibir golpes: mayor desplazamiento con el ataque cercano del Paladín y retroceso más leve con el Mago.
- Aturdimiento breve que interrumpe la preparación de un ataque enemigo.
- Señal circular clara de impacto y estados separados de preparación, recuperación y golpe recibido.

Esto mejora la lectura táctica del intercambio. El retroceso aún no es una animación corporal completa y deberá evolucionar cuando se integren sprites de criaturas con ciclos de combate propios.


### Lectura de daño y respuesta visual — ajuste técnico

- Las barras de vida de cada criatura utilizan ahora su salud máxima real (3 para los limos errantes y 4 para el Limo sombrío), en lugar de asumir un máximo común.
- Los impactos actualizan inmediatamente la barra y ocultan al enemigo al ser derrotado.
- El impacto incluye un breve aplastamiento horizontal/vertical y destello claro, además de la señal circular ya existente.
- El Mago y el Paladín comparten la sincronización visual de salud; se conserva el retroceso diferenciado por clase.

**Pendiente:** sustituir estos efectos de dibujo por animaciones de sprites dedicadas cuando se produzca el arte final de cada familia.
