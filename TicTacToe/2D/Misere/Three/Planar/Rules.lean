module

public import Std

/-! Perfect play on the nine-square board. A mark at cell i has mask 2^i.
    The eight masks are the rows, columns and diagonals in row-major order. -/
@[expose] public section
namespace Plane

def line (m : Nat) : Bool :=
  ((m &&& 7) == 7) || ((m &&& 56) == 56) || ((m &&& 448) == 448) ||
  ((m &&& 73) == 73) || ((m &&& 146) == 146) || ((m &&& 292) == 292) ||
  ((m &&& 273) == 273) || ((m &&& 84) == 84)

def moves : List Nat := [16, 1, 256, 4, 64, 2, 128, 8, 32]

/-- Form a line mask from the indices of its three distinct cells. -/
def tripleMask (a b c : Nat) : Nat := 2 ^ a + 2 ^ b + 2 ^ c

/-- The rows, columns, and diagonals of the board with cell number `x + 3*y`. -/
def geometricMasks : List Nat :=
  (List.range 3).map (fun y => tripleMask (3 * y) (3 * y + 1) (3 * y + 2)) ++
  (List.range 3).map (fun x => tripleMask x (x + 3) (x + 6)) ++
  [tripleMask 0 4 8, tripleMask 2 4 6]

theorem line_geometry (m : Nat) :
    line m = geometricMasks.any (fun mask => (m &&& mask) == mask) := by
  have masks : geometricMasks = [7, 56, 448, 73, 146, 292, 273, 84] := rfl
  rw [masks]
  simp only [line, List.any_cons, List.any_nil, Bool.or_assoc, Bool.or_false]

theorem move_geometry :
    moves.Perm ((List.range 9).map (fun i => 2 ^ i)) := by
  decide

def immediate (misere : Bool) (m t p : Nat) : Option Bool :=
  if (m ||| t) &&& p != 0 then some false
  else if line (m ||| p) then some (!misere)
  else none

def next (a : Option Bool) (child : Unit → Bool) : Bool :=
  match a with
  | some v => v
  | none => !child ()

/-- With strict=true, the mover must win. Otherwise a draw suffices.
    A safe nonterminal move switches these complementary objectives. -/
def canForce (misere : Bool) : Nat → Bool → Nat → Nat → Bool
  | 0, strict, _, _ => !strict
  | k + 1, strict, m, t => moves.any fun p =>
      next (immediate misere m t p) (fun _ => canForce misere k (!strict) t (m ||| p))

def opening (misere strict : Bool) (i : Fin 9) : Bool :=
  !canForce misere 8 (!strict) 0 (2 ^ i.val)

abbrev value (g : Bool) (k : Nat) (s : Bool) (m t p : Nat) :=
  next (immediate g m t p) (fun _ => canForce g k (!s) t (m ||| p))

theorem terminal {g k s m t p v} (h : immediate g m t p = some v) :
    value g k s m t p = v := by simp only [value, h, next]

theorem continued {g k s m t p v} (h : immediate g m t p = none)
    (child : canForce g k (!s) t (m ||| p) = !v) :
    value g k s m t p = v := by simp [value, h, next, child]

theorem oneMove {g k s m t p} (hp : p ∈ moves) (h : value g k s m t p = true) :
    canForce g (k + 1) s m t = true :=
  List.any_eq_true.mpr ⟨p, hp, h⟩

theorem allMoves {g k s m t} (a : value g k s m t 16 = false)
    (b : value g k s m t 1 = false) (c : value g k s m t 256 = false)
    (d : value g k s m t 4 = false) (e : value g k s m t 64 = false)
    (f : value g k s m t 2 = false) (h : value g k s m t 128 = false)
    (i : value g k s m t 8 = false) (j : value g k s m t 32 = false) :
    canForce g (k + 1) s m t = false := by
  apply List.any_eq_false.mpr
  intro p hp
  change ¬value g k s m t p = true
  rw [Bool.not_eq_true]
  simp [moves] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    first | exact a | exact b | exact c | exact d | exact e | exact f | exact h | exact i | exact j
end Plane
