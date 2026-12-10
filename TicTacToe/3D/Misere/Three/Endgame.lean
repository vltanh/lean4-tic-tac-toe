module

public import TicTacToe.«3D».Misere.Three.Replay
import all Init.Data.Nat.Power2.Basic

/-! Direct search over the free cells of a represented misère position. -/

@[expose] public section

namespace CubicMisere.Replay

open TicTacToe.Bitboard (bit contains put)
open TicTacToe.LocalFamilies (marked)
open TicTacToe.Ordinary (contains_bits)

def missing (m target : Nat) : Nat := target ^^^ (target &&& m)

theorem missing_bit (m target i : Nat) :
    (missing m target).testBit i = (target.testBit i && !m.testBit i) := by
  rw [missing, Nat.testBit_xor, Nat.testBit_and]
  cases target.testBit i <;> cases m.testBit i <;> rfl

private theorem completes_iff {m target : Nat} (p : Fin size) :
    contains (put m p) target = true ↔ missing m target = 0 ∨ missing m target = bit p := by
  rw [contains_bits]
  constructor
  · intro covers
    have needed (i : Nat) (h : (missing m target).testBit i = true) : i = p.val := by
      rw [missing_bit, Bool.and_eq_true] at h
      have off : m.testBit i = false := by
        cases eq : m.testBit i <;> simp_all
      have owned := covers i h.1
      rw [put, Nat.testBit_or, off, Bool.false_or, bit, Nat.testBit_two_pow, decide_eq_true_eq] at owned
      exact owned.symm
    cases hit : (missing m target).testBit p.val
    · left
      apply Nat.eq_of_testBit_eq
      intro i
      cases h : (missing m target).testBit i
      · simp
      · have eq := needed i h
        simp [eq, hit] at h
    · right
      apply Nat.eq_of_testBit_eq
      intro i
      by_cases eq : i = p.val
      · simp [eq, hit, bit]
      · have h : (missing m target).testBit i = false :=
          Bool.eq_false_iff.mpr fun on => eq (needed i on)
        simp [h, bit, Ne.symm eq]
  · intro h i targetBit
    by_cases owned : m.testBit i = true
    · simp [put, owned]
    · have on : (missing m target).testBit i = true := by
        simp [missing_bit, targetBit, Bool.eq_false_iff.mpr owned]
      rcases h with zero | one
      · simp [zero] at on
      · simp [put, ← one, on]

/-- Mark the cells that would complete this target. If it is already complete, every cell is
    forbidden. -/
def forbiddenTarget (size m target : Nat) : Nat :=
  let d := missing m target
  if d = 0 then 2 ^ size - 1 else if d &&& (d - 1) = 0 then d else 0

private theorem forbiddenTarget_bit (p : Fin size) (m target : Nat) :
    (forbiddenTarget size m target).testBit p.val = true ↔
      contains (put m p) target = true := by
  rw [completes_iff]
  unfold forbiddenTarget
  dsimp only
  split
  · rename_i h
    simp [h, p.isLt]
  · rename_i nonzero
    simp only [nonzero, false_or]
    split
    · rename_i single
      have power := (Nat.and_sub_one_eq_zero_iff_isPowerOfTwo nonzero).mp single
      change ∃ i : Nat, missing m target = 2 ^ i at power
      obtain ⟨i, hi⟩ := power
      rw [hi, bit, Nat.testBit_two_pow, decide_eq_true_eq]
      refine ⟨fun h => by rw [h], fun h => ?_⟩
      have atP := congrArg (fun n : Nat => n.testBit p.val) h
      simpa only [Nat.testBit_two_pow, decide_eq_true_eq] using atP.trans
        (show (2 ^ p.val : Nat).testBit p.val = true by simp)
    · rename_i notSingle
      constructor
      · simp
      · intro d
        have single : (missing m target).isPowerOfTwo := by
          change ∃ i : Nat, missing m target = 2 ^ i
          exact ⟨p.val, d⟩
        exact False.elim (notSingle ((Nat.and_sub_one_eq_zero_iff_isPowerOfTwo nonzero).mpr single))

def forbiddenMoves (size : Nat) (family : List Nat) (m : Nat) : Nat :=
  family.foldr (fun target acc => forbiddenTarget size m target ||| acc) 0

