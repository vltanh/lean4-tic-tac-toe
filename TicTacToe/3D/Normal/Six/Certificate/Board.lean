module

public import TicTacToe.«3D».Normal.Six.Certificate.Geometry
public import TicTacToe.«3D».Normal.Six.SixCube.Board
public import TicTacToe.Common.LocalFamilies

/-! Connect the numbered certificate to both geometric presentations of the cube. -/

@[expose] public section

namespace SixCube.Certificate

open TicTacToe.Bitboard (cell index lineMask mask)
open TicTacToe.LocalFamilies (Defense Win)
open SixCube (LocalBook Book Marks add empty restrictMarks)

private theorem side_pos : 0 < 6 := by decide

private theorem grid_book (D : Defense 216 targets.toList) :
    Book (@TicTacToe.HasLine 6 3) empty empty := by
  let grid : Point → TicTacToe.Cell 6 3 := cell side_pos (d := 3)
  have injective : Function.Injective grid := by
    intro p q h
    simpa [grid] using congrArg (index (n := 6) (d := 3)) h
  let G := (LocalBook.guard (Win targets.toList)).embed grid injective
  have cover (m : Marks (TicTacToe.Cell 6 3)) (w : TicTacToe.HasLine m) :
      Win targets.toList (restrictMarks grid m) := by
    obtain ⟨l, active, owned⟩ := w
    refine ⟨lineMask l, (target_geometry.mem_iff).mpr (TicTacToe.Bitboard.lineMask_mem active), ?_⟩
    intro q hq
    obtain ⟨t, tEq⟩ := (TicTacToe.Bitboard.lineMask_bit (n := 6) (d := 3) (l := l) q).mp hq
    have eq : TicTacToe.point l t = grid q := by
      simpa using congrArg (cell side_pos (d := 3)) tEq
    change m (grid q)
    exact eq ▸ owned t
  exact .leaf (G.cover cover) ⟨empty, fun _ => id, D⟩

theorem grid_draw (D : Defense 216 targets.toList) : TicTacToe.OrdinaryDraw 6 3 :=
  SixCube.book_either_order (grid_book D)

private def tupleCell (p : Point) : SixCube.Board.Cell :=
  let q := cell side_pos (d := 3) p
  (q 0, q 1, q 2)

private def numberOf (p : SixCube.Board.Cell) : Point := ⟨SixCube.Board.number p, SixCube.Board.number_lt p⟩

private theorem number_of_tuple (p : Point) : numberOf (tupleCell p) = p := by
  have checked : (List.finRange 216).all (fun q => numberOf (tupleCell q) == q) = true := by
    decide +kernel
  exact beq_iff_eq.mp (List.all_eq_true.mp checked p (List.mem_finRange p))

private theorem tuple_of_number (p : SixCube.Board.Cell) : tupleCell (numberOf p) = p := by
  have checked : SixCube.Board.cells.all (fun q => tupleCell (numberOf q) == q) = true := by
    decide +kernel
  obtain ⟨x, y, z⟩ := p
  have member : (x, y, z) ∈ SixCube.Board.cells := by
    simp [SixCube.Board.cells]
  exact beq_iff_eq.mp (List.all_eq_true.mp checked (x, y, z) member)

private def tupleLine (l : SixCube.Board.Line) : Nat :=
  mask ((List.finRange 6).map (fun t => numberOf (SixCube.Board.point l t)))

private theorem tuple_line_mem (l : SixCube.Board.Line) (mem : l ∈ SixCube.Board.lines) :
    tupleLine l ∈ targets.toList := by
  have checked : SixCube.Board.lines.all (fun q => targets.toList.contains (tupleLine q)) = true := by
    decide +kernel
  simpa using List.all_eq_true.mp checked l mem

theorem board_book (D : Defense 216 targets.toList) : Book SixCube.Board.win empty empty := by
  have injective : Function.Injective tupleCell := by
    intro p q h
    simpa only [number_of_tuple] using congrArg numberOf h
  let G := (LocalBook.guard (Win targets.toList)).embed tupleCell injective
  have cover (m : Marks SixCube.Board.Cell) (w : SixCube.Board.win m) :
      Win targets.toList (restrictMarks tupleCell m) := by
    obtain ⟨l, active, full⟩ := w
    refine ⟨tupleLine l, tuple_line_mem l active, ?_⟩
    intro p hp
    obtain ⟨q, hq, eq⟩ := (TicTacToe.Bitboard.mask_bit ..).mp hp
    obtain ⟨t, _, rfl⟩ := List.mem_map.mp hq
    have same : numberOf (SixCube.Board.point l t) = p := Fin.ext eq
    change m (tupleCell p)
    rw [← same, tuple_of_number]
    exact full t
  exact .leaf (G.cover cover) ⟨empty, fun _ => id, D⟩

end SixCube.Certificate
