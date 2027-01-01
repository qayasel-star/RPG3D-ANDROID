# Biblia individual de personajes y NPC — AEVARYN

**Alcance:** ocho NPC identificados en la escena/prototipo de Greenhollow.  
**Capacidad del sistema:** 100 NPC únicos iniciales, ampliable a 150.  
**Estado de este documento:** diseño visual y especificación de producción; no equivale a sprites finales ni a implementación de rutinas.

## 1. Reglas comunes de personaje

### 1.1 Lenguaje visual
Fantasía ilustrada 2D cenital. La cabeza, el torso, los brazos y los objetos de oficio deben leerse desde arriba y a escala de móvil. La silueta se define antes que los adornos. Evitar cuerpos idénticos con recolores. Los personajes importantes tendrán spritesheet propio, retrato y expresiones.

### 1.2 Escala y proporciones
Usar una unidad de altura común para adultos y una escala relativa para jóvenes, personas robustas y personajes pequeños. La altura final se decide en la hoja de escala junto al protagonista, puertas y mobiliario. El punto de apoyo de cada sprite queda centrado en los pies. Las capas de ropa no deben alterar el pivote.

### 1.3 Entrega mínima por NPC
- Hoja de diseño frontal, trasera y lateral; vista cenital de lectura en juego.
- Paleta con colores base, sombras, luces y acentos.
- Sprites direccionales: reposo y caminar en cuatro direcciones.
- Animaciones contextuales según oficio: trabajar, hablar, escuchar, comerciar, vigilar o descansar.
- Retrato de diálogo y retrato de diario.
- Expresiones: neutral, amable, preocupación, enfado, tristeza, sorpresa y determinación.
- Icono de mapa/servicio si corresponde.
- Ficha de ID, rol, región, agenda, diálogos, misiones y servicios separada del recurso gráfico.

### 1.4 Diversidad
No repetir forma de rostro, peinado, postura, proporción, paleta, prendas principales ni accesorio dominante en dos NPC consecutivos. La ropa debe responder a clima, economía y cultura regional. Los ocho personajes de Greenhollow son una muestra inicial, no la población definitiva.

---

## 2. Personajes de Greenhollow

## 2.1 Maela — Guardiana del Valle
**ID:** `npc_maela`  
**Función visual:** primera figura protectora y referente de seguridad del prólogo.  
**Silueta:** mujer adulta de complexión atlética, hombros firmes y postura estable; capa corta asimétrica que se distingue al caminar. Su silueta debe ser más vertical y sólida que la de los habitantes civiles.  
**Rostro y cabello:** rostro anguloso, cejas marcadas y mirada atenta. Cabello castaño oscuro recogido en trenza corta para no interferir con el equipo. Una pequeña cicatriz sobre la ceja izquierda es su rasgo reconocible.  
**Vestuario:** jubón de cuero verde bosque sobre camisa de lino arena; hombrera única de metal envejecido; brazales, cinturón ancho, pantalón oscuro y botas de marcha. Capa corta color ocre con borde bordado en patrón de hojas. Evitar armadura pesada: es guardiana de caminos, no caballera ceremonial.  
**Paleta:** verde bosque, cuero tostado, lino claro, bronce apagado y acento ocre.  
**Accesorios:** broche con emblema propio del Valle, espada corta enfundada y silbato de guardia.  
**Postura y personalidad visual:** peso equilibrado, observa antes de hablar; transmite calma y autoridad sin agresividad.  
**Animaciones:** idle con respiración y mano cerca del cinturón; caminar decidido; vigilar con giro de cabeza; hablar con gestos breves y firmes; reacción de alerta; señalar una ruta; combate defensivo solo si la historia lo exige.  
**Retrato:** encuadre de hombros, luz cálida lateral, expresión firme y serena.  
**Evitar:** armadura brillante de paladín, capa larga que oculte piernas o aspecto de soldado genérico.

