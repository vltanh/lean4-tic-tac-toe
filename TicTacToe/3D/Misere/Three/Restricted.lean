module

public import TicTacToe.«3D».Misere.Three.Reserve
public import TicTacToe.«3D».Misere.Three.EndgameCache

/-! Endgame search when the second player confines their moves to a line-free reserve. -/

@[expose] public section

namespace CubicMisere.Replay

open TicTacToe.Bitboard (bit put contains)
open TicTacToe.LocalFamilies (marked)
open TicTacToe.Ordinary (contains_bits)

def restrictedReplies (size reserve x y : Nat) : Nat :=
  if contains reserve y then
    let allowed := reserve &&& (2 ^ size - 1)
    missing (x ||| y) allowed
  else 0

private theorem restrictedReply_bits (reserve x y : Nat) (p : Fin size)
    (legal : (restrictedReplies size reserve x y).testBit p.val = true) :
    contains reserve y = true ∧ reserve.testBit p.val = true ∧
      x.testBit p.val = false ∧ y.testBit p.val = false := by
  by_cases kept : contains reserve y = true
  · refine ⟨kept, ?_⟩
    simpa only [restrictedReplies, kept, ite_true, missing_bit, Nat.testBit_and,
      Nat.testBit_two_pow_sub_one, p.isLt, decide_true, Bool.and_true, Nat.testBit_or,
      Bool.not_or, Bool.and_eq_true_iff, Bool.not_eq_true'] using legal
  · simp [restrictedReplies, kept] at legal

def stockBudget (size reserve _firstMarks secondMarks first second : Nat) : Bool :=
  contains reserve secondMarks &&
    let rest := cellsOfMask size second
    decide (availableCost rest first ≤ rest.length)

private theorem restrictedReply_safe {P : Position} {reserve : Nat}
    (safe : TicTacToe.Bitboard.hasLine P.second reserve = false)
    (x y : Nat) (p : Fin P.size)
    (legal : (restrictedReplies P.size reserve x y).testBit p.val = true) :
    (safeMoves P.size P.second y x).testBit p.val = true := by
  obtain ⟨kept, inReserve, freeX, freeY⟩ := restrictedReply_bits reserve x y p legal
  refine (safeMoves_bit p P.second y x).mpr ⟨⟨freeY, freeX⟩, Bool.eq_false_iff.mpr ?_⟩
  intro hit
  obtain ⟨t, ht, full⟩ := List.any_eq_true.mp hit
  have included : contains reserve t = true := by
    apply contains_bits.mpr
    intro i hi
    have held := contains_bits.mp full i hi
    rw [put, Nat.testBit_or, Bool.or_eq_true] at held
    rcases held with old | current
    · exact contains_bits.mp kept i old
    · have eq : p.val = i := by simpa only [bit, Nat.testBit_two_pow, decide_eq_true_eq] using current
      exact eq ▸ inReserve
  exact Bool.false_ne_true (safe.symm.trans (List.any_eq_true.mpr ⟨t, ht, included⟩))

private theorem stockBudget_sound {P : Position} {a b : Marks} (board : Represents P a b)
    {reserve : Nat} (safe : TicTacToe.Bitboard.hasLine P.second reserve = false)
    (x y : Nat) (safeX : ¬ hasLine (extend a board.cell (marked x)))
    (checked : stockBudget P.size reserve x y (safeMoves P.size P.first x y)
      (restrictedReplies P.size reserve x y) = true) :
    Outcome false (extend a board.cell (marked x)) (extend b board.cell (marked y)) := by
  let remaining := cellsOfMask P.size (restrictedReplies P.size reserve x y)
  obtain ⟨kept, room⟩ := Bool.and_eq_true_iff.mp checked
  have bound : availableCost remaining (safeMoves P.size P.first x y) ≤ remaining.length :=
    of_decide_eq_true room
  have info (p : Fin P.size) (hp : p ∈ remaining) :
      reserve.testBit p.val = true ∧ x.testBit p.val = false ∧ y.testBit p.val = false :=
    (restrictedReply_bits reserve x y p (List.mem_filter.mp hp).2).2
  have distinct : remaining.Nodup := List.Nodup.sublist List.filter_sublist (List.nodup_finRange _)
  have vacant (p : Fin P.size) (hp : p ∈ remaining) :
      free (extend a board.cell (marked x)) (extend b board.cell (marked y)) (board.cell p) := by
    obtain ⟨_, freeX, freeY⟩ := info p hp
    have freeMark (m : Marks) (mask : Nat) (freeBase : ¬ m (board.cell p))
        (off : mask.testBit p.val = false) :
        ¬ extend m board.cell (marked mask) (board.cell p) := by
      rintro (owns | ⟨i, eq, hit⟩)
      · exact freeBase owns
      · exact Bool.false_ne_true (off.symm.trans (board.injective eq ▸ hit))
    exact ⟨freeMark a x (board.vacant p).1 freeX, freeMark b y (board.vacant p).2 freeY⟩
  refine reservedPlay board.cell board.injective remaining distinct vacant safeX
    (fun p => (safeMoves P.size P.first x y).testBit p.val = true)
    (fun _ => representedMove board x y) ?_ ?_
  · intro line
    have extendSafe : hasLine (extend b board.cell (marked reserve)) := by
      apply line_mono ?_ line
      rintro q ((own | ⟨i, eq, old⟩) | ⟨i, eq, next⟩)
      · exact .inl own
      · exact .inr ⟨i, eq, contains_bits.mp kept i.val old⟩
      · exact .inr ⟨i, eq, (info i next).1⟩
    have hit := (win_marked board.bounded).mp (board.secondLine _ extendSafe)
    exact Bool.false_ne_true (safe.symm.trans hit)
  · intro xs unique allowed _
    exact Nat.le_trans (cost_le_availableCost distinct unique allowed) bound

/-- Search within the fixed reserve. When it has enough capacity for every safe first
    choice, the weighted reserve strategy finishes the defense. -/
def checkRestricted (P : Position) (reserve fuel x y : Nat) : Bool :=
  let replies := restrictedReplies P.size reserve
  let finish := stockBudget P.size reserve
  if P.size ≤ 13 then searchEndgame P replies finish fuel x y
  else (EndgameCache.searchUsing P replies finish (2 * P.size) fuel x y .empty).1

theorem checkedRestricted (P : Position) (reserve fuel : Nat)
    (safe : TicTacToe.Bitboard.hasLine P.second reserve = false)
    (search : checkRestricted P reserve fuel 0 0 = true) : Certified P := by
  intro a b board
  have verified : searchEndgame P (restrictedReplies P.size reserve) (stockBudget P.size reserve)
      fuel 0 0 = true := by
    by_cases small : P.size ≤ 13
    · simpa [checkRestricted, small] using search
    · have memo := (EndgameCache.searchUsing_sound P (restrictedReplies P.size reserve)
        (stockBudget P.size reserve) (2 * P.size) fuel 0 0 .empty True.intro).1
      exact memo.symm.trans (by simpa [checkRestricted, small] using search)
  exact verifyEndgameSearch board _ _ (restrictedReply_safe safe)
    (fun x y ha _ => stockBudget_sound board safe x y ha) fuel verified

end CubicMisere.Replay
