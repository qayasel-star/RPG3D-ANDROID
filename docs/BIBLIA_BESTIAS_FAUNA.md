# Biblia individual de bestias y fauna — AEVARYN

**Alcance:** criaturas nombradas en el atlas y bestiario actual del Valle Esmeralda.  
**Estado:** diseños de producción. Las fichas no certifican que exista arte final, IA o combate integrado.

## 1. Principios anatómicos y de lectura

- Diseñar primero una silueta reconocible desde cámara cenital.
- Cada especie tendrá proporciones, anatomía, locomoción y comportamiento propios.
- Las variantes cambiarán anatomía, marcas, materiales, postura o animación; no serán recolores simples.
- Diferenciar fauna neutral y hostiles mediante postura, distancia, ritmo y señales, no solo color.
- Las señales de ataque deben ser visibles sin ocultar al jugador ni saturar la pantalla.
- Mantener pivote en el punto de contacto con el suelo. Alas, antenas, cuernos y colas no desplazarán el origen.
- Toda criatura jugable requiere idle, locomoción, alerta, ataque/huida, impacto, recuperación y derrota. La fauna decorativa requiere locomoción ambiental y reacción sencilla.

## 2. Fichas de criaturas originales del Valle Esmeralda

### 2.1 Musguito
**ID:** `mossling` · **Familia:** vegetal menor · **Hábitat:** pradera y bosque.  
**Silueta:** criatura baja, cuerpo de gota invertida, dos brotes laterales y corona de musgo irregular. Sus pies son raíces cortas, no piernas humanoides.  
**Anatomía/material:** cuerpo esponjoso vegetal con placas de musgo, pequeñas raíces y una zona central más clara que sugiere núcleo vital. Superficie mate con fibras y hojas diminutas.  
**Paleta:** verde musgo, oliva, tierra húmeda y un acento amarillo de esporas.  
**Carácter:** tímido y curioso; se asoma detrás de hierbas y se repliega cuando se acerca alguien.  
**Animación:** respiración vegetal, brotes que se abren, balanceo al andar, pequeño salto al asustarse, repliegue como mata.  
**Combate futuro:** neutral por defecto; si se vuelve hostil, empuja con raíces y deja una nube breve de polen que avisa antes de actuar.  
**VFX:** dos o tres esporas suaves, hojas que tiemblan; nada de aura constante.  
**Variantes:** musgo húmedo de laguna, brote dorado de pradera y forma vieja con raíces más largas.

### 2.2 Escarabajo Brasa
**ID:** `ember_beetle` · **Familia:** insecto acorazado · **Hábitat:** lomas pedregosas.  
**Silueta:** cuerpo ovalado bajo, caparazón abombado y mandíbulas cortas; antenas curvas visibles desde arriba.  
**Anatomía/material:** élitros duros con placas superpuestas, patas articuladas y pequeñas grietas cálidas entre placas, como calor mineral interno.  
**Paleta:** cobre, terracota, carbón y naranja tenue.  
**Carácter:** territorial, no persigue largas distancias; se protege bajo el caparazón.  
**Animación:** antenas explorando, marcha de seis patas, caparazón que se cierra, giro brusco y empuje corto.  
**Ataque:** embestida breve tras bajar la cabeza; el caparazón se inclina y las grietas brillan antes del avance.  
**VFX:** polvo mineral y chispas muy escasas al golpear roca.  
**Variantes:** caparazón oscuro, placas erosionadas y ejemplar grande de vetas cobrizas.

### 2.3 Lobo del Ocaso
**ID:** `dusk_wolf` · **Familia:** depredador · **Hábitat:** límites del bosque.  
**Silueta:** cuadrúpedo ágil, pecho estrecho, patas largas y cola baja; orejas triangulares y melena corta que rompe el contorno del cuello.  
**Anatomía/material:** pelaje gris ceniza con lomo más oscuro y pecho claro; hocico fino, patas con mechones y cicatrices discretas.  
**Paleta:** gris pizarra, carbón, plata apagada y ojos ámbar.  
**Carácter:** prudente y territorial; observa antes de atacar, no es un monstruo irracional.  
**Animación:** olfatear, orejas orientables, caminar silencioso, acecho bajo, carrera, giro defensivo, aullido corto.  
**Ataque:** amago lateral seguido de mordida; la cabeza baja y el peso se desplaza antes del salto.  
**VFX:** polvo leve bajo patas; evitar fuego o magia para mantenerlo natural.  
**Variantes:** lobo joven más pequeño, adulto de pelaje pálido y ejemplar veterano con marcas.

