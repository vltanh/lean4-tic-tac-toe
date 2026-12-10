module

public import TicTacToe.«2D».Misere.Four.Certificate.Edge.Rank1
public import TicTacToe.Common.MisereSymmetry

namespace TicTacToe.FourSquare

/-- The corner opening suffices for the first player to draw or win. -/
public theorem corner_nonloss : Misere.Nonloss 4 2 1 0 :=
  safe_1_0

open Ordinary (Permutation Symmetry image)

private def involution (f : Fin 16 → Fin 16) (inv : ∀ p, f (f p) = p)
    (preserves : targets.all (fun line => targets.contains (image f line)) = true) :
    Symmetry 4 2 := by
  let permutation : Permutation 16 := ⟨f, f, inv, inv⟩
  have masks : Bitboard.lineMasks 4 2 = targets := by decide +kernel
  have proof : Ordinary.Preserves 4 2 permutation :=
    Ordinary.preserves_of_check _ (masks.symm ▸ preserves)
  exact ⟨permutation, proof, proof⟩

private def identity : Symmetry 4 2 :=
  involution id (by decide +kernel) (by decide +kernel)

private def flipColumn : Symmetry 4 2 :=
  involution (fun p => Fin.ofNat 16 (p.val ^^^ 3)) (by decide +kernel) (by decide +kernel)

private def flipRow : Symmetry 4 2 :=
  involution (fun p => Fin.ofNat 16 (p.val ^^^ 12)) (by decide +kernel) (by decide +kernel)

private def swapAxes : Symmetry 4 2 :=
  involution (fun p => Fin.ofNat 16 (4 * (p.val % 4) + p.val / 4))
    (by decide +kernel) (by decide +kernel)

private def swapShells : Symmetry 4 2 :=
  involution (fun p => Fin.ofNat 16 (p.val ^^^ 5)) (by decide +kernel) (by decide +kernel)

private def symmetries : List (Symmetry 4 2) :=
  [identity, flipColumn, flipRow, flipColumn.compose flipRow].flatMap fun reflections =>
    [reflections, reflections.compose swapAxes, reflections.compose swapShells,
      reflections.compose (swapAxes.compose swapShells)]

private theorem opening_orbits (p : Fin 16) :
    ∃ s, s ∈ symmetries ∧ (s.forward 0 = p ∨ s.forward 1 = p) := by
  have checked : ∀ q : Fin 16, symmetries.any (fun s => s.forward 0 == q || s.forward 1 == q) = true :=
    by decide +kernel
  obtain ⟨s, member, hit⟩ := List.any_eq_true.mp (checked p)
  exact ⟨s, member, (Bool.or_eq_true_iff.mp hit).imp beq_iff_eq.mp beq_iff_eq.mp⟩

public theorem opening_nonloss (p : Fin 16) : Misere.Nonloss 4 2 (Bitboard.put 0 p) 0 := by
  obtain ⟨s, _, atCorner | atEdge⟩ := opening_orbits p
  · rw [← atCorner]
    exact s.misere_opening (by decide) 0 corner_nonloss
  · rw [← atEdge]
    exact s.misere_opening (by decide) 1 safe_2_0

end TicTacToe.FourSquare
