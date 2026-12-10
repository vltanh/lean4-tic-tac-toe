module
public import TicTacToe.«3D».Normal.Six.Certificate.Local.Cells0

namespace SixCube.Certificate

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem defense1 : Defense 2 [0x3] :=
  from_parts [0x3] [⟨[0, 1], [0x3]⟩] ⟨split_pair, True.intro⟩ (by decide +kernel)

end SixCube.Certificate
