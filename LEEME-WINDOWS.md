# Fábrica de YouTube en Windows (local)

Sí funciona en Windows: el código ya trae las ramas para Windows (taskkill, sin cerrojos fcntl, listado de procesos con PowerShell).
`panel/instalar.sh` es solo para la VPS Ubuntu: en Windows NO se usa.

## Instalar (una vez, en PowerShell)
    winget install Python.Python.3.13
    winget install OpenJS.NodeJS.LTS
    winget install Gyan.FFmpeg
    winget install Google.Chrome
    npm install -g @anthropic-ai/claude-code
    claude            (inicia sesión con tu cuenta de Claude)

Cierra y abre PowerShell para que cojan el PATH. Comprueba: `python --version` (3.11+), `node --version`, `ffmpeg -version`.

## Arrancar
1. Descomprime el zip, p. ej. en `E:\fabrica`.
2. Edita `iniciar-windows.bat` (proveedor de voz) y haz doble clic.
3. Se abre http://127.0.0.1:8420: crea la contraseña y pega las claves (ElevenLabs o Fish). Vast.ai no hace falta.

## Voces en español (por API)
Con ElevenLabs o Fish, el selector «Voz» del panel muestra las voces de TU cuenta, las que hablan español primero.
Pruébalo antes: `python herramientas\voz.py voces-api es-ES` (con la clave puesta) y debe listar nombres e ids.
ElevenLabs: las voces añadidas a tu cuenta (como Dan Dan) salen en la lista; con eleven_multilingual_v2 cualquiera habla español.
Fish: salen las tuyas y las públicas en español más valoradas. Si una voz no sale, pega su id en `--voz <id>`.

## Probar el render (hazlo antes de crear shorts)
    python herramientas\probar-render.py
Comprueba Node, ffmpeg, Chrome y GPU; renderiza una escena de prueba de 20 s y dice si usó GPU o CPU y cuánto tardó.

## Sonido (7 GB)
La biblioteca de música/efectos NO viene en el zip. Sin ella los vídeos salen sin música ni efectos.
Con la carpeta ya bajada: `python herramientas\biblioteca.py preparar <origen> sonidos` y, si la pones en otro sitio, `set FABRICA_SONIDOS=...`.

## Render con tu RX 9060 XT
Chrome usa la tarjeta con `--browser-gpu`; si no llega a ella cae a CPU solo (más lento, mismo resultado). Verás "GPU" o "CPU" en el registro.
Si falla con la tarjeta, reintenta sin ella. Sin probar en tu equipo todavía.

## Sin verificar
- Los IDs de voz de ElevenLabs (`VOCES_EL`) están escritos de memoria: usa un voice_id de tu cuenta.
- Con Fish los tiempos de palabra son aproximados.
- El ritmo (`atempo`) está calibrado para Cartesia.
