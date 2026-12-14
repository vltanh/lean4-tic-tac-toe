import Std

namespace FiveCube.PlanarOpening

abbrev Digit := Fin 5
abbrev Point := Digit × Digit

def board : List Point :=
  (List.finRange 5).flatMap fun x => (List.finRange 5).map fun y => (x,y)

def lines : List (List Point) :=
  ((List.finRange 5).map fun i => (List.finRange 5).map fun j => (i,j)) ++
  ((List.finRange 5).map fun i => (List.finRange 5).map fun j => (j,i)) ++
  [(List.finRange 5).map fun i => (i,i),
   (List.finRange 5).map fun i => (i,⟨4-i.val, by omega⟩)]

def collinear (a b p : Point) : Bool :=
  let dx (u v : Digit) : Int := Int.ofNat u.val - Int.ofNat v.val
  dx b.1 a.1 * dx p.2 a.2 == dx b.2 a.2 * dx p.1 a.1

/-- Grant Maker the entire carrier, and discard the carrier itself if it is
one of the twelve square winning lines. After projection any genuine winning
line on that carrier has already been blocked. -/
def initialWeights (a b : Point) : List (List Point × Nat) :=
  lines.filterMap fun l =>
    match l.countP (collinear a b) with
    | 0 => some (l,1)
    | 1 => some (l,2)
    | _ => none

def postWeight (w : List (List Point × Nat)) (p : Point) : Nat :=
  (w.map fun (l,n) => if p ∈ l then 2*n else n).sum

def check (a b : Point) : Bool :=
  a == b || let w := initialWeights a b
            board.all fun p => collinear a b p || postWeight w p ≤ 28

set_option maxRecDepth 32768
set_option maxHeartbeats 100000000

private theorem anchor_0_0 : board.all (check (0,0)) = true := by decide
private theorem anchor_0_1 : board.all (check (0,1)) = true := by decide
private theorem anchor_0_2 : board.all (check (0,2)) = true := by decide
private theorem anchor_0_3 : board.all (check (0,3)) = true := by decide
private theorem anchor_0_4 : board.all (check (0,4)) = true := by decide
private theorem anchor_1_0 : board.all (check (1,0)) = true := by decide
private theorem anchor_1_1 : board.all (check (1,1)) = true := by decide
private theorem anchor_1_2 : board.all (check (1,2)) = true := by decide
private theorem anchor_1_3 : board.all (check (1,3)) = true := by decide
private theorem anchor_1_4 : board.all (check (1,4)) = true := by decide
private theorem anchor_2_0 : board.all (check (2,0)) = true := by decide
private theorem anchor_2_1 : board.all (check (2,1)) = true := by decide
private theorem anchor_2_2 : board.all (check (2,2)) = true := by decide
private theorem anchor_2_3 : board.all (check (2,3)) = true := by decide
private theorem anchor_2_4 : board.all (check (2,4)) = true := by decide
private theorem anchor_3_0 : board.all (check (3,0)) = true := by decide
private theorem anchor_3_1 : board.all (check (3,1)) = true := by decide
private theorem anchor_3_2 : board.all (check (3,2)) = true := by decide
private theorem anchor_3_3 : board.all (check (3,3)) = true := by decide
private theorem anchor_3_4 : board.all (check (3,4)) = true := by decide
private theorem anchor_4_0 : board.all (check (4,0)) = true := by decide
private theorem anchor_4_1 : board.all (check (4,1)) = true := by decide
private theorem anchor_4_2 : board.all (check (4,2)) = true := by decide
private theorem anchor_4_3 : board.all (check (4,3)) = true := by decide
private theorem anchor_4_4 : board.all (check (4,4)) = true := by decide

private theorem square_points : board = [
  (0,0), (0,1), (0,2), (0,3), (0,4),
  (1,0), (1,1), (1,2), (1,3), (1,4),
  (2,0), (2,1), (2,2), (2,3), (2,4),
  (3,0), (3,1), (3,2), (3,3), (3,4),
  (4,0), (4,1), (4,2), (4,3), (4,4)] := by decide

private theorem checked : board.all (fun a => board.all (check a)) = true := by
  let ok := fun a => board.all (check a)
  change board.all ok = true
  rw [square_points]
  simp only [List.all_cons, List.all_nil, ok,
    anchor_0_0, anchor_0_1, anchor_0_2, anchor_0_3, anchor_0_4,
    anchor_1_0, anchor_1_1, anchor_1_2, anchor_1_3, anchor_1_4,
    anchor_2_0, anchor_2_1, anchor_2_2, anchor_2_3, anchor_2_4,
    anchor_3_0, anchor_3_1, anchor_3_2, anchor_3_3, anchor_3_4,
    anchor_4_0, anchor_4_1, anchor_4_2, anchor_4_3, anchor_4_4, Bool.true_and]

private theorem board_mem (a : Point) : a ∈ board := by
  cases a with
  | mk i j =>
    simp [board, List.mem_flatMap, List.mem_map]

/-- The pessimistic projected potential is at most 28/32 immediately after
the first off-carrier move, for every projected opening. -/
theorem planar_bound (a b p : Point) (hab : a ≠ b) (hp : collinear a b p = false) :
    postWeight (initialWeights a b) p ≤ 28 := by
  have hb := List.all_eq_true.mp (List.all_eq_true.mp checked a (board_mem a)) b (board_mem b)
  have hr : board.all (fun t => collinear a b t || decide (postWeight (initialWeights a b) t ≤ 28)) = true := by
    simpa [check, hab] using hb
  simpa [hp] using List.all_eq_true.mp hr p (board_mem p)

/-- The conservative projected bound is attained on a diagonal carrier. -/
theorem planar_bound_attained :
    postWeight (initialWeights (0,0) (1,1)) (4,0) = 28 := by decide

end FiveCube.PlanarOpening
