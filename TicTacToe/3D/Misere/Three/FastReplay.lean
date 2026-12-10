module

public import TicTacToe.«3D».Misere.Three.PackedDependencies
public import TicTacToe.«3D».Misere.Three.MaskTransform

/-! Mask computations for reply verification. -/

@[expose] public section

namespace CubicMisere.Replay

open TicTacToe.Bitboard (bit put mask contains)
open TicTacToe.Ordinary (contains_bits)

/-- Cells outside the continuation are occupied or complete a first-player target. -/
def checkOmitted {P : Position} (p q : Fin P.size) (kept : Nat) : Bool :=
  let full := 2 ^ P.size - 1
  withMask (bit p ||| bit q ||| kept) fun covered =>
    contains covered full || contains (covered ||| forbiddenMoves P.size P.first (bit p)) full

private theorem checkOmitted_eq {P : Position} (p q : Fin P.size) (kept : Nat) :
    checkOmitted (P := P) p q kept =
      (List.finRange P.size).all (fun i =>
        i == p || i == q || kept.testBit i.val ||
          TicTacToe.Bitboard.hasLine P.first (bit p ||| bit i)) := by
  have point (i : Fin P.size) :
      (bit p ||| bit q ||| kept ||| forbiddenMoves P.size P.first (bit p)).testBit i.val =
        (i == p || i == q || kept.testBit i.val ||
          TicTacToe.Bitboard.hasLine P.first (bit p ||| bit i)) := by
    have last := Bool.eq_iff_iff.mpr (forbiddenMoves_bit i P.first (bit p))
    have compare (j : Fin P.size) : decide (j.val = i.val) = (i == j) := by
      apply Bool.eq_iff_iff.mpr
      constructor
      · intro h
        exact beq_iff_eq.mpr (Fin.ext (of_decide_eq_true h).symm)
      · intro h
        exact decide_eq_true_eq.mpr (congrArg Fin.val (beq_iff_eq.mp h)).symm
    rw [Nat.testBit_or, last]
    simp only [Nat.testBit_or, put, bit, Nat.testBit_two_pow, compare]
  have relevant (i : Nat) : (2 ^ P.size - 1 : Nat).testBit i = true ↔ i < P.size := by simp
  apply Bool.eq_iff_iff.mpr
  simp only [checkOmitted, withMask_eq, List.all_eq_true]
  constructor
  · intro checked i _
    rw [← point]
    rcases Bool.or_eq_true_iff.mp checked with separate | covered
    · have hit := contains_bits.mp separate i.val ((relevant _).mpr i.isLt)
      simp [Nat.testBit_or, hit]
    · exact contains_bits.mp covered i.val ((relevant _).mpr i.isLt)
  · intro full
    apply Bool.or_eq_true_iff.mpr
    right
    apply contains_bits.mpr
    intro j hj
    let i : Fin P.size := ⟨j, (relevant _).mp hj⟩
    exact (point i).trans (full i (List.mem_finRange _))

/-- Check the target maps after the retained cells have been validated. -/
def Reply.checkTargets {P : Position} (r : Reply P.size) (p : Fin P.size) (retained : Nat) : Bool :=
  (r.second.all fun t => t < 2 ^ r.keep.length) &&
    ((withMask (MaskTransform.forwardData P.size r.keep) fun forward =>
      r.first.all fun t =>
        withMask (bit p ||| MaskTransform.sparseMap P.size forward (transportMask r.keep) 3 t)
          (TicTacToe.Bitboard.hasLine P.first)) &&
     withMask retained fun kept =>
      (withMask (MaskTransform.inverseData r.keep.length r.keep 0) fun inverse =>
        P.second.all fun t => !contains (bit r.play ||| kept) t ||
          withMask (MaskTransform.sparseMap r.keep.length inverse (restrictMask r.keep) 3 t)
            (TicTacToe.Bitboard.hasLine r.second)) &&
      checkOmitted (P := P) p r.play kept)

def Reply.checkFast {P : Position} (r : Reply P.size) (p : Fin P.size) : Bool :=
  (r.play != p) &&
    (!TicTacToe.Bitboard.hasLine P.second (bit r.play) &&
    ((r.keep.all fun i => i != p && i != r.play) &&
      (decide r.keep.Nodup && r.checkTargets (P := P) p (mask r.keep))))

theorem Reply.checkFast_eq {P : Position} (r : Reply P.size) (p : Fin P.size) :
    r.checkFast (P := P) p = r.check (P := P) p := by
  simp only [Reply.checkFast, Reply.checkTargets, Reply.check, withMask_eq, checkOmitted_eq, TicTacToe.Bitboard.hasLine,
    MaskTransform.sparseForward, MaskTransform.sparseInverse]

def Link.checkFast {P : Position} (lookup : Nat → Option Position)
    (p : Fin P.size) (link : Link P.size) : Bool :=
  match lookup link.child with
  | none => false
  | some child => (link.keep.length == child.size) &&
      (link.reply child).checkFast (P := P) p

theorem Link.checkFast_eq {P : Position} (lookup : Nat → Option Position)
    (p : Fin P.size) (link : Link P.size) : link.checkFast (P := P) lookup p = link.check (P := P) lookup p := by
  cases h : lookup link.child <;> simp [Link.checkFast, Link.check, h, Reply.checkFast_eq]

def checkRowFast (lookup : Nat → Option Position) (P : Position)
    (links : List (Fin P.size × Link P.size)) : Bool :=
  withMask (forbiddenMoves P.size P.first 0) fun poison =>
    (List.finRange P.size).all fun p =>
      poison.testBit p.val ||
        match links.find? (fun pair => pair.1 == p) with
        | none => false
        | some pair => pair.2.checkFast (P := P) lookup p

theorem checkRowFast_eq (lookup : Nat → Option Position) (P : Position)
    (links : List (Fin P.size × Link P.size)) : checkRowFast lookup P links = checkRow lookup P links := by
  simp only [checkRowFast, checkRow, withMask_eq]
  apply List.all_congr rfl
  intro p
  have poison := Bool.eq_iff_iff.mpr (forbiddenMoves_bit p P.first 0)
  simp only [put, Nat.zero_or] at poison
  rw [poison]
  cases links.find? (fun pair => pair.1 == p) <;> simp [Link.checkFast_eq]

def ProofGroup.checkFast (group : ProofGroup) : Bool :=
  (List.range group.count).all fun i => (group.rows i).any fun row =>
    match row.step with
    | .replies links => checkRowFast group.positions row.position links
    | _ => group.checkRow i row

theorem ProofGroup.checkedFast {group : ProofGroup} (checked : group.checkFast = true) :
    group.check = true := by
  have eq : group.checkFast = group.check := by
    unfold ProofGroup.checkFast ProofGroup.check
    apply List.all_congr rfl
    intro i
    cases found : group.rows i with
    | none => simp
    | some row =>
      obtain ⟨position, step⟩ := row
      cases step <;> simp [ProofGroup.checkRow, checkRowFast_eq]
  exact eq.symm.trans checked

end CubicMisere.Replay