### 2.4 Luz de Cristal
**ID:** `crystal_wisp` · **Familia:** entidad arcana flotante · **Hábitat:** depósitos minerales y ruinas.  
**Silueta:** núcleo romboidal flotante con tres fragmentos orbitando a distancias desiguales; no usar una esfera genérica.  
**Material:** cristal translúcido con facetas internas, núcleo luminoso y bordes refractivos.  
**Paleta:** turquesa, verde agua, blanco perla y un mínimo de violeta.  
**Carácter:** curiosa, atraída por energía y objetos antiguos; se aleja si se la persigue.  
**Animación:** flotación con órbita asimétrica, fragmentos que se separan, pulso lento y giro completo al detectar energía.  
**Ataque futuro:** destello focalizado con pausa de carga; proyectil pequeño y preciso, nunca un flash instantáneo sin aviso.  
**VFX:** refracción contenida y motas diminutas.  
**Variantes:** núcleo fracturado, fragmentos múltiples y versión apagada para narrativa.

### 2.5 Hongo Errante
**ID:** `wandering_mushroom` · **Familia:** fúngica · **Hábitat:** claros húmedos y sombríos.  
**Silueta:** tallo corto y flexible, sombrero ancho descentrado, faldón de láminas y pequeñas patas de micelio.  
**Material:** sombrero aterciopelado con manchas naturales; láminas inferiores diferenciadas; tallo fibroso.  
**Paleta:** ocre húmedo, crema, ciruela apagada y verde oscuro.  
**Carácter:** lento, se desplaza buscando humedad y evita la luz fuerte.  
**Animación:** sombrero que se inclina, pasos elásticos, esporulación al detenerse, repliegue del tallo.  
**Defensa:** libera esporas visibles que se dispersan lentamente y marcan el área; no debe cubrir la pantalla.  
**VFX:** partículas orgánicas pequeñas.  
**Variantes:** sombrero moteado, ejemplar alto y forma nocturna con puntos bioluminiscentes.

### 2.6 Sapo Espinaviva
**ID:** `thornback_toad` · **Familia:** anfibio defensivo · **Hábitat:** humedal y lomas húmedas.  
**Silueta:** cuerpo ancho y bajo, cabeza triangular, patas traseras musculosas y protuberancias dorsales cortas.  
**Anatomía:** piel granulada, glándulas laterales y espinas romas que se erizan al sentirse amenazado.  
**Paleta:** verde oliva, barro, ocre y marcas crema.  
**Carácter:** territorial pero lento; prefiere intimidar antes que perseguir.  
**Animación:** inflar garganta, parpadeo, salto corto, erizar espinas, girar y sumergirse parcialmente.  
**Ataque:** salto de impacto con círculo de peligro y aterrizaje pesado; aviso por compresión de patas y garganta inflada.  
**VFX:** gotas de barro y ondas pequeñas.  
**Variantes:** ribereño oscuro, loma moteada y ejemplar grande de espinas más robustas.

---

## 3. Pequeñas criaturas del bosque

### 3.1 Saltahoja
**ID:** `leaf_sprinter` · **Hábitat:** pradera y sotobosque.  
**Silueta:** cuerpo compacto, cuartos traseros grandes, patas delanteras pequeñas y dos hojas erguidas como orejas.  
**Material/paleta:** piel verde manzana mate, vientre crema, hojas verde oscuro con nervaduras.  
**Personalidad:** nervioso y curioso; se queda inmóvil antes de saltar.  
**Animación:** compresión de patas, salto arqueado, aterrizaje con hojas vibrando, giro rápido y olfateo.  
**Defensa/ataque:** huye en zigzag; si es hostil, salto frontal corto con aviso corporal.  
**VFX:** dos hojas sueltas al saltar.  
**Variantes:** hoja otoñal, brotes dobles y ejemplar de pradera seca.

