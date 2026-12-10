module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank1

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_919620458a5449_840801d1b2718214 : Winning 13 0x919620458a5449 0x840801d1b2718214 :=
  nodePacked 27 1 false
    [(0x6a66680e000421a2, .fork 56 11 60),
    (0x1100000000000800, .fork 45 33 46)]
    [] (by decide +kernel)
    True.intro

public theorem win_9196204c8a5449_840801d1b2718214 : Winning 13 0x9196204c8a5449 0x840801d1b2718214 :=
  nodePacked 24 1 false
    [(0x6a66680e000421a2, .fork 56 11 60),
    (0x1100000000000800, .fork 45 33 46)]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
