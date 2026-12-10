# ENCOFREITOR V1.1 — QUAD ARCADE — Tony C. Ware
El único videojuego en el que sales de trabajar para seguir trabajando.
ZX Spectrum 48K · GRIT ENGINE · carga única.

## Jugar
LOAD "". En portada, FIRE y luego Q/A y FIRE para seleccionar:
- ARCADE: 24 obras, cinco bonus tras las fases 4, 8, 12, 16 y 20. O/P movimiento, Q subir, A bajar/accionar grúa, SPACE salto; Kempston.
- LA GRUA ASESINA: 60 segundos, grúa automática, FIRE para descargar; cinco clases de objetivos, rachas x2/x3/x5, +1000 por impacto múltiple, huidos y récord de sesión.
- A DESTAJO: cinco variantes de apilamiento, FIRE para soltar. Acertar suma 250/500, cinco perfectos consecutivos +2500; perder una pieza completa termina la ronda. En modo independiente se encadenan variantes mientras se superen; la puntuación se conserva. En campaña, superar el bonus concede una vida (máximo 9); fallar no quita vidas. X vuelve al título en modos independientes.
- RECOGE Y LARGATE: 24 obras terminadas con 274 materiales repartidos (6–16 por fase). Recogida automática al pisar el lugar, +150 puntos por material. O/P movimiento, Q/A escaleras, SPACE salto. No se acciona la grúa. Los enemigos de contacto son letales; se conservan los peligros activos de la campaña según fase. La salida se abre al recogerlo todo. Una muerte conserva los materiales ya recogidos y devuelve al jugador al inicio. Tres vidas, reloj y bonus de salida por tiempo restante.

## Director
Desde la portada: abajo, soltar, abajo, soltar, FIRE. Q/A elige fase; O/P cambia GOD, M alterna ARCADE y RECOGE Y LARGATE (0/1), SPACE inicia. GOD empieza activado. N/X en GOD solicita siguiente fase y FIRE confirma. GOD omite bonus de campaña y permite probar las 24 fases de ambos modos.

## Accidentes y HUD
VIDAS en rojo; números de tiempo en rojo por debajo de diez segundos. Al perder una vida, la acción se detiene durante dos fotogramas de explosión (36 esperas de interrupción, más render y audio). Aviso ACCIDENTE! -1 VIDA, destello de borde y marcador, efecto beeper descendente. Reaparición con invulnerabilidad de 100 interrupciones y parpadeo. No se pierde vida ni se activa la secuencia en GOD. La chispa entra por el extremo más alejado, recorre la pantalla sin rebotar y sale por el contrario.

## Compilación y pruebas
Python 3 + Pillow. `python3 make_font.py`; `python3 build.py`; `python3 test_font.py`; `python3 test_modes.py`; `python3 test_spark.py`; `python3 test_death.py`; `python3 test_endings.py`; `python3 test_routes.py`; `python3 test_collect.py`; `python3 preview_modes.py`; `python3 sheet.py`.
Binario 32273 bytes, TAP 32359 bytes, margen 239 bytes hasta $FF00. Los buffers de mapas ocupan $6800–$70FF; la lista de materiales ocupa $7100–$7120. El cargador mantiene CLEAR 30719; pila del juego en $7FF0 y código en $8000. Se conservan las geometrías de campaña y los sprites y fuente V0.13. Los 603 estados de terreno y los 24 recorridos de construcción y recogida se verificaron en V0.14 sin enemigos ni reloj; sus datos permanecen idénticos en V0.15. No se repitieron las pruebas largas de recorrido en V0.15. También han pasado pruebas de menú, bonus, grúa, chispas, selector, muerte, HUD, recogida persistente, salida y transición. Las capturas son de VRAM del modelo Z80. El modelo no sustituye una prueba completa en Fuse/hardware: falta comprobar sonoridad, rendimiento y dificultad con el reloj y peligros activos. No se han añadido gaviotas ni nuevos peligros ambientales. Las ediciones anteriores se conservan por separado.

## Finales V0.15
- ARCADE: al completar la fase 24, edificio terminado con iluminación progresiva, fanfarria beeper de ocho notas, puntuación real y mensaje del encargado.
- RECOGE Y LARGATE: casa y sala con ZX Spectrum; el trabajador pasa al interior y aparece el eslogan completo al acabar la fanfarria.
- Grúa Asesina: resultados con récord de sesión y rango por puntuación (novato <3000, experto 3000–9999, maestro >=10000).
- A destajo: récord de sesión en resultados del modo independiente. Conserva su bucle hasta fallo.
- Director: selecciona fase 24 en cualquiera de las dos campañas, activa GOD y usa N/X durante la partida para visualizar el final (se identifica como prueba de director). FIRE retorna al título tras la fanfarria.
- `endings.py` genera los dos SCR a partir del banco de fuentes, tiles y arte nativo; `ending_code.py` incorpora el renderizador de finales con diccionario compartido y animación por atributos. Las pantallas ordinarias se comprimieron con RLE.
- `test_endings.py` valida ambos finales activando la rutina de salida de la última fase en estados preparados, puntuación, cambio de atributos, pulsos beeper, regreso al título, etiqueta director, rangos y récords. También verifica que la fase 23 y Game Over no activen los finales. Regresiones de fuentes, modos, chispas y muerte superadas en V0.15. Pendiente de prueba en Fuse/hardware. Las imágenes FINAL_*.png son capturas de VRAM del modelo, no partidas completas.

## Edición V1.1
Publicación de la compilación V0.15 designada por el autor para esta edición. Sin cambios de jugabilidad ni datos; se actualiza el nombre del TAP y la documentación. La identidad binaria se comprueba mediante SHA-256.
