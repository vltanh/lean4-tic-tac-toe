module

public import TicTacToe.«3D».Normal.Seven.Certificate

/-! An opening plan chooses a free response and ends in a reserve matching. -/

@[expose] public section

namespace TicTacToe.SevenCube

open Bitboard (cell index)
open SixCube (Book add empty free)

private theorem side_pos : 0 < 7 := by decide

private def pos (p : Point) : Cell 7 3 := cell side_pos (d := 3) p

private theorem state_cons (p : Point) (ps : List Point) :
    state (p :: ps) = add (state ps) (pos p) := by
  exact Bitboard.marks_put (d := 3) side_pos _ p

private theorem state_nil : state [] = empty := Bitboard.marks_zero

private theorem avoids_line (a : List Point) (short : a.length < 7) : ¬ HasLine (state a) := by
  rintro ⟨l, ⟨i, hi⟩, covered⟩
  let points := (List.finRange 7).map (fun t => index (point l t))
  have injective : Function.Injective (fun t => index (point l t)) := by
    intro s t h
    exact point_injective hi (by simpa using congrArg (cell side_pos (d := 3)) h)
  have unique : points.Nodup :=
    List.pairwise_map.mpr ((List.nodup_finRange _).imp fun neq eq => neq (injective eq))
  have included : points ⊆ a := by
    intro p hp
    obtain ⟨t, _, rfl⟩ := List.mem_map.mp hp
    exact (state_mem ..).mp (covered t)
  have enough : 7 ≤ a.length := by simpa [points] using unique.length_le_of_subset included
  omega

theorem book_step (a b : List Point) (short : a.length + 1 < 7)
    (answers : ∀ p, p ∉ a → p ∉ b →
      ∃ q, q ∉ p :: a ∧ q ∉ b ∧ Book HasLine (state (p :: a)) (state (q :: b))) :
    Book (@HasLine 7 3) (state a) (state b) := by
  classical
  let given (p : Cell 7 3) (hp : free (state a) (state b) p) :=
    answers (index p) (fun m => hp.1 ((state_mem ..).mpr m)) (fun m => hp.2 ((state_mem ..).mpr m))
  let reply (p : Cell 7 3) (hp : free (state a) (state b) p) := Classical.choose (given p hp)
  have extend (p : Cell 7 3) : state (index p :: a) = add (state a) p := by
    rw [state_cons]
    simp [pos]
  refine .fork (avoids_line a (by omega)) (fun p hp => some (pos (reply p hp))) ?_ ?_ ?_
  · intro p _
    rw [← extend]
    exact avoids_line _ short
  · intro p hp
    have valid := Classical.choose_spec (given p hp)
    rw [← extend]
    refine ⟨fun m => valid.1 ?_, fun m => valid.2.1 ?_⟩
    · simpa only [pos, state_mem, Bitboard.index_cell] using m
    · simpa only [pos, state_mem, Bitboard.index_cell] using m
  · intro p hp
    have next : Book HasLine (state (index p :: a)) (state (reply p hp :: b)) :=
      (Classical.choose_spec (given p hp)).2.2
    simpa only [extend, state_cons, SixCube.record] using next

inductive Plan (settled : List Point) : List Point → Nat → Prop where
  | finish : Certified b (k + settled.length) → Plan settled b k
  | respond (options : List Point) (distinct : options.Nodup)
      (enough : k + 1 < options.length) (short : k + settled.length + 1 < 7)
      (unused : ∀ q ∈ options, q ∉ b ∧ q ∉ settled)
      (child : ∀ q ∈ options, Plan settled (q :: b) (k + 1)) : Plan settled b k

theorem Plan.play {b settled : List Point} {k : Nat} (plan : Plan settled b k) {a : List Point}
    (size : a.length = k) (separate : ∀ p ∈ a ++ settled, p ∉ b) :
    Book (@HasLine 7 3) (state (a ++ settled)) (state b) := by
  classical
  induction plan generalizing a with
  | finish cert => exact cert.book (by simp [size]) separate
  | @respond k b options distinct enough short unused _ ih =>
    apply book_step (a ++ settled) b (by simpa [size] using short)
    intro p _ hpb
    have existsFree : ∃ q ∈ options, q ∉ p :: a := by
      apply Classical.byContradiction
      intro noFree
      have included : options ⊆ p :: a := by
        intro q hq
        exact Classical.byContradiction fun no => noFree ⟨q, hq, no⟩
      have bound := distinct.length_le_of_subset included
      simp only [List.length_cons, size] at bound
      omega
    obtain ⟨q, hq, hfree⟩ := existsFree
    have avoid : q ∉ p :: (a ++ settled) := by
      have elsewhere := (unused q hq).2
      intro h
      rcases List.mem_cons.mp h with eq | rest
      · exact hfree (List.mem_cons.mpr (.inl eq))
      · exact (List.mem_append.mp rest).elim (fun ma => hfree (.tail _ ma)) elsewhere
    refine ⟨q, avoid, (unused q hq).1, ih q hq (a := p :: a) (by simp [size]) ?_⟩
    intro t ht own
    rcases List.mem_cons.mp own with rfl | blocked
    · exact avoid ht
    · exact (List.mem_cons.mp ht).elim (fun eq => hpb (eq ▸ blocked)) fun old =>
        separate t old blocked

theorem open_book (central : Plan [171] [228] 0) (noncentral : Plan [] [171] 1) :
    Book (@HasLine 7 3) empty empty := by
  rw [← state_nil]
  apply book_step [] [] (by decide)
  intro p _ _
  by_cases center : p = (171 : Point)
  · subst p
    refine ⟨228, by decide, by simp, central.play (a := []) rfl ?_⟩
    intro q hq
    have eq := List.mem_singleton.mp hq
    subst q
    decide
  · refine ⟨171, by simp [Ne.symm center], by simp, noncentral.play (a := [p]) rfl ?_⟩
    intro q hq
    have eq := List.mem_singleton.mp hq
    simp [eq, center]

end TicTacToe.SevenCube
