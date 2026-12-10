module
public import TicTacToe.«3D».Normal.Six.Certificate.Local.Cells5

namespace SixCube.Certificate

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem defense10 : Defense 6 [0x3, 0xd, 0x32] :=
  from_parts [0x3, 0xd, 0x32] [⟨[2, 3], [0x3]⟩, ⟨[1, 4, 5, 0], [0x7, 0x9]⟩] ⟨split_pair, defense4, True.intro⟩ (by decide +kernel)

public theorem defense11 : Defense 6 [0x3, 0xd, 0x34] :=
  from_parts [0x3, 0xd, 0x34] [⟨[4, 5], [0x3]⟩, ⟨[0, 2, 3, 1], [0x7, 0x9]⟩] ⟨split_pair, defense4, True.intro⟩ (by decide +kernel)

public theorem defense12 : Defense 6 [0x3, 0x18, 0x24] :=
  from_parts [0x3, 0x18, 0x24] [⟨[0, 1], [0x3]⟩, ⟨[2, 3, 4, 5], [0x6, 0x9]⟩] ⟨split_pair, defense3, True.intro⟩ (by decide +kernel)

public theorem defense13 : Defense 6 [0x3, 0x1a, 0x26] :=
  from_parts [0x3, 0x1a, 0x26] [⟨[2, 5], [0x3]⟩, ⟨[1, 3, 4, 0], [0x7, 0x9]⟩] ⟨split_pair, defense4, True.intro⟩ (by decide +kernel)

public theorem defense14 : Defense 6 [0x3, 0x1c, 0x29, 0x32] :=
  with_replies [0x3, 0x1c, 0x29, 0x32] [(0, 1), (1, 0), (2, 3), (3, 0), (4, 1), (5, 0)] (by decide +kernel) (by decide +kernel) (by decide +kernel)
    ⟨compose [0x3, 0x1c, 0x29, 0x32] 0x1 0x2 [⟨[3, 4, 2, 5], [0x7, 0x9]⟩] ⟨defense4, True.intro⟩ (by decide +kernel),
     compose [0x3, 0x1c, 0x29, 0x32] 0x2 0x1 [⟨[4, 3, 2, 5], [0x7, 0x9]⟩] ⟨defense4, True.intro⟩ (by decide +kernel),
     compose [0x3, 0x1c, 0x29, 0x32] 0x4 0x8 [⟨[1, 5, 4, 0], [0x7, 0x9]⟩] ⟨defense4, True.intro⟩ (by decide +kernel),
     compose [0x3, 0x1c, 0x29, 0x32] 0x8 0x1 [⟨[4, 5, 1, 2], [0x7, 0x9]⟩] ⟨defense4, True.intro⟩ (by decide +kernel),
     compose [0x3, 0x1c, 0x29, 0x32] 0x10 0x2 [⟨[3, 0, 5, 2], [0x7, 0x9]⟩] ⟨defense4, True.intro⟩ (by decide +kernel),
     compose [0x3, 0x1c, 0x29, 0x32] 0x20 0x1 [⟨[4, 3, 2, 1], [0x7, 0x9]⟩] ⟨defense4, True.intro⟩ (by decide +kernel),
     True.intro⟩

public theorem defense15 : Defense 6 [0x7, 0x18, 0x21] :=
  from_parts [0x7, 0x18, 0x21] [⟨[3, 4], [0x3]⟩, ⟨[0, 1, 2, 5], [0x7, 0x9]⟩] ⟨split_pair, defense4, True.intro⟩ (by decide +kernel)

public theorem defense16 : Defense 6 [0xe, 0x31] :=
  from_parts [0xe, 0x31] [⟨[0, 4], [0x3]⟩, ⟨[1, 2, 3], [0x7]⟩] ⟨split_pair, defense2, True.intro⟩ (by decide +kernel)

public theorem defense17 : Defense 6 [0xf, 0x11, 0x32] :=
  from_parts [0xf, 0x11, 0x32] [⟨[2, 3], [0x3]⟩, ⟨[4, 5, 1, 0], [0x7, 0x9]⟩] ⟨split_pair, defense4, True.intro⟩ (by decide +kernel)

public theorem defense18 : Defense 6 [0xf, 0x14, 0x28] :=
  from_parts [0xf, 0x14, 0x28] [⟨[0, 1], [0x3]⟩, ⟨[4, 3, 5, 2], [0x6, 0x9]⟩] ⟨split_pair, defense3, True.intro⟩ (by decide +kernel)

public theorem defense19 : Defense 6 [0xf, 0x30] :=
  from_parts [0xf, 0x30] [⟨[4, 5], [0x3]⟩, ⟨[0, 1, 2, 3], [0xf]⟩] ⟨split_pair, defense5, True.intro⟩ (by decide +kernel)

public theorem defense20 : Defense 6 [0xf, 0x31] :=
  from_parts [0xf, 0x31] [⟨[1, 2], [0x3]⟩, ⟨[4, 0, 5], [0x7]⟩] ⟨split_pair, defense2, True.intro⟩ (by decide +kernel)

public theorem defense21 : Defense 6 [0x19, 0x2a, 0x34] :=
  from_parts [0x19, 0x2a, 0x34] [⟨[4, 0], [0x3]⟩, ⟨[5, 3, 1, 2], [0x7, 0x9]⟩] ⟨split_pair, defense4, True.intro⟩ (by decide +kernel)

end SixCube.Certificate
