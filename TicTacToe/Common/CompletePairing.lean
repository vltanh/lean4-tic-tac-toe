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

private theorem completeFrom (cells : List α) (P : Pairing α) (keep : α → Prop)
    (listed : ∀ x, P.mate x = x → ¬ keep x → x ∈ cells) :
    ∃ Q : Pairing α,
      (∀ x, P.mate x ≠ x → Q.mate x = P.mate x) ∧
      (∀ x, P.mate x = x → keep x → Q.mate x = x) ∧
      (∀ x y, Q.mate x = x → Q.mate y = y → ¬ keep x → ¬ keep y → x = y) := by
  classical
  induction cells generalizing P with
  | nil =>
    exact ⟨P, fun _ _ => rfl, fun _ hx _ => hx,
      fun x _ hx _ nx _ => (List.not_mem_nil (listed x hx nx)).elim⟩
  | cons p rest ih =>
    by_cases hp : P.mate p = p ∧ ¬ keep p
    · by_cases another : ∃ q, q ≠ p ∧ P.mate q = q ∧ ¬ keep q
      · obtain ⟨q, ne, hq, nq⟩ := another
        let Q := join P p q (Ne.symm ne) hp.1 hq
        have notP : Q.mate p ≠ p := by simpa [Q, join] using ne
        have notQ : Q.mate q ≠ q := by simpa [Q, join, ne] using Ne.symm ne
        have still (x : α) (hx : P.mate x ≠ x) : Q.mate x = P.mate x := by
          have xp : x ≠ p := fun e => hx (e.symm ▸ hp.1)
          have xq : x ≠ q := fun e => hx (e.symm ▸ hq)
          simp [Q, join, xp, xq]
        have fixed (x : α) (hx : P.mate x = x) (kx : keep x) : Q.mate x = x := by
          have xp : x ≠ p := fun e => hp.2 (e ▸ kx)
          have xq : x ≠ q := fun e => nq (e ▸ kx)
          simp [Q, join, xp, xq, hx]
        have reduced (x : α) (hx : Q.mate x = x) (nx : ¬ keep x) : x ∈ rest := by
          have xp : x ≠ p := fun e => notP (e ▸ hx)
          have xq : x ≠ q := fun e => notQ (e ▸ hx)
          have hx' : P.mate x = x := by simpa [Q, join, xp, xq] using hx
          exact (List.mem_cons.mp (listed x hx' nx)).resolve_left xp
        obtain ⟨R, preserved, kept, unique⟩ := ih Q reduced
        exact ⟨R, fun x hx => (preserved x (by simpa [still x hx] using hx)).trans (still x hx),
          fun x hx kx => kept x (fixed x hx kx) kx, unique⟩
      · refine ⟨P, fun _ _ => rfl, fun _ hx _ => hx, fun x y hx hy nx ny => ?_⟩
        have eq (z : α) (hz : P.mate z = z) (nz : ¬ keep z) : z = p := by
          apply Classical.byContradiction
          intro h
          exact another ⟨z, h, hz, nz⟩
        exact (eq x hx nx).trans (eq y hy ny).symm
    · exact ih P (fun x hx nx => (List.mem_cons.mp (listed x hx nx)).resolve_left
        (fun e => hp (e ▸ ⟨hx, nx⟩)))

/-- Fill the unpaired cells of a finite board while preserving every reserved pair. -/
theorem complete (P : Pairing α) (cells : List α) (all : ∀ x, x ∈ cells) :
    ∃ Q : Pairing α,
      (∀ x, P.mate x ≠ x → Q.mate x = P.mate x) ∧
      (∀ x y, Q.mate x = x → Q.mate y = y → x = y) := by
  obtain ⟨Q, preserves, _, single⟩ := completeFrom cells P (fun _ => False) (fun x _ _ => all x)
  exact ⟨Q, preserves, fun x y hx hy => single x y hx hy id id⟩

private theorem even_length_of_matched [DecidableEq α] (Q : Pairing α) (cells : List α)
    (nodup : cells.Nodup) (closed : ∀ x ∈ cells, Q.mate x ∈ cells)
    (matched : ∀ x ∈ cells, Q.mate x ≠ x) : cells.length % 2 = 0 := by
  match cells with
  | [] => rfl
  | p :: rest =>
    let q := Q.mate p
    have ne := matched p (by simp)
    have inRest : q ∈ rest := (List.mem_cons.mp (closed p (by simp))).resolve_left ne
    have distinct := List.nodup_cons.mp nodup
    have inErase (x : α) : x ∈ rest.erase q ↔ x ∈ rest ∧ x ≠ q := by
      rw [distinct.2.erase_eq_filter]
      simp
    have len := List.length_erase_of_mem inRest
    have positive := List.length_pos_of_mem inRest
    have parity := even_length_of_matched Q (rest.erase q) (distinct.2.erase q)
      (fun x hx => by
        obtain ⟨inRest', nx⟩ := (inErase x).mp hx
        refine (inErase _).mpr ⟨(List.mem_cons.mp (closed x (List.mem_cons_of_mem _ inRest'))).resolve_left ?_, ?_⟩
        · intro eq
          exact nx (by rw [← Q.swap x, eq])
        · intro eq
          exact distinct.1 (by rwa [← Q.swap x, eq, Q.swap] at inRest'))
      (fun x hx => matched x (List.mem_cons_of_mem _ ((inErase x).mp hx).1))
    simp only [List.length_cons]
    omega
termination_by cells.length
decreasing_by
  simp_wf
  exact Nat.lt_succ_of_le List.length_erase_le

private theorem draw_after_of_completion (P Q : Pairing α) {win : SixCube.Marks α → Prop}
    (cover : P.Covers win SixCube.empty) (preserves : ∀ x, P.mate x ≠ x → Q.mate x = P.mate x)
    (p : α) (fixed : ∀ q, Q.mate q = q → q = p) : Misere.DrawAfter win p := by
  apply Q.misere_draw_after _ p fixed
  intro m owned
  obtain ⟨x, ne, atX, atMate⟩ := cover m (fun _ _ h => h) owned
  exact ⟨x, preserves x ne ▸ ne, atX, preserves x ne ▸ atMate⟩

/-- Complete a pairing on an even board and use any opening. -/
theorem misere_draw_after_even (P : Pairing α) (cells : List α) (nodup : cells.Nodup)
    (all : ∀ x, x ∈ cells) (even : cells.length % 2 = 0)
    {win : SixCube.Marks α → Prop} (cover : P.Covers win SixCube.empty) (p : α) :
    Misere.DrawAfter win p := by
  classical
  obtain ⟨Q, preserves, single⟩ := P.complete cells all
  apply P.draw_after_of_completion Q cover preserves p
  intro q hq
  have inErase (x : α) : x ∈ cells.erase q ↔ x ≠ q := by
    rw [nodup.erase_eq_filter]
    simp [all]
  have parity := even_length_of_matched Q (cells.erase q) (nodup.erase q)
    (fun x hx => (inErase _).mpr (fun eq => (inErase _).mp hx (by rw [← Q.swap x, eq, hq])))
    (fun x hx eq => (inErase _).mp hx (single x q eq hq))
  have len := List.length_erase_of_mem (all q)
  have positive := List.length_pos_of_mem (all q)
  omega

/-- On an odd board, complete a pairing while keeping the opening unpaired. -/
theorem misere_draw_after_odd (P : Pairing α) (cells : List α) (nodup : cells.Nodup)
    (all : ∀ x, x ∈ cells) (odd : cells.length % 2 = 1)
    {win : SixCube.Marks α → Prop} (cover : P.Covers win SixCube.empty)
    (p : α) (hp : P.mate p = p) : Misere.DrawAfter win p := by
  classical
  obtain ⟨Q, preserves, kept, single⟩ :=
    completeFrom cells P (· = p) (fun x _ _ => all x)
  have fixed := kept p hp rfl
  apply P.draw_after_of_completion Q cover preserves p
  intro q hq
  apply Classical.byContradiction
  intro ne
  let rest := (cells.erase p).erase q
  have inErase (x : α) : x ∈ cells.erase p ↔ x ≠ p := by
    rw [nodup.erase_eq_filter]
    simp [all]
  have inRest (x : α) : x ∈ rest ↔ x ≠ p ∧ x ≠ q := by
    change x ∈ (cells.erase p).erase q ↔ _
    rw [(nodup.erase p).erase_eq_filter]
    simp [inErase]
  have parity := even_length_of_matched Q rest ((nodup.erase p).erase q)
    (fun x hx => by
      obtain ⟨np, nq⟩ := (inRest _).mp hx
      exact (inRest _).mpr ⟨fun eq => np (by rw [← Q.swap x, eq, fixed]),
        fun eq => nq (by rw [← Q.swap x, eq, hq])⟩)
    (fun x hx eq => by
      obtain ⟨np, nq⟩ := (inRest _).mp hx
      exact nq (single x q eq hq np ne))
  have firstLen := List.length_erase_of_mem (all p)
  have qMem := (inErase q).mpr ne
  have nextLen := List.length_erase_of_mem qMem
  have positive := List.length_pos_of_mem qMem
  change ((cells.erase p).erase q).length % 2 = 0 at parity
  omega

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
