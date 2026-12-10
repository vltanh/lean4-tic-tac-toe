module

public import TicTacToe.Common.Pairing

/-! Complete a partial pairing of a finite board by pairing off unused cells. -/

@[expose] public section

namespace TicTacToe.Pairing

variable {α : Type u}

private def join [DecidableEq α] (P : Pairing α) (p q : α) (ne : p ≠ q)
    (hp : P.mate p = p) (hq : P.mate q = q) : Pairing α where
  mate x := if x = p then q else if x = q then p else P.mate x
  swap := by
    intro x
    by_cases xp : x = p
    · subst x
      simp [Ne.symm ne]
    by_cases xq : x = q
    · subst x
      simp [Ne.symm ne]
    have mp : P.mate x ≠ p := by
      intro h
      exact xp (by rw [← P.swap x, h, hp])
    have mq : P.mate x ≠ q := by
      intro h
      exact xq (by rw [← P.swap x, h, hq])
    simp [xp, xq, mp, mq, P.swap]

private theorem completeFrom (cells : List α) (P : Pairing α)
    (listed : ∀ x, P.mate x = x → x ∈ cells) :
    ∃ Q : Pairing α,
      (∀ x, P.mate x ≠ x → Q.mate x = P.mate x) ∧
      (∀ x y, Q.mate x = x → Q.mate y = y → x = y) := by
  classical
  induction cells generalizing P with
  | nil => exact ⟨P, fun _ _ => rfl, fun x _ hx _ => (List.not_mem_nil (listed x hx)).elim⟩
  | cons p rest ih =>
    by_cases hp : P.mate p = p
    · by_cases another : ∃ q, q ≠ p ∧ P.mate q = q
      · obtain ⟨q, ne, hq⟩ := another
        let Q := join P p q (Ne.symm ne) hp hq
        have notP : Q.mate p ≠ p := by simpa [Q, join] using ne
        have notQ : Q.mate q ≠ q := by simpa [Q, join, ne] using Ne.symm ne
        have still (x : α) (hx : P.mate x ≠ x) : Q.mate x = P.mate x := by
          have xp : x ≠ p := fun e => hx (e.symm ▸ hp)
          have xq : x ≠ q := fun e => hx (e.symm ▸ hq)
          simp [Q, join, xp, xq]
        have reduced (x : α) (hx : Q.mate x = x) : x ∈ rest := by
          have xp : x ≠ p := fun e => notP (e ▸ hx)
          have xq : x ≠ q := fun e => notQ (e ▸ hx)
          have hx' : P.mate x = x := by simpa [Q, join, xp, xq] using hx
          exact (List.mem_cons.mp (listed x hx')).resolve_left xp
        obtain ⟨R, keep, unique⟩ := ih Q reduced
        exact ⟨R, fun x hx => (keep x (by simpa [still x hx] using hx)).trans (still x hx),
          unique⟩
      · refine ⟨P, fun _ _ => rfl, fun x y hx hy => ?_⟩
        have eq (z : α) (hz : P.mate z = z) : z = p := by
          apply Classical.byContradiction
          intro h
          exact another ⟨z, h, hz⟩
        exact (eq x hx).trans (eq y hy).symm
    · exact ih P (fun x hx => (List.mem_cons.mp (listed x hx)).resolve_left
        (fun e => hp (e ▸ hx)))

/-- Fill the unpaired cells of a finite board while preserving every reserved pair. -/
theorem complete (P : Pairing α) (cells : List α) (all : ∀ x, x ∈ cells) :
    ∃ Q : Pairing α,
      (∀ x, P.mate x ≠ x → Q.mate x = P.mate x) ∧
      (∀ x y, Q.mate x = x → Q.mate y = y → x = y) :=
  completeFrom cells P fun x _ => all x

theorem misere_draw_of_cover [Nonempty α] (P : Pairing α) (cells : List α) (all : ∀ x, x ∈ cells)
    {win : SixCube.Marks α → Prop} (cover : P.Covers win SixCube.empty) :
    Misere.Draw win := by
  obtain ⟨Q, preserves, one⟩ := P.complete cells all
  apply Q.misere_draw _ one
  intro m owned
  obtain ⟨p, ne, mp, mq⟩ := cover m (fun _ _ h => h) owned
  have e := preserves p ne
  rw [← e] at ne mq
  exact ⟨p, ne, mp, mq⟩

end TicTacToe.Pairing