theorem forbiddenMoves_bit (p : Fin size) (family : List Nat) (m : Nat) :
    (forbiddenMoves size family m).testBit p.val = true ↔
      TicTacToe.Bitboard.hasLine family (put m p) = true := by
  induction family with
  | nil => simp [forbiddenMoves, TicTacToe.Bitboard.hasLine]
  | cons t ts ih =>
    simp only [forbiddenMoves, List.foldr_cons, Nat.testBit_or, Bool.or_eq_true,
      TicTacToe.Bitboard.hasLine, List.any_cons] at *
    exact or_congr (forbiddenTarget_bit p m t) ih

def safeMoves (size : Nat) (family : List Nat) (a b : Nat) : Nat :=
  let full := 2 ^ size - 1
  full ^^^ (full &&& (a ||| b ||| forbiddenMoves size family a))

theorem safeMoves_bit (p : Fin size) (family : List Nat) (a b : Nat) :
    (safeMoves size family a b).testBit p.val = true ↔
      (a.testBit p.val = false ∧ b.testBit p.val = false) ∧
        TicTacToe.Bitboard.hasLine family (put a p) = false := by
  have fog := forbiddenMoves_bit p family a
  have eq := Bool.eq_iff_iff.mpr fog
  unfold safeMoves
  simp only [Nat.testBit_xor, Nat.testBit_and, Nat.testBit_or, Nat.testBit_two_pow_sub_one,
    p.isLt, decide_true, Bool.true_and, eq]
  cases a.testBit p.val <;> cases b.testBit p.val <;>
    cases TicTacToe.Bitboard.hasLine family (put a p) <;> decide

/-- Evaluate the mask before using it in the move tests. -/
def withMask (mask : Nat) (use : Nat → α) : α :=
  match mask with
  | 0 => use 0
  | n + 1 => use (n + 1)

@[simp] theorem withMask_eq (mask : Nat) (use : Nat → α) :
    withMask mask use = use mask := by
  cases mask <;> rfl

/-- Direct endgame search. One round tests every safe first move for a safe reply, then
    recurses with both marks recorded. At zero fuel it only checks immediate losses. -/
def checkEndgame (P : Position) : Nat → Nat → Nat → Bool
  | 0, a, b => safeMoves P.size P.first a b == 0
  | fuel + 1, a, b =>
    withMask (safeMoves P.size P.first a b) fun first =>
      first == 0 || withMask (safeMoves P.size P.second b a) fun second =>
        (List.finRange P.size).all fun p =>
          !first.testBit p.val ||
            (List.finRange P.size).any fun q =>
              q != p && second.testBit q.val && checkEndgame P fuel (put a p) (put b q)

private theorem extend_put (a : Marks) (f : Fin size → Cell) (m : Nat) (p : Fin size) :
    extend a f (marked (put m p)) = insert (extend a f (marked m)) (f p) := by
  funext q
  apply propext
  simp only [extend, marked, put, bit, Nat.testBit_or, Nat.testBit_two_pow, Bool.or_eq_true,
    decide_eq_true_eq, insert]
  constructor
  · rintro (h | ⟨i, eq, owned | same⟩)
    · exact .inr (.inl h)
    · exact .inr (.inr ⟨i, eq, owned⟩)
    · cases Fin.ext same
      exact .inl eq.symm
  · rintro (rfl | h | ⟨i, eq, owned⟩)
    · exact .inr ⟨p, rfl, .inr rfl⟩
    · exact .inl h
    · exact .inr ⟨i, eq, .inl owned⟩

