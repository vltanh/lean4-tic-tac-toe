module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank1

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_0_0 : Winning 33 0x0 0x0 :=
  nodePacked 0 1 false
    []
    [1, 2, 4, 8, 16, 32, 3, 12, 48, 5, 10, 17, 20, 34, 40, 6, 9, 18, 24, 33, 36, 7, 11, 13, 14, 19, 28, 35, 44, 49, 50, 52, 56, 15, 51, 60, 21, 42, 22, 25, 26, 37, 38, 41, 23, 29, 43, 46, 53, 58, 27, 30, 39, 45, 54, 57, 31, 47, 55, 59, 61, 62, 63] (by decide +kernel)
    ⟨transported sym0 (by decide +kernel) (by decide +kernel) win_1_2,
     transported sym8 (by decide +kernel) (by decide +kernel) win_1_2,
     transported sym64 (by decide +kernel) (by decide +kernel) win_1_2,
     transported sym72 (by decide +kernel) (by decide +kernel) win_1_2,
     transported sym96 (by decide +kernel) (by decide +kernel) win_1_2,
     transported sym104 (by decide +kernel) (by decide +kernel) win_1_2,
     transported sym0 (by decide +kernel) (by decide +kernel) win_1_8,
     transported sym64 (by decide +kernel) (by decide +kernel) win_1_8,
     transported sym96 (by decide +kernel) (by decide +kernel) win_1_8,
     transported sym0 (by decide +kernel) (by decide +kernel) win_1_20,
     transported sym8 (by decide +kernel) (by decide +kernel) win_1_20,
     transported sym32 (by decide +kernel) (by decide +kernel) win_1_20,
     transported sym128 (by decide +kernel) (by decide +kernel) win_1_20,
     transported sym40 (by decide +kernel) (by decide +kernel) win_1_20,
     transported sym136 (by decide +kernel) (by decide +kernel) win_1_20,
     transported sym0 (by decide +kernel) (by decide +kernel) win_1_40,
     transported sym8 (by decide +kernel) (by decide +kernel) win_1_40,
     transported sym32 (by decide +kernel) (by decide +kernel) win_1_40,
     transported sym128 (by decide +kernel) (by decide +kernel) win_1_40,
     transported sym40 (by decide +kernel) (by decide +kernel) win_1_40,
     transported sym136 (by decide +kernel) (by decide +kernel) win_1_40,
     transported sym0 (by decide +kernel) (by decide +kernel) win_1_80,
     transported sym8 (by decide +kernel) (by decide +kernel) win_1_80,
     transported sym64 (by decide +kernel) (by decide +kernel) win_1_80,
     transported sym72 (by decide +kernel) (by decide +kernel) win_1_80,
     transported sym32 (by decide +kernel) (by decide +kernel) win_1_80,
     transported sym128 (by decide +kernel) (by decide +kernel) win_1_80,
     transported sym40 (by decide +kernel) (by decide +kernel) win_1_80,
     transported sym136 (by decide +kernel) (by decide +kernel) win_1_80,
     transported sym96 (by decide +kernel) (by decide +kernel) win_1_80,
     transported sym104 (by decide +kernel) (by decide +kernel) win_1_80,
     transported sym160 (by decide +kernel) (by decide +kernel) win_1_80,
     transported sym168 (by decide +kernel) (by decide +kernel) win_1_80,
     transported sym0 (by decide +kernel) (by decide +kernel) win_1_8000,
     transported sym32 (by decide +kernel) (by decide +kernel) win_1_8000,
     transported sym128 (by decide +kernel) (by decide +kernel) win_1_8000,
     transported sym0 (by decide +kernel) (by decide +kernel) win_1_200000,
     transported sym8 (by decide +kernel) (by decide +kernel) win_1_200000,
     transported sym0 (by decide +kernel) (by decide +kernel) win_1_400000,
     transported sym64 (by decide +kernel) (by decide +kernel) win_1_400000,
     transported sym104 (by decide +kernel) (by decide +kernel) win_1_400000,
     transported sym96 (by decide +kernel) (by decide +kernel) win_1_400000,
     transported sym72 (by decide +kernel) (by decide +kernel) win_1_400000,
     transported sym8 (by decide +kernel) (by decide +kernel) win_1_400000,
     transported sym0 (by decide +kernel) (by decide +kernel) win_1_800000,
     transported sym64 (by decide +kernel) (by decide +kernel) win_1_800000,
     transported sym8 (by decide +kernel) (by decide +kernel) win_1_800000,
     transported sym72 (by decide +kernel) (by decide +kernel) win_1_800000,
     transported sym96 (by decide +kernel) (by decide +kernel) win_1_800000,
     transported sym104 (by decide +kernel) (by decide +kernel) win_1_800000,
     transported sym0 (by decide +kernel) (by decide +kernel) win_1_8000000,
     transported sym64 (by decide +kernel) (by decide +kernel) win_1_8000000,
     transported sym8 (by decide +kernel) (by decide +kernel) win_1_8000000,
     transported sym72 (by decide +kernel) (by decide +kernel) win_1_8000000,
     transported sym96 (by decide +kernel) (by decide +kernel) win_1_8000000,
     transported sym104 (by decide +kernel) (by decide +kernel) win_1_8000000,
     transported sym0 (by decide +kernel) (by decide +kernel) win_1_80000000,
     transported sym8 (by decide +kernel) (by decide +kernel) win_1_80000000,
     transported sym32 (by decide +kernel) (by decide +kernel) win_1_80000000,
     transported sym40 (by decide +kernel) (by decide +kernel) win_1_80000000,
     transported sym128 (by decide +kernel) (by decide +kernel) win_1_80000000,
     transported sym136 (by decide +kernel) (by decide +kernel) win_1_80000000,
     transported sym0 (by decide +kernel) (by decide +kernel) win_1_8000000000000000,
     True.intro⟩

end TicTacToe.Qubic