### 3.2 Cortezudo
**ID:** `barkling` · **Hábitat:** Bosque del Robledal.  
**Silueta:** tocón pequeño con tronco estriado, raíces-dedos y brote dorsal.  
**Material:** corteza en placas, musgo en hendiduras y madera clara en zonas desgastadas.  
**Paleta:** corteza nogal, musgo y brote verde tierno.  
**Personalidad:** paciente, protector de pequeños claros.  
**Animación:** pasos pesados, raíces que se flexionan, repliegue como tocón, brote que se abre al estar tranquilo.  
**Defensa:** endurecer corteza y empujar con raíz; la corteza se tensa antes del golpe.  
**VFX:** astillas pequeñas y hojas.  
**Variantes:** corteza clara, tocón anciano y brote florido.

### 3.3 Polilla de Rocío
**ID:** `dew_moth` · **Hábitat:** laguna y claros.  
**Silueta:** alas anchas en forma de hoja, cuerpo estrecho, antenas plumosas y abdomen luminoso.  
**Material/paleta:** alas semitranslúcidas marfil y azul pálido con puntos de rocío; cuerpo gris cálido.  
**Personalidad:** atraída por luces y flores nocturnas.  
**Animación:** aleteo irregular, planeo lento, giro hacia luz y reposo con alas plegadas.  
**Defensa:** vuelo evasivo, sin ataque salvo variantes especiales.  
**VFX:** brillo de rocío mínimo, sin estela permanente.  
**Variantes:** alas lunares, alas moteadas y polilla de madrugada.

### 3.4 Cangrejo de Guijarros
**ID:** `pebble_crab` · **Hábitat:** orillas y lomas.  
**Silueta:** caparazón bajo asimétrico, pinzas de tamaño distinto y seis patas laterales.  
**Material:** placas de piedra lisa con incrustaciones de arena y algas.  
**Paleta:** gris río, arena, verde alga y acento ocre.  
**Personalidad:** desconfiado; retrocede lateralmente y se oculta bajo piedras.  
**Animación:** marcha lateral, pinza que tantea, caparazón que se agacha, burbujas al entrar al agua.  
**Ataque:** pinza corta con preparación visible.  
**VFX:** piedritas que saltan al moverse.  
**Variantes:** caparazón claro, pinza grande y ejemplar cubierto de musgo.

---

## 4. Fauna mediana del Valle

### 4.1 Jabalí Zarzal
**ID:** `brambleback` · **Hábitat:** matorral y claros del bosque.  
**Silueta:** cuadrúpedo bajo y pesado, hombros altos, hocico ancho, colmillos curvos y cresta dorsal de espinas vegetales.  
**Material:** pelo áspero, placas de zarza adheridas al lomo y pezuñas oscuras.  
**Paleta:** castaño, tierra rojiza, verde zarza y marfil en colmillos.  
**Personalidad:** protector de territorio, busca alimento y evita el combate si puede.  
**Animación:** hocicar suelo, sacudir lomo, trote pesado, rascar tierra y giro amplio.  
**Ataque:** carga en línea; baja la cabeza, clava patas y emite aviso corporal antes de arrancar.  
**VFX:** tierra y hojas, no fuego.  
**Variantes:** joven sin cresta completa, adulto espinoso y viejo con colmillos gastados.

### 4.2 Ciervo Lunaclara
**ID:** `moonhorn` · **Hábitat:** pradera y linde del bosque.  
**Silueta:** cuadrúpedo esbelto, patas largas, cuello elegante y cornamenta ramificada con puntas curvas.  
**Material:** pelaje canela, pecho claro y astas mate con pequeñas marcas pálidas.  
**Paleta:** arena, crema, castaño suave y plata lunar.  
**Personalidad:** tímido y alerta; observa y huye antes de luchar.  
**Animación:** orejas orientables, pastar, levantar cabeza, salto largo y carrera en arco.  
**Defensa:** patada trasera si queda acorralado; aviso con golpe de pezuña.  
**VFX:** hojas y polvo mínimo.  
**Variantes:** cervatillo sin astas, adulto con astas completas y ejemplar anciano.

