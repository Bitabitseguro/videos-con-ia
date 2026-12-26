// El pedido: una historia + un diseño (cinco datos) + las reglas técnicas. La página lo arma en vivo y prueba.mjs escribe con él los .txt del taller.
export const CAMPOS = ["Técnica", "Colores", "Trazo", "Letra", "Movimiento"];
export const DISENOS = {
  papel: { nombre: "Papel recortado", foto: true, datos: ["papel recortado: cada pieza es un SVG con una sombra suave, como cartulina pegada en capas.", "verde azulado, rojo ladrillo, dorado, café y crema.", "borde crema de 10 píxeles alrededor de cada pieza.", "muy gruesa, blanca o amarilla, con borde oscuro.", "con rebote. El personaje respira y parpadea, y siempre hay algo que se mueve al fondo."] },
  pixel: { nombre: "Videojuego viejo", datos: ["videojuego de los años noventa, en pixel art. Todo está hecho con cuadrados de 12 píxeles sobre una rejilla: rect de SVG con shape-rendering=\"crispEdges\". Sin curvas, sin degradados y sin sombras suaves.", "solo estos: noche #1a1c2c, azul #29366f, café #8a4b2f, rojo #b13e53, naranja #ef7d57, amarillo #ffcd75, verde #38b764 y blanco #f4f4f4.", "borde de un cuadrado, color noche, alrededor de cada personaje.", "«Press Start 2P».", "a saltos, como en un juego viejo, con ease \"steps\". El personaje cambia entre dos poses. El contador se ve como un marcador de puntos."] },
  tiza: { nombre: "Tiza en pizarra", datos: ["dibujo con tiza sobre una pizarra. Todo son líneas, casi sin relleno, y cada objeto aparece dibujándose solo, con stroke-dashoffset.", "pizarra #1f3b32, tiza blanca #f3efe2, amarilla #ffd966, rosada #ff9aa2 y celeste #9ad8ff.", "grueso, de 10 a 14 píxeles, con puntas redondas y borde irregular hecho con un filtro feTurbulence de semilla fija. Quedan manchas de borrador en la pizarra.", "escrita a mano, «Gochi Hand».", "las líneas tiemblan un poco, como si alguien las repasara cada cuatro cuadros. Al cambiar de escena, un borrador pasa y limpia."] },
  minimal: { nombre: "Afiche de formas simples", datos: ["formas simples y planas, como un afiche moderno. Círculos, medios círculos y rectángulos, sin bordes, sin texturas y sin sombras. El personaje se arma con pocas piezas.", "solo estos: fondo crema #f6f1e7, negro #1d1d1f, naranja #ff6a3d, amarillo #ffc845 y azul #2f5bea. Usa mucho espacio vacío.", "ninguno. Las formas se separan solo por el color.", "muy gruesa, «Archivo Black», en tamaños enormes.", "rápido y exacto, sin rebote, con ease \"expo.inOut\". Al cambiar de escena, un círculo crece hasta llenar la pantalla de otro color."] },
};
export const HISTORIA = { idea: "Pidió 3 panes y le hicieron 900", publico: "personas que nunca han programado", personaje: "un oso panadero, con gorro de chef y delantal", escenas: `0 a 3 s. Panadería de noche. El oso está frente al horno encendido y saluda con una pata. Arriba cuelga un letrero: «PEDIDOS 3». Texto: «Pidió 3 panes».
3 a 8 s. Del horno salen panes, uno tras otro. Cada pan salta en curva y cae al piso con rebote. Un contador grande sube: 1, 2, 3, 4, 5... El letrero sigue en 3.
8 a 13 s. Llueven panes y se amontonan hasta el cuello del oso, que abre la boca y mueve los brazos. El contador corre hasta 900. Texto: «¡900 panes!».
13 a 17 s. Entra una hoja con la orden del oso, en letra de código: while (pedidos > 0) { hornear() }. Texto: «Nadie resta los pedidos».
17 a 20 s. En la hoja entra una línea verde: pedidos = pedidos - 1. El letrero baja 3, 2, 1, 0 y el oso se duerme feliz. Texto: «Ahora sí para».` };
const REGLAS = `- Entrega un solo archivo, index.html, que reemplaza al de esta plantilla de HyperFrames. Dibuja todo en SVG.
- Conserva el div raíz con id="root", data-composition-id="main", data-start="0", data-width="1080" y data-height="1920", y pon data-duration="20".
- Cada escena es un div con class="clip", data-start, data-duration y data-track-index.
- La letra puede venir de Google Fonts.
- Anima solo con GSAP 3.15 desde cdn.jsdelivr.net, en una sola línea de tiempo pausada: const tl = gsap.timeline({ paused: true }); y regístrala con window.__timelines = window.__timelines || {}; window.__timelines["main"] = tl;
- Nada de Math.random, relojes del sistema, setTimeout ni animaciones CSS: cada segundo debe verse siempre igual.
- No instales nada, no uses otras herramientas y no hagas el MP4. Solo escribe el archivo.`;
export const arma = (h, datos, foto) => `Quiero un video vertical animado de 20 segundos: «${h.idea}». Es para ${h.publico}.
${foto ? "\nMira referencia.jpg, mi imagen de ejemplo. Copia su estilo, sus colores y su personaje. No uses la imagen dentro del video.\n" : ""}
QUÉ PASA
El personaje principal es ${h.personaje}.
${h.escenas}

CÓMO SE VE
${CAMPOS.map((c, k) => `- ${c}: ${datos[k]}`).join("\n")}
- El personaje principal ocupa la mitad del alto. Cabeza, brazos, piernas, ojos y boca son piezas separadas.
- Nada le tapa la cara al personaje, y ningún texto ni contador tapa otra cosa.
- Si aparece una hoja o una pantalla, ocupa casi todo el ancho, con letra de 60 píxeles o más.
- Textos de 90 píxeles o más. Nada importante en los 150 píxeles de arriba ni en los 350 de abajo.
- El lugar se ve desde el segundo cero y nunca queda la pantalla vacía.

REGLAS TÉCNICAS
${REGLAS}
`;
