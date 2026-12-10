module

public import TicTacToe.Common.MatchingDefense
public import TicTacToe.Common.MatchingPatch

/-! Reserve assignments for opening positions on the seven-cube. -/

@[expose] public section

namespace TicTacToe.SevenCube

open Bitboard (marks mask vacant)
open Matching (Assignment Spare needs onTarget remainingTargets)
open SixCube (Book)

abbrev Point := Fin 343

def state (ps : List Point) : SixCube.Marks (Cell 7 3) := marks (mask ps)

theorem state_mem (ps : List Point) (p : Cell 7 3) :
    state ps p ↔ Bitboard.index p ∈ ps := by
  change (mask ps).testBit (Bitboard.index p).val = true ↔ _
  rw [Bitboard.mask_bit]
  constructor
  · rintro ⟨q, hq, e⟩
    exact (Fin.ext e : q = Bitboard.index p) ▸ hq
  · intro h
    exact ⟨_, h, rfl⟩

def Certified (blocked : List Point) (k : Nat) : Prop :=
  ∃ targets : Array Nat, targets.toList = remainingTargets 7 3 (mask blocked) ∧
    Spare k (needs targets) ((List.finRange 343).filter (vacant 0 (mask blocked)))
      (fun i p => onTarget targets i.val p = true)

def lookup (a i : Nat) : Point := Fin.ofNat 343 ((a >>> (9 * i)) &&& 511)

def owner (a : Nat) (p : Point) : Nat := (a >>> (9 * p.val)) &&& 511

def encodedEdge (masks slot : Nat) (p : Point) : Bool :=
  masks.testBit (343 * (slot / 2) + p.val)

theorem certify (blocked : List Point) (k : Nat) (targets : Array Nat)
    (base inverse packed : Nat) (edits : List (Matching.Patch 343))
    (complete : targets.toList = remainingTargets 7 3 (mask blocked))
    (packedAgrees : (List.range targets.size).all (fun i =>
      ((packed >>> (343 * i)) &&& (2 ^ 343 - 1)) == targets[i]!) = true)
    (baseline : Matching.baselineCheck (2 * targets.size) (lookup base) (owner inverse)
      (vacant 0 (mask blocked)) (encodedEdge packed) = true)
    (size : edits.length = targets.size)
    (reserves : edits.zipIdx.all (fun (patch, i) => Matching.patchCheck
      (2 * targets.size) k (2 * i) (owner inverse) (vacant 0 (mask blocked))
      (encodedEdge packed) patch) = true) :
    Certified blocked k := by
  refine ⟨targets, complete, ?_⟩
  intro root _
  have lt : root.val / 2 < targets.size := by have := root.isLt; omega
  let restricted := root.val / 2
  have edge_eq (j : Nat) (hj : j / 2 < targets.size) (p : Point) :
      encodedEdge packed j p = onTarget targets j p := by
    have same := beq_iff_eq.mp (List.all_eq_true.mp packedAgrees (j / 2) (List.mem_range.mpr hj))
    have bits := congrArg (fun m : Nat => m.testBit p.val) same
    simpa only [encodedEdge, onTarget, Nat.testBit_and, Nat.testBit_shiftRight,
      Nat.testBit_two_pow_sub_one, p.isLt, decide_true, Bool.and_true, Nat.add_comm] using bits
  have idx : restricted < edits.length := size.symm ▸ lt
  have member : (edits[restricted], restricted) ∈ edits.zipIdx :=
    List.mk_mem_zipIdx_iff_getElem?.mpr (getElem?_pos ..)
  have checks := List.all_eq_true.mp reserves _ member
  obtain ⟨f, inj, edge⟩ := Matching.assignment_of_patch _ _ _ _ _ baseline checks
  refine ⟨f, inj, fun x => ⟨(edge x).1, ?_⟩⟩
  obtain ⟨x, hx⟩ := x
  cases x with
  | inl i =>
    have small : i.val / 2 < targets.size := by have := i.isLt; omega
    change onTarget targets i.val (f ⟨Sum.inl i, hx⟩) = true
    rw [← edge_eq i.val small]
    exact (edge ⟨.inl i, hx⟩).2
  | inr i =>
    change onTarget targets root.val (f ⟨Sum.inr i, hx⟩) = true
    rw [← edge_eq root.val lt]
    have agrees : (2 * restricted) / 2 = root.val / 2 := by
      dsimp [restricted]
      omega
    simpa [encodedEdge, agrees] using (edge ⟨.inr i, hx⟩).2

theorem Certified.book {blocked a : List Point} {k : Nat} (h : Certified blocked k)
    (le : a.length ≤ k) (separate : ∀ p ∈ a, p ∉ blocked) :
    Book (@HasLine 7 3) (state a) (state blocked) := by
  obtain ⟨targets, complete, reserves⟩ := h
  have distinct : ((List.finRange 343).filter (vacant 0 (mask blocked))).Nodup :=
    (List.nodup_finRange _).filter _
  have assignment := reserves.delete (List.nodup_finRange _) distinct le
  apply Matching.book_of_matching (by decide) targets (mask a) (mask blocked) _ complete _ _ assignment
  · intro p h₁ h₂
    exact separate _ ((state_mem ..).mp h₁) ((state_mem ..).mp h₂)
  · intro p hp
    obtain ⟨initial, notUsed⟩ := Matching.mem_without.mp hp
    have old := (List.mem_filter.mp initial).2
    rw [Bitboard.vacant_iff (d := 3) (by decide)] at old ⊢
    refine ⟨fun owns => notUsed ?_, old.2⟩
    change state a (Bitboard.cell (by decide : 0 < 7) (d := 3) p) at owns
    simpa only [state_mem, Bitboard.index_cell] using owns

end TicTacToe.SevenCube
