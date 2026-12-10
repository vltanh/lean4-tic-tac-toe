module

import all TicTacToe.Common.OrdinarySymmetry
public import TicTacToe.«3D».Normal.Four.Rules

/-! Verify symmetry transports by applying the permutation to the set bits of the board. -/

@[expose] public section

namespace TicTacToe.Ordinary

open TicTacToe.Bitboard (bit)

private theorem Permutation.image_zero (g : Permutation size) : image g.forward 0 = 0 := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i < size
  · let pt : Fin size := ⟨i, hi⟩
    rw [Nat.zero_testBit]
    change (image g.forward 0).testBit pt.val = false
    apply Bool.eq_false_iff.mpr
    intro on
    have impossible := (g.image_bit 0 pt).mp on
    simp at impossible
  · exact (image_bit_outside _ _ i (Nat.le_of_not_gt hi)).trans (Nat.zero_testBit i).symm

private theorem Permutation.image_or (g : Permutation size) (a b : Nat) :
    image g.forward (a ||| b) = image g.forward a ||| image g.forward b := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i < size
  · let p : Fin size := ⟨i, hi⟩
    change (image g.forward (a ||| b)).testBit p.val =
      (image g.forward a ||| image g.forward b).testBit p.val
    apply Bool.eq_iff_iff.mpr
    rw [g.image_bit, Nat.testBit_or, Nat.testBit_or, Bool.or_eq_true, Bool.or_eq_true,
      g.image_bit, g.image_bit]
  · have outside := Nat.le_of_not_gt hi
    simp only [Nat.testBit_or, image_bit_outside _ _ i outside]
    rfl

private theorem Permutation.image_cell (g : Permutation size) (p : Fin size) :
    image g.forward (bit p) = bit (g.forward p) := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i < size
  · let q : Fin size := ⟨i, hi⟩
    change (image g.forward (bit p)).testBit q.val = (bit (g.forward p)).testBit q.val
    apply Bool.eq_iff_iff.mpr
    simp only [g.image_bit, bit, Nat.testBit_two_pow, decide_eq_true_eq]
    constructor
    · intro same
      have eq : p = g.backward q := Fin.ext same
      exact congrArg Fin.val (show g.forward p = q by rw [eq, g.forward_back])
    · intro same
      have eq : g.forward p = q := Fin.ext same
      exact congrArg Fin.val (show p = g.backward q by rw [← eq, g.back_forward])
  · have outside := Nat.le_of_not_gt hi
    rw [image_bit_outside _ _ i outside]
    have diff : (g.forward p).val ≠ i := by have := (g.forward p).isLt; omega
    simp [bit, diff]

/-- Read the set bits directly while fuel remains, then use the ordinary permutation image. -/
def Permutation.imageSparse (g : Permutation size) : Nat → Nat → Nat
  | 0, m => image g.forward m
  | _ + 1, 0 => 0
  | fuel + 1, m + 1 =>
    let top := (m + 1).log2
    if inside : top < size then
      bit (g.forward ⟨top, inside⟩) ||| g.imageSparse fuel ((m + 1) ^^^ (1 <<< top))
    else image g.forward (m + 1)

theorem Permutation.imageSparse_eq (g : Permutation size) (fuel m : Nat) :
    g.imageSparse fuel m = image g.forward m := by
  induction fuel generalizing m with
  | zero => rfl
  | succ fuel ih =>
    cases m with
    | zero => exact g.image_zero.symm
    | succ m =>
      simp only [Permutation.imageSparse]
      split
      · rename_i hi
        let top := (m + 1).log2
        let p : Fin size := ⟨top, hi⟩
        have on : (m + 1 : Nat).testBit top = true := Nat.testBit_log2 (by omega)
        have join : bit p ||| ((m + 1) ^^^ (1 <<< top)) = m + 1 := by
          apply Nat.eq_of_testBit_eq
          intro j
          by_cases same : top = j
          · subst j
            simp [bit, p, Nat.shiftLeft_eq, on]
          · simp [bit, p, Nat.shiftLeft_eq, same]
        change bit (g.forward p) ||| g.imageSparse fuel ((m + 1) ^^^ (1 <<< top)) = _
        rw [ih, ← g.image_cell, ← g.image_or, join]
      · rfl

end TicTacToe.Ordinary

namespace TicTacToe.Qubic

open Ordinary (Symmetry)

theorem transportedSparse {a b a' b' k : Nat} (g : Symmetry 4 3)
    (x : g.toPermutation.imageSparse 32 a' = a)
    (o : g.toPermutation.imageSparse 32 b' = b)
    (proven : Winning k a' b') : Winning k a b :=
  transported g (by simpa only [Ordinary.Permutation.imageSparse_eq] using x)
    (by simpa only [Ordinary.Permutation.imageSparse_eq] using o) proven

end TicTacToe.Qubic