## 2.2 Taren — Cartógrafo
**ID:** `npc_taren`  
**Función visual:** exploración, orientación y memoria geográfica del valle.  
**Silueta:** delgado, ligeramente encorvado por el peso de mapas y mochila; perfil reconocible por el tubo de planos y el ala corta de su sombrero.  
**Rostro y cabello:** rostro estrecho, nariz larga, pecas discretas; cabello cobrizo despeinado que asoma bajo un sombrero de viaje.  
**Vestuario:** abrigo azul grisáceo de viaje hasta la cadera, chaleco de cuero, camisa clara, pantalón flexible, botas con polainas y bufanda corta. Costuras reforzadas y parches visibles en codos.  
**Paleta:** azul pizarra, cuero marrón, crema, cobre y pequeños acentos turquesa.  
**Accesorios:** mochila cartográfica, tubo de mapas, brújula colgante, pluma y cuaderno.  
**Postura:** mira el horizonte y se inclina sobre superficies para estudiar detalles.  
**Animaciones:** idle consultando una brújula; caminar con mochila que rebota suavemente; desplegar mapa sobre mesa; escribir; señalar un punto lejano; sorpresa ante una anomalía.  
**Retrato:** mirada curiosa, mapa desenfocado al fondo.  
**Evitar:** convertirlo en mago o explorador armado; su lectura principal debe ser cartógrafo.

## 2.3 Iria — Aprendiz de herborista
**ID:** `npc_iria`  
**Función visual:** botánica, recolección y conocimiento de la Quietud en plantas.  
**Silueta:** joven de baja estatura, postura activa y delantal con bolsillos; coleta lateral y pequeña cesta que dan una silueta irregular.  
**Rostro y cabello:** rostro redondeado, ojos grandes atentos, cabello castaño claro con mechones verdes atados con hilo vegetal.  
**Vestuario:** túnica corta verde salvia, camisa crema, falda-pantalón práctica, botas ligeras y delantal de tela con bolsillos. Mangas remangadas y guantes sin dedos.  
**Paleta:** salvia, crema, verde hoja, lavanda suave y cuero claro.  
**Accesorios:** cesta de mimbre, tijeras pequeñas, frascos, etiquetas de plantas y una hoja prensada en el pelo.  
**Postura:** se agacha para observar el suelo y se inclina al explicar hallazgos.  
**Animaciones:** revisar una hoja; cortar una planta; oler una flor; ordenar frascos; caminar con cesta; gesto de preocupación ante vegetación alterada.  
**Retrato:** curiosidad y entusiasmo, con una planta en primer plano.  
**Evitar:** exceso de partículas mágicas; es aprendiz botánica, no hechicera.

## 2.4 Eldo — Artesano
**ID:** `npc_eldo`  
**Función visual:** reparación, fabricación y conocimiento material.  
**Silueta:** adulto bajo y ancho, antebrazos fuertes, delantal pesado y herramienta larga que rompe el contorno.  
**Rostro y cabello:** mandíbula cuadrada, nariz ancha, barba corta entrecana y cabello oscuro recogido. Marcas de hollín suaves, no suciedad permanente exagerada.  
**Vestuario:** camisa de lino remangada, chaleco de cuero grueso, delantal de trabajo color arcilla, pantalón resistente y botas reforzadas.  
**Paleta:** arcilla, carbón, cuero, lino tostado y bronce.  
**Accesorios:** martillo de mango corto, pinzas, cinturón de herramientas y brazal de protección.  
**Postura:** centro de gravedad bajo, movimientos económicos y manos siempre ocupadas.  
**Animaciones:** golpear sobre yunque/mesa, inspeccionar una pieza, limpiar herramienta, ajustar cinturón, hablar con gesto de mano abierta.  
**Retrato:** expresión concentrada con luz cálida de taller.  
**Evitar:** aspecto de herrero medieval genérico con armadura; el delantal y las herramientas son su marca.

