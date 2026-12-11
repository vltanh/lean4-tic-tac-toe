module

public import TicTacToe.«3D».Normal.Four.Certificate.Rank0
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank0

/-! Every opening wins on the four-cube. -/

namespace TicTacToe

open SixCube (add empty)

namespace Qubic

open Ordinary (Symmetry)
open Bitboard (put)

private def openingSymmetries : Array (Point × Symmetry 4 3) := #[
  (0, sym0), (1, sym0), (1, sym8), (0, sym7), (1, sym64), (1, sym112),
  (1, sym118), (1, sym69), (1, sym66), (1, sym114), (1, sym116), (1, sym71),
  (0, sym2), (1, sym2), (1, sym10), (0, sym5), (1, sym96), (1, sym80),
  (1, sym85), (1, sym102), (1, sym16), (0, sym16), (0, sym23), (1, sym24),
  (1, sym18), (0, sym18), (0, sym21), (1, sym26), (1, sym98), (1, sym82),
  (1, sym87), (1, sym100), (1, sym97), (1, sym81), (1, sym84), (1, sym103),
  (1, sym17), (0, sym17), (0, sym22), (1, sym25), (1, sym19), (0, sym19),
  (0, sym20), (1, sym27), (1, sym99), (1, sym83), (1, sym86), (1, sym101),
  (0, sym1), (1, sym1), (1, sym9), (0, sym6), (1, sym65), (1, sym113),
  (1, sym119), (1, sym68), (1, sym67), (1, sym115), (1, sym117), (1, sym70),
  (0, sym3), (1, sym3), (1, sym11), (0, sym4)]

private def representative (p : Point) : Point × Symmetry 4 3 :=
  openingSymmetries[p.val]'(by exact p.isLt)

private theorem opening_orbits : ∀ p : Point,
    ((representative p).1 = 0 ∨ (representative p).1 = 1) ∧
    (representative p).2.forward (representative p).1 = p := by decide +kernel

private theorem all_openings (p q : Point) (ne : q ≠ p) : Winning 32 (put 0 p) (put 0 q) := by
  obtain ⟨orbit, sends⟩ := opening_orbits p
  let r := (representative p).1
  let s := (representative p).2
  change s.forward r = p at sends
  have legal : s.backward q ≠ r := by
    intro eq
    exact ne (by rw [← sends, ← s.forward_back q, eq])
  have base : Winning 32 (put 0 r) (put 0 (s.backward q)) := by
    change r = 0 ∨ r = 1 at orbit
    rcases orbit with eq | eq
    · rw [eq]
      exact opening_0 _ (eq ▸ legal)
    · rw [eq]
      exact opening_1 _ (eq ▸ legal)
  exact transported s (by simpa [put, Ordinary.Permutation.image_cell] using congrArg Bitboard.bit sends)
    (by simp [put, Ordinary.Permutation.image_cell, s.forward_back]) base

end Qubic

public theorem ordinary_four_cube_opening_win (p q : Cell 4 3) (different : q ≠ p) :
    ¬ HasLine (add empty q) ∧ Ordinary.Wins (@HasLine 4 3) 32 (add empty p) (add empty q) := by
  have hn : 0 < 4 := by decide
  have safe : ∀ r : Qubic.Point, Bitboard.hasLine Qubic.targets (Bitboard.put 0 r) = false :=
    by decide +kernel
  have distinct : Bitboard.index q ≠ Bitboard.index p := fun eq =>
    different (by simpa only [Bitboard.cell_index] using congrArg (Bitboard.cell hn) eq)
  refine ⟨?_, ?_⟩
  · intro line
    have test := (Bitboard.hasLine_iff (n := 4) (d := 3) (Bitboard.put 0 (Bitboard.index q))).mpr
      (by simpa only [Bitboard.marks_put hn, Bitboard.marks_zero, Bitboard.cell_index] using line)
    rw [Qubic.target_geometry, safe] at test
    contradiction
  · simpa only [Qubic.Winning, Ordinary.MaskWin, Bitboard.marks_put hn, Bitboard.marks_zero,
      Bitboard.cell_index] using Qubic.all_openings (Bitboard.index p) (Bitboard.index q) distinct

public theorem ordinary_four_cube_win :
    Ordinary.Wins (@HasLine 4 3) 33 empty empty := by
  simpa only [Qubic.Winning, Ordinary.MaskWin, Bitboard.marks_zero] using Qubic.win_0_0

end TicTacToe
