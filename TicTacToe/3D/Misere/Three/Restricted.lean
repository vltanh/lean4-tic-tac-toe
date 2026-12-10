module

public import TicTacToe.«3D».Misere.Three.Endgame

/-! Endgame search when the second player confines their moves to a line-free set. -/

@[expose] public section

namespace CubicMisere.Replay

open TicTacToe.Bitboard (bit put contains)
open TicTacToe.LocalFamilies (Win marked)

abbrev restrictDefender (P : Position) (reserve : Nat) : Position :=
  ⟨P.size, P.first, ((List.finRange P.size).filter fun p => !reserve.testBit p.val).map bit⟩

private def restricted_representation {P : Position} {a b : Marks}
    (board : Represents P a b) (reserve : Nat)
    (safe : TicTacToe.Bitboard.hasLine P.second reserve = false) :
    Represents (restrictDefender P reserve) a b where
  cell := board.cell
  injective := board.injective
  vacant := board.vacant
  omitted := board.omitted
  firstLine := board.firstLine
  secondLine := by
    intro owned line
    classical
    by_cases outside : ∃ p, owned p ∧ reserve.testBit p.val = false
    · obtain ⟨p, hasP, excluded⟩ := outside
      refine ⟨bit p, List.mem_map.mpr ⟨p, List.mem_filter.mpr ⟨List.mem_finRange _, ?_⟩, rfl⟩, ?_⟩
      · simp [excluded]
      · intro i hi
        have eq : p = i := Fin.ext (by simpa only [bit, Nat.testBit_two_pow, decide_eq_true_eq] using hi)
        exact eq ▸ hasP
    · obtain ⟨t, ht, owns⟩ := board.secondLine owned line
      have win : Win (size := P.size) P.second (marked reserve) := by
        refine ⟨t, ht, fun p hp => ?_⟩
        cases off : reserve.testBit p.val
        · exact False.elim (outside ⟨p, owns p hp, off⟩)
        · exact off
      have hit := (win_marked board.bounded).mp win
      simp [safe] at hit
  bounded := by
    intro target h
    obtain ⟨p, _, rfl⟩ := List.mem_map.mp h
    exact Nat.pow_lt_pow_right (by decide) p.isLt
  firstSafe := board.firstSafe
  secondSafe := board.secondSafe

private theorem restricted_line {P : Position} (reserve : Nat) (p : Fin P.size) (b : Nat)
    (kept : ∀ i : Fin P.size, b.testBit i.val = true → reserve.testBit i.val = true) :
    TicTacToe.Bitboard.hasLine (restrictDefender P reserve).second (put b p) =
      !reserve.testBit p.val := by
  apply Bool.eq_iff_iff.mpr
  rw [TicTacToe.Bitboard.hasLine, List.any_eq_true]
  constructor
  · rintro ⟨t, member, owns⟩
    obtain ⟨q, hq, rfl⟩ := List.mem_map.mp member
    have excluded := (List.mem_filter.mp hq).2
    have on : (put b p).testBit q.val = true :=
      TicTacToe.Ordinary.contains_bits.mp owns _ (by simp [bit])
    rw [put, Nat.testBit_or, Bool.or_eq_true] at on
    rcases on with prior | current
    · simp [kept q prior] at excluded
    · have same : p = q := Fin.ext (by simpa only [bit, Nat.testBit_two_pow, decide_eq_true_eq] using current)
      exact same.symm ▸ excluded
  · intro excluded
    refine ⟨bit p, List.mem_map.mpr ⟨p, List.mem_filter.mpr ⟨List.mem_finRange _, excluded⟩, rfl⟩, ?_⟩
    apply TicTacToe.Ordinary.contains_bits.mpr
    intro i on
    simp [put, on]

def unoccupiedReserve (size reserve a b : Nat) : Nat :=
  let allowed := reserve &&& (2 ^ size - 1)
  missing (a ||| b) allowed

