module

public import Std

/-! Safety, opening books and local defenses in positional games. -/

@[expose] public section

namespace SixCube

universe u v

abbrev Marks (α : Type u) := α → Prop

def empty {α : Type u} : Marks α := fun _ => False

def add {α : Type u} (m : Marks α) (p : α) : Marks α := fun q => q = p ∨ m q

def record {α : Type u} (b : Marks α) (r : Option α) : Marks α :=
  match r with
  | none => b
  | some q => add b q

def free {α : Type u} (m b : Marks α) (q : α) : Prop := ¬m q ∧ ¬b q

/-- The defender must mark a free point whenever any remain. -/
def legal {α : Type u} (m b : Marks α) (r : Option α) : Prop :=
  match r with
  | none => ∀ q, ¬free m b q
  | some q => free m b q

/-- The attacker moves next. A completed target wins immediately, before the reply. -/
def survives {α : Type u} (win : Marks α → Prop) : Nat → Marks α → Marks α → Prop
  | 0, m, _ => ¬win m
  | n + 1, m, b => ¬win m ∧ ∀ p, free m b p →
      ¬win (add m p) ∧ ∃ r, legal (add m p) b r ∧
        survives win n (add m p) (record b r)

/-- An invariant describing positions from which a defense can be maintained.
    A local policy may pass. Extra defender marks preserve its invariant. -/
structure Guard (α : Type u) (win : Marks α → Prop) where
  holds : Marks α → Marks α → Prop
  safe : ∀ {m b}, holds m b → ¬win m
  extra : ∀ {m b b'}, holds m b → (∀ q, b q → b' q) → holds m b'
  step : ∀ {m b}, holds m b → ∀ p, free m b p →
    ∃ r : Option α, (∀ q, r = some q → free (add m p) b q) ∧
      holds (add m p) (record b r)

/-- An opening book branches on every free attacker move. Each branch takes a
    legal defender reply and ends in a further book or an invariant leaf. -/
inductive Book {α : Type u} (win : Marks α → Prop) : Marks α → Marks α → Prop where
  | leaf {m b} (G : Guard α win) (h : G.holds m b) : Book win m b
  | fork {m b} (safe : ¬win m)
      (reply : (p : α) → free m b p → Option α)
      (after : ∀ p, free m b p → ¬win (add m p))
      (allowed : ∀ p hp, legal (add m p) b (reply p hp))
      (child : ∀ p hp, Book win (add m p) (record b (reply p hp))) :
      Book win m b

/-- The sigma type is the disjoint union of component boards. Unassigned
    points can form one further component whose win predicate is False. -/
def localMarks {ι : Type u} {C : ι → Type v}
    (marks : Marks (Sigma C)) (i : ι) : Marks (C i) := fun q => marks ⟨i, q⟩

theorem Guard.play {α : Type u} {win : Marks α → Prop} (G : Guard α win) :
    ∀ n {m b}, G.holds m b → survives win n m b := by
  classical
  intro n
  induction n with
  | zero => exact fun h => G.safe h
  | succ n ih =>
    intro m b h
    refine ⟨G.safe h, ?_⟩
    intro p hp
    obtain ⟨r, hr, hnext⟩ := G.step h p hp
    refine ⟨G.safe hnext, ?_⟩
    cases r with
    | some q => exact ⟨some q, hr q rfl, ih hnext⟩
    | none =>
      by_cases left : ∃ q, free (add m p) b q
      · obtain ⟨q, hq⟩ := left
        exact ⟨some q, hq, ih (G.extra hnext (fun _ hx => Or.inr hx))⟩
      · exact ⟨none, fun q hq => left ⟨q, hq⟩, ih hnext⟩

/-- If every full win entails completion of one guarded target, guarding the
    targets also guards the full wins. -/
def Guard.cover {α : Type u} {target win : Marks α → Prop}
    (G : Guard α target) (h : ∀ m, win m → target m) : Guard α win :=
  { G with safe := fun hpos hw => G.safe hpos (h _ hw) }

private theorem project_here {ι : Type u} {C : ι → Type v}
    (m : Marks (Sigma C)) {i : ι} (p : C i) :
    localMarks (add m ⟨i, p⟩) i = add (localMarks m i) p := by
  funext q
  simp [localMarks, add]

private theorem project_there {ι : Type u} {C : ι → Type v}
    (m : Marks (Sigma C)) {i j : ι} (h : j ≠ i) (p : C i) :
    localMarks (add m ⟨i, p⟩) j = localMarks m j := by
  funext q
  simp [localMarks, add, h]

/-- Sum of independent safety strategies. Only the component containing the
    attack needs a reply. Each other local game sees the same position. -/
