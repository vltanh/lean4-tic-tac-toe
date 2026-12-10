module

public import TicTacToe.«3D».Misere.Three.GroupedReplay

/-! Bit-packed references to positions in proved replay groups. -/

@[expose] public section

namespace CubicMisere.Replay

structure ProvedGroup where
  group : ProofGroup
  checked : group.check = true

def ProvedGroup.get? (proved : ProvedGroup) (i : Nat) : Option ProvedPosition :=
  if h : i < proved.group.count then some (proved.group.result proved.checked ⟨i, h⟩) else none

/-- A reference gives the index of a proved group and the row index within it. -/
def packedDependencies (groups : Nat → Option ProvedGroup)
    (groupBits rowBits count data i : Nat) : Option ProvedPosition :=
  if i < count then
    let offset := i * (groupBits + rowBits)
    let group := Packed.field data offset groupBits
    let row := Packed.field data (offset + groupBits) rowBits
    (groups group).bind fun proved => proved.get? row
  else none

end CubicMisere.Replay