## 2.5 Nima — Vecina de Greenhollow
**ID:** `npc_nima`  
**Función visual:** vida cotidiana, calidez y conexión emocional con la aldea.  
**Silueta:** figura de estatura media, vestido por capas y chal triangular que crea un contorno suave.  
**Rostro y cabello:** facciones suaves, sonrisa fácil, cabello oscuro rizado recogido parcialmente con pañuelo.  
**Vestuario:** blusa marfil, falda de trabajo color ciruela apagada, chal rosa arcilla, delantal ligero y zapatos cómodos. Prendas remendadas con cuidado.  
**Paleta:** ciruela, rosa arcilla, marfil, marrón cálido y pequeños detalles dorados.  
**Accesorios:** cesta de pan, llaves de casa o pequeño ramo según actividad.  
**Postura:** abierta y acogedora; inclina el cuerpo hacia quien escucha.  
**Animaciones:** barrer, regar, llevar cesta, saludar con la mano, conversar y mirar hacia la plaza cuando oye una campana.  
**Retrato:** sonrisa cálida, fondo de hogar.  
**Evitar:** convertirla en simple NPC decorativo sin rasgos; su ropa cotidiana debe ser reconocible.

## 2.6 Borin — Granjero
**ID:** `npc_borin`  
**Función visual:** agricultura, abastecimiento y vínculo con los animales de corral.  
**Silueta:** adulto robusto, espalda ancha, sombrero de ala corta y botas grandes; herramienta agrícola visible en diagonal.  
**Rostro y cabello:** piel curtida por el sol, barba rojiza con canas, nariz ancha y ojos pequeños amables.  
**Vestuario:** camisa mostaza apagada, chaleco verde oliva, pantalón marrón, polainas y guantes de trabajo. Sombrero de paja reforzado, sin exagerar su tamaño.  
**Paleta:** mostaza, oliva, tierra, paja y cuero oscuro.  
**Accesorios:** azada, cuerda, bolsa de semillas y guantes.  
**Postura:** firme y algo inclinada por el trabajo; gestos amplios y pausados.  
**Animaciones:** cavar, sembrar, cargar un saco, espantar suavemente gallinas, descansar apoyado en la herramienta y saludar.  
**Retrato:** sonrisa cansada y franca.  
**Evitar:** silueta idéntica a Eldo; Borin es más alto, ancho y de prendas textiles.

## 2.7 Sella — Comerciante
**ID:** `npc_sella`  
**Función visual:** comercio, intercambio y presentación de mercancías.  
**Silueta:** figura esbelta, abrigo entallado con faldones cortos, pañuelo alto y bolsos laterales simétricos.  
**Rostro y cabello:** rostro ovalado, ojos vivaces, cabello negro trenzado y recogido con cuentas de madera.  
**Vestuario:** chaqueta berenjena, camisa marfil, falda-pantalón de viaje, botas limpias y cinturón con pequeños compartimentos.  
**Paleta:** berenjena, lavanda grisácea, marfil, latón y cuero oscuro.  
**Accesorios:** balanza plegable, bolsa de monedas, etiquetas y pequeño muestrario de telas.  
**Postura:** segura, manos expresivas, mira mercancías y clientes alternativamente.  
**Animaciones:** ordenar productos, pesar mercancía, contar monedas, ofrecer un objeto, cerrar el puesto al anochecer.  
**Retrato:** sonrisa inteligente, una ceja ligeramente levantada.  
**Evitar:** sombrero o bolsa exagerada que la confunda con Taren.

## 2.8 Oren — Aprendiz de guardia
**ID:** `npc_oren`  
**Función visual:** juventud, aprendizaje y aspiración a proteger Greenhollow.  
**Silueta:** adolescente alto y delgado, equipo ligeramente grande para su cuerpo; lanza de entrenamiento vertical.  
**Rostro y cabello:** cara juvenil, cabello rubio ceniza corto y mechón rebelde; expresión determinada que a veces se vuelve nerviosa.  
**Vestuario:** jubón acolchado azul grisáceo, hombreras de cuero pequeñas, pantalón claro, botas de guardia usadas y brazal de entrenamiento.  
**Paleta:** azul acero, gris claro, cuero miel y acento blanco.  
**Accesorios:** lanza de madera sin filo, escudo de práctica y cinta de entrenamiento.  
**Postura:** intenta imitar a Maela; hombros demasiado tensos y pies que corrigen posición.  
**Animaciones:** práctica de guardia, estocada torpe controlada, recuperar equilibrio, mirar a Maela buscando aprobación, saludo rígido y descanso avergonzado.  
**Retrato:** determinación juvenil, sin hacerlo caricaturesco.  
**Evitar:** convertirlo en una copia pequeña de Maela; su equipo debe verse prestado y en aprendizaje.

