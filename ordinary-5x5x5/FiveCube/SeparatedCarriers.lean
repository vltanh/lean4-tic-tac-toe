import Std

namespace FiveCube.SeparatedCarriers

/-!
A geometric reset lemma for a family of linear carriers.  A carrier is
"rich" when it contains two distinct fixed X points.  If rich carriers meet
only at fixed points, two new X points on one rich carrier cannot also
strengthen another rich carrier.  Every nonrich carrier receives at most one
of the new points, by linearity.

This file is generic in both the point and carrier types.  It does not claim
that a particular board satisfies its hypotheses, or import a Python source
certificate into the ordinary-game predicate.
-/

universe u v

/-- A predicate has at most one member, expressed without finite sets. -/
def AtMostOne {α : Type u} (P : α → Prop) : Prop :=
  ∀ ⦃x y : α⦄, P x → P y → x = y

/-- Every three members of a predicate contain an equal pair. -/
def AtMostTwo {α : Type u} (P : α → Prop) : Prop :=
  ∀ ⦃x y z : α⦄, P x → P y → P z → x = y ∨ x = z ∨ y = z

/-- Two distinct members witness that a predicate is rich. -/
def Rich {α : Type u} (P : α → Prop) : Prop :=
  ∃ x y, P x ∧ P y ∧ x ≠ y

theorem atMostOne_mono {α : Type u} {P Q : α → Prop}
    (h : AtMostOne Q) (sub : ∀ x, P x → Q x) : AtMostOne P := by
  intro x y hx hy
  exact h (sub x hx) (sub y hy)

theorem atMostTwo_mono {α : Type u} {P Q : α → Prop}
    (h : AtMostTwo Q) (sub : ∀ x, P x → Q x) : AtMostTwo P := by
  intro x y z hx hy hz
  exact h (sub x hx) (sub y hy) (sub z hz)

/-- The union of two predicates with at most one member has at most two.
The proof is just the three-object/two-box pigeonhole argument. -/
theorem atMostTwo_union {α : Type u} {P Q : α → Prop}
    (hp : AtMostOne P) (hq : AtMostOne Q) :
    AtMostTwo (fun x => P x ∨ Q x) := by
  intro x y z hx hy hz
  rcases hx with hx | hx
  · rcases hy with hy | hy
    · exact Or.inl (hp hx hy)
    · rcases hz with hz | hz
      · exact Or.inr (Or.inl (hp hx hz))
      · exact Or.inr (Or.inr (hq hy hz))
  · rcases hy with hy | hy
    · rcases hz with hz | hz
      · exact Or.inr (Or.inr (hp hy hz))
      · exact Or.inr (Or.inl (hq hx hz))
    · exact Or.inl (hq hx hy)

theorem atMostOne_of_not_rich {α : Type u} {P : α → Prop}
    (h : ¬Rich P) : AtMostOne P := by
  classical
  intro x y hx hy
  by_cases equal : x = y
  · exact equal
  · exact (h ⟨x, y, hx, hy, equal⟩).elim

/-- Distinct initially live carriers share at most one point. -/
def Linear {α : Type u} {ι : Type v}
    (on : ι → α → Prop) (live : ι → Prop) : Prop :=
  ∀ L M, live L → live M → L ≠ M →
    AtMostOne (fun x => on L x ∧ on M x)

/-- Each initially live carrier has at most two fixed X points. -/
def FixedBound {α : Type u} {ι : Type v}
    (on : ι → α → Prop) (live : ι → Prop) (fixed : α → Prop) : Prop :=
  ∀ L, live L → AtMostTwo (fun x => on L x ∧ fixed x)

/-- Distinct rich initially live carriers intersect only at fixed X points. -/
def RichSeparated {α : Type u} {ι : Type v}
    (on : ι → α → Prop) (live : ι → Prop) (fixed : α → Prop) : Prop :=
  ∀ L M, live L → live M → L ≠ M →
    Rich (fun x => on L x ∧ fixed x) →
    Rich (fun x => on M x ∧ fixed x) →
    ∀ x, on L x → on M x → fixed x