def combined {ι : Type u} {C : ι → Type v} {target : ∀ i, Marks (C i) → Prop}
    (G : ∀ i, Guard (C i) (target i)) :
    Guard (Sigma C) (fun m => ∃ i, target i (localMarks m i)) where
  holds m b := ∀ i, (G i).holds (localMarks m i) (localMarks b i)
  safe h hw := by obtain ⟨i, hi⟩ := hw; exact (G i).safe (h i) hi
  extra h hex i := (G i).extra (h i) (fun q hq => hex ⟨i, q⟩ hq)
  step := by
    intro m b h point hfree
    obtain ⟨i, p⟩ := point
    obtain ⟨r, hr, hnext⟩ := (G i).step (h i) p hfree
    cases r with
    | none =>
      refine ⟨none, by simp, ?_⟩
      intro j
      by_cases eq : j = i
      · subst j; simpa [project_here, record] using hnext
      · simpa [project_there m eq, record] using h j
    | some q =>
      refine ⟨some ⟨i, q⟩, ?_, ?_⟩
      · rintro t ht
        have heq : (⟨i, q⟩ : Sigma C) = t := Option.some.inj ht
        subst t
        have hq := hr q rfl
        simpa [free, add, localMarks] using hq
      · intro j
        by_cases eq : j = i
        · subst j; simpa [record, project_here] using hnext
        · simpa [record, project_there m eq, project_there b eq] using h j

/-- Disjoint local defenses prevent completion of any component target. -/
theorem disjoint_defenses {ι : Type u} {C : ι → Type v}
    {target : ∀ i, Marks (C i) → Prop} (G : ∀ i, Guard (C i) (target i))
    {m b : Marks (Sigma C)}
    (ready : ∀ i, (G i).holds (localMarks m i) (localMarks b i)) (n : Nat) :
    survives (fun marks => ∃ i, target i (localMarks marks i)) n m b :=
  (combined G).play n ready

theorem Book.play {α : Type u} {win : Marks α → Prop} :
    ∀ n {m b}, Book win m b → survives win n m b := by
  intro n
  induction n with
  | zero =>
    intro m b H
    cases H with
    | leaf G h => exact G.safe h
    | fork h _ _ _ _ => exact h
  | succ n ih =>
    intro m b H
    cases H with
    | leaf G h => exact G.play (n + 1) h
    | fork h reply after allowed child =>
      exact ⟨h, fun p hp =>
        ⟨after p hp, reply p hp, allowed p hp, ih (child p hp)⟩⟩

private theorem extend_reply {α : Type u} {m b b' : Marks α} {r : Option α}
    (h : legal m b r) (sub : ∀ q, b q → b' q) :
    ∃ r', legal m b' r' ∧ (∀ q, record b r q → record b' r' q) := by
  classical
  cases r with
  | none =>
    refine ⟨none, ?_, sub⟩
    exact fun q hq => h q ⟨hq.1, fun hb => hq.2 (sub q hb)⟩
  | some p =>
    by_cases taken : b' p
    · have subset : ∀ q, add b p q → b' q := by
        intro q hq
        rcases hq with rfl | hb
        · exact taken
        · exact sub q hb
      by_cases left : ∃ q, free m b' q
      · obtain ⟨q, hq⟩ := left
        exact ⟨some q, hq, fun t ht => Or.inr (subset t ht)⟩
      · exact ⟨none, fun q hq => left ⟨q, hq⟩, subset⟩
    · refine ⟨some p, ⟨h.1, taken⟩, ?_⟩
      intro q hq
      exact hq.elim Or.inl (fun hb => Or.inr (sub q hb))

/-- Any defense remains valid with extra friendly marks, including at an
    opening node where a future recommended reply may already be occupied. -/
theorem survives_extra {α : Type u} {win : Marks α → Prop} :
    ∀ n {m b b'}, survives win n m b → (∀ q, b q → b' q) → survives win n m b' := by
  intro n
  induction n with
  | zero => exact fun h _ => h
  | succ n ih =>
    intro m b b' h sub
    refine ⟨h.1, ?_⟩
    intro p hp
    obtain ⟨safe, r, hr, next⟩ := h.2 p ⟨hp.1, fun hb => hp.2 (sub p hb)⟩
    obtain ⟨r', hr', nextSub⟩ := extend_reply hr sub
    exact ⟨safe, r', hr', ih next nextSub⟩

/-- From a complete book for the defender, either player can avoid an
    opponent line, for any horizon. In the second conjunct the defending
    player has already taken the first mark, and the opponent moves next. -/
theorem book_either_order {α : Type u} {win : Marks α → Prop}
    (book : Book win empty empty) :
    (∀ n, survives win n empty empty) ∧
    (∀ (p : α) n, survives win n empty (add empty p)) := by
  exact ⟨fun n => book.play n, fun p n =>
    survives_extra n (book.play n) (fun _ hx => False.elim hx)⟩

end SixCube