### 4.3 Zancudo de la Laguna
**ID:** `marshstrider` · **Hábitat:** humedal y aguas poco profundas.  
**Silueta:** ave/animal zancudo de cuello largo, patas finas, pies anchos y pico recto.  
**Material:** plumaje impermeable, patas escamosas y plumas de cobertura.  
**Paleta:** gris azul, crema, verde junco y pico ocre.  
**Personalidad:** paciente, se alimenta en la orilla y evita acercamientos bruscos.  
**Animación:** pasos lentos, cuello que se pliega en S, picoteo, acicalado y despegue corto.  
**Defensa:** picotazo rápido si se acorrala; aviso al extender cuello.  
**VFX:** ondas pequeñas y gotas.  
**Variantes:** plumaje de niebla, patas oscuras y adulto de cuello más largo.

---

## 5. Depredadores y cazadores propuestos

### 5.1 Zorro Zarzal
**ID:** `bramble_fox` · **Hábitat:** bosque.  
**Silueta:** cuerpo fino, patas ágiles, hocico puntiagudo y cola voluminosa con espinas vegetales.  
**Material/paleta:** pelaje rojizo apagado, pecho crema, patas oscuras y zarzas verdes/marrones en cola.  
**Conducta:** astuto y oportunista; observa desde cobertura.  
**Animación:** acecho bajo, orejas móviles, salto lateral, sacudida de cola y carrera serpenteante.  
**Ataque:** amago, salto lateral y mordida breve; la cola se eleva antes de atacar.  
**VFX:** hojas y polvo.  
**Variantes:** zorro joven, cola de zarza seca y ejemplar viejo de pelaje gris.

### 5.2 Acechajuncos
**ID:** `reed_stalker` · **Hábitat:** humedal.  
**Silueta:** anfibio alargado, cuello bajo, lomo plano y placas de camuflaje semejantes a hojas de junco.  
**Material:** piel húmeda, placas vegetales flexibles y membranas entre dedos.  
**Paleta:** verde junco, barro oscuro y manchas oliva.  
**Conducta:** emboscador; permanece inmóvil entre vegetación.  
**Animación:** respiración casi imperceptible, ojos que siguen al jugador, agazapamiento y embestida.  
**Ataque:** avance lineal desde cobertura con aviso de placas que se levantan.  
**VFX:** agua y hojas desplazadas.  
**Variantes:** ribereño pálido, acechador de aguas profundas y ejemplar con placas rotas.

### 5.3 Colmillo Ceniza
**ID:** `ashfang` · **Hábitat:** linde del bosque.  
**Silueta:** canino robusto, melena corta de placas oscuras, hocico ancho y cicatrices claras.  
**Material/paleta:** pelaje gris carbón, placas ceniza, cicatrices hueso y ojos ámbar apagado.  
**Conducta:** cazador territorial que intenta rodear.  
**Animación:** olfatear, gruñido, flanqueo, carrera y retroceso.  
**Ataque:** embestida con mordida; hombros bajan y patas traseras se tensan antes del avance.  
**VFX:** polvo oscuro discreto.  
**Variantes:** explorador ligero, adulto de placas gruesas y alfa con cicatriz distintiva.

### 5.4 Espaldacerco
**ID:** `thornback` · **Hábitat:** lomas.  
**Silueta:** cuadrúpedo pesado, placas dorsales, hombros altos y cabeza protegida.  
**Material:** cuero grueso, placas córneas y espinas cortas.  
**Paleta:** tierra rojiza, gris piedra y verde seco.  
**Conducta:** lento, difícil de desplazar, protege su espacio.  
**Animación:** pasos con inercia, sacudida de placas, golpe de suelo y giro lento.  
**Ataque:** embestida corta o golpe lateral; levanta placas como advertencia.  
**VFX:** grava y polvo.  
**Variantes:** placas erosionadas, ejemplar joven y adulto de placas superpuestas.

---

## 6. Criaturas mágicas y elementales propuestas

