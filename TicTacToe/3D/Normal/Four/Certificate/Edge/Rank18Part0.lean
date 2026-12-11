module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank19

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1838502461450d_11050700d1989042 : Winning 15 0x1838502461450d 0x11050700d1989042 :=
  nodePacked 27 4 false
    [(0x6ee2400f02062a30, .fork 37 7 39),
    (0x800000a000000080, .force 47 46 (.fork 11 9 59))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1838502c61450d_11058700d1989042,
     True.intro⟩

public theorem win_1838502c60450d_11050700d1989042 : Winning 15 0x1838502c60450d 0x11050700d1989042 :=
  nodePacked 16 4 false
    [(0x6ee2400f02062a30, .fork 37 7 39),
    (0x800000a000000080, .force 47 46 (.fork 11 9 59))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1838502c61450d_11058700d1989042,
     True.intro⟩

public theorem win_1838502c60450d_11058700d1889042 : Winning 15 0x1838502c60450d 0x11058700d1889042 :=
  nodePacked 63 4 false
    [(0x6ee2400f02062a30, .fork 37 7 39),
    (0x8000000080, .fork 4 20 55),
    (0x10000, .force 20 4 (.fork 37 7 39))]
    [20, 37] (by decide +kernel)
    ⟨transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_919620448a5449_840001d1b2718214,
     transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_919620448a5449_840801d1b2708214,
     True.intro⟩

public theorem win_918620448a5449_840001d1b2708214 : Winning 15 0x918620448a5449 0x840001d1b2708214 :=
  nodePacked 44 1 false
    [(0x7b666802080429a2, .fork 51 34 35),
    (0x1000000, .force 16 18 (.fork 51 34 35)),
    (0xc00000000, .fork 18 16 33)]
    [16, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_919620448a5449_840001d1b2718214,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_919620448a5449_840801d1b2708214,
     True.intro⟩

end TicTacToe.Qubic
