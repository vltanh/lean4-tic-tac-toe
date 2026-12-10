module

public import TicTacToe.Common.Positional

/-! Local safety strategies on an embedded set of cells. -/

@[expose] public section

namespace SixCube

def restrictMarks (f : α → β) (m : Marks β) : Marks α := fun p => m (f p)

@[simp] theorem restrict_empty (f : α → β) : restrictMarks f empty = empty := rfl

theorem restrict_add (f : α → β) (inj : Function.Injective f) (m : Marks β) (p : α) :
    restrictMarks f (add m (f p)) = add (restrictMarks f m) p := by
  funext q
  change (f q = f p ∨ m (f q)) = (q = p ∨ m (f q))
  rw [show (f q = f p) = (q = p) from propext ⟨fun e => inj e, congrArg f⟩]

theorem restrict_add_outside (f : α → β) (m : Marks β) {p : β} (h : ∀ q, f q ≠ p) :
    restrictMarks f (add m p) = restrictMarks f m := by
  funext q
  simp [restrictMarks, add, h q]

def Guard.embed {α : Type u} {β : Type v} {win : Marks α → Prop}
    (f : α → β) (inj : Function.Injective f) (G : Guard α win) :
    Guard β (fun m => win (restrictMarks f m)) where
  holds m b := G.holds (restrictMarks f m) (restrictMarks f b)
  safe h hw := G.safe h hw
  extra h added := G.extra h (fun p hp => added (f p) hp)
  step := by
    classical
    intro m b h p hp
    by_cases entered : ∃ q, f q = p
    · obtain ⟨q, rfl⟩ := entered
      obtain ⟨r, legal, ready⟩ := G.step h q hp
      cases r with
      | none => exact ⟨none, by simp, by simpa [record, restrict_add f inj] using ready⟩
      | some t =>
        refine ⟨some (f t), ?_, ?_⟩
        · rintro j eq
          have same := Option.some.inj eq
          subst j
          have available := legal t rfl
          rw [← restrict_add f inj] at available
          exact available
        · simpa only [record, restrict_add f inj] using ready
    · exact ⟨none, by simp, by
        simpa [record, restrict_add_outside f m (fun q eq => entered ⟨q, eq⟩)] using h⟩

inductive LocalBook {α : Type u} (win : Marks α → Prop) : Marks α → Marks α → Prop where
  | leaf {m b} (G : Guard α win) : G.holds m b → LocalBook win m b
  | fork {m b} (safe : ¬ win m)
      (reply : ∀ p, free m b p → Option α)
      (allowed : ∀ p hp q, reply p hp = some q → free (add m p) b q)
      (child : ∀ p hp, LocalBook win (add m p) (record b (reply p hp))) : LocalBook win m b

theorem LocalBook.branch {α : Type u} {win : Marks α → Prop} {m b : Marks α}
    (safe : ¬ win m) (reply : ∀ p, free m b p → ∃ r : Option α,
      (∀ q, r = some q → free (add m p) b q) ∧
      LocalBook win (add m p) (record b r)) : LocalBook win m b := by
  classical
  exact .fork safe (fun p h => Classical.choose (reply p h))
    (fun p h => (Classical.choose_spec (reply p h)).1)
    (fun p h => (Classical.choose_spec (reply p h)).2)

private theorem LocalBook.next {α : Type u} {win : Marks α → Prop}
    {m b : Marks α} (h : LocalBook win m b) {p : α} (hp : free m b p) :
    ∃ r : Option α, (∀ q, r = some q → free (add m p) b q) ∧
      LocalBook win (add m p) (record b r) := by
  cases h with
  | fork _ reply allowed child => exact ⟨reply p hp, allowed p hp, child p hp⟩
  | leaf G ready =>
    obtain ⟨r, valid, child⟩ := G.step ready p hp
    exact ⟨r, valid, .leaf G child⟩

/-- Treat the marks made by a local book as a subset of the defender's marks. -/
def LocalBook.guard (line : Marks α → Prop) : Guard α line where
  holds m b := ∃ shadow : Marks α, (∀ p, shadow p → b p) ∧ LocalBook line m shadow
  safe h := by
    obtain ⟨shadow, _, certified⟩ := h
    cases certified with
    | leaf G ready => exact G.safe ready
    | fork safe _ _ _ => exact safe
  extra h inc := by
    obtain ⟨shadow, sub, certified⟩ := h
    exact ⟨shadow, fun p hp => inc p (sub p hp), certified⟩
  step := by
    classical
    intro m b h p hp
    obtain ⟨shadow, sub, certified⟩ := h
    obtain ⟨r, legal, next⟩ := certified.next ⟨hp.1, fun yes => hp.2 (sub p yes)⟩
    cases r with
    | none => exact ⟨none, by simp, shadow, sub, next⟩
    | some q =>
      by_cases old : b q
      · exact ⟨none, by simp, add shadow q, fun t ht => ht.elim (fun eq => eq.symm ▸ old) (sub t),
          next⟩
      · refine ⟨some q, ?_, add shadow q, ?_, next⟩
        · intro t eq
          have e := Option.some.inj eq
          subst t
          exact ⟨(legal q rfl).1, old⟩
        · intro t ht
          exact ht.elim Or.inl (fun previous => .inr (sub t previous))

theorem LocalBook.to_book {α : Type u} {win : Marks α → Prop}
    {a b : Marks α} (h : LocalBook win a b) : Book win a b :=
  .leaf (LocalBook.guard win) ⟨b, fun _ => id, h⟩

def Guard.withBlocked {α : Type u} {outer inner : Marks α → Prop}
    (G : Guard α inner) (blocked : Marks α)
    (enough : ∀ m, (∀ p, m p → ¬ blocked p) → outer m → inner m) : Guard α outer where
  holds m b := (∀ p, blocked p → b p) ∧ (∀ p, m p → ¬ blocked p) ∧ G.holds m b
  safe h loss := G.safe h.2.2 (enough _ h.2.1 loss)
  extra h addMore := ⟨fun p marked => addMore p (h.1 p marked), h.2.1, G.extra h.2.2 addMore⟩
  step := by
    intro m b h p hp
    obtain ⟨r, allowed, next⟩ := G.step h.2.2 p hp
    refine ⟨r, allowed, ?_, ?_, next⟩
    · intro q mark
      cases r with
      | none => exact h.1 q mark
      | some t => exact Or.inr (h.1 q mark)
    · intro q has poisoned
      rcases has with rfl | old
      · exact hp.2 (h.1 _ poisoned)
      · exact h.2.1 q old poisoned

end SixCube
