module

public import Std

/-! The period-eight coloring for the fixed-five variant, in residue coordinates.
A direction digit represents a stationary, increasing, or decreasing coordinate
by 0, 1, or 2, respectively. Reducing an integer starting point modulo eight
gives exactly one of the starting residues in the theorem. -/
@[expose] public section

namespace FixedFive

def signedStep (d : Fin 3) : Nat :=
  if d.val = 2 then 7 else d.val

def increment (a b c : Fin 3) : Nat :=
  signedStep a + 2 * signedStep b + 4 * signedStep c

def firstColor (start step index : Nat) : Bool :=
  decide ((start + index * step) % 8 < 4)

theorem both_colors_on_five :
    ∀ (a b c : Fin 3), (a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) →
      ∀ start : Fin 8, ∃ i j : Fin 5,
        firstColor start (increment a b c) i ≠ firstColor start (increment a b c) j := by
  decide

end FixedFive
