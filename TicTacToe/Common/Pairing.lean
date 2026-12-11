module

public import TicTacToe.Common.Misere

/-! Pairing strategies for both ordinary and misère play. -/

@[expose] public section

namespace TicTacToe

open SixCube (Marks empty add record free legal Guard Book)

/-- Each player can keep their opponent line-free for every finite horizon. -/
def OrdinaryDraw (n d : Nat) : Prop :=
  (∀ k, SixCube.survives (@HasLine n d) k empty empty) ∧
    (∀ p : Cell n d, ∀ k, SixCube.survives HasLine k empty (add empty p))

/-- Fixed points are the cells left unpaired. -/
structure Pairing (α : Type u) where
  mate : α → α
  swap : ∀ p, mate (mate p) = p

namespace Pairing

variable {α : Type u} (P : Pairing α)

@[simp] theorem mate_mate (p : α) : P.mate (P.mate p) = p := P.swap p

theorem mate_ne {p : α} (h : P.mate p ≠ p) : P.mate (P.mate p) ≠ P.mate p :=
  by simpa only [P.swap p] using Ne.symm h

def HasPair (m : Marks α) : Prop :=
  ∃ p, P.mate p ≠ p ∧ m p ∧ m (P.mate p)

def Consistent (a b : Marks α) : Prop :=
  ∀ p, a p → ¬ b p

/-- Every target still available to the attacker contains a reserved pair. -/
def Covers (win : Marks α → Prop) (blocked : Marks α) : Prop :=
  ∀ m, Consistent m blocked → win m → P.HasPair m

def Protected (blocked m b : Marks α) : Prop :=
  (∀ p, blocked p → b p) ∧ Consistent m blocked ∧
  (∀ p, P.mate p ≠ p → m p → b (P.mate p) ∧ ¬ m (P.mate p))

/-- Pairing with any preexisting defender marks which eliminate targets. -/
def guard {win : Marks α → Prop} {blocked : Marks α} (cover : P.Covers win blocked) :
    Guard α win where
  holds := P.Protected blocked
  safe := by
    intro m b h w
    obtain ⟨p, ne, hp, hq⟩ := cover m h.2.1 w
    exact (h.2.2 p ne hp).2 hq
  extra := fun h inc => ⟨fun p hp => inc p (h.1 p hp), h.2.1, fun p ne hp =>
    let ⟨owned, safe⟩ := h.2.2 p ne hp
    ⟨inc _ owned, safe⟩⟩
  step := by
    classical
    intro m b h p hp
    have avoid : Consistent (add m p) blocked := by
      intro q hq hblocked
      rcases hq with rfl | old
      · exact hp.2 (h.1 _ hblocked)
      · exact h.2.1 q old hblocked
    have legalMate (ne : P.mate p ≠ p) : ¬ add m p (P.mate p) := by
      rintro (eq | own)
      · exact ne eq
      · exact hp.2 (P.swap p ▸ (h.2.2 _ (P.mate_ne ne) own).1)
    have next (r : Option α) (extend : ∀ q, b q → record b r q)
        (covers : P.mate p ≠ p → record b r (P.mate p)) :
        P.Protected blocked (add m p) (record b r) := by
      refine ⟨fun q hb => extend q (h.1 q hb), avoid, ?_⟩
      intro q ne hq
      rcases hq with rfl | old
      · exact ⟨covers ne, legalMate ne⟩
      · obtain ⟨owned, safe⟩ := h.2.2 q ne old
        refine ⟨extend _ owned, ?_⟩
        rintro (eq | own)
        · exact hp.2 (eq ▸ owned)
        · exact safe own
    by_cases fixed : P.mate p = p
    · exact ⟨none, by simp, next none (fun _ hx => hx) (fun ne => False.elim (ne fixed))⟩
    by_cases taken : b (P.mate p)
    · exact ⟨none, by simp, next none (fun _ hx => hx) (fun _ => taken)⟩
    exact ⟨some (P.mate p), fun q eq => Option.some.inj eq ▸ ⟨legalMate fixed, taken⟩,
      next (some (P.mate p)) (fun _ hx => .inr hx) (fun _ => .inl rfl)⟩

/-- Ordinary perfect play draws when a pairing covers the full board. -/
theorem ordinary_draw {win : Marks α → Prop} (cover : P.Covers win empty) :
    (∀ n, SixCube.survives win n empty empty) ∧
    (∀ (p : α) n, SixCube.survives win n empty (add empty p)) := by
  apply SixCube.book_either_order
  exact Book.leaf (P.guard cover) ⟨fun _ hx => hx, fun _ hx => False.elim hx,
    fun _ _ hx => False.elim hx⟩

private def Balanced (a b : Marks α) : Prop :=
  ∀ p, P.mate p ≠ p → (a p ↔ b (P.mate p))

