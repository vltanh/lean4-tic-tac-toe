module

public import TicTacToe.«3D».Normal.Four.Certificate.Rank0

/-! The corner opening wins on the four-cube. -/

namespace TicTacToe

public theorem ordinary_four_cube_win :
    Ordinary.Wins (@HasLine 4 3) 33 SixCube.empty SixCube.empty := by
  simpa only [Qubic.Winning, Ordinary.MaskWin, Bitboard.marks_zero] using Qubic.win_0_0

end TicTacToe
