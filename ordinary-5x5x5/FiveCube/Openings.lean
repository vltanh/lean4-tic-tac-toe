import FiveCube.Board

namespace FiveCube

abbrev Word := List Gen

def applyWord : Word → Cell → Cell
  | [], u => u
  | g :: w, u => applyWord w (g.act u)

def code (u : Cell) : Nat := 25*u.1.val + 5*u.2.1.val + u.2.2.val

private def products : List (List Word) → List Word
  | [] => [[]]
  | ws :: rest =>
    let tails := products rest
    ws.flatMap fun w => tails.map fun t => w ++ t

/-- All products of a coordinate permutation, coordinate reflections and common
    layer relabelings. Each product acts on the board in the order written. -/
def frames : List Word :=
  let axes : List Word := [[], [.swapXY], [.swapYZ], [.swapXY,.swapYZ],
    [.swapYZ,.swapXY], [.swapXY,.swapYZ,.swapXY]]
  let fx : Word := [.reflectX]
  let fy : Word := [.swapXY,.reflectX,.swapXY]
  let fz : Word := [.swapYZ,.swapXY,.reflectX,.swapXY,.swapYZ]
  products [axes, [[],fx], [[],fy], [[],fz], [[],[.swapRadii]], [[],[.reflectOuter]]]

def fixing (a : Cell) : List Word := frames.filter fun w => decide (applyWord w a = a)

def Minimal (ws : List Word) (u : Cell) : Prop :=
  ∀ w ∈ ws, code u ≤ code (applyWord w u)

instance (ws : List Word) (u : Cell) : Decidable (Minimal ws u) :=
  inferInstanceAs (Decidable (∀ w ∈ ws, code u ≤ code (applyWord w u)))

private theorem reach_minimum (ws : List Word) (P : Cell → Prop)
    (step : ∀ w ∈ ws, ∀ v, P v → P (applyWord w v)) (u : Cell) (hu : P u) :
    ∃ v, Minimal ws v ∧ P v := by
  classical
  suffices ∀ k v, code v = k → P v → ∃ q, Minimal ws q ∧ P q from this _ u rfl hu
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro v hk hv
    by_cases hm : Minimal ws v
    · exact ⟨v,hm,hv⟩
    · simp only [Minimal, Classical.not_forall, Nat.not_le] at hm
      obtain ⟨w, hw, hlt⟩ := hm
      exact ih _ (hk ▸ hlt) _ rfl (step w hw v hv)

def AfterReply (a b : Cell) : Prop :=
  XWins 123 true (put empty a) (put empty b)

def WinningOpening (a : Cell) : Prop := XWins 124 false (put empty a) empty

@[simp] private theorem pull_empty (g : Gen) : g.pull empty = empty := rfl

private theorem word_congr (P : Cell → Cell → Prop)
    (h : ∀ (g : Gen) a b, P (g.act a) (g.act b) ↔ P a b)
    (w : Word) (a b : Cell) : P (applyWord w a) (applyWord w b) ↔ P a b := by
  induction w generalizing a b with
  | nil => exact Iff.rfl
  | cons g w ih => exact (ih _ _).trans (h g _ _)

theorem reply_congr (w : Word) (a b : Cell) :
    AfterReply (applyWord w a) (applyWord w b) ↔ AfterReply a b := by
  apply word_congr
  intro g x o
  simpa [AfterReply] using g.game_iff 123 true (put empty x) (put empty o)

theorem opening_congr (w : Word) (a : Cell) :
    WinningOpening (applyWord w a) ↔ WinningOpening a := by
  induction w generalizing a with
  | nil => exact Iff.rfl
  | cons g w ih =>
    apply (ih (g.act a)).trans
    simpa [WinningOpening] using g.game_iff 124 false (put empty a) empty

private theorem word_injective (w : Word) : Function.Injective (applyWord w) := by
  induction w with
  | nil => exact fun _ _ h => h
  | cons g w ih =>
    intro a b h
    have e : g.act a = g.act b := ih h
    simpa using congrArg g.act e

private theorem different_ends (l : Line) (hl : proper l = true) : point l 0 ≠ point l 4 := by
  obtain ⟨x,y,z⟩ := l
  cases x <;> cases y <;> cases z <;>
    simp_all [proper, point, Stroke.moves, Stroke.atDigit, flip] <;> decide

private theorem no_empty_line : ¬HasLine empty := fun ⟨_,_,h⟩ => h 0

private theorem no_single_line (u : Cell) : ¬HasLine (put empty u) := by
  intro ⟨l,hl,h⟩
  have h₀ : point l 0 = u := (h 0).resolve_right id
  have h₄ : point l 4 = u := (h 4).resolve_right id
  exact different_ends l hl (h₀.trans h₄.symm)

private theorem another_free (u : Cell) : ∃ v, v ≠ u := by
  by_cases h : (0,0,0) = u
  · exact ⟨(1,0,0), h ▸ (by decide : ((1,0,0) : Cell) ≠ (0,0,0))⟩
  · exact ⟨(0,0,0),h⟩

theorem opening_iff (a : Cell) : WinningOpening a ↔ ∀ b, b ≠ a → AfterReply a b := by
  change HasLine (put empty a) ∨ _ ↔ _
  simp only [no_single_line, no_empty_line, not_false_eq_true, Bool.false_eq_true,
    ite_false, true_and, false_or, Free, put, empty, or_false, and_true]
  exact ⟨fun h => h.2, fun h => ⟨another_free a,h⟩⟩

def ReducedOpening (a : Cell) : Prop :=
  ∀ b, Minimal (fixing a) b → b ≠ a → AfterReply a b

theorem reduced_opening_iff (a : Cell) : WinningOpening a ↔ ReducedOpening a := by
  rw [opening_iff]
  constructor
  · exact fun h b _ hb => h b hb
  · intro h b hb
    apply Classical.byContradiction
    intro fail
    let P := fun v => v ≠ a ∧ ¬AfterReply a v
    have step : ∀ w ∈ fixing a, ∀ v, P v → P (applyWord w v) := by
      intro w hw v ⟨hne, hfail⟩
      have ha : applyWord w a = a := of_decide_eq_true (List.mem_filter.mp hw).2
      refine ⟨fun e => hne (word_injective w (e.trans ha.symm)), ?_⟩
      intro hwin
      exact hfail ((reply_congr w a v).mp (by simpa only [ha] using hwin))
    obtain ⟨v,hm,hne,hfail⟩ := reach_minimum _ P step b ⟨hb,fail⟩
    exact hfail (h v hm hne)

/-- This quantifies over every subsequent legal move in the ordinary game. -/
theorem root_iff : XWins 125 true empty empty ↔
    ∃ a, Minimal frames a ∧ ReducedOpening a := by
  change HasLine empty ∨ _ ↔ _
  simp only [no_empty_line, not_false_eq_true, ite_true, Free, empty, and_self,
    true_and, false_or]
  constructor
  · rintro ⟨u, hu⟩
    obtain ⟨v, hv, win⟩ := reach_minimum frames WinningOpening
      (fun w _ v => (opening_congr w v).mpr) u hu
    exact ⟨v,hv,(reduced_opening_iff v).mp win⟩
  · rintro ⟨v,_,h⟩
    exact ⟨v,(reduced_opening_iff v).mpr h⟩

end FiveCube
