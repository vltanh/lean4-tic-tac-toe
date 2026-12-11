module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank15

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_18144227488001_1103000818037022 : Winning 19 0x18144227488001 0x1103000818037022 :=
  nodePacked 9 2 false
    [(0x6664ebb5c0940cdc, .force 59 8 (.fork 63 21 55)),
    (0x8880000000200100, .force 37 7 (.fork 41 45 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_18216004e00c42_10400210421082ad : Winning 19 0x18216004e00c42 0x10400210421082ad :=
  nodePacked 57 4 false
    [(0x8980000000000010, .force 42 58 (.force 46 34 (.fork 47 32 44))),
    (0x6027d88fb90f7100, .force 58 42 (.force 59 56 (.fork 55 4 63))),
    (0x400040000000000, .force 55 4 (.force 59 63 (.force 27 43 (.fork 31 16 19))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18344800558802_110103270500000d : Winning 19 0x18344800558802 0x110103270500000d :=
  nodePacked 8 4 false
    [(0xe6e6c880f8aa66f0, .fork 25 12 59),
    (0x1000, .force 36 4 (.force 19 17 (.fork 25 28 59))),
    (0x2000000, .force 27 39 (.force 19 17 (.fork 23 21 31))),
    (0x1000000000, .force 12 25 (.force 27 39 (.force 9 10 (.fork 13 5 14)))),
    (0x800000000000000, .force 36 4 (.force 19 17 (.fork 25 12 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1846001205a221_82000020e4701482 : Winning 19 0x1846001205a221 0x82000020e4701482 :=
  nodePacked 23 2 false
    [(0x7de7b99b0908495c, .fork 34 17 38),
    (0x4400020000, .force 43 40 (.force 59 8 (.fork 27 11 39)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
