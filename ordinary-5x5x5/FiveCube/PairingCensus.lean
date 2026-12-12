import FiveCube.Positions

namespace FiveCube.PairingCensus

open Pairing (Point Leaf)

set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def unblocked (d : Leaf) : List Pairing.Line :=
  Pairing.lines.filter fun l => !(l.any (d.o.contains ·))

private def ends (d : Leaf) (l : Pairing.Line) : List Point :=
  l.filter fun p => d.mate p != p && l.contains (d.mate p)

theorem leaf10_line_slots :
    (unblocked Pairing.leaf10).length = 52 ∧
    (unblocked Pairing.leaf10).all (fun l => (ends Pairing.leaf10 l).length == 2) = true := by
  decide

/-- Matched slots that can be made free by one further reassignment. -/
private def expand (d : Leaf) (reached : List Point) : List Point :=
  (reached ++ ((unblocked d).filter (fun l => l.any reached.contains)).flatMap
    (ends d)).eraseDups

private def levels (d : Leaf) : Nat → List Point
  | 0 => Pairing.availableUnmatched d
  | n+1 => expand d (levels d n)

theorem leaf10_all_points_exchangeable :
    (List.finRange 125).all (fun p =>
      Pairing.leaf10.o.contains p || (levels Pairing.leaf10 4).contains p) = true := by
  set_option maxRecDepth 20000 in set_option maxHeartbeats 0 in decide +kernel

/-- Adding any of these cells blocks a previously open line. -/
theorem extension_cells :
    ([2,7,12] : List Point).all (fun p =>
      (unblocked Pairing.leaf10).any (·.contains p) &&
      !Pairing.lines.any (fun l => l.all (p :: Pairing.leaf10.o).contains)) = true := by
  decide +kernel

/-- One coordinate-plane reply costs an extra round unless one player has
    already taken the center. -/
def rounds (x o : Cell) : Nat :=
  if x = (2,2,2) then 12
  else if o ≠ (2,2,2) ∧ (o.1 = 2 ∨ o.2.1 = 2 ∨ o.2.2 = 2) then 11
  else 10

private def cases : List (Cell × Cell) :=
  representatives.flatMap fun a => (replies a).map fun b => (a,b)

private def motions : List Nat :=
  [132, 4, 4, 4, 4, 19, 51, 4, 72, 1, 1, 6, 4, 133, 6, 74, 74, 129,
   5, 1, 129, 97, 1, 0, 0, 133, 36, 4, 0, 0, 32, 64, 64, 0, 72, 4,
   128, 8, 129, 139, 0, 2, 4, 133, 66, 66, 2, 74, 74, 128, 4, 10, 0, 1,
   37, 10, 33, 5, 128, 130, 0, 131, 105, 97, 33, 105, 5, 133, 1, 139, 0, 132,
   36, 4, 0, 64, 64, 0, 4, 128, 8, 132, 0, 2, 66, 66, 2, 128, 4, 10,
   1, 37, 10, 128, 130, 0, 105, 97, 33, 5, 133, 1, 0, 132, 0, 36, 64, 64,
   0, 37, 3, 8, 4, 2, 66, 66, 2, 128, 4, 10, 1, 10, 128, 0, 99, 107,
   35, 32, 9, 0, 132, 0, 4, 0, 4, 36, 2, 0, 2, 2, 96, 96, 32, 98,
   34, 0, 0, 129, 9, 5, 1, 1, 0, 27, 132, 0, 2]

private def fits (moves : List Word) (r : (Cell × Cell) × Nat) : Bool :=
  let (x,o) := r.1
  let motion := moves[r.2]?.getD []
  let a := idOf (applyWord motion x)
  let b := idOf (applyWord motion o)
  match rounds x o with
  | 10 => !Pairing.leaf10.o.contains a && Pairing.leaf10.o.contains b
  | 11 => !Pairing.leaf10.o.contains a && a != b && ([2,7,12] : List Point).contains b
  | _ => a == 62 && Pairing.leaf12AllReplies.o.contains b

/-- Each coordinate transformation maps the opening to a certified template
    of the depth specified by the geometric classification. -/
theorem opening_templates :
    cases.length = motions.length ∧ (cases.zip motions).all (fits frames) = true := by
  decide +kernel

theorem orbit_counts :
    [10,11,12].map (fun t => (cases.filter (fun (x,o) => rounds x o == t)).length) =
      [73,79,5] := by decide +kernel

end FiveCube.PairingCensus