### 6.1 Fuego Fatuo Rúnico
**ID:** `rune_wisp` · **Hábitat:** ruinas.  
**Silueta:** núcleo flotante pequeño y tres fragmentos orbitales desiguales, con un glifo incompleto en el centro.  
**Material/paleta:** luz azul verdosa, cristal oscuro y líneas rúnicas marfil.  
**Conducta:** patrulla puntos antiguos y responde a sellos.  
**Animación:** órbita irregular, pulso, fragmentos que se alinean y giro al detectar intrusos.  
**Ataque:** rayo corto tras alinear fragmentos; el glifo se completa como telegráfico.  
**VFX:** motas geométricas limitadas.  
**Variantes:** glifo incompleto, núcleo doble y variante apagada.

### 6.2 Flor de Escarcha
**ID:** `frost_bloom` · **Hábitat:** cavidades húmedas frías.  
**Silueta:** tallo flotante y corona de pétalos cristalinos afilados; centro cerrado como capullo.  
**Material/paleta:** cristal translúcido, azul hielo, blanco y lavanda tenue.  
**Conducta:** permanece inmóvil hasta percibir calor.  
**Animación:** pétalos abren/cierran, bruma fría, rotación lenta y contracción defensiva.  
**Ataque:** abanico de escarcha anunciado por pétalos que se abren.  
**VFX:** cristales diminutos y vapor frío breve.  
**Variantes:** capullo, flor abierta y flor quebrada.

### 6.3 Carnero Ígneo
**ID:** `ember_ram` · **Hábitat:** lomas cálidas y cavidades minerales.  
**Silueta:** carnero compacto, cuernos de roca incandescente y patas gruesas.  
**Material/paleta:** lana oscura, piedra volcánica, grietas naranja tenue y pezuñas negras.  
**Conducta:** temperamental, defiende vetas calientes.  
**Animación:** rascar suelo, resoplar, bajar cabeza, carga y sacudida de cuernos.  
**Ataque:** carga recta con grietas que se iluminan durante la preparación.  
**VFX:** brasas pequeñas, sin llamaradas persistentes.  
**Variantes:** cuernos fracturados, adulto de doble veta y joven de grietas tenues.

### 6.4 Centinela Hueco
**ID:** `hollow_sentinel` · **Hábitat:** santuarios.  
**Silueta:** armadura antigua vacía con placas suspendidas alrededor de un núcleo; cabeza sin rostro reconocible.  
**Material/paleta:** metal envejecido, piedra oscura, luz interior pálida y runas gastadas.  
**Conducta:** guardián mecánico que solo despierta ante intrusión.  
**Animación:** placas flotan separadas en reposo, se ensamblan al alertarse y se abren durante recuperación.  
**Ataque:** golpe pesado de brazo/placa con arco de peligro visible.  
**VFX:** chispas minerales y fragmentos pequeños.  
**Variantes:** centinela incompleto, guardián doble y unidad agrietada.

---

## 7. Fauna acuática y de ribera

### 7.1 Pez Cinta
**ID:** `ribbon_fish` · **Hábitat:** Laguna de los Ecos.  
**Silueta:** cuerpo fino, aletas largas y cola ondulante como cinta.  
**Material/paleta:** escamas plateadas con bandas turquesa y reflejo suave.  
**Animación:** ondulación continua, giro rápido, cambio de profundidad y agrupación en cardumen.  
**Rol:** fauna decorativa; no debe parecer objeto recolectable salvo que exista sistema de pesca.  
**Variantes:** cola larga, banda dorada y ejemplar pequeño.

### 7.2 Saltabarro
**ID:** `mudskipper` · **Hábitat:** orillas fangosas.  
**Silueta:** pez anfibio con ojos elevados, cuerpo corto y aletas delanteras robustas.  
**Material/paleta:** piel húmeda moteada, barro oliva y manchas arena.  
**Animación:** salto entre charcos, apoyo sobre aletas, parpadeo y quietud.  
**Rol:** fauna neutral que huye al acercarse.  
**Variantes:** moteado oscuro, charco claro y ejemplar mayor.

### 7.3 Tortuga Musgosa
**ID:** `shell_turtle` · **Hábitat:** laguna y ribera.  
**Silueta:** caparazón abovedado, patas cortas, cabeza redondeada y cola pequeña.  
**Material/paleta:** placas de caparazón verde musgo y marrón, vientre ocre, piel verde grisácea.  
**Animación:** marcha lenta, cabeza que entra/sale, patas alternas, descanso al sol y nado pausado.  
**Rol:** fauna ambiental.  
**Variantes:** caparazón con flores, musgo espeso y ejemplar joven.

