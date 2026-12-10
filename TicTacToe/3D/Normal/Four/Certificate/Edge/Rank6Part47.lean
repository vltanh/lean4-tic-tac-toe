module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1000402008018_800040000201101 : Winning 27 0x1000402008018 0x800040000201101 :=
  nodePacked 63 1 false
    [(0x77fe73707d0b6ee6, .force 33 18 (.force 43 23 (.force 35 32 (.fork 47 31 39)))),
    (0x200440000, .force 31 47 (.force 23 43 (.force 27 19 (.fork 26 24 37)))),
    (0x888980900000, .force 18 33 (.force 50 2 (.force 49 51 (.fork 37 13 26))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000402008018_8800040000001101 : Winning 27 0x1000402008018 0x8800040000001101 :=
  nodePacked 21 1 false
    [(0x7356fbdbd9dd6206, .force 29 17 (.force 37 26 (.force 5 53 (.fork 7 6 11)))),
    (0x420002004000ce0, .force 18 33 (.force 50 2 (.force 51 49 (.force 19 35 (.fork 17 16 29))))),
    (0x8000000020000, .force 55 38 (.force 37 26 (.force 5 53 (.fork 7 6 11))))]
    [29, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402208018_8800040020001101,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402208018_8880040000001101,
     True.intro⟩

public theorem win_1000802009040_8020010480008 : Winning 27 0x1000802009040 0x8020010480008 :=
  nodePacked 60 0 false
    [(0xeff6fdc7e0b76fb7, .force 24 36 (.fork 26 27 37)),
    (0x300d000000, .force 14 13 (.force 10 2 (.force 0 5 (.force 8 4 (.force 42 59 (.force 63 21 (.force 53 58 (.force 46 29 (.fork 62 30 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000802009040_1008000010480008 : Winning 27 0x1000802009040 0x1008000010480008 :=
  nodePacked 41 0 false
    [(0xedf4fdd7e9b70db7, .force 57 9 (.force 13 14 (.fork 37 26 49))),
    (0x2002004006200, .force 36 24 (.force 44 38 (.force 40 32 (.force 43 42 (.force 47 39 (.force 46 45 (.fork 63 29 31)))))))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1004000489200_1048120800000008,
     True.intro⟩

public theorem win_1024008202000_1007001002 : Winning 27 0x1024008202000 0x1007001002 :=
  nodePacked 63 0 false
    [(0x898090000100911, .force 53 58 (.force 37 5 (.force 45 33 (.force 61 29 (.force 60 62 (.force 15 30 (.force 44 35 (.fork 47 31 46)))))))),
    (0x7766f0aff0cfc6ec, .force 55 4 (.force 59 51 (.force 43 11 (.fork 42 0 40)))),
    (0x40000000000, .force 55 4 (.force 59 51 (.force 43 11 (.force 35 44 (.force 39 47 (.fork 23 3 7))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026080000020_8020800000208001 : Winning 27 0x1026080000020 0x8020800000208001 :=
  nodePacked 42 1 false
    [(0x1cc6010140910cc6, .force 46 34 (.force 36 39 (.force 12 24 (.force 51 25 (.force 35 44 (.force 3 19 (.fork 33 18 45))))))),
    (0x6318000428026310, .force 43 40 (.force 33 45 (.force 3 18 (.force 60 22 (.force 44 35 (.force 12 28 (.fork 36 24 39))))))),
    (0x1000, .force 46 34 (.force 33 45 (.force 35 44 (.force 3 18 (.force 60 22 (.force 56 52 (.force 26 11 (.force 51 19 (.fork 50 14 49))))))))),
    (0x8, .force 43 40 (.force 36 39 (.force 44 35 (.force 12 24 (.force 51 25 (.force 50 49 (.force 26 14 (.force 60 28 (.fork 56 11 52))))))))),
    (0x600206040000, .force 44 35 (.force 43 40 (.force 36 39 (.force 12 24 (.force 60 28 (.force 22 3 (.fork 52 7 56))))))),
    (0x89001400000, .force 35 44 (.force 46 34 (.force 33 45 (.force 3 18 (.force 51 19 (.force 25 12 (.fork 49 13 50))))))),
    (0x100000080000, .force 46 34 (.force 36 39 (.force 12 24 (.force 33 45 (.force 3 18 (.force 9 6 (.fork 25 51 57))))))),
    (0x810000000, .force 43 40 (.force 33 45 (.force 3 18 (.force 36 39 (.force 12 24 (.force 6 9 (.fork 22 60 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026080000020_8020840000208000 : Winning 27 0x1026080000020 0x8020840000208000 :=
  nodePacked 0 1 false
    [(0xcce60060cce0cce, .force 32 16 (.force 44 35 (.fork 36 39 40))),
    (0x7310099073107310, .force 32 16 (.force 35 44 (.fork 33 45 34))),
    (0x900010000, .force 33 45 (.force 3 18 (.force 1 2 (.force 13 9 (.fork 49 17 25))))),
    (0x100000000000, .force 36 39 (.force 12 24 (.force 4 8 (.force 7 6 (.fork 52 20 22)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
