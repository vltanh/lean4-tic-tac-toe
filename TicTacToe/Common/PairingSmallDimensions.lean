module

public import TicTacToe.Common.PairingTable

/-! Reserved pairs in dimensions zero and one. -/

namespace TicTacToe

open SixCube (empty)

public theorem zero_dimensional_pairing :
    ∃ P : Pairing (Cell n 0), P.Covers HasLine empty := by
  refine ⟨⟨id, fun _ => rfl⟩, fun m _ h => ?_⟩
  obtain ⟨_, ⟨i, _⟩, _⟩ := h
  exact i.elim0

private def edgeMate (hn : 2 ≤ n) (x : Fin n) : Fin n :=
  if x.val = 0 then ⟨1, by omega⟩
  else if x.val = 1 then ⟨0, by omega⟩
  else x

private theorem edgeMate_swap (hn : 2 ≤ n) (x : Fin n) : edgeMate hn (edgeMate hn x) = x := by
  by_cases h0 : x.val = 0
  · apply Fin.ext
    simp [edgeMate, h0]
  · by_cases h1 : x.val = 1
    · apply Fin.ext
      simp [edgeMate, h1]
    · simp [edgeMate, h0, h1]

public theorem one_dimensional_pairing (hn : 2 ≤ n) :
    ∃ P : Pairing (Cell n 1), P.Covers HasLine empty := by
  let mate (p : Cell n 1) : Cell n 1 := fun i => edgeMate hn (p i)
  refine ⟨⟨mate, fun p => funext fun i => edgeMate_swap hn (p i)⟩, ?_⟩
  rintro m _ ⟨l, ⟨i, hi⟩, full⟩
  have i0 : i = 0 := Fin.ext (by have := i.isLt; omega)
  subst i
  have owned (x : Fin n) : m (fun _ => x) := by
    have h (t : Fin n) : point l t = fun _ => (l 0).eval t := by
      funext j
      have eq : j = 0 := Fin.ext (by have := j.isLt; omega)
      rw [eq]
      rfl
    cases eq : l 0 with
    | fixed a => simp [eq, Axis.varies] at hi
    | rising => simpa [h x, eq, Axis.eval] using full x
    | falling => simpa [h x.rev, eq, Axis.eval] using full x.rev
  let p : Cell n 1 := fun _ => ⟨0, by omega⟩
  refine ⟨p, ?_, owned _, owned _⟩
  intro e
  have h := congrArg (fun f : Cell n 1 => (f 0).val) e
  change (edgeMate hn ⟨0, by omega⟩).val = 0 at h
  simp [edgeMate] at h

end TicTacToe