### 7.4 Garza de Bruma
**ID:** `mist_heron` · **Hábitat:** humedal.  
**Silueta:** ave zancuda alta, cuello curvo, pico largo y plumas posteriores finas.  
**Material/paleta:** plumaje gris perla, blanco sucio y azul bruma; patas oscuras y pico ocre.  
**Animación:** acecho inmóvil, cuello que se pliega, picoteo, acicalado y despegue amplio.  
**Rol:** fauna de ribera; vuela al acercarse.  
**Variantes:** plumaje de amanecer, garza juvenil y ejemplar de patas oscuras.

---

## 8. Grandes criaturas y guardianes

### 8.1 Coloso de Raíces
**ID:** `root_colossus` · **Hábitat:** bosque antiguo.  
**Silueta:** gigante vegetal de torso de tronco hueco, brazos de raíces y piernas como raíces trenzadas. La cabeza es una corona de ramas, no una cara humana.  
**Material/paleta:** corteza profunda, musgo, hojas y luz ámbar en cavidad central.  
**Escala:** claramente superior a casas pequeñas; dimensionar según arena y cámara.  
**Fases:** dormido como árbol caído; despertar con raíces tensándose; fase de combate con brazos desplegados; fase final con grietas de luz.  
**Ataques:** golpe de raíz con área marcada, barrido de brazo, raíces que emergen del suelo con aviso.  
**VFX:** hojas, astillas y polvo; partículas limitadas.  
**Variantes:** raíz antigua y coloso contaminado por Quietud, sin convertirlo en simple recolor.

### 8.2 Ciervo Prismático
**ID:** `crystal_stag` · **Hábitat:** claro arcano.  
**Silueta:** ciervo majestuoso con cornamenta facetada amplia y marcas luminosas en cuello y costados.  
**Material/paleta:** pelaje marfil gris, astas de cristal turquesa/ámbar y marcas blancas.  
**Carácter:** guardián esquivo, no depredador.  
**Animación:** pisada solemne, sacudida de astas, giro lento, carrera en arco y pausa frontal.  
**Ataque/defensa:** descarga de energía desde astas tras alinearlas; señal de luz progresiva.  
**VFX:** refracción suave y fragmentos luminosos.  
**Variantes:** astas jóvenes, astas completas y ejemplar fracturado.

### 8.3 Demoledor de Roca
**ID:** `stone_mauler` · **Hábitat:** lomas y canteras antiguas.  
**Silueta:** bestia cuadrúpeda baja, placas pétreas superpuestas y mandíbula ancha.  
**Material/paleta:** roca gris cálida, vetas minerales y polvo en articulaciones.  
**Carácter:** lento, resistente y territorial.  
**Animación:** peso al caminar, placas que chocan, sacudida de polvo y giro con retraso.  
**Ataque:** golpe de hombro o pisotón; las placas se encajan antes de embestir.  
**VFX:** fragmentos pequeños y polvo al aterrizar.  
**Variantes:** roca sedimentaria, cristalizada y placas agrietadas.

### 8.4 Guardián de la Quietud
**ID:** `silence_warden` · **Hábitat:** zonas alteradas por la Quietud.  
**Silueta:** figura alta y estrecha, rostro velado, cintas oscuras suspendidas y extremidades parcialmente descompuestas. Debe ser inquietante sin copiar espectros de otras franquicias.  
**Material/paleta:** carbón desaturado, gris ceniza, marfil apagado y mínimos puntos de luz fría.  
**Movimiento:** no camina de forma normal; se desliza con pausas y pequeñas discontinuidades.  
**Fases:** figura incompleta a distancia; se densifica al detectar al jugador; las cintas se tensan al atacar; se fragmenta al recibir daño.  
**Ataques:** corte de cinta con línea de peligro, pulso que apaga temporalmente señales ambientales y desplazamiento anunciado.  
**VFX:** motas que se apagan, distorsión breve y bordes desaturados.  
**Regla narrativa:** representa la Quietud; no usar ruido visual excesivo ni convertirlo en humo negro genérico.

