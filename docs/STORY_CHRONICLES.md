# Historia principal — Las Crónicas del Cristal Eterno

## Concepto
Aventura de fantasía, misterio y exploración. El punto de partida es el Valle Esmeralda, pero la historia está concebida para crecer con nuevas regiones, ciudades, mazmorras y capítulos. El jugador elige Paladín o Mago; ambas clases comparten la trama central y pueden resolver ciertos problemas con enfoques distintos.

## La leyenda
Hace siglos, seis custodios protegían el Cristal Eterno, una reliquia que mantenía en equilibrio seis corrientes del mundo: vida, luz, fuego, hielo, piedra y espíritu. Uno de los custodios quiso reunir todo su poder para imponer una paz sin guerras. El ritual fue manipulado, el Cristal se quebró y sus fragmentos desaparecieron.

Desde entonces se extiende **la Quietud**, una fuerza que apaga la magia, altera a las criaturas y deja lugares enteros en un silencio antinatural. La historia oficial culpa al custodio rebelde, pero las ruinas conservan pruebas de que alguien más intervino.

## El protagonista
El protagonista llega al Valle Esmeralda después de seguir una luz que aparece en sus sueños. Cerca del arco de piedra encuentra una runa que reacciona a su presencia y deja una marca tenue en su mano. Esa marca permite percibir ecos del Cristal y activar mecanismos antiguos, pero no otorga poder ilimitado.

- **Paladín:** interpreta los ecos como juramentos. Su entrenamiento favorece la protección, la resistencia, el combate físico y la magia sagrada.
- **Mago:** interpreta los ecos como patrones arcanos. Su entrenamiento favorece el estudio de sellos, la energía mágica y el control elemental.

Ninguna clase es la elegida por una profecía: las dos son protagonistas legítimas.

## Personajes recurrentes
- **Maela**, guardiana del Valle Esmeralda: protege a los habitantes y conoce leyendas que no cuenta de inmediato.
- **Taren**, cartógrafo e investigador: registra rutas, ruinas y anomalías, y ayuda a preparar expediciones.
- **Iria**, aprendiz de herborista: estudia cómo la Quietud altera plantas y animales.
- **El Vigía Velado:** voz misteriosa que aparece en recuerdos y lugares sellados; sus advertencias no siempre son desinteresadas.
- **El Heredero del Silencio:** antagonista de la primera saga. Cree que puede imponer una paz permanente eliminando el conflicto, la voluntad y el cambio.

## Primera saga: El despertar del Valle

### Prólogo — La señal entre los árboles
El protagonista despierta tras una tormenta extraña. Maela lo encuentra cerca del camino antiguo. Los animales están inquietos y una luz pulsa bajo el arco de piedra. El jugador conoce el refugio, explora el valle, investiga el estanque y activa la primera runa. Esta proyecta un mapa incompleto con seis señales lejanas y una séptima que desaparece.

### Capítulo I — Ecos bajo la laguna
La laguna pierde su reflejo y las criaturas evitan sus orillas. Bajo las ruinas, el protagonista descubre una cámara que oculta el primer fragmento para protegerlo de la Quietud. Al recuperarlo, escucha recuerdos contradictorios de los custodios.

### Capítulo II — El camino de las campanas
Taren descubre una ruta hacia un asentamiento aislado cuyas campanas han enmudecido. Esta será la primera región añadida al valle. El jugador descubre que la Quietud viaja por conductos rúnicos antiguos. Restaurar uno alerta a una presencia que hasta entonces observaba desde lejos.

### Capítulo III — El santuario dividido
Dos comunidades custodian versiones opuestas de la leyenda y se acusan mutuamente de provocar la caída del Cristal. El jugador reúne pruebas y decide cómo resolver el conflicto. La decisión afecta relaciones, diálogos y recompensas, pero no bloquea la historia principal ni una clase.

### Capítulo IV — La voz detrás del sello
El Vigía Velado revela que el ritual original fue alterado. El Heredero del Silencio necesita que el protagonista active los santuarios para él. El jugador decide qué hacer con una reliquia clave; sus consecuencias podrán reaparecer en expansiones futuras.

### Final de saga — Un mundo que aún puede cambiar
El protagonista impide que el Heredero reúna los fragmentos. La Quietud retrocede en las tierras conocidas, pero el Cristal no puede reconstruirse exactamente como era: el mundo necesita un nuevo equilibrio. Más señales se encienden tras el horizonte y llega un mensaje desde una región que nadie en el valle recuerda. La primera saga cierra su conflicto inmediato y abre la puerta a nuevas aventuras.

## Mundo, asentamientos y biomas
El catálogo de regiones, biomas, aldeas, ciudades y roles de NPC se mantiene en `docs/WORLD_ATLAS.md`. Greenhollow es la aldea inicial; Villa de las Campanas, Puerto de Velas Grises, Bastión de Alba y Ciudadela de Ceniza son asentamientos previstos para capítulos y expansiones posteriores.

## Cómo añadir escenarios en futuras actualizaciones
Cada escenario nuevo se incorpora como una expedición o capítulo modular. Debe tener:
1. ID estable, nombre, bioma, cultura e historia.
2. Método de acceso: ruta, barco, portal, caravana, permiso o evento.
3. Motivo narrativo para viajar allí.
4. Conflicto local comprensible y con resolución propia.
5. NPC, aliados, rivales y personajes recurrentes.
6. Asentamientos, puntos de interés, mazmorras, criaturas, recursos y secretos.
7. Misiones principales, secundarias y encargos.
8. Una revelación sobre el Cristal, la Quietud o sus responsables.
9. Consecuencias persistentes en personajes, rutas o futuras misiones.
10. Un enlace narrativo opcional hacia otra expansión.

### Ideas de regiones futuras
Son propuestas, no escenarios implementados:
- **Bosque de las Raíces Susurrantes:** árboles ancestrales que conservan recuerdos.
- **Costa de las Velas Grises:** puertos, islas, naufragios y rutas marítimas.
- **Cumbres del Alba Helada:** fortalezas, ventiscas mágicas y santuarios congelados.
- **Desierto de Vidrio:** ciudades enterradas y espejismos que muestran recuerdos falsos.
- **Ciudadela de Ceniza:** antigua ciudad minera y una máquina alimentada por energía prohibida.
- **Archipiélago del Umbral:** islas que aparecen y desaparecen con las mareas arcanas.

Se podrán añadir, sustituir o reordenar regiones sin invalidar el prólogo ni el progreso guardado.

## Reglas de continuidad y expansión
- Usar IDs estables para capítulos, regiones, NPC, misiones, decisiones y eventos.
- No asumir que todas las regiones futuras existen en la instalación inicial.
- Desbloquear zonas por estados de misión, descubrimientos o actualizaciones.
- Guardar decisiones como variables de historia que puedan consultar diálogos posteriores.
- Declarar dependencias entre capítulos; cada región debe ser un paquete de contenido independiente.
- Las clases comparten la trama principal; sus diferencias se expresan mediante habilidades, diálogos y enfoques, no mediante rutas obligatorias separadas.
- Cada región debe tener una historia local satisfactoria aunque el jugador aún desconozca el misterio global.

## Estado
Este documento define narrativa y estructura de expansión. No significa que misiones, diálogos, escenas, decisiones o cinemáticas estén implementados en Godot. El Valle Esmeralda sigue siendo el único escenario inicial implementado; los demás son contenido planificado.
