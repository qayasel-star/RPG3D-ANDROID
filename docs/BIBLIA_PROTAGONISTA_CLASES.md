# Biblia visual del protagonista y clases jugables — AEVARYN

**Clases iniciales:** Paladín y Mago.  
**Perspectiva:** 2D cenital para Android.  
**Estado:** diseño de producción; no declara sprites finales integrados.

## 1. Identidad del protagonista

El protagonista es el punto de referencia visual de todo el juego. Su diseño debe ser memorable sin competir con la lectura de enemigos y entorno. Mantener una silueta clara, rostro parcialmente legible desde cenital, equipo reconocible y punto de apoyo estable.

### Proporciones y lectura
- Proporción adulta estilizada, no realista extrema ni caricatura infantil.
- Cabeza suficientemente grande para leer cabello y dirección de mirada desde móvil.
- Torso y hombros diferenciados de NPC civiles.
- Manos y arma visibles durante acciones; no ocultarlas tras capas de ropa.
- Botas/pies con contacto claro para Y-sort.
- Vista de cuatro direcciones; diagonales resueltas mediante orientación de sprites o combinación aprobada sin deformar anatomía.

### Hoja maestra
Crear vistas frontal, trasera, lateral izquierda/derecha, tres cuartos y cenital de gameplay. Documentar altura en píxeles, anchura máxima, pivote, caja de colisión, área de arma y puntos de anclaje para accesorios.

## 2. Paladín — Guardián de la primera línea

### Silueta
Torso algo más ancho que el Mago, hombros protegidos, capa corta y arma de una mano con escudo. La silueta debe comunicar estabilidad y capacidad defensiva incluso en tamaño pequeño.

### Vestuario
- Jubón acolchado bajo piezas de armadura segmentada.
- Hombreras asimétricas, brazales y grebas ligeras.
- Capa corta que no tape las piernas ni el escudo.
- Cinturón de equipo y emblema original asociado a la protección.
- Materiales: acero mate, cuero, lino y pequeños detalles de latón.
- Evitar una armadura excesivamente ornamentada en el prólogo; el equipo debe poder evolucionar.

### Paleta
Azul acero, plata apagada, cuero tostado, lino claro y acento dorado cálido. El dorado se reserva para señales de Guardia radiante y elementos de progresión.

### Arma y equipo
Espada/arma de una mano y escudo compacto de silueta propia. Las proporciones deben permitir ataques legibles sin que el arma tape el cuerpo. Preparar variantes de material y forma sin cambiar el lenguaje visual de la clase.

### Animaciones
- Idle: respiración, ajuste de agarre y peso asentado.
- Walk: pasos firmes, escudo estable, arma con oscilación corta.
- Run: inclinación moderada y mayor cadencia.
- Dodge: impulso lateral/frontal, capa y cuerpo siguen la dirección; recuperación con apoyo firme.
- Basic attack: preparación de hombro, corte/impacto, seguimiento y recuperación.
- Guard: escudo al frente, cuerpo bajo y pies separados.
- Radiant Guard: activación con gesto de escudo, anillo defensivo, pulso cálido, estado protegido y disipación.
- Hit: torsión breve y retroceso proporcional.
- Interact: mano libre hacia objeto o personaje.
- Defeat: rodilla y caída controlada; evitar desaparición instantánea.

### Firma de efectos
Arcos de acero discretos, chispas de contacto, señal de bloqueo y halo dorado de protección. No convertir cada ataque en una explosión de partículas.

## 3. Mago — Canalizador arcano

### Silueta
Figura más esbelta y vertical, túnica por capas, faldones cortos separados para permitir lectura de piernas y foco mágico visible. El bastón/foco define su contorno sin parecer una lanza.

### Vestuario
- Túnica de viaje con capas textiles.
- Mangas diferenciadas para permitir leer manos y canalización.
- Cinturón con bolsitas, pequeños frascos y amuletos.
- Capucha opcional, pero no debe ocultar el rostro de forma permanente.
- Botas ligeras y protecciones discretas.
- Materiales: tela, cuero fino, metal pequeño y cristal.

### Paleta
Azul noche, índigo, marfil, turquesa y acentos lavanda. El brillo turquesa se reserva para la energía arcana y no debe estar siempre encendido.

### Foco
Bastón corto o foco de mano según diseño final. Debe tener un núcleo geométrico original con forma reconocible. Las variantes futuras pueden cambiar material, longitud y ornamentación.

### Animaciones
- Idle: respiración, tela con movimiento sutil y foco con pulso tenue.
- Walk: pasos ligeros, faldones con retraso controlado.
- Run: torso inclinado y foco protegido.
- Dodge: giro y desplazamiento ágil, tela acompaña sin tapar el pivote.
- Basic attack: levantar foco, condensar energía, lanzar proyectil y recuperar.
- Cast: manos/foco se alinean y la energía se acumula progresivamente.
- Arcane Nova: canalización, núcleo que crece, expansión radial, impacto y disipación.
- Hit: interrupción del gesto, retroceso y pérdida momentánea del foco visual.
- Interact: mano libre hacia objetivo.
- Defeat: pérdida de equilibrio y caída sin efecto mágico excesivo.

### Firma de efectos
Runas pequeñas, núcleo turquesa, ondas concéntricas y partículas geométricas escasas. La zona de impacto debe distinguirse del halo decorativo.

## 4. Lenguaje común de clases

- Mantener misma altura base y pivote para intercambiar clase sin alterar colisiones.
- La clase se reconoce por silueta, arma, postura y animación, no solo por color.
- Compartir animaciones neutras cuando sea coherente; ataques y habilidades deben ser específicos.
- El equipo no puede ocultar rostro, manos, arma ni señales de ataque.
- Los efectos de clase no deben cubrir enemigos ni zonas de peligro.
- Preparar variaciones cosméticas con capas compatibles.
- Los retratos tendrán expresiones neutrales, esfuerzo, daño, determinación y victoria.

## 5. Atlas y requisitos técnicos

### Organización sugerida
- player_common: idle, walk, run, dodge, hit, interact, defeat.
- player_paladin: attacks, guard, radiant_guard.
- player_mage: cast, projectile_attack, arcane_nova.
- player_portraits: retratos y expresiones.
- player_equipment: capas visuales combinables.

La estructura final se adaptará al sistema de atlas de Godot existente. No fijar tamaño universal de celda sin validar el detalle a escala de móvil. Mantener padding, pivote, nomenclatura de animación y metadatos.

### Máquina de estados visual
idle, move, dodge, attack, skill, cast, hit, interact, defeat. Prioridad de estados: defeat > hit/stagger > dodge > skill/attack > move > idle, ajustada al sistema de combate para evitar que una animación nueva interrumpa una acción prioritaria.

### Integración
- AnimatedSprite2D o AnimationPlayer según la complejidad final.
- Animación conducida por estado del personaje, no por comprobaciones dispersas en dibujo procedural.
- Pivote fijo en los pies y separación de colisión/arte.
- Dirección seleccionada por vector de movimiento/ataque.
- Pruebas con árboles, tejados, NPC y criaturas para verificar Y-sort.
- Validar los controles táctiles y la lectura de habilidades en resoluciones Android.

## 6. Criterios de aceptación

No aprobar el protagonista hasta tener sprites finales para cuatro direcciones y estados esenciales, ataques y habilidades propios de cada clase, transiciones suaves, retratos, silueta diferenciada, equipo compatible, pivote estable, oclusión correcta y lectura comprobada en teléfono.
