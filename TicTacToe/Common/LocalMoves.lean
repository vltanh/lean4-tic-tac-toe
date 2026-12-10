module

public import TicTacToe.Common.LocalFamilies

/-! Opening-book branches on finite boards with prior marks. -/

@[expose] public section

namespace TicTacToe.LocalFamilies

open Bitboard (bit put vacant)
open SixCube (LocalBook add free)

theorem marked_put (m : Nat) (p : Fin size) :
    marked (put m p) = add (marked m) p := by
  funext q
  have same : p.val = q.val ↔ q = p :=
    ⟨fun e => Fin.ext e.symm, fun e => congrArg Fin.val e.symm⟩
  simp only [put, bit, marked, add, Nat.testBit_or, Nat.testBit_two_pow,
    Bool.or_eq_true, decide_eq_true_eq, same, or_comm]

def checksMoves (family : List Nat) (a b : Nat) (moves : List (Fin size × Fin size)) : Bool :=
  family.all (fun t => t < 2 ^ size && !Bitboard.contains a t) &&
    moves.all (fun (p, q) => vacant (put a p) b q) &&
    (List.finRange size).all (fun p =>
      !vacant a b p || moves.any (fun (x, _) => p == x))

def MoveProofs (family : List Nat) (a b : Nat) : List (Fin size × Fin size) → Prop
  | [] => True
  | (p, q) :: more =>
    LocalBook (@Win size family) (marked (put a p)) (marked (put b q)) ∧ MoveProofs family a b more

private theorem MoveProofs.get {a b : Nat} {family : List Nat}
    {moves : List (Fin size × Fin size)} (h : MoveProofs family a b moves)
    {p q : Fin size} (member : (p, q) ∈ moves) :
    LocalBook (@Win size family) (marked (put a p)) (marked (put b q)) := by
  induction moves with
  | nil => exact False.elim (List.not_mem_nil member)
  | cons pair rest ih =>
    obtain ⟨x, y⟩ := pair
    rcases List.mem_cons.mp member with eq | tail
    · cases eq
      exact h.1
    · exact ih h.2 tail

theorem with_moves (family : List Nat) (a b : Nat) (moves : List (Fin size × Fin size))
    (ok : checksMoves family a b moves = true)
    (proofs : MoveProofs family a b moves) :
    LocalBook (@Win size family) (marked a) (marked b) := by
  obtain ⟨⟨valid, replies⟩, complete⟩ := Bool.and_eq_true_iff.mp ok |>.imp_left Bool.and_eq_true_iff.mp
  have safe : ¬ @Win size family (marked a) := by
    rintro ⟨t, member, owned⟩
    obtain ⟨valid, none⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp valid t member)
    have bound : t < 2 ^ size := of_decide_eq_true valid
    have contained : Bitboard.contains a t = true := Ordinary.contains_bits.mpr (fun j atJ => by
      have lt : j < size := by
        apply Nat.lt_of_not_ge
        intro h
        have noBit := Nat.testBit_lt_two_pow
          (Nat.lt_of_lt_of_le bound (Nat.pow_le_pow_right (by decide) h))
        exact Bool.noConfusion (atJ.symm.trans noBit)
      exact owned ⟨j, lt⟩ atJ)
    simp [contained] at none
  apply LocalBook.branch safe
  intro p hp
  have freeP := (available a b p).mpr hp
  have existsReply := List.all_eq_true.mp complete p (List.mem_finRange p)
  simp only [freeP, Bool.not_true, Bool.false_or] at existsReply
  obtain ⟨⟨x, q⟩, listed, mark⟩ := List.any_eq_true.mp existsReply
  have same : p = x := beq_iff_eq.mp mark
  subst x
  refine ⟨some q, ?_, ?_⟩
  · intro r eq
    have eq := Option.some.inj eq
    subst r
    simpa only [marked_put] using (available ..).mp (List.all_eq_true.mp replies (p, q) listed)
  · simpa only [marked_put, SixCube.record] using proofs.get listed

end TicTacToe.LocalFamilies