private inductive Ready (a b : Marks α) : Prop where
  | balanced : P.Balanced a b → Ready a b
  | outstanding {base : Marks α} {s : α} :
      a = add base s → P.Balanced base b → P.mate s ≠ s →
      free base b s → free base b (P.mate s) →
      (∀ q, P.mate q = q → a q ∨ b q) → Ready a b

private theorem balanced_close {a b : Marks α} (h : P.Balanced a b)
    {p : α} :
    P.Balanced (add a (P.mate p)) (add b p) := by
  intro q hq
  change (q = P.mate p ∨ a q) ↔ (P.mate q = p ∨ b (P.mate q))
  have e : P.mate q = p ↔ q = P.mate p := by
    constructor
    · intro eq; rw [← P.swap q, eq]
    · intro eq; rw [eq, P.swap]
  rw [h q hq, e]

private theorem free_mate {a b : Marks α} (h : P.Balanced a b) {p : α}
    (ne : P.mate p ≠ p) (hp : free a b p) : free a b (P.mate p) := by
  refine ⟨?_, fun opp => hp.1 ((h p ne).mpr opp)⟩
  intro own
  have opp := (h _ (P.mate_ne ne)).mp own
  rw [P.swap] at opp
  exact hp.2 opp

private theorem close_outstanding {a b : Marks α} (h : P.Balanced a b)
    {s : α} :
    P.Balanced (add a s) (add b (P.mate s)) := by
  simpa using P.balanced_close (p := P.mate s) h

private theorem add_comm {m : Marks α} (p q : α) :
    add (add m p) q = add (add m q) p := by
  funext x
  simp [add, or_left_comm]

private theorem ready_safe {a b : Marks α} (h : P.Ready a b) (di : Consistent a b) :
    ¬ P.HasPair a := by
  rintro ⟨p, ne, atP, atQ⟩
  cases h with
  | balanced h => exact di _ atQ ((h p ne).mp atP)
  | @outstanding base s eq h sn fs ft covered =>
    rw [eq] at atP atQ
    rcases atP with eqp | bp
    · subst p
      exact ft.1 (atQ.resolve_left sn)
    · rcases atQ with eqq | bq
      · have e : p = P.mate s := by rw [← P.swap p, eqq]
        exact ft.1 (e ▸ bp)
      · exact di _ (eq.symm ▸ Or.inr bq) ((h p ne).mp bp)

private theorem open_pair {a b : Marks α} (h : P.Balanced a b)
    (fixed : ∀ p, P.mate p = p → a p ∨ b p) :
    ∃ r, legal b a r ∧ P.Ready (record a r) b := by
  classical
  by_cases room : ∃ p, free b a p
  · obtain ⟨p, hp⟩ := room
    have ne : P.mate p ≠ p := fun e => (fixed p e).elim hp.2 hp.1
    have hfree : free a b p := ⟨hp.2, hp.1⟩
    refine ⟨some p, hp, .outstanding rfl h ne hfree (P.free_mate h ne hfree) ?_⟩
    intro q eq
    exact (fixed q eq).elim (fun own => .inl (.inr own)) Or.inr
  · exact ⟨none, fun p hp => room ⟨p, hp⟩, .balanced h⟩

private theorem reply {a b : Marks α} (h : P.Ready a b)
    (single : ∀ p q, P.mate p = p → P.mate q = q → p = q)
    {p : α} (hp : free a b p) :
    ∃ r, legal (add b p) a r ∧ P.Ready (record a r) (add b p) := by
  classical
  cases h with
  | balanced h =>
    by_cases fix : P.mate p = p
    · have updated : P.Balanced a (add b p) := by
        intro q ne
        rw [h q ne]
        constructor
        · exact Or.inr
        · rintro (eq | old)
          · exfalso
            have qp : q = p := by rw [← P.swap q, eq, fix]
            exact ne (qp ▸ fix)
          · exact old
      apply P.open_pair updated
      intro q eq
      exact .inr (.inl (single q p eq fix))
    · have freeMate := P.free_mate h fix hp
      exact ⟨some (P.mate p), ⟨fun o => o.elim fix freeMate.2, freeMate.1⟩,
        .balanced (P.balanced_close h)⟩
  | @outstanding base s eq h sn fs ft fixed =>
    by_cases closes : p = P.mate s
    · subst p
      apply P.open_pair (eq.symm ▸ P.close_outstanding h)
      intro q e
      exact (fixed q e).elim Or.inl (fun opp => .inr (.inr opp))
    · have ne : P.mate p ≠ p := fun e => (fixed p e).elim hp.1 hp.2
      have bp : free base b p := ⟨fun own => hp.1 (eq.symm ▸ Or.inr own), hp.2⟩
      have bq := P.free_mate h ne bp
      have qs : P.mate p ≠ s := fun e => closes (by rw [← P.swap p, e])
      have ps : p ≠ s := fun e => hp.1 (eq.symm ▸ Or.inl e)
      have qt : P.mate p ≠ P.mate s := fun e => ps (by rw [← P.swap p, e, P.swap])
      refine ⟨some (P.mate p), ⟨fun o => o.elim ne bq.2, ?_⟩, ?_⟩
      · rw [eq]
        exact fun own => own.elim qs bq.1
      · apply Ready.outstanding (base := add base (P.mate p)) (s := s)
        · change add a (P.mate p) = _
          rw [eq, add_comm]
        · exact P.balanced_close h
        · exact sn
        · exact ⟨fun o => o.elim (Ne.symm qs) fs.1, fun o => o.elim (Ne.symm ps) fs.2⟩
        · exact ⟨fun o => o.elim (Ne.symm qt) ft.1, fun o => o.elim (Ne.symm closes) ft.2⟩
        · exact fun q e => (fixed q e).elim (fun own => .inl (.inr own)) (fun opp => .inr (.inr opp))