---

## 9. Fauna ambiental adicional del atlas

Estas especies dan vida a la Laguna de los Ecos. Deben permanecer visualmente subordinadas a los actores importantes.

### 9.1 Peces ornamentales
Grupo de peces pequeños con cuatro variantes de patrón y proporción. Silueta ovalada, aleta dorsal pequeña y cola bifurcada. Nadan en trayectorias elípticas con oscilación de cola; se agrupan y dispersan suavemente. No crear destellos intensos ni confundirlos con recursos.

### 9.2 Tortugas musgosas de ribera
Variantes ambientales de Tortuga Musgosa: dos tamaños, caparazón abovedado con musgo, vientre visible y cabeza/patas articuladas. Movimiento lento cerca de orilla, balanceo y reposo. Evitar que se dupliquen como especie diferente en el bestiario.

### 9.3 Libélulas
Tres variaciones de color, cuerpo fino, cuatro alas transparentes y abdomen segmentado. Vuelan en patrullas cortas con aleteo rápido y cambios de altura suaves. No crear estelas largas.

### 9.4 Patinadores de agua
Cuerpo diminuto, seis patas finas con apoyo superficial. Se deslizan sobre el agua, se detienen y cambian de dirección. La sombra/reflejo debe mantenerlos conectados a la superficie.

### 9.5 Ranas de ribera
Tres patrones de piel, cuerpo compacto, ojos prominentes y patas traseras plegadas. Reposo, respiración de garganta, salto corto y entrada al agua. No atacar al jugador en su versión ambiental.

### 9.6 Renacuajos
Cuerpos pequeños con cabeza ovalada y cola larga; nadan en aguas poco profundas con oscilación de cola y trayectorias breves. Deben verse como fauna de fondo, no como objetos interactivos.

### 9.7 Nenúfares
Seis variantes de hoja con muescas, tamaños diferentes y flores en dos tonos. Balanceo y flotación sutil. Son vegetación, no criatura; mantener ficha de recurso ambiental.

### 9.8 Gallinas de Greenhollow
Cinco aves de corral con plumajes diferenciados. Cuerpo compacto, cuello corto, cresta pequeña, pico y patas legibles. Animaciones: picotear, girar cabeza, caminar, sacudir plumas y descansar. Son decoración ambiental en el estado actual; alimentación, reproducción, crianza y drops no se presuponen.

---

## 10. Especificación de animación y combate

### 10.1 Criatura hostil
- Idle con respiración/microgestos.
- Move con locomoción anatómica.
- Alert con orientación y postura clara.
- Windup con anticipación específica de ataque.
- Attack con trayectoria legible.
- Recover con pérdida momentánea de equilibrio o postura.
- Hit con reacción proporcional al peso.
- Stagger con interrupción de acción cuando corresponda.
- Flee si la personalidad lo contempla.
- Defeat con desaparición/caída coherente, sin desaparecer abruptamente.

### 10.2 Fauna neutral
Idle, locomoción, comer/descansar, alerta, huida y transición de agua/aire/suelo según especie. No necesitan sistema de combate si no existe intención de diseño.

### 10.3 Integración Godot
- Cada especie tendrá escena visual reutilizable y datos separados.
- Definir pivote, sombra, escala, colisión y área de interacción por especie.
- Estados de animación controlados por datos, no por comparar nombres visibles.
- Y-sort por punto de apoyo.
- Las criaturas grandes usarán capas de oclusión y puntos de contacto correctos.
- Las variantes reutilizarán atlas compartidos cuando sea razonable, sin perder identidad anatómica.
- La IA, daño, botín y niveles son sistemas separados de la ficha visual.

## 11. Estado y criterio de aceptación

La rama 2D actual contiene dos variantes hostiles de limo en el bucle de combate. La auditoría vigente no certifica los prototipos de bestiario antiguos como arte final integrado. Los demás nombres de este documento son diseños/conceptos documentados hasta que se verifique su presencia real en la escena.

Cada criatura se aprueba tras revisar silueta, hoja anatómica, materiales, animaciones, señales de ataque, impacto, derrota, icono, escala móvil, colisión, oclusión y rendimiento dentro de Godot.
