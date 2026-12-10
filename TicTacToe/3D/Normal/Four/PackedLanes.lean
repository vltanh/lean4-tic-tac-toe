module

public import TicTacToe.Common.Bitboard

/-! Arithmetic on lists packed into fixed-width words. -/

@[expose] public section

namespace TicTacToe.Qubic.LanePacking

abbrev high : Nat := 2 ^ 64
abbrev base : Nat := 2 ^ 65

def pack : List Nat → Nat
  | [] => 0
  | head :: tail => head ||| (pack tail <<< 65)

private theorem head_eq (head : Nat) (tail : List Nat) (bound : head < base) :
    pack (head :: tail) = head + base * pack tail := by
  rw [pack, Nat.or_comm, ← Nat.shiftLeft_add_eq_or_of_lt bound, Nat.shiftLeft_eq,
    Nat.mul_comm (pack tail), Nat.add_comm]

private theorem low_bit (head : Nat) (tail : List Nat) {i : Nat} (hi : i < 65) :
    (pack (head :: tail)).testBit i = head.testBit i := by
  simp [pack, Nat.testBit_or, Nat.testBit_shiftLeft, Nat.not_le_of_lt hi]

private theorem high_bit {head : Nat} (tail : List Nat) (bound : head < base) {i : Nat} (hi : 65 ≤ i) :
    (pack (head :: tail)).testBit i = (pack tail).testBit (i - 65) := by
  have out : head < 2 ^ i := Nat.lt_of_lt_of_le bound (Nat.pow_le_pow_right (by decide) hi)
  simp [pack, Nat.testBit_or, Nat.testBit_shiftLeft, hi, Nat.testBit_lt_two_pow out]

/-- Bitwise operations preserve each packed entry because its bits fit in a lane. -/
theorem bitwise_pack (data : List Nat) (f g : Nat → Nat) (op : Bool → Bool → Bool)
    (zero : op false false = false)
    (boundF : ∀ t ∈ data, f t < base) (boundG : ∀ t ∈ data, g t < base) :
    Nat.bitwise op (pack (data.map f)) (pack (data.map g)) =
      pack (data.map fun t => Nat.bitwise op (f t) (g t)) := by
  induction data with
  | nil =>
    apply Nat.eq_of_testBit_eq
    intro i
    simp [pack, Nat.testBit_bitwise zero, zero]
  | cons t tail ih =>
    have hf := boundF t (.head _)
    have hg := boundG t (.head _)
    have same := ih (fun t h => boundF t (.tail _ h)) (fun t h => boundG t (.tail _ h))
    simp only [List.map_cons]
    apply Nat.eq_of_testBit_eq
    intro i
    rw [Nat.testBit_bitwise zero]
    by_cases small : i < 65
    · rw [low_bit _ _ small, low_bit _ _ small, low_bit _ _ small, Nat.testBit_bitwise zero]
    · have big := Nat.le_of_not_gt small
      rw [high_bit _ hf big, high_bit _ hg big,
        high_bit _ (Nat.bitwise_lt_two_pow hf hg) big, ← same, Nat.testBit_bitwise zero]

theorem pack_replicate (data : List Nat) {value : Nat} (bound : value < base) :
    pack (data.map fun _ => value) = value * pack (data.map fun _ => 1) := by
  induction data with
  | nil => simp [pack]
  | cons _ rest ih =>
    simp only [List.map_cons, head_eq _ _ bound, head_eq 1 _ (by decide : 1 < base)]
    rw [ih, Nat.mul_add, Nat.mul_one, Nat.mul_left_comm base value]

/-- Subtract one from each nonzero lane. The addition identity avoids any borrow between lanes. -/
theorem pack_predecessor (data : List Nat) (f : Nat → Nat) (fits : ∀ t ∈ data, f t < base)
    (positive : ∀ t ∈ data, 0 < f t) :
    pack (data.map f) - pack (data.map fun _ => 1) = pack (data.map fun t => f t - 1) := by
  have add : pack (data.map fun t => f t - 1) + pack (data.map fun _ => 1) =
      pack (data.map f) := by
    induction data with
    | nil => rfl
    | cons t tail ih =>
      have fit := fits t (.head _)
      have on := positive t (.head _)
      have old := ih (fun t h => fits t (.tail _ h)) (fun t h => positive t (.tail _ h))
      have predFit : f t - 1 < base := Nat.lt_of_le_of_lt (Nat.sub_le _ _) fit
      simp only [List.map_cons, head_eq _ _ fit, head_eq _ _ predFit,
        head_eq 1 _ (by decide : 1 < base)]
      rw [← old, Nat.mul_add]
      omega
  rw [← add, Nat.add_sub_cancel]

theorem pack_eq_zero (data : List Nat) (f : Nat → Nat) (fits : ∀ t ∈ data, f t < base) :
    pack (data.map f) = 0 ↔ ∀ t ∈ data, f t = 0 := by
  induction data with
  | nil => simp [pack]
  | cons t tail ih =>
    simp only [List.map_cons, head_eq _ _ (fits t (.head _)), Nat.add_eq_zero_iff,
      Nat.mul_eq_zero, show base ≠ 0 by decide, false_or,
      ih (fun x h => fits x (.tail _ h)), List.forall_mem_cons]

end TicTacToe.Qubic.LanePacking
