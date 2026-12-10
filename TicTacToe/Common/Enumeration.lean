module

public import TicTacToe.Common.Board

/-! Enumerations of cells and lines, ordered by their coordinates. -/

@[expose] public section

namespace TicTacToe

def grid (entries : List α) : (d : Nat) → List (Fin d → α)
  | 0 => [Fin.elim0]
  | d + 1 => entries.flatMap fun x => (grid entries d).map (Fin.cases x)

theorem mem_grid {entries : List α} (exhaustive : ∀ x, x ∈ entries) :
    ∀ d (p : Fin d → α), p ∈ grid entries d := by
  intro d
  induction d with
  | zero =>
    intro p
    have h : p = Fin.elim0 := by funext i; exact i.elim0
    simp [grid, h]
  | succ d ih =>
    intro p
    have h : Fin.cases (p 0) (fun i : Fin d => p i.succ) = p := by
      funext i
      cases i using Fin.cases with
      | zero => rfl
      | succ i => rfl
    exact List.mem_flatMap.mpr
      ⟨p 0, exhaustive _, List.mem_map.mpr ⟨fun i => p i.succ, ih _, h⟩⟩

def cells (n d : Nat) : List (Cell n d) :=
  grid (List.finRange n) d

theorem mem_cells (p : Cell n d) : p ∈ cells n d :=
  mem_grid List.mem_finRange d p

def axes (n : Nat) : List (Axis n) :=
  (List.finRange n).map Axis.fixed ++ [.rising, .falling]

theorem mem_axes (a : Axis n) : a ∈ axes n := by
  cases a <;> simp [axes]

def lines (n d : Nat) : List (Line n d) :=
  grid (axes n) d

theorem mem_lines (l : Line n d) : l ∈ lines n d :=
  mem_grid mem_axes d l

def cellEq (p q : Cell n d) : Bool := (List.finRange d).all fun i => p i == q i

theorem cellEq_iff (p q : Cell n d) : cellEq p q = true ↔ p = q := by
  constructor
  · intro h
    funext i
    exact beq_iff_eq.mp (List.all_eq_true.mp h i (List.mem_finRange i))
  · rintro rfl
    simp [cellEq]

/-- Write the coordinates of a cell as the digits of a natural number. -/
def encode (p : Cell n d) : Nat :=
  (List.finRange d).foldl (fun code i => code * n + (p i).val) 0

def decode (n d id : Nat) (hn : 0 < n) : Cell n d :=
  fun i => ⟨(id / n ^ (d - 1 - i.val)) % n, Nat.mod_lt _ hn⟩

end TicTacToe