private theorem endgame_cut {P : Position} {a b : Marks} (board : Represents P a b)
    (fuel x y : Nat) (checked : checkEndgame P fuel x y = true)
    (safeX : ¬ hasLine (extend a board.cell (marked x)))
    (safeY : ¬ hasLine (extend b board.cell (marked y))) :
    Outcome false (extend a board.cell (marked x)) (extend b board.cell (marked y)) := by
  have cover (x y : Nat) {p : Fin P.size} (freeP : free (extend a board.cell (marked x))
      (extend b board.cell (marked y)) (board.cell p))
      (safeP : ¬ hasLine (insert (extend a board.cell (marked x)) (board.cell p))) :
      (safeMoves P.size P.first x y).testBit p.val = true := by
    apply (safeMoves_bit p P.first x y).mpr
    refine ⟨⟨Bool.eq_false_iff.mpr (fun h => freeP.1 (.inr ⟨p, rfl, h⟩)),
      Bool.eq_false_iff.mpr (fun h => freeP.2 (.inr ⟨p, rfl, h⟩))⟩, ?_⟩
    apply Bool.eq_false_iff.mpr
    intro hit
    obtain ⟨t, ht, full⟩ := List.any_eq_true.mp hit
    exact safeP (extend_put a board.cell x p ▸
      board.firstLine _ ⟨t, ht, fun i hi => contains_bits.mp full i.val hi⟩)
  have omitted (x y : Nat) (q : Cell) (hq : free (extend a board.cell (marked x))
      (extend b board.cell (marked y)) q) (absent : ∀ i, board.cell i ≠ q) :
      hasLine (insert (extend a board.cell (marked x)) q) :=
    line_mono (fun _ h => h.elim Or.inl fun hx => .inr (.inl hx))
      (board.omitted q ⟨fun h => hq.1 (.inl h), fun h => hq.2 (.inl h)⟩ absent)
  induction fuel generalizing x y with
  | zero =>
    apply Outcome.lose (spaceRemains safeX safeY)
    intro q hq safeQ
    classical
    by_cases image : ∃ p, board.cell p = q
    · obtain ⟨p, rfl⟩ := image
      have canPlay := cover x y hq safeQ
      change (safeMoves P.size P.first x y == 0) = true at checked
      simp [beq_iff_eq.mp checked] at canPlay
    · exact False.elim (safeQ (omitted x y q hq (fun p same => image ⟨p, same⟩)))
  | succ fuel ih =>
    apply Outcome.lose (spaceRemains safeX safeY)
    intro point freePoint safePoint
    classical
    by_cases image : ∃ p, board.cell p = point
    · obtain ⟨p, rfl⟩ := image
      have canPlay := cover x y freePoint safePoint
      simp only [checkEndgame, withMask_eq] at checked
      rcases Bool.or_eq_true_iff.mp checked with noChoice | replies
      · simp [beq_iff_eq.mp noChoice] at canPlay
      have reply := List.all_eq_true.mp replies p (List.mem_finRange p)
      simp only [canPlay, Bool.not_true, Bool.false_or] at reply
      obtain ⟨q, _, hq⟩ := List.any_eq_true.mp reply
      obtain ⟨chosen, continues⟩ := Bool.and_eq_true_iff.mp hq
      obtain ⟨diff, safeOther⟩ := Bool.and_eq_true_iff.mp chosen
      have different : q ≠ p := by simpa using diff
      obtain ⟨⟨freeY, freeX⟩, safeB⟩ := (safeMoves_bit q P.second y x).mp safeOther
      have legal : free (extend b board.cell (marked y))
          (insert (extend a board.cell (marked x)) (board.cell p)) (board.cell q) := by
        refine ⟨?_, ?_⟩
        · rintro (own | ⟨j, same, owns⟩)
          · exact (board.vacant q).2 own
          · exact Bool.false_ne_true (freeY.symm.trans (board.injective same ▸ owns))
        · rintro (same | own | ⟨j, same, owns⟩)
          · exact different (board.injective same)
          · exact (board.vacant q).1 own
          · exact Bool.false_ne_true (freeX.symm.trans (board.injective same ▸ owns))
      have nextSafe : ¬ hasLine (extend b board.cell (marked (put y q))) := by
        intro h
        have target := (win_marked board.bounded).mp (board.secondLine _ h)
        exact Bool.false_ne_true (safeB.symm.trans target)
      have tail := ih (put x p) (put y q) continues
        (by simpa only [extend_put] using safePoint) nextSafe
      rw [extend_put, extend_put] at tail
      exact Outcome.win (board.cell q) legal (by simpa only [extend_put] using nextSafe) tail
    · exact False.elim (safePoint (omitted x y point freePoint (fun p same => image ⟨p, same⟩)))

private theorem extend_zero (a : Marks) (f : Fin size → Cell) : extend a f (marked 0) = a := by
  funext q
  apply propext
  simp [extend, marked]

theorem checkedEndgame (P : Position) (fuel : Nat) (verified : checkEndgame P fuel 0 0 = true) :
    Certified P := by
  intro a b board
  simpa only [extend_zero] using endgame_cut board fuel 0 0 verified
    (by simpa only [extend_zero] using board.firstSafe)
    (by simpa only [extend_zero] using board.secondSafe)

end CubicMisere.Replay
