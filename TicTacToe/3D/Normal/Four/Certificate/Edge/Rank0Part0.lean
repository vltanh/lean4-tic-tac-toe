module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank1

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem opening_1 (q : Point) (ne : q ≠ 1) :
    Winning 32 (Bitboard.put 0 (1 : Point)) (Bitboard.put 0 q) :=
  openingPacked 1 0
    []
    [0, 3, 2, 4, 11, 16, 35, 5, 9, 17, 33, 6, 10, 18, 34, 7, 8, 19, 32, 12, 15, 48, 51, 13, 49, 14, 50, 20, 43, 21, 41, 22, 42, 23, 40, 24, 27, 36, 39, 25, 37, 26, 38, 28, 47, 52, 59, 29, 45, 53, 57, 30, 46, 54, 58, 31, 44, 55, 56, 60, 63, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_1,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2_1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_10,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2_10,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2_10,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2_10,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_20,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2_20,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2_20,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2_20,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_40,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2_40,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2_40,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2_40,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_80,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2_80,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2_80,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2_80,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_1000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2_1000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2_1000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2_1000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_2000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2_2000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_4000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2_4000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_100000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2_100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_200000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2_200000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_400000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2_400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_800000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2_800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_1000000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2_1000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2_1000000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2_1000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_2000000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2_2000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_4000000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2_4000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_10000000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2_10000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2_10000000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2_10000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_20000000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2_20000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2_20000000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2_20000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_40000000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2_40000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2_40000000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2_40000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_80000000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2_80000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2_80000000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2_80000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_1000000000000000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2_1000000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_2000000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2_4000000000000000,
     True.intro⟩
    q ne

end TicTacToe.Qubic
