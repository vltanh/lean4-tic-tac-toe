module

public import TicTacToe.Common.Bitboard
public import TicTacToe.Common.Matching
public import TicTacToe.Common.Pairing

/-! Give two distinct cells to every surviving line and use them as reserve pairs. -/

@[expose] public section

namespace TicTacToe.Matching

open Bitboard (cell index lineMask lineMasks marks vacant)
open SixCube (Book)

def needs (targets : Array Nat) : List (Fin (2 * targets.size)) :=
  List.finRange (2 * targets.size)

def onTarget (targets : Array Nat) (i : Nat) (p : Fin size) : Bool :=
  targets[i / 2]!.testBit p.val

def remainingTargets (n d b : Nat) : List Nat :=
  (lineMasks n d).filter fun l => l &&& b == 0

private def nextSlot (i : Fin (2 * count)) : Fin (2 * count) :=
  if even : i.val % 2 = 0 then ⟨i.val + 1, by have := i.isLt; omega⟩
  else ⟨i.val - 1, by have := i.isLt; omega⟩

private theorem slot_swap (i : Fin (2 * count)) : nextSlot (nextSlot i) = i := by
  apply Fin.ext
  by_cases parity : i.val % 2 = 0
  · have other : ¬ (i.val + 1) % 2 = 0 := by omega
    simp [nextSlot, parity, other]
  · have other : (i.val - 1) % 2 = 0 := by omega
    simp [nextSlot, parity, other]
    omega

private theorem slot_odd {k : Nat} (hk : k < count) :
    nextSlot (⟨2 * k, by omega⟩ : Fin (2 * count)) = ⟨2 * k + 1, by omega⟩ := by
  apply Fin.ext
  have mod : (2 * k) % 2 = 0 := by omega
  simp [nextSlot, mod]

private noncomputable def embedMate (place : Fin (2 * count) → α) : α → α := by
  classical
  exact fun p => if h : ∃ i, place i = p then place (nextSlot (Classical.choose h)) else p

private theorem embedMate_slot {place : Fin (2 * count) → α} (inj : Function.Injective place)
    (i : Fin (2 * count)) : embedMate place (place i) = place (nextSlot i) := by
  classical
  let found : ∃ j, place j = place i := ⟨i, rfl⟩
  have eq := inj (Classical.choose_spec found)
  unfold embedMate
  rw [dite_eq_left found, eq]

private noncomputable def pairing {place : Fin (2 * count) → α}
    (inj : Function.Injective place) : Pairing α where
  mate := embedMate place
  swap := by
    classical
    intro p
    by_cases h : ∃ j, place j = p
    · obtain ⟨i, rfl⟩ := h
      simp only [embedMate_slot inj, slot_swap]
    · simp [embedMate, h]

private theorem fixed_if_unused {place : Fin (2 * count) → α}
    (inj : Function.Injective place) {p : α} (h : ∀ i, place i ≠ p) :
    (pairing inj).mate p = p := by
  classical
  have none : ¬ ∃ i, place i = p := fun ⟨i, hi⟩ => h i hi
  simp [pairing, embedMate, none]

private theorem unblocked {l : Line n d} {b : Nat} (m : SixCube.Marks (Cell n d))
    (disjoint : Pairing.Consistent m (marks b)) (owned : ∀ t, m (point l t)) :
    lineMask l &&& b = 0 := by
  apply Nat.eq_of_testBit_eq
  intro i
  simp only [Nat.testBit_and, Nat.zero_testBit]
  cases test : (lineMask l).testBit i with
  | false => rfl
  | true =>
    obtain ⟨p, hp, hindex⟩ := (Bitboard.mask_bit ..).mp test
    obtain ⟨t, _, rfl⟩ := List.mem_map.mp hp
    by_cases set : b.testBit i
    · exact False.elim (disjoint _ (owned t) (by simpa [marks, hindex] using set))
    · simp [set]

/-- A matching of the available cells to the two slots of every live line closes a defense. -/
theorem book_of_matching (hn : 0 < n) (targets : Array Nat)
    (a b : Nat) (right : List (Fin (n ^ d)))
    (complete : targets.toList = remainingTargets n d b)
    (separate : Pairing.Consistent (marks (n := n) (d := d) a) (marks b))
    (available : ∀ p ∈ right, vacant a b p = true)
    (matching : Assignment (needs targets) right (fun i p => onTarget targets i.val p = true)) :
    Book (@HasLine n d) (marks a) (marks b) := by
  obtain ⟨f, inj, assigned⟩ := matching
  let place (i : Fin (2 * targets.size)) := cell hn (f ⟨i, List.mem_finRange i⟩)
  have one : Function.Injective place := by
    intro i j eq
    apply Subtype.mk.inj (inj (show f ⟨i, List.mem_finRange i⟩ = f ⟨j, List.mem_finRange j⟩ from _))
    have := congrArg (index (n := n) (d := d)) eq
    simpa only [place, Bitboard.index_cell] using this
  have free (i : Fin (2 * targets.size)) : SixCube.free (marks a) (marks b) (place i) :=
    (Bitboard.vacant_iff hn ..).mp (available _ (assigned ⟨i, List.mem_finRange i⟩).1)
  let P := pairing one
  have cover : P.Covers HasLine (marks b) := by
    intro m disjoint line
    obtain ⟨l, active, owned⟩ := line
    have onList : lineMask l ∈ targets.toList := by
      rw [complete]
      exact List.mem_filter.mpr
        ⟨Bitboard.lineMask_mem active, beq_iff_eq.mpr (unblocked m disjoint owned)⟩
    obtain ⟨k, hk, maskAt⟩ := List.mem_iff_getElem.mp onList
    have bound : k < targets.size := by simpa using hk
    have data : targets[k] = lineMask l := by simpa using maskAt
    let i : Fin (2 * targets.size) := ⟨2 * k, by omega⟩
    let j : Fin (2 * targets.size) := ⟨2 * k + 1, by omega⟩
    have different : j ≠ i := by intro eq; have := congrArg Fin.val eq; simp [i, j] at this
    have pair_eq : P.mate (place i) = place j := by
      change embedMate place (place i) = place j
      rw [embedMate_slot one, slot_odd bound]
    have covered (s : Fin (2 * targets.size)) (idx : s.val / 2 = k) : m (place s) := by
      let p := f ⟨s, List.mem_finRange s⟩
      have test := (assigned ⟨s, List.mem_finRange s⟩).2
      change targets[s.val / 2]!.testBit p.val = true at test
      rw [idx, getElem!_pos targets k bound, data] at test
      obtain ⟨t, ht⟩ := (Bitboard.lineMask_bit p).mp test
      have eq : point l t = place s := by
        simpa only [Bitboard.cell_index] using congrArg (cell hn (d := d)) ht
      exact eq ▸ owned t
    refine ⟨place i, ?_, covered i (by dsimp [i]; omega), ?_⟩
    · exact fun same => different (one (pair_eq.symm.trans same))
    · rw [pair_eq]
      exact covered j (by dsimp [j]; omega)
  refine .leaf (P.guard cover) ⟨fun _ h => h, separate, fun p ne owned => ?_⟩
  exact False.elim (ne (fixed_if_unused one fun i eq => (free i).1 (eq.symm ▸ owned)))

end TicTacToe.Matching
