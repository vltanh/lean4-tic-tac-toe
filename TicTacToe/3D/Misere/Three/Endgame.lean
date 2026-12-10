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

/-- Search one round at a time, with a mask of permitted replies and a test for a direct
    defense. At zero fuel only immediate losses are accepted. -/
def searchEndgame (P : Position) (reply : Nat → Nat → Nat)
    (finish : Nat → Nat → Nat → Nat → Bool) : Nat → Nat → Nat → Bool
  | 0, a, b => safeMoves P.size P.first a b == 0
  | fuel + 1, a, b =>
    withMask (safeMoves P.size P.first a b) fun first =>
      first == 0 || withMask (reply a b) fun second =>
        finish a b first second || (List.finRange P.size).all fun p =>
          !first.testBit p.val || (List.finRange P.size).any fun q =>
            q != p && second.testBit q.val && searchEndgame P reply finish fuel (put a p) (put b q)

abbrev checkEndgame (P : Position) : Nat → Nat → Nat → Bool :=
  searchEndgame P (fun a b => safeMoves P.size P.second b a) (fun _ _ _ _ => false)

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

theorem representedMove {P : Position} {a b : Marks} (board : Represents P a b)
    (x y : Nat) {point : Cell} (vacant : free (extend a board.cell (marked x))
      (extend b board.cell (marked y)) point)
    (safe : ¬ hasLine (insert (extend a board.cell (marked x)) point)) :
    ∃ p : Fin P.size, board.cell p = point ∧ (safeMoves P.size P.first x y).testBit p.val = true := by
  classical
  by_cases image : ∃ p, board.cell p = point
  · obtain ⟨p, rfl⟩ := image
    refine ⟨p, rfl, (safeMoves_bit p P.first x y).mpr ?_⟩
    refine ⟨⟨Bool.eq_false_iff.mpr (fun h => vacant.1 (.inr ⟨p, rfl, h⟩)),
      Bool.eq_false_iff.mpr (fun h => vacant.2 (.inr ⟨p, rfl, h⟩))⟩, ?_⟩
    apply Bool.eq_false_iff.mpr
    intro hit
    obtain ⟨t, ht, full⟩ := List.any_eq_true.mp hit
    exact safe (extend_put a board.cell x p ▸
      board.firstLine _ ⟨t, ht, fun i hi => contains_bits.mp full i.val hi⟩)
  · have omitted := board.omitted point
        ⟨fun h => vacant.1 (.inl h), fun h => vacant.2 (.inl h)⟩ (fun p same => image ⟨p, same⟩)
    exact False.elim (safe (line_mono (fun _ h => h.elim Or.inl fun hx => .inr (.inl hx)) omitted))

private theorem endgame_cut {P : Position} {a b : Marks} (board : Represents P a b)
    (reply : Nat → Nat → Nat) (finish : Nat → Nat → Nat → Nat → Bool)
    (admissible : ∀ x y (q : Fin P.size), (reply x y).testBit q.val = true →
      (safeMoves P.size P.second y x).testBit q.val = true)
    (terminal : ∀ x y, ¬ hasLine (extend a board.cell (marked x)) →
      ¬ hasLine (extend b board.cell (marked y)) →
      finish x y (safeMoves P.size P.first x y) (reply x y) = true →
      Outcome false (extend a board.cell (marked x)) (extend b board.cell (marked y)))
    (fuel x y : Nat) (checked : searchEndgame P reply finish fuel x y = true)
    (safeX : ¬ hasLine (extend a board.cell (marked x)))
    (safeY : ¬ hasLine (extend b board.cell (marked y))) :
    Outcome false (extend a board.cell (marked x)) (extend b board.cell (marked y)) := by
  have immediate (x y : Nat) (hx : ¬ hasLine (extend a board.cell (marked x)))
      (hy : ¬ hasLine (extend b board.cell (marked y)))
      (noChoice : safeMoves P.size P.first x y == 0) :
      Outcome false (extend a board.cell (marked x)) (extend b board.cell (marked y)) := by
    apply Outcome.lose (spaceRemains hx hy)
    intro point vacant safe
    obtain ⟨p, _, yes⟩ := representedMove board x y vacant safe
    simp [beq_iff_eq.mp noChoice] at yes
  induction fuel generalizing x y with
  | zero => exact immediate x y safeX safeY checked
  | succ fuel ih =>
    simp only [searchEndgame, withMask_eq] at checked
    rcases Bool.or_eq_true_iff.mp checked with noChoice | next
    · exact immediate x y safeX safeY noChoice
    rcases Bool.or_eq_true_iff.mp next with done | replies
    · exact terminal x y safeX safeY done
    apply Outcome.lose (spaceRemains safeX safeY)
    intro point freePoint safePoint
    obtain ⟨p, rfl, canPlay⟩ := representedMove board x y freePoint safePoint
    have hasReply := List.all_eq_true.mp replies p (List.mem_finRange p)
    simp only [canPlay, Bool.not_true, Bool.false_or] at hasReply
    obtain ⟨q, _, hq⟩ := List.any_eq_true.mp hasReply
    obtain ⟨chosen, continues⟩ := Bool.and_eq_true_iff.mp hq
    obtain ⟨diff, replyBit⟩ := Bool.and_eq_true_iff.mp chosen
    have different : q ≠ p := by simpa using diff
    obtain ⟨⟨freeY, freeX⟩, safeB⟩ := (safeMoves_bit q P.second y x).mp (admissible x y q replyBit)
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

private theorem extend_zero (a : Marks) (f : Fin size → Cell) : extend a f (marked 0) = a := by
  funext q
  apply propext
  simp [extend, marked]

theorem verifyEndgameSearch {P : Position} {a b : Marks} (board : Represents P a b)
    (reply : Nat → Nat → Nat) (finish : Nat → Nat → Nat → Nat → Bool)
    (admissible : ∀ x y (q : Fin P.size), (reply x y).testBit q.val = true →
      (safeMoves P.size P.second y x).testBit q.val = true)
    (terminal : ∀ x y, ¬ hasLine (extend a board.cell (marked x)) →
      ¬ hasLine (extend b board.cell (marked y)) →
      finish x y (safeMoves P.size P.first x y) (reply x y) = true →
      Outcome false (extend a board.cell (marked x)) (extend b board.cell (marked y)))
    (fuel : Nat) (verified : searchEndgame P reply finish fuel 0 0 = true) : Outcome false a b := by
  simpa only [extend_zero] using endgame_cut board reply finish admissible terminal fuel 0 0 verified
    (by simpa only [extend_zero] using board.firstSafe)
    (by simpa only [extend_zero] using board.secondSafe)

theorem checkedEndgame (P : Position) (fuel : Nat) (verified : checkEndgame P fuel 0 0 = true) :
    Certified P := by
  intro a b board
  exact verifyEndgameSearch board _ _ (fun _ _ _ h => h) (by simp) fuel verified

end CubicMisere.Replay