/-- The fixed X points together with the two additional X points. -/
def AddedTwo {α : Type u} (fixed : α → Prop) (a b : α) : α → Prop :=
  fun x => fixed x ∨ x = a ∨ x = b

/-- Once two additional points lie on a rich carrier L, every other live
carrier still has at most two X points.  The extra points are outside the
fixed set; their distinctness is unnecessary for this geometric statement.

This theorem is the reset invariant.  Blocking L then removes the only
carrier on which four X points could have accumulated. -/
theorem reset_away_from_rich_carrier {α : Type u} {ι : Type v}
    (on : ι → α → Prop) (live : ι → Prop) (fixed : α → Prop)
    (linear : Linear on live)
    (bounded : FixedBound on live fixed)
    (separated : RichSeparated on live fixed)
    (L : ι) (liveL : live L)
    (richL : Rich (fun x => on L x ∧ fixed x))
    (a b : α) (onA : on L a) (onB : on L b)
    (freshA : ¬fixed a) (freshB : ¬fixed b)
    (M : ι) (liveM : live M) (different : L ≠ M) :
    AtMostTwo (fun x => on M x ∧ AddedTwo fixed a b x) := by
  classical
  by_cases richM : Rich (fun x => on M x ∧ fixed x)
  · apply atMostTwo_mono (bounded M liveM)
    intro x hx
    rcases hx with ⟨onX, fixedX | equalA | equalB⟩
    · exact ⟨onX, fixedX⟩
    · subst x
      exact (freshA (separated L M liveL liveM different richL richM a onA onX)).elim
    · subst x
      exact (freshB (separated L M liveL liveM different richL richM b onB onX)).elim
  · have fixedSmall : AtMostOne (fun x => on M x ∧ fixed x) :=
      atMostOne_of_not_rich richM
    have addedSmall : AtMostOne (fun x => on M x ∧ (x = a ∨ x = b)) := by
      apply atMostOne_mono (linear L M liveL liveM different)
      intro x hx
      rcases hx with ⟨onX, equalA | equalB⟩
      · subst x
        exact ⟨onA, onX⟩
      · subst x
        exact ⟨onB, onX⟩
    apply atMostTwo_mono (atMostTwo_union fixedSmall addedSmall)
    intro x hx
    rcases hx with ⟨onX, fixedX | addedX⟩
    · exact Or.inl ⟨onX, fixedX⟩
    · exact Or.inr ⟨onX, addedX⟩

/-- Operational form: O has a point on L, and M contains no current O point.
Then M is distinct from L, so the reset invariant applies to M.  The blocked
predicate may also contain earlier O points and may block additional lines.
Legality of the O move is a separate game-level obligation. -/
theorem reset_after_block {α : Type u} {ι : Type v}
    (on : ι → α → Prop) (live : ι → Prop) (fixed blocked : α → Prop)
    (linear : Linear on live)
    (bounded : FixedBound on live fixed)
    (separated : RichSeparated on live fixed)
    (L : ι) (liveL : live L)
    (richL : Rich (fun x => on L x ∧ fixed x))
    (a b : α) (onA : on L a) (onB : on L b)
    (freshA : ¬fixed a) (freshB : ¬fixed b)
    (hit : ∃ x, on L x ∧ blocked x)
    (M : ι) (liveM : live M)
    (clearM : ∀ x, on M x → ¬blocked x) :
    AtMostTwo (fun x => on M x ∧ AddedTwo fixed a b x) := by
  have different : L ≠ M := by
    intro equal
    rcases hit with ⟨x, onX, blockedX⟩
    exact clearM x (equal ▸ onX) blockedX
  exact reset_away_from_rich_carrier on live fixed linear bounded separated
    L liveL richL a b onA onB freshA freshB M liveM different

end FiveCube.SeparatedCarriers
