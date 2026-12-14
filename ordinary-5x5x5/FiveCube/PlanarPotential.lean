import Std

/- The live-line potential, scaled so that a completed five-cell line weighs 32. -/
namespace FiveCube.Potential

variable {α : Type} [DecidableEq α]

/-- A live line, with its unclaimed cells and the number of previous Maker marks. -/
structure LineState (α : Type) where
  remaining : List α
  marked : Nat

def total : List (LineState α) → Nat
  | [] => 0
  | l :: ls => 2 ^ l.marked + total ls

def gain (p : α) : List (LineState α) → Nat
  | [] => 0
  | l :: ls => (if p ∈ l.remaining then 2 ^ l.marked else 0) + gain p ls

def block (p : α) (ls : List (LineState α)) : List (LineState α) :=
  ls.filter fun l => decide (p ∉ l.remaining)

def claim (p : α) (ls : List (LineState α)) : List (LineState α) :=
  ls.map fun l => if p ∈ l.remaining then ⟨l.remaining.erase p, l.marked + 1⟩ else l

theorem total_block (p : α) (ls : List (LineState α)) :
    total (block p ls) + gain p ls = total ls := by
  induction ls with
  | nil => rfl
  | cons l ls ih =>
    by_cases h : p ∈ l.remaining <;>
      simp [block, total, gain, h] at ih ⊢ <;> omega

theorem gain_block_le (p q : α) (ls : List (LineState α)) :
    gain p (block q ls) ≤ gain p ls := by
  induction ls with
  | nil => exact Nat.le_refl _
  | cons l ls ih =>
    by_cases hq : q ∈ l.remaining
    · simpa [block, gain, hq] using Nat.le_trans ih
        (Nat.le_add_left (gain p ls) (if p ∈ l.remaining then 2 ^ l.marked else 0))
    · simpa [block, gain, hq] using
        Nat.add_le_add_left ih (if p ∈ l.remaining then 2 ^ l.marked else 0)

theorem total_claim (p : α) (ls : List (LineState α)) :
    total (claim p ls) = total ls + gain p ls := by
  induction ls with
  | nil => rfl
  | cons l ls ih =>
    by_cases h : p ∈ l.remaining <;>
      simp [claim, total, gain, h, Nat.pow_succ] at ih ⊢ <;> omega

/-- The weighted Erdős–Selfridge move. The next Maker move may be any distinct
remaining legal cell, including a cell outside the family of lines. -/
theorem greedy_round {ls : List (LineState α)} {p q : α}
    (h : gain p ls ≤ gain q ls) : total (claim p (block q ls)) ≤ total ls := by
  rw [total_claim]
  have h₁ := total_block q ls
  have h₂ := gain_block_le p q ls
  omega

omit [DecidableEq α] in
theorem small_safe {ls : List (LineState α)} (h : total ls < 32) :
    ∀ l ∈ ls, l.marked < 5 := by
  induction ls with
  | nil => simp
  | cons a ls ih =>
    simp only [total] at h
    intro l hl
    rcases List.mem_cons.mp hl with rfl | hl
    · apply Nat.lt_of_not_ge
      intro h5
      have : 2 ^ 5 ≤ 2 ^ l.marked := Nat.pow_le_pow_right (by decide) h5
      have h32 : (32 : Nat) ≤ 2 ^ l.marked := this
      exact (Nat.not_lt_of_ge (Nat.le_trans h32 (Nat.le_add_right _ _))) h
    · exact ih (Nat.lt_of_le_of_lt (Nat.le_add_left _ _) h) l hl

omit [DecidableEq α] in
private theorem max_exists (score : α → Nat) (a : α) (as : List α) :
    ∃ q ∈ a :: as, ∀ p ∈ a :: as, score p ≤ score q := by
  induction as generalizing a with
  | nil => exact ⟨a, by simp, by simp⟩
  | cons b bs ih =>
    obtain ⟨q, hq, hmax⟩ := ih b
    by_cases h : score a ≤ score q
    · refine ⟨q, List.mem_cons_of_mem _ hq, ?_⟩
      intro p hp
      rcases List.mem_cons.mp hp with rfl | hp
      · exact h
      · exact hmax _ hp
    · refine ⟨a, by simp, ?_⟩
      intro p hp
      rcases List.mem_cons.mp hp with rfl | hp
      · exact Nat.le_refl _
      · exact Nat.le_trans (hmax _ hp) (by omega)

/-- The defender moves next. The horizon counts remaining rounds. A full board
ends play. The allowed Maker replies are precisely the remaining free cells. -/
def safe : Nat → List α → List (LineState α) → Prop
  | 0, _, ls => ∀ l ∈ ls, l.marked < 5
  | n+1, free, ls =>
    (∀ l ∈ ls, l.marked < 5) ∧
    (free = [] ∨ ∃ q ∈ free, ∀ p ∈ free.erase q,
      safe n ((free.erase q).erase p) (claim p (block q ls)))

theorem potential_defense (n : Nat) (free : List α) (ls : List (LineState α))
    (h : total ls < 32) : safe n free ls := by
  induction n generalizing free ls with
  | zero => exact small_safe h
  | succ n ih =>
    refine ⟨small_safe h, ?_⟩
    cases free with
    | nil => exact Or.inl rfl
    | cons a as =>
      obtain ⟨q, hq, hmax⟩ := max_exists (fun p => gain p ls) a as
      refine Or.inr ⟨q, hq, ?_⟩
      intro p hp
      have hm := hmax p (List.mem_of_mem_erase hp)
      exact ih _ _ (Nat.lt_of_le_of_lt (greedy_round hm) h)

end FiveCube.Potential
