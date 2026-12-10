# ENCOFREITOR — QUAD ARCADE

**V1.1 · ZX Spectrum 48K · Tony C. Ware · Powered by GRIT ENGINE**

> El único videojuego en el que sales de trabajar para seguir trabajando.

![Carátula oficial](artwork/ENCOFREITOR_Mastertronic_Extrema.png)

¡Hay que ganarse el pan, amigo! Bien prontito a la obra, casco en cabeza y bocata para el almuerzo. Ocho horas de puro placer proletario. ¡Construye! ¡Encofra! ¡Coloca! ¡Repite!

## Cuatro arcades, un obrero, 48K

| Modo | Contenido |
|---|---|
| ARCADE | 24 obras de arquitectura variable y cinco bonus |
| LA GRÚA ASESINA | 60 segundos de acción, objetivos, rachas y récord |
| A DESTAJO | Cinco variantes de apilamiento encadenadas hasta fallar |
| RECOGE Y LÁRGATE | 24 pantallas fijas y 274 materiales coleccionables |

## Descargar y jugar

- [TAP V1.1](game/ENCOFREITOR_V1.1/ENCOFREITOR_V1.1.tap) · carga única, ZX Spectrum 48K.
- [Releases de GitHub](https://github.com/OnRail76/ENCOFREITOR/releases).
- [Atlas ilustrado](docs/ENCOFREITOR_V1.1_ATLAS.pdf), [manual](docs/ENCOFREITOR_V1.1_INSTRUCCIONES.pdf), [memoria](docs/ENCOFREITOR_V1.1_MEMORIA.pdf).
- [Historia oficial](docs/HISTORIA.md), [instrucciones en texto](docs/INSTRUCCIONES.md), [fichas de las 24 obras](docs/ATLAS_DATOS.md), [memoria en texto](docs/MEMORIA.md).

Monta la cinta y usa `LOAD ""`. O/P = movimiento, Q = subir, A = bajar o accionar grúa en Arcade, SPACE = salto / confirmar / soltar en minijuegos. Kempston automático. En portada, FIRE para entrar en el menú, Q/A para elegir modo y FIRE para confirmar.

![Arcade](artwork/ARCADE.png)

![Menú](artwork/MENU.png)

## Código y documentación

`game/ENCOFREITOR_V1.1/` contiene el constructor Python, listado Z80, binario, datos, recursos, motor, pruebas y capturas. `artwork/` contiene la carátula original, las hojas y capturas; `docs/` el material editorial. `archive/` es material histórico de preproducción y versiones de desarrollo, no descargas vigentes. Las propuestas originales de 30 pantallas quedaron sustituidas por 24 obras de arquitectura variable. Los ports Atari XL/XE y Master System no se incluyen en esta edición.

Para reconstruir: `cd game/ENCOFREITOR_V1.1 && python3 build.py` (Python 3 y Pillow). Véase [README técnico](game/ENCOFREITOR_V1.1/README.md).

V1.1 es la edición de publicación del binario V0.15, sin cambios de jugabilidad. Se reconstruyó y su SHA-256 coincide con el TAP original. Pruebas rápidas de tipografía, menú, modos, bonus, chispas, muerte y finales superadas en el modelo Z80. Las pruebas largas de rutas se hicieron en V0.14 sin enemigos ni reloj; no equivalen a certificar partidas completas con peligros activos ni hardware real. SHA-256 del TAP: `a2728b0910f7ca8b56ea8a441de38954f0262189a8c300e94a3476472f61450b`.

© 2026 Tony C. Ware. Atribuciones originales del motor en [engine/LICENSE](game/ENCOFREITOR_V1.1/engine/LICENSE). Carátula de homenaje retro aportada por el autor. No es una edición licenciada por Mastertronic.
