module
public import TicTacToe.«3D».Normal.Four.Symmetries

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_30a4151a2878d_8b0084208e4d2862 : Winning 13 0x30a4151a2878d 0x8b0084208e4d2862 :=
  nodePacked 58 4 false
    [(0x80008000000010, .fork 51 34 50),
    (0x707c711e20105000, .fork 55 4 39)]
    [] (by decide +kernel)
    True.intro

public theorem win_30a4151a2878d_8d0084208e4d2862 : Winning 13 0x30a4151a2878d 0x8d0084208e4d2862 :=
  nodePacked 57 4 false
    [(0x80008000000010, .fork 51 34 50),
    (0x707c711e20105000, .fork 55 4 39)]
    [] (by decide +kernel)
    True.intro

public theorem win_22a2404c9a838d_78000ca0b3612822 : Winning 13 0x22a2404c9a838d 0x78000ca0b3612822 :=
  nodePacked 63 4 false
    [(0x7dd011700045450, .fork 44 35 46),
    (0x500800000000, .fork 12 4 6)]
    [] (by decide +kernel)
    True.intro

public theorem win_22a2404d8a838d_78000ca0b2712822 : Winning 13 0x22a2404d8a838d 0x78000ca0b2712822 :=
  nodePacked 63 4 false
    [(0x7dd011700045450, .fork 44 35 46),
    (0x500800000000, .fork 12 4 6)]
    [] (by decide +kernel)
    True.intro

public theorem win_10093c14866042b2_80482e90015b44d : Winning 13 0x10093c14866042b2 0x80482e90015b44d :=
  nodePacked 53 8 false
    [(0xe002410270800900, .force 24 27 (.force 52 56 (.fork 54 55 57))),
    (0x20000, .force 19 28 (.force 24 27 (.force 52 56 (.fork 54 55 57)))),
    (0x590000008080000, .force 17 29 (.force 49 33 (.fork 57 54 61))),
    (0x1000000, .force 28 19 (.force 17 29 (.force 49 33 (.fork 57 54 61)))),
    (0x240000000000000, .force 56 52 (.force 63 58 (.force 62 61 (.force 30 46 (.fork 28 19 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10293814866042b2_10482e90015b44d : Winning 13 0x10293814866042b2 0x10482e90015b44d :=
  nodePacked 42 8 false
    [(0x800010008080900, .force 17 29 (.force 49 33 (.fork 57 54 61))),
    (0x20000, .force 19 28 (.force 24 27 (.force 59 8 (.fork 63 55 58)))),
    (0xe6d2400260800000, .force 59 8 (.fork 27 11 24)),
    (0x1000000, .force 28 19 (.force 17 29 (.force 49 33 (.fork 57 54 61)))),
    (0x10000000, .force 24 27 (.force 59 8 (.fork 63 55 58)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
