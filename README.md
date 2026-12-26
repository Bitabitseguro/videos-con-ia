# Videos animados con IA, gratis: Gemini en Antigravity o Claude

Un taller para hacer tu primer video animado en Windows gastando poco cupo. **Ábrelo aquí: https://bitabitseguro.github.io/videos-con-ia/**

![Bit feliz en su taller de animación](img/portada.jpg)

1. Descarga [taller-de-videos.zip](https://bitabitseguro.github.io/videos-con-ia/taller-de-videos.zip) y extráelo
2. Abre `armar-taller.bat`: instala lo que falte, crea la carpeta de tu video y hace uno de prueba
3. Elige un diseño en [la página](https://bitabitseguro.github.io/videos-con-ia/#disenos), escribe tu historia y copia el pedido
4. Dáselo a Gemini, en Antigravity, o a Claude, en su chat
5. Abre `hacer-video.bat`, en la carpeta de tu video, y listo: `video-1.mp4`

¿Prefieres no abrir archivos de otros? La página trae las mismas órdenes para darlas a mano.

## Qué hace `armar-taller.bat`

Puedes [leerlo completo](taller/armar-taller.bat). No pide claves ni borra nada tuyo.

| Pieza | Para qué | De dónde sale |
|---|---|---|
| Node.js, 22.19 o más nuevo | Mueve todo | winget, `OpenJS.NodeJS.LTS` |
| FFmpeg | Une las fotos en un MP4 | winget, `Gyan.FFmpeg` |
| HyperFrames 0.10.75 | Toma las fotos | npm, con sus datos de uso apagados |

Son cerca de 500 MB. Si ya tienes una pieza, no la vuelve a instalar.

## Los cuatro diseños

Papel recortado, videojuego viejo, tiza en pizarra y afiche de formas simples. Los videos de muestra los hizo Gemini con la misma historia: el de papel lleva una corrección y los otros son el primer intento, con sus fallas. Los pedidos publicados cambian unas pocas frases para servir con cualquier historia.

## Para cambiar algo

Los pedidos salen de `pedido.js`. Después de editar:

```
node prueba.mjs
python empaqueta.py
```

## Lo que debes saber

Probado en Windows 11, también en uno recién instalado. En Mac y Linux no lo hemos probado. Usamos cuentas de prueba y de pago: con una gratis, el cupo puede bajar más rápido. No es un proyecto oficial de Google, Anthropic ni HyperFrames. Hecho con ayuda de Claude, de Anthropic.

Canal: [Bit a Bit Seguro](https://www.youtube.com/@bitabitseguro)

## Voz

Guarda un audio llamado `voz` (.wav, .m4a o .mp3) en la carpeta de tu video y abre `hacer-video.bat`: se pega solo. Puedes grabarlo con el celular o generarlo gratis en [Google AI Studio](https://aistudio.google.com/generate-speech). La muestra `img/voz.mp3` se hizo ahí, con la voz Charon.
