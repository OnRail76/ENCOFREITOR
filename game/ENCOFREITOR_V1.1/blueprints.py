"""24 authored building silhouettes; strings are bottom-to-top. 1 = structural module.
Access scaffold is generated separately from the structure, and never counts as construction.
"""
BLUEPRINTS=[
 ('CIMIENTOS', ['01100'], 'left', 0),
 ('PILAR UNICO',['00100','00100','00100'], 'right', 0),
 ('DOS CUERPOS',['01010','01010'], 'split', 0),
 ('ESCALONADA',['11100','01100','00100'], 'left', 0),
 ('MEDIANERA',['10000','10000','10000','10000'], 'right', 0),
 ('PATIO INTERIOR',['11011','10001','10001'], 'split', 0),
 ('DUPLEX ROTO',['01110','01010','00010'], 'right', 0),
 ('BALCONES',['00100','01110','00110','00100'], 'left', 0),
 ('TORRE DELGADA',['00010','00010','00010','00010','00010'], 'right', 0),
 ('PLATAFORMA PARTIDA',['11011','11001','00001'], 'split', 0),
 ('PUENTE DE OBRA',['10001','10001','11111'], 'split', 0),
 ('ALMACEN ALTO',['11110','01100','01100','00100'], 'left', 0),
 ('MONTACARGAS',['01000','01000','01000','01100'], 'right', 1),
 ('ASCENSOR Y SALTO',['10010','11010','01010','00010'], 'split', 1),
 ('LLAMAS BAJAS',['11111'], 'left', 0),
 ('DOBLE NUCLEO',['01010','01010','01110','01010'], 'right', 1),
 ('TORRES GEMELAS',['10001','10001','10001','10001','10001'], 'split', 1),
 ('VOLADIZOS',['00100','00100','11110','01111'], 'right', 1),
 ('ZIGZAG',['11000','01100','00110','00011','00001'], 'left', 1),
 ('HUECO MORTAL',['11011','10001','10001','11011','00010'], 'split', 1),
 ('RASCACIELOS',['01110','01110','00100','00100','00100'], 'right', 1),
 ('TRIPLE BLOQUE',['10101','10101','11111','10101'], 'split', 1),
 ('LABERINTO',['11101','10111','11101','00111','00100'], 'left', 1),
 ('TORRE IMPOSIBLE',['10101','11111','01010','01110','00100'], 'split', 1),
]
