module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1046182000002_2000820004211800 : Winning 25 0x1046182000002 0x2000820004211800 :=
  nodePacked 56 0 false
    [(0xd6fe600e60cee6fd, .force 8 59 (.force 40 24 (.fork 36 39 44))),
    (0x800199019100100, .force 49 13 (.force 33 17 (.fork 34 35 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1046182000002_2000a20004211000 : Winning 25 0x1046182000002 0x2000a20004211000 :=
  nodePacked 29 0 false
    [(0xc100200004001, .force 46 34 (.force 13 49 (.force 5 9 (.force 28 30 (.force 22 19 (.force 6 54 (.fork 7 4 52))))))),
    (0xdef0099859dc07fc, .force 49 13 (.force 17 33 (.force 51 50 (.fork 34 0 46)))),
    (0x2000400002000, .force 28 30 (.force 22 19 (.force 52 7 (.force 54 6 (.force 53 55 (.force 58 63 (.fork 62 2 50))))))),
    (0x28000, .force 13 49 (.force 5 9 (.force 30 28 (.force 46 34 (.force 62 14 (.force 22 2 (.force 6 54 (.fork 7 4 52))))))))]
    [11, 46, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10461a2000002_2000a20004211800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10461a2000002_2000e20004211000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10461a2000002_2100a20004211000,
     True.intro⟩

public theorem win_1046182000002_2100820004211000 : Winning 25 0x1046182000002 0x2100820004211000 :=
  nodePacked 11 0 false
    [(0xd0fc799e79dec0dd, .force 8 59 (.force 9 10 (.fork 13 5 49))),
    (0xe02000000002720, .force 34 46 (.force 33 35 (.force 3 18 (.force 0 2 (.force 15 7 (.force 39 36 (.fork 51 17 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1046182000800_100820004211002 : Winning 25 0x1046182000800 0x100820004211002 :=
  nodePacked 61 0 false
    [(0x6000000006001, .force 39 36 (.force 34 46 (.force 33 35 (.force 3 18 (.force 15 7 (.force 27 51 (.fork 59 8 43))))))),
    (0xd6f0700e70de06ec, .force 39 36 (.force 59 8 (.force 27 43 (.force 51 15 (.fork 49 13 50))))),
    (0x800099009000110, .force 34 46 (.force 49 13 (.force 50 51 (.force 18 2 (.fork 33 3 35))))),
    (0x8000000008000, .force 59 8 (.force 39 36 (.force 27 43 (.force 19 23 (.force 13 49 (.force 29 45 (.fork 28 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1046182000800_2100820004211000 : Winning 25 0x1046182000800 0x2100820004211000 :=
  nodePacked 1 0 false
    [(0xd0fc799e79dec0dd, .force 8 59 (.force 9 10 (.fork 13 5 49))),
    (0xe02000000002720, .force 34 46 (.force 33 35 (.force 3 18 (.force 0 2 (.force 15 7 (.force 39 36 (.fork 51 17 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2008001205003_d00400e008000 : Winning 25 0x2008001205003 0xd00400e008000 :=
  nodePacked 37 2 false
    [(0xdff0dd1df0dd2ffc, .force 33 17 (.fork 41 45 61)),
    (0x2000220200020000, .force 5 53 (.force 9 13 (.fork 3 2 6)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200800130c001_d007004001000 : Winning 25 0x200800130c001 0xd007004001000 :=
  nodePacked 25 1 false
    [(0xfff0ff0fe8062ffe, .force 22 23 (.fork 28 16 19)),
    (0x10c90000, .force 10 5 (.force 17 29 (.force 1 33 (.fork 2 3 6))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2024004204810_218400000000b001 : Winning 25 0x2024004204810 0x218400000000b001 :=
  nodePacked 29 1 false
    [(0xd470f0abd0dd00ce, .force 25 17 (.force 27 24 (.force 9 57 (.force 59 43 (.fork 8 10 42))))),
    (0xa090d1401000300, .force 16 31 (.force 17 25 (.force 18 19 (.force 22 30 (.force 6 54 (.force 5 7 (.force 33 1 (.fork 37 45 53)))))))),
    (0xa020000, .force 31 16 (.force 30 28 (.force 44 35 (.force 46 62 (.force 45 47 (.force 37 33 (.force 5 53 (.force 6 7 (.fork 22 18 54)))))))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2024024204810_218400000000b021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2024024204810_218400000000b401,
     True.intro⟩

public theorem win_2024004204810_218400000000b002 : Winning 25 0x2024004204810 0x218400000000b002 :=
  nodePacked 29 0 false
    [(0xe000c0000000501, .force 31 16 (.force 28 30 (.force 25 17 (.force 19 22 (.fork 27 23 24))))),
    (0xd079f1bfd0dd00cc, .force 25 17 (.force 9 57 (.force 8 10 (.force 59 42 (.fork 27 24 43))))),
    (0xa020000, .force 31 16 (.force 30 28 (.force 44 35 (.force 46 62 (.force 42 34 (.force 40 43 (.force 47 45 (.fork 32 36 37)))))))),
    (0x1000000, .force 31 16 (.force 25 17 (.force 9 57 (.force 28 30 (.force 19 22 (.force 27 23 (.force 59 43 (.fork 8 10 42))))))))]
    [5, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2024024204810_218400000000b022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2024024204810_218400000000b202,
     True.intro⟩

public theorem win_2024004204810_218400000000b020 : Winning 25 0x2024004204810 0x218400000000b020 :=
  nodePacked 29 0 false
    [(0xd478f0afd0dd00cc, .force 25 17 (.force 27 24 (.force 9 57 (.force 59 43 (.fork 8 10 42))))),
    (0xa010d1000000100, .force 31 16 (.force 28 30 (.force 25 17 (.force 19 22 (.fork 27 23 24))))),
    (0xa020000, .force 31 16 (.force 44 35 (.force 30 28 (.force 46 62 (.force 47 45 (.force 42 34 (.force 32 37 (.fork 40 36 43)))))))),
    (0x1000000, .force 16 31 (.force 17 25 (.force 1 33 (.force 18 19 (.force 22 30 (.force 6 54 (.force 2 10 (.force 0 3 (.fork 42 62 63)))))))))]
    [0, 1, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2024024204810_218400000000b021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2024024204810_218400000000b022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2024024204810_218400000000b220,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2024024204810_218400000000b420,
     True.intro⟩

public theorem win_204401400008c_1000200248e000 : Winning 25 0x204401400008c 0x1000200248e000 :=
  nodePacked 12 0 false
    [(0xa000600420220003, .force 9 6 (.force 10 58 (.force 11 8 (.force 41 56 (.fork 44 35 60))))),
    (0x5fed9b9bc9950f70, .force 46 34 (.force 63 29 (.fork 0 1 21)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