private theorem next_consistent {a b : Marks α} (dis : Consistent a b)
    {p : α} (hp : free a b p) {r : Option α} (hr : legal (add b p) a r) :
    Consistent (record a r) (add b p) := by
  have before : Consistent a (add b p) := fun q own opp =>
    opp.elim (fun e => hp.1 (e ▸ own)) (dis q own)
  cases r with
  | none => exact before
  | some q => intro z own; exact own.elim (fun e => e.symm ▸ hr.1) (before z)

private theorem pair_survives {win : Marks α → Prop} (cover : ∀ m, win m → P.HasPair m)
    (single : ∀ p q, P.mate p = p → P.mate q = q → p = q) (n : Nat)
    {a b : Marks α} (h : P.Ready a b) (dis : Consistent a b) :
    Misere.survives win n a b := by
  induction n generalizing a b with
  | zero => exact fun w => P.ready_safe h dis (cover _ w)
  | succ n ih =>
    refine ⟨fun w => P.ready_safe h dis (cover _ w), fun p hp => ?_⟩
    obtain ⟨r, hr, next⟩ := P.reply h single hp
    exact .inr ⟨r, hr, ih next (next_consistent dis hp hr)⟩

/-- An opening is safe when it occupies every unpaired cell of the completed pairing. -/
theorem misere_draw_after {win : Marks α → Prop} (cover : ∀ m, win m → P.HasPair m)
    (p : α) (fixed : ∀ q, P.mate q = q → q = p) : Misere.DrawAfter win p := by
  classical
  have balanced : P.Balanced empty empty := fun _ _ => Iff.rfl
  have single q r hq hr := (fixed q hq).trans (fixed r hr).symm
  apply Misere.drawAfter_of_survives _ (fun k =>
    P.pair_survives cover single k (.balanced balanced) (fun _ h => False.elim h))
  by_cases e : P.mate p = p
  · -- The opening uses the only unpaired cell.
    have paired : P.Balanced (add empty p) empty := by
      intro q ne
      change (q = p ∨ False) ↔ False
      simp only [or_false, iff_false]
      intro eq
      exact ne (eq ▸ e)
    exact fun k => P.pair_survives cover single k (.balanced paired) (fun _ _ => id)
  · have init : P.Ready (add empty p) empty :=
      .outstanding rfl balanced e ⟨id, id⟩ ⟨id, id⟩ (fun q eq => .inl (.inl (fixed q eq)))
    exact fun k => P.pair_survives cover single k init (fun _ _ => id)

/-- A pairing that covers every line and leaves at most one unpaired cell gives a misère draw. -/
theorem misere_draw [Nonempty α] {win : Marks α → Prop} (cover : ∀ m, win m → P.HasPair m)
    (single : ∀ p q, P.mate p = p → P.mate q = q → p = q) : Misere.Draw win := by
  classical
  have first : ∃ p, Misere.DrawAfter win p := by
    by_cases fixed : ∃ p, P.mate p = p
    · obtain ⟨p, e⟩ := fixed
      exact ⟨p, P.misere_draw_after cover p (fun q eq => single q p eq e)⟩
    · obtain ⟨p⟩ := ‹Nonempty α›
      exact ⟨p, P.misere_draw_after cover p (fun q eq => (fixed ⟨q, eq⟩).elim)⟩
  obtain ⟨p, after⟩ := first
  exact ⟨⟨p, after.1⟩, fun k =>
    P.pair_survives cover single k (.balanced (fun _ _ => Iff.rfl)) (fun _ h => False.elim h)⟩

end Pairing

end TicTacToe
