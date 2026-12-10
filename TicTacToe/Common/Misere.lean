module

public import TicTacToe.Common.Board

/-! Misère safety and the central reflection strategy of Golomb and Hales. -/

@[expose] public section

namespace TicTacToe.Misere

open SixCube (Marks empty add record free legal)

/-- The opponent moves next. The defender can avoid a line for the given number of rounds. -/
def survives {α : Type u} (line : Marks α → Prop) (k : Nat) : Marks α → Marks α → Prop :=
  Nat.rec (fun a _ => ¬ line a)
    (fun _ next a b =>
      ¬ line a ∧ ∀ p, free a b p →
        line (add b p) ∨ ∃ r, legal (add b p) a r ∧ next (record a r) (add b p)) k

/-- Both players can avoid a loss. The first player chooses an opening and then defends. -/
def Draw {α : Type u} (line : Marks α → Prop) : Prop :=
  (∃ p, ∀ n, survives line n (add empty p) empty) ∧
  (∀ n, survives line n empty empty)

/-- Both players can avoid a loss after the first player opens at `p`. -/
def DrawAfter {α : Type u} (line : Marks α → Prop) (p : α) : Prop :=
  (∀ k, survives line k (add empty p) empty) ∧
  (∀ k, ∃ r, legal (add empty p) empty r ∧
    survives line k (record empty r) (add empty p))

theorem drawAfter_of_survives {α : Type u} {line : Marks α → Prop} {p : α}
    (first : ∀ k, survives line k (add empty p) empty)
    (second : ∀ k, survives line k empty empty) : DrawAfter line p := by
  refine ⟨first, fun k => ?_⟩
  exact ((second (k + 1)).2 p ⟨id, id⟩).resolve_left (first 0)

private def Mirrors {α : Type u} (mate : α → α) (a b : Marks α) : Prop :=
  ∀ p, a p ↔ mate p = p ∨ b (mate p)

private def Disjoint {α : Type u} (a b : Marks α) : Prop :=
  ∀ p, a p → ¬ b p

private theorem mirror_reply {α : Type u} {mate : α → α}
    (hm : ∀ p, mate (mate p) = p) {a b : Marks α} (h : Mirrors mate a b)
    {p : α} (hp : free a b p) :
    legal (add b p) a (some (mate p)) ∧
      Mirrors mate (add a (mate p)) (add b p) := by
  have neq : mate p ≠ p := fun he => hp.1 ((h p).mpr (.inl he))
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · rintro (he | he)
    · exact neq he
    · exact hp.1 ((h p).mpr (.inr he))
  · intro own
    rcases (h (mate p)).mp own with fixed | occupied
    · exact neq (fixed.symm.trans (hm p))
    · exact hp.2 (hm p ▸ occupied)
  · intro q
    have ee : mate q = p ↔ q = mate p := by
      constructor
      · intro eq
        rw [← hm q, eq]
      · intro eq
        rw [eq, hm]
    change (q = mate p ∨ a q) ↔ mate q = q ∨ (mate q = p ∨ b (mate q))
    rw [h q, ee]
    grind

private theorem mirror_disjoint {α : Type u} {mate : α → α}
    {a b : Marks α} (hd : Disjoint a b) {p : α} (hp : free a b p)
    (hr : legal (add b p) a (some (mate p))) :
    Disjoint (add a (mate p)) (add b p) := by
  intro q own opp
  rcases own with rfl | own
  · exact hr.1 opp
  · rcases opp with rfl | opp
    · exact hp.1 own
    · exact hd q own opp

private theorem mirror_safe {n d : Nat} (hn : 2 ≤ n) {a b : Marks (Cell n d)}
    (h : Mirrors antipode a b) (hd : Disjoint a b) (safe : ¬ HasLine b) : ¬ HasLine a := by
  rintro ⟨l, ⟨i, hi⟩, full⟩
  by_cases hc : ∃ t, antipode (point l t) = point l t
  · obtain ⟨t, ht⟩ := hc
    obtain ⟨s, e, ne⟩ := line_through_fixed hi hn ht
    have opp : b (antipode (point l s)) := ((h _).mp (full s)).resolve_left ne
    exact hd _ (e.symm ▸ full s.rev) opp
  · apply safe
    have line : HasLine (fun p => b (antipode p)) :=
      ⟨l, ⟨i, hi⟩, fun t => ((h _).mp (full t)).resolve_left (fun eq => hc ⟨t, eq⟩)⟩
    have same : (fun p => b (antipode (antipode p))) = b := by funext p; simp
    simpa only [same] using hasLine_antipode line

private theorem mirror_survives {n d : Nat} (hn : 2 ≤ n) (k : Nat)
    {a b : Marks (Cell n d)} (h : Mirrors antipode a b) (hd : Disjoint a b) (hb : ¬ HasLine b) :
    survives HasLine k a b := by
  induction k generalizing a b with
  | zero => exact mirror_safe hn h hd hb
  | succ k ih =>
    refine ⟨mirror_safe hn h hd hb, fun p hp => ?_⟩
    classical
    by_cases loss : HasLine (add b p)
    · exact .inl loss
    · obtain ⟨legalReply, next⟩ := mirror_reply antipode_antipode h hp
      exact .inr ⟨some (antipode p), legalReply, ih next (mirror_disjoint hd hp legalReply) loss⟩

private theorem empty_safe {n d : Nat} (hn : 0 < n) : ¬ HasLine (empty (α := Cell n d)) := by
  rintro ⟨l, _, h⟩
  exact h ⟨0, hn⟩

private theorem fixed_coordinate {n : Nat} {x : Fin n} (hx : x.rev = x) :
    2 * x.val + 1 = n := by
  have h := congrArg Fin.val hx
  simp only [Fin.val_rev] at h
  omega

/-- Golomb and Hales, Theorem 2. The center opening avoids loss on every odd hypercube. -/
theorem odd_first_nonloss {n d : Nat} (hn : 2 ≤ n) (odd : n % 2 = 1) :
    ∃ (p : Cell n d), ∀ k, survives HasLine k (add empty p) empty := by
  let c : Cell n d := fun _ => ⟨n / 2, by omega⟩
  refine ⟨c, fun k => mirror_survives hn k ?_ (fun _ _ => id) (empty_safe (by omega))⟩
  intro p
  change (p = c ∨ False) ↔ antipode p = p ∨ False
  simp only [or_false]
  constructor
  · rintro rfl
    funext i
    apply Fin.ext
    change n - (n / 2) - 1 = n / 2
    omega
  · intro h
    funext i
    have eq := fixed_coordinate (show (p i).rev = p i from congrFun h i)
    apply Fin.ext
    change (p i).val = n / 2
    omega

/-- On an even hypercube of positive dimension, the second player can avoid loss. -/
theorem even_second_nonloss {n d : Nat} (hn : 2 ≤ n) (even : n % 2 = 0) (hd : 0 < d) :
    ∀ k, survives (@HasLine n d) k empty empty := by
  intro k
  apply mirror_survives hn k _ (fun _ _ => id) (empty_safe (by omega))
  intro p
  change False ↔ antipode p = p ∨ False
  simp only [or_false, false_iff]
  intro fixed
  let i : Fin d := ⟨0, hd⟩
  have eq := fixed_coordinate (show (p i).rev = p i from congrFun fixed i)
  omega

end TicTacToe.Misere
