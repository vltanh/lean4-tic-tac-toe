module
public import TicTacToe.«3D».Normal.Six.Certificate.Local.Cells3

namespace SixCube.Certificate

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem defense3 : Defense 4 [0x6, 0x9] :=
  from_parts [0x6, 0x9] [⟨[0, 3], [0x3]⟩, ⟨[1, 2], [0x3]⟩] ⟨split_pair, defense1, True.intro⟩ (by decide +kernel)

public theorem defense4 : Defense 4 [0x7, 0x9] :=
  from_parts [0x7, 0x9] [⟨[1, 2], [0x3]⟩, ⟨[0, 3], [0x3]⟩] ⟨split_pair, defense1, True.intro⟩ (by decide +kernel)

public theorem defense5 : Defense 4 [0xf] :=
  from_parts [0xf] [⟨[0, 1], [0x3]⟩] ⟨split_pair, True.intro⟩ (by decide +kernel)

end SixCube.Certificate
