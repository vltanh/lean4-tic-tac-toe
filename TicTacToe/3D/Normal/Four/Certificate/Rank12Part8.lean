module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank13

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1280401030060d_800421024821a2 : Winning 21 0x1280401030060d 0x800421024821a2 :=
  nodePacked 59 4 false
    [(0xf76d7b1eed078810, .fork 6 12 14),
    (0x40, .force 4 36 (.force 16 24 (.force 26 31 (.force 50 14 (.force 48 51 (.fork 60 40 56)))))),
    (0x5000, .force 24 16 (.force 60 40 (.force 48 56 (.force 18 33 (.fork 50 34 51)))))]
    [23, 39] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_28481014458a00_84010080e18010c8,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_28481014458a00_84810080e1801048,
     True.intro⟩

public theorem win_1280401030060d_80042102c820a2 : Winning 21 0x1280401030060d 0x80042102c820a2 :=
  nodePacked 39 4 false
    [(0xf76d7b1e65078810, .fork 6 12 14),
    (0x4040, .force 4 36 (.fork 8 11 12)),
    (0x800000000001000, .force 8 11 (.force 24 16 (.fork 40 56 60)))]
    [8, 27, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1280c01030060d_80042102c821a2,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1280c01030060d_8004210ac820a2,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1280c01030060d_80042182c820a2,
     True.intro⟩

public theorem win_1280401030060d_8004a1024820a2 : Winning 21 0x1280401030060d 0x8004a1024820a2 :=
  nodePacked 23 4 false
    [(0xf76d7b1eed078810, .fork 6 12 14),
    (0x4040, .force 4 36 (.fork 8 11 12)),
    (0x800000000001000, .force 8 11 (.force 24 16 (.fork 40 56 60)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12804010b0060d_8004a1024821a2,
     True.intro⟩

public theorem win_1402c09120a008_b00204ec80080 : Winning 21 0x1402c09120a008 0xb00204ec80080 :=
  nodePacked 18 0 false
    [(0x7fe0651720135f77, .force 35 44 (.fork 47 43 63)),
    (0x8000980800000000, .force 2 34 (.fork 1 0 61))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