---

## 3. Guía de retratos y expresiones

Los ocho retratos usarán el mismo marco, escala y tratamiento de luz, pero fondos discretos asociados al oficio. No incrustar nombres en la ilustración. El rostro ocupará suficiente área para leerse en móvil. Las expresiones deben alterar ojos, cejas, boca y postura; no solo cambiar el color.

## 4. Rutinas visuales previstas para Greenhollow

Estas son especificaciones futuras, no funciones ya integradas:
- Maela: patrulla corta entre entrada, plaza y camino; se detiene a observar el bosque.
- Taren: alterna mesa de mapas, tablón y mirador.
- Iria: visita huerto, ribera y zona de plantas.
- Eldo: permanece cerca del taller; trabaja, inspecciona y atiende.
- Nima: recorre casa, plaza y huerto; saluda a vecinos.
- Borin: trabaja el huerto y el corral; alimenta y revisa animales.
- Sella: atiende el puesto, ordena productos y recoge al cierre.
- Oren: practica cerca de Maela y realiza rondas cortas.

La agenda se implementará como datos y estados de animación, no mediante scripts independientes por personaje.

## 5. Capacidad futura: 100–150 NPC

Reservar IDs y categorías sin inventar ni fijar prematuramente todos los nombres. Cada nuevo NPC debe tener:
- Rol principal y secundario.
- Región y asentamiento.
- Silueta no repetida dentro de su grupo.
- Dos o más rasgos físicos identificables.
- Vestuario coherente con economía, clima y cultura.
- Accesorio o herramienta funcional.
- Al menos idle, walk y talk; animaciones de oficio cuando sea relevante.
- Retrato para NPC principales y personajes de misión.
- Datos desacoplados de la escena y referencias de assets.

Categorías de expansión: guardias, comerciantes, viajeros, artesanos, agricultores, pescadores, mineros, marineros, sanadores, instructores, eruditos, artistas, mensajeros, cocineros, posaderos, líderes y habitantes civiles. Mantener variedad de edades aparentes, complexiones, tonos de piel, cabello y prendas sin convertirla en una lista estereotipada.

## 6. Requisitos de programación e integración

- Datos de NPC en recursos/archivos separados de la lógica de presentación.
- Un ID estable por NPC; nombre visible localizado por separado.
- Escena visual reutilizable con parámetros de sprite, retrato, animación y equipo.
- Estados de animación tipados: idle, walk, talk, work, alert, interact y custom.
- Y-sort por punto de apoyo de pies.
- Colisión e interacción independientes del sprite.
- Rutinas pausables cuando el NPC está fuera de zona cargada.
- Variantes cosméticas mediante capas o atlas, sin duplicar escenas completas.
- No crear acompañantes reclutables: los NPC son habitantes, comerciantes, guardianes y personajes del mundo; el jugador viaja solo salvo mascotas/monturas permitidas por el diseño.

## 7. Estado real y criterio de aceptación

La escena de prototipo contiene ocho NPC con nombre, rol, color y dibujo procedural. La auditoría visual vigente indica que no son spritesheets ilustrados finales y que no tienen rutinas, diálogos, comercio ni misiones completos. Este documento define cómo deberán verse y animarse; no afirma que esas características ya estén implementadas.

Aprobar un NPC solo después de revisar su hoja de diseño, sprite a escala móvil, cuatro direcciones, animaciones, retratos, profundidad, colisión, legibilidad y rendimiento dentro de Godot.
