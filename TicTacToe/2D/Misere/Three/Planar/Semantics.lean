module

public import TicTacToe.«2D».Misere.Three.Planar

@[expose] public section

namespace Plane

/-- The marked cells represented by a bit mask. -/
def marks (board : Nat) (i : Fin 9) : Prop := board.testBit i.val = true

def mark (board : Fin 9 → Prop) (i : Fin 9) : Fin 9 → Prop :=
  fun j => j = i ∨ board j

def geometricLine (board : Fin 9 → Prop) : Prop :=
  ∃ target ∈ geometricMasks, ∀ j : Fin 9, target.testBit j.val = true → board j

/-- A player can force the stated threshold with the given number of empty cells.
    `strict = true` requires a win. A safe move exchanges the players and the
    complementary thresholds. -/
def Forces (misere : Bool) : Nat → Bool → (Fin 9 → Prop) → (Fin 9 → Prop) → Prop
  | 0, strict, _, _ => strict = false
  | k + 1, strict, a, b =>
    ∃ i, ¬ a i ∧ ¬ b i ∧
      ((geometricLine (mark a i) ∧ misere = false) ∨
        (¬ geometricLine (mark a i) ∧ ¬ Forces misere k (!strict) b (mark a i)))

private theorem mark_eq (a : Nat) (i : Fin 9) : marks (a ||| 2 ^ i.val) = mark (marks a) i := by
  funext j
  simp only [marks, mark, Nat.testBit_or, Nat.testBit_two_pow, Bool.or_eq_true, decide_eq_true_eq]
  have same : i.val = j.val ↔ j = i :=
    ⟨fun e => Fin.ext e.symm, fun e => congrArg Fin.val e.symm⟩
  rw [same, or_comm]

private theorem target_lt {t : Nat} (h : t ∈ geometricMasks) : t < 2 ^ 9 := by
  have bounded : geometricMasks.all (fun m => decide (m < 2 ^ 9)) = true := by decide +kernel
  exact of_decide_eq_true (List.all_eq_true.mp bounded t h)

private theorem line_iff (a : Nat) : line a = true ↔ geometricLine (marks a) := by
  rw [line_geometry, List.any_eq_true]
  simp only [geometricLine, beq_iff_eq]
  constructor
  · rintro ⟨t, listed, contained⟩
    refine ⟨t, listed, fun j included => ?_⟩
    have atCell := congrArg (fun b : Nat => b.testBit j.val) contained
    simpa [marks, Nat.testBit_and, included] using atCell
  · rintro ⟨t, listed, covered⟩
    refine ⟨t, listed, Nat.eq_of_testBit_eq fun j => ?_⟩
    rw [Nat.testBit_and]
    cases included : t.testBit j
    · simp
    · have small : j < 9 := by
        apply Nat.lt_of_not_ge
        intro big
        have absent := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le (target_lt listed)
          (Nat.pow_le_pow_right (by decide) big))
        simp [included] at absent
      simpa [marks] using covered ⟨j, small⟩ included

private theorem vacant_iff (a b : Nat) (i : Fin 9) :
    (a ||| b) &&& 2 ^ i.val = 0 ↔ ¬ marks a i ∧ ¬ marks b i := by
  constructor
  · intro h
    have atCell := congrArg (fun m : Nat => m.testBit i.val) h
    simpa [marks, Nat.testBit_and, Nat.testBit_or, Nat.testBit_two_pow] using atCell
  · intro absent
    apply Nat.eq_of_testBit_eq
    intro j
    by_cases same : i.val = j
    · subst j
      simp_all [marks, Nat.testBit_and, Nat.testBit_or]
    · simp [Nat.testBit_and, same]

private theorem move_iff (p : Nat) : p ∈ moves ↔ ∃ i : Fin 9, 2 ^ i.val = p := by
  rw [move_geometry.mem_iff]
  simp only [List.mem_map, List.mem_range]
  exact ⟨fun ⟨i, small, e⟩ => ⟨⟨i, small⟩, e⟩, fun ⟨i, e⟩ => ⟨i.val, i.isLt, e⟩⟩

/-- The Boolean minimax recurrence agrees with the geometric forcing predicate. -/
theorem canForce_correct (misere : Bool) (k : Nat) (strict : Bool) (a b : Nat) :
    canForce misere k strict a b = true ↔ Forces misere k strict (marks a) (marks b) := by
  induction k generalizing strict a b with
  | zero => simp [canForce, Forces]
  | succ k ih =>
    rw [canForce, List.any_eq_true, Forces]
    have value_correct (i : Fin 9) :
        value misere k strict a b (2 ^ i.val) = true ↔
          ¬ marks a i ∧ ¬ marks b i ∧
            ((geometricLine (mark (marks a) i) ∧ misere = false) ∨
              (¬ geometricLine (mark (marks a) i) ∧
                ¬ Forces misere k (!strict) (marks b) (mark (marks a) i))) := by
      by_cases free : (a ||| b) &&& 2 ^ i.val = 0
      · obtain ⟨first, second⟩ := (vacant_iff a b i).mp free
        have target : line (a ||| 2 ^ i.val) = true ↔ geometricLine (mark (marks a) i) := by
          rw [← mark_eq, line_iff]
        cases h : line (a ||| 2 ^ i.val)
        · have h' : ¬ geometricLine (mark (marks a) i) := by simp [← target, h]
          simp [value, immediate, free, h, h', next, first, second]
          rw [← mark_eq]
          simp [← ih]
        · simp [value, immediate, free, h, target.mp h, next, first, second]
      · have taken := mt (vacant_iff a b i).mpr free
        simp [value, immediate, free, next, show ¬ (¬ marks a i ∧ ¬ marks b i) from taken,
          ← and_assoc]
    exact ⟨fun ⟨p, legal, h⟩ => by
      obtain ⟨i, rfl⟩ := (move_iff p).mp legal
      exact ⟨i, (value_correct i).mp h⟩,
      fun ⟨i, h⟩ => ⟨2 ^ i.val, (move_iff _).mpr ⟨i, rfl⟩, (value_correct i).mpr h⟩⟩

/-- The first player can force the threshold after placing the opening mark. -/
def OpeningForces (misere strict : Bool) (i : Fin 9) : Prop :=
  ¬ Forces misere 8 (!strict) (fun _ => False) (fun j => j = i)

theorem opening_correct (misere strict : Bool) (i : Fin 9) :
    opening misere strict i = true ↔ OpeningForces misere strict i := by
  have empty : marks 0 = (fun _ => False) := by
    funext j
    simp [marks]
  have single : marks (2 ^ i.val) = (fun j => j = i) := by
    funext j
    simp only [marks, Nat.testBit_two_pow, decide_eq_true_eq]
    exact propext ⟨fun e => Fin.ext e.symm, fun e => congrArg Fin.val e.symm⟩
  rw [opening, OpeningForces, ← empty, ← single, ← canForce_correct]
  cases canForce misere 8 (!strict) 0 (2 ^ i.val) <;> decide

theorem ordinary_opening_draw (i : Fin 9) :
    OpeningForces false false i ∧ ¬ OpeningForces false true i := by
  simp [← opening_correct, ordinary_can_draw, ordinary_cannot_win]

theorem misere_opening_draw (i : Fin 9) :
    (OpeningForces true false i ↔ i = 4) ∧ ¬ OpeningForces true true i := by
  simp [← opening_correct, misere_can_draw, misere_cannot_win, Fin.ext_iff]
  rfl

end Plane
