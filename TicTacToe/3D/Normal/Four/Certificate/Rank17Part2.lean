module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank18

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_389aa401258210_8081011b089010e9 : Winning 16 0x389aa401258210 0x8081011b089010e9 :=
  nodePacked 60 1 false
    [(0x2000200040000002, .force 2 50 (.fork 57 25 54)),
    (0x4f46044016426d04, .force 1 61 (.fork 45 30 46)),
    (0x80000, .force 31 26 (.fork 45 30 46)),
    (0x20000000, .force 46 45 (.fork 57 25 54)),
    (0x80000000, .force 19 17 (.fork 45 30 46))]
    [46] (by decide +kernel)
    ⟨transportedSparse sym177 (by decide +kernel) (by decide +kernel) win_9015218386500b_104825e14790014,
     True.intro⟩

public theorem win_389aa401258210_8081411b088010e9 : Winning 16 0x389aa401258210 0x8081411b088010e9 :=
  nodePacked 29 1 false
    [(0x6f42244054406d02, .force 2 50 (.fork 17 19 25)),
    (0x4, .force 1 61 (.fork 17 19 25)),
    (0x40000020a0000, .force 31 26 (.fork 28 20 30)),
    (0x80000000, .force 19 17 (.force 57 25 (.fork 61 1 49))),
    (0x1000000000000000, .force 20 28 (.fork 17 19 25))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_389aa421258210_8081411b089010e9,
     True.intro⟩

public theorem win_52984607209009_170d07b108000102 : Winning 16 0x52984607209009 0x170d07b108000102 :=
  nodePacked 59 2 false
    [(0x60a06008705f6ef4, .fork 63 23 31),
    (0x80800000, .fork 55 4 53),
    (0x8000000000000000, .force 53 55 (.fork 6 9 22))]
    [] (by decide +kernel)
    True.intro

public theorem win_52984607209009_1b0d07b108000102 : Winning 16 0x52984607209009 0x1b0d07b108000102 :=
  nodePacked 58 2 false
    [(0x60a06008705f6ef4, .fork 63 23 31),
    (0x8000000080800000, .fork 55 4 53)]
    [] (by decide +kernel)
    True.intro

public theorem win_52c31804649009_170d246740000014 : Winning 16 0x52c31804649009 0x170d246740000014 :=
  nodePacked 59 1 false
    [(0x60a018801b9b6fe2, .fork 63 29 31),
    (0x80000000a0000000, .force 53 55 (.force 43 39 (.fork 11 7 27)))]
    [] (by decide +kernel)
    True.intro

public theorem win_52c31804649009_1b0d246740000014 : Winning 16 0x52c31804649009 0x1b0d246740000014 :=
  nodePacked 58 1 false
    [(0x60a01880199b6ee2, .fork 63 29 31),
    (0x80000000a0000000, .force 55 53 (.force 7 11 (.fork 39 23 43)))]
    [8, 25] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_59c68044a02419_84200068b048d0e4,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_59c68044a02419_84200068b240d0e4,
     True.intro⟩

end TicTacToe.Qubic