private theorem unoccupied_eq {P : Position} (reserve a b : Nat)
    (kept : ∀ i : Fin P.size, b.testBit i.val = true → reserve.testBit i.val = true) :
    unoccupiedReserve P.size reserve a b = safeMoves P.size (restrictDefender P reserve).second b a := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases inside : i < P.size
  · let p : Fin P.size := ⟨i, inside⟩
    apply Bool.eq_iff_iff.mpr
    change (unoccupiedReserve P.size reserve a b).testBit p.val = true ↔
      (safeMoves P.size (restrictDefender P reserve).second b a).testBit p.val = true
    rw [safeMoves_bit, restricted_line reserve p b kept]
    simp only [unoccupiedReserve, missing_bit, Nat.testBit_or, Nat.testBit_and,
      Nat.testBit_two_pow_sub_one, p.isLt, decide_true, Bool.and_true]
    cases reserve.testBit p.val <;> cases a.testBit p.val <;> cases b.testBit p.val <;> decide
  · simp [unoccupiedReserve, missing_bit, safeMoves, inside]

/-- Search replies only within the fixed reserve. Subsequent moves inside the reserve are
    safe for the second player when the reserve contains no second-player target. -/
def checkRestricted (P : Position) (reserve : Nat) : Nat → Nat → Nat → Bool
  | 0, a, b => safeMoves P.size P.first a b == 0
  | fuel + 1, a, b =>
    withMask (safeMoves P.size P.first a b) fun first =>
      first == 0 || withMask (unoccupiedReserve P.size reserve a b) fun second =>
        (List.finRange P.size).all fun p =>
          !first.testBit p.val ||
            (List.finRange P.size).any fun q =>
              q != p && second.testBit q.val && checkRestricted P reserve fuel (put a p) (put b q)

private theorem restricted_search {P : Position} (reserve fuel a b : Nat)
    (kept : ∀ p : Fin P.size, b.testBit p.val = true → reserve.testBit p.val = true) :
    checkRestricted P reserve fuel a b = checkEndgame (restrictDefender P reserve) fuel a b := by
  induction fuel generalizing a b with
  | zero => rfl
  | succ fuel ih =>
    simp only [checkRestricted, checkEndgame, withMask_eq, unoccupied_eq reserve a b kept]
    apply congrArg (fun rest => (safeMoves P.size P.first a b == 0) || rest)
    apply List.all_congr rfl
    intro p
    apply congrArg (fun rest => (!(safeMoves P.size P.first a b).testBit p.val) || rest)
    apply List.any_congr rfl
    intro q
    let second := safeMoves P.size (restrictDefender P reserve).second b a
    by_cases canPlay : second.testBit q.val = true
    · have inReserve : reserve.testBit q.val = true := by
        have legal := ((safeMoves_bit q (restrictDefender P reserve).second b a).mp canPlay).2
        rw [restricted_line reserve q b kept] at legal
        cases h : reserve.testBit q.val <;> simp_all
      have keptNext (i : Fin P.size) (owned : (put b q).testBit i.val = true) :
          reserve.testBit i.val = true := by
        rw [put, Nat.testBit_or, Bool.or_eq_true] at owned
        rcases owned with old | new
        · exact kept i old
        · have same : q = i := Fin.ext (by simpa only [bit, Nat.testBit_two_pow, decide_eq_true_eq] using new)
          exact same ▸ inReserve
      rw [ih _ _ keptNext]
    · have off : second.testBit q.val = false := Bool.eq_false_iff.mpr canPlay
      change (q != p && second.testBit q.val && checkRestricted P reserve fuel (put a p) (put b q)) =
        (q != p && second.testBit q.val &&
          checkEndgame (restrictDefender P reserve) fuel (put a p) (put b q))
      simp [off]

theorem checkedRestricted (P : Position) (reserve fuel : Nat)
    (safe : TicTacToe.Bitboard.hasLine P.second reserve = false)
    (search : checkRestricted P reserve fuel 0 0 = true) : Certified P := by
  intro a b board
  have checked : checkEndgame (restrictDefender P reserve) fuel 0 0 = true := by
    rwa [← restricted_search reserve fuel 0 0 (by simp)]
  exact checkedEndgame (restrictDefender P reserve) fuel checked
    (restricted_representation board reserve safe)

end CubicMisere.Replay
