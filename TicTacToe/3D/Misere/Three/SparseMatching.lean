module

public import TicTacToe.«3D».Misere.Three.Endgame
public import TicTacToe.«3D».Misere.Three.Matching

/-! Sparse enumeration of the cells in a matching target. -/

@[expose] public section

namespace CubicMisere.Replay

open TicTacToe.Bitboard (mask)

/-- Read the highest set bits directly and use the ordinary enumeration after the fuel expires. -/
def sparseTargetCells (size : Nat) : Nat → Nat → List (Fin size)
  | 0, target => targetCells size target
  | _ + 1, 0 => []
  | fuel + 1, t + 1 =>
    withMask (t + 1).log2 fun top =>
      if inside : top < size then
        ⟨top, inside⟩ :: withMask ((t + 1) ^^^ (1 <<< top)) (sparseTargetCells size fuel)
      else targetCells size (t + 1)

private theorem targetCells_spec (size target : Nat) :
    (targetCells size target).Nodup ∧
      ∀ p : Fin size, p ∈ targetCells size target ↔ target.testBit p.val = true := by
  exact ⟨(List.nodup_finRange size).sublist List.filter_sublist, fun p => by simp [targetCells]⟩

private theorem sparseTargetCells_spec (size fuel target : Nat) :
    (sparseTargetCells size fuel target).Nodup ∧
      ∀ p : Fin size, p ∈ sparseTargetCells size fuel target ↔ target.testBit p.val = true := by
  induction fuel generalizing target with
  | zero => exact targetCells_spec size target
  | succ fuel ih =>
    cases target with
    | zero => simp [sparseTargetCells]
    | succ t =>
      simp only [sparseTargetCells, withMask_eq]
      split
      · rename_i inside
        let top := (t + 1).log2
        let point : Fin size := ⟨top, inside⟩
        let rest := (t + 1) ^^^ (1 <<< top)
        obtain ⟨unique, occurs⟩ := ih rest
        have topSet : (t + 1 : Nat).testBit top = true := Nat.testBit_log2 (by omega)
        have topRemoved : rest.testBit top = false := by
          simp [rest, Nat.testBit_xor, Nat.shiftLeft_eq, topSet]
        have below (p : Fin size) (ne : p ≠ point) :
            rest.testBit p.val = (t + 1 : Nat).testBit p.val := by
          have unequal : top ≠ p.val := fun eq => ne (Fin.ext eq.symm)
          simp [rest, Nat.testBit_xor, Nat.shiftLeft_eq, unequal]
        constructor
        · exact List.nodup_cons.mpr ⟨fun present =>
              Bool.false_ne_true (topRemoved.symm.trans ((occurs point).mp present)), unique⟩
        · intro p
          change p ∈ point :: sparseTargetCells size fuel rest ↔ (t + 1 : Nat).testBit p.val = true
          by_cases h : p = point
          · subst p
            simp [point, topSet]
          · simp [List.mem_cons, h, occurs, below p h]
      · exact targetCells_spec size (t + 1)

theorem sparseTargetCells_perm (size fuel target : Nat) :
    (sparseTargetCells size fuel target).Perm (targetCells size target) := by
  obtain ⟨unique, occurs⟩ := sparseTargetCells_spec size fuel target
  obtain ⟨oldUnique, oldOccurs⟩ := targetCells_spec size target
  exact (List.perm_ext_iff_of_nodup unique oldUnique).mpr fun p => (occurs p).trans (oldOccurs p).symm

def matchingTargetFast (P : Position) (mate : Mates P.size) (t : Nat) : Bool :=
  let cells := sparseTargetCells P.size 3 t
  (cells.any fun p =>
    match mate p with
    | none => true
    | some q => t.testBit q.val) ||
    withMask (mask (cells.filterMap mate)) (TicTacToe.Bitboard.hasLine P.first)

theorem matchingTargetFast_eq (P : Position) (mate : Mates P.size) (t : Nat) :
    matchingTargetFast P mate t = matchingTarget P mate t := by
  have h := sparseTargetCells_perm P.size 3 t
  have sameMask : mask ((sparseTargetCells P.size 3 t).filterMap mate) =
      mask ((targetCells P.size t).filterMap mate) := by
    apply Nat.eq_of_testBit_eq
    intro i
    apply Bool.eq_iff_iff.mpr
    simp only [TicTacToe.Bitboard.mask_bit, (h.filterMap mate).mem_iff]
  simp only [matchingTargetFast, matchingTarget, withMask_eq, h.any_eq, sameMask]
  rfl

def checkMatchingFast (P : Position) (mate : Mates P.size) : Bool :=
  (List.finRange P.size).all (matchingCell P mate) && P.second.all (matchingTargetFast P mate)

theorem checkMatchingFast_eq (P : Position) (mate : Mates P.size) :
    checkMatchingFast P mate = checkMatching P mate := by
  simp only [checkMatchingFast, checkMatching]
  congr 1
  apply List.all_congr rfl
  intro target
  exact matchingTargetFast_eq _ _ target

end CubicMisere.Replay
