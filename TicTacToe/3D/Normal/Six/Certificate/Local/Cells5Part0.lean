module
public import TicTacToe.«3D».Normal.Six.Certificate.Local.Cells4

namespace SixCube.Certificate

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem defense6 : Defense 5 [0x3, 0x15, 0x1a] :=
  with_replies [0x3, 0x15, 0x1a] [(0, 1), (1, 0), (2, 0), (3, 1), (4, 0)] (by decide +kernel) (by decide +kernel) (by decide +kernel)
    ⟨compose [0x3, 0x15, 0x1a] 0x1 0x2 [⟨[2, 4], [0x3]⟩] ⟨defense1, True.intro⟩ (by decide +kernel),
     compose [0x3, 0x15, 0x1a] 0x2 0x1 [⟨[3, 4], [0x3]⟩] ⟨defense1, True.intro⟩ (by decide +kernel),
     compose [0x3, 0x15, 0x1a] 0x4 0x1 [⟨[1, 3, 4], [0x7]⟩] ⟨defense2, True.intro⟩ (by decide +kernel),
     compose [0x3, 0x15, 0x1a] 0x8 0x2 [⟨[0, 2, 4], [0x7]⟩] ⟨defense2, True.intro⟩ (by decide +kernel),
     compose [0x3, 0x15, 0x1a] 0x10 0x1 [⟨[1, 3], [0x3]⟩] ⟨defense1, True.intro⟩ (by decide +kernel),
     True.intro⟩

public theorem defense7 : Defense 5 [0x7, 0x18] :=
  from_parts [0x7, 0x18] [⟨[3, 4], [0x3]⟩, ⟨[0, 1, 2], [0x7]⟩] ⟨split_pair, defense2, True.intro⟩ (by decide +kernel)

public theorem defense8 : Defense 5 [0xf, 0x11] :=
  from_parts [0xf, 0x11] [⟨[1, 2], [0x3]⟩, ⟨[4, 0], [0x3]⟩] ⟨split_pair, defense1, True.intro⟩ (by decide +kernel)

public theorem defense9 : Defense 5 [0x16, 0x19] :=
  from_parts [0x16, 0x19] [⟨[0, 3], [0x3]⟩, ⟨[1, 4, 2], [0x7]⟩] ⟨split_pair, defense2, True.intro⟩ (by decide +kernel)

end SixCube.Certificate
