import FiveCube.Census
import FiveCube.SliceSix

namespace FiveCube.SliceOpenings

set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- Keep the five horizontal boards of the round-six certificate.
    A template may add one O mark and replace or remove transverse pairs. -/
private structure Template where
  extraO : Option Nat
  remove : List Nat
  add : List (Nat × Nat)
  deriving Inhabited

private def templates : List Template := [
  ⟨none, [8], [(50,54)]⟩,
  ⟨none, [23], [(72,120)]⟩,
  ⟨none, [15,23], [(97,96),(72,120)]⟩,
  ⟨none, [20], [(112,120)]⟩,
  ⟨some 12, [1], []⟩,
  ⟨some 15, [2,23,25], [(96,120)]⟩,
  ⟨some 16, [2,18], [(113,114)]⟩,
  ⟨some 19, [2,23], [(72,120)]⟩,
  ⟨some 22, [3,8], [(50,54)]⟩,
  ⟨some 23, [3,8], [(50,54)]⟩,
  ⟨some 26, [4,15,23], [(97,96),(72,120)]⟩,
  ⟨some 27, [4,20], [(104,120)]⟩,
  ⟨some 29, [4,8], [(50,54)]⟩,
  ⟨some 37, [5,8,21], [(50,54)]⟩,
  ⟨some 38, [5,12,13,21,22,24], [(79,75),(83,82),(37,49),(99,81),(5,31)]⟩,
  ⟨some 39, [5,23], [(96,120)]⟩,
  ⟨some 42, [6,8], [(50,54)]⟩,
  ⟨some 52, [8,23], [(72,120)]⟩,
  ⟨some 54, [1,8], [(10,13)]⟩,
  ⟨some 57, [9,23,24], [(72,120)]⟩,
  ⟨some 66, [10,20], [(104,120)]⟩,
  ⟨some 73, [8,11], [(50,54)]⟩,
  ⟨some 84, [8,13], [(50,54)]⟩,
  ⟨some 87, [1,14,22], [(10,13)]⟩,
  ⟨some 89, [14,22], [(99,87)]⟩,
  ⟨some 96, [8,15,23], [(50,54)]⟩,
  ⟨some 106, [13,17,22,24], [(83,82),(99,81),(5,109)]⟩,
  ⟨some 110, [18,23], [(72,120)]⟩,
  ⟨some 111, [18], []⟩,
  ⟨some 112, [1,18,20], [(10,13)]⟩,
  ⟨some 112, [18,20,23], [(96,120)]⟩,
  ⟨some 117, [19], []⟩]

private def oMarks (t : Template) := SliceSix.oMarks ++ t.extraO.toList

private def pairs (t : Template) : List (Nat × Nat) :=
  (SliceSix.pairs.zipIdx.filterMap fun (ab,i) =>
    if t.remove.contains i then none else some ab) ++ t.add

private def onBoard (p : Nat) : Bool :=
  SliceSix.has SliceSix.planeMasks[p % 5]! (p / 5)

private def lineMasks := SliceSix.allLines.map fun l =>
  (SliceSix.bm l, l.all (fun p => p % 5 == l.head! % 5))

private def valid (t : Template) : Bool :=
  let os := oMarks t
  let ps := pairs t
  let used := ps.flatMap fun (a,b) => [a,b]
  let om := SliceSix.bm os
  let pairMasks := ps.map fun (a,b) => SliceSix.bit a ||| SliceSix.bit b
  decide (os ++ used).Nodup && (os ++ used).all (· < 125) &&
    used.all (fun p => !(onBoard p)) && lineMasks.all fun (m,horizontal) =>
      m &&& om != m && (m &&& om != 0 || horizontal ||
        pairMasks.any (fun p => m &&& p == p))

theorem transverse_covers : templates.all valid = true := by decide +kernel

/-- Any sufficiently large set of empty cells outside all five local boards
    and every transverse pair can accommodate the X marks. For these templates
    even the entire set of such cells is line-free. -/
private structure Leaf where
  o : List Nat
  first : List Nat
  deriving Inhabited

private def leaf (t : Template) : Leaf :=
  let os := oMarks t
  let used := os ++ (pairs t).flatMap fun (a,b) => [a,b]
  let blocked := SliceSix.bm used
  let free := (List.range 125).filter fun p => !(onBoard p) && !(SliceSix.has blocked p)
  let mask := SliceSix.bm free
  let live := free.length >= os.length && lineMasks.all (fun (m,_) => m &&& mask != m)
  ⟨os, if live then free else []⟩

private def cases : List (Cell × Cell) :=
  (representatives.filter (· != (2,2,2))).flatMap fun a => (replies a).map fun b => (a,b)

/-- Each canonical opening has a template and a symmetry transporting the
    prescribed first marks to cells in that template. -/
private def witnesses : List (Nat × Nat) := [
  (9,12), (8,12), (0,5), (25,56), (21,133), (26,5), (9,133), (13,2), (8,133),
  (0,101), (0,24), (14,69), (3,137), (6,152), (13,5), (16,69), (24,24), (22,24),
  (12,5), (0,5), (4,133), (18,5), (0,5), (0,7), (8,8), (9,8), (10,2),
  (5,138), (11,2), (12,2), (26,39), (14,7), (11,70), (13,2), (15,2), (2,94),
  (5,76), (16,2), (22,34), (26,144), (0,2), (27,90), (0,7), (7,83), (21,39),
  (27,7), (4,2), (18,34), (28,7), (9,39), (1,90), (8,2), (1,83), (6,2),
  (5,2), (31,7), (7,2), (25,39), (19,83), (13,129), (0,2), (17,83), (20,2),
  (24,144), (23,34), (24,34), (0,2), (5,73), (14,82), (10,87), (0,65), (7,76),
  (7,185), (6,89), (15,97), (8,76), (11,132), (4,68), (0,105), (5,76), (18,128),
  (6,153), (0,89), (14,68), (11,73), (14,164), (13,65), (10,68), (0,92), (14,65),
  (5,153), (26,113), (28,113), (4,132), (19,65), (0,65), (8,97), (31,108), (4,97),
  (0,73), (5,73), (27,68), (0,93), (5,93), (14,102), (9,76), (8,76), (21,110),
  (4,68), (6,107), (6,76), (28,69), (12,68), (15,68), (11,68), (16,76), (13,68),
  (10,68), (0,93), (27,119), (22,102), (24,85), (17,68), (0,68), (31,110), (20,76),
  (30,102), (26,102), (28,68), (0,32), (12,132), (18,132), (25,49), (15,67), (5,40),
  (22,148), (11,9), (0,57), (16,41), (23,17), (18,4), (15,129), (30,33), (20,9),
  (13,32), (0,32), (0,41), (9,36), (8,32), (25,48), (21,132), (29,0)]

/-- The four body diagonals consist of cells whose coordinates each equal
    the first coordinate or its reflection in the central layer. -/
def onBodyDiagonal (c : Cell) : Bool :=
  let x := c.1.val
  [c.2.1.val,c.2.2.val].all fun u => u == x || u + x == 4

private def fits (ls : Array Leaf) (ws : Array Word) (row : (Cell × Cell) × (Nat × Nat)) : Bool :=
  let ((a,b),(i,j)) := row
  let l := ls[i]!
  let w := ws[j]!
  i < ls.size && j < ws.size && l.o.length == (if onBodyDiagonal b then 6 else 7) &&
    l.first.contains (code (applyWord w a)) && l.o.contains (code (applyWord w b))

/-- The certified nonterminal leaves occur after six rounds for a body-diagonal
    O opening and seven for all other O openings, whenever X opens off-center. -/
theorem noncenter_opening_witnesses :
    cases.length = 152 ∧ cases.length = witnesses.length ∧
    (cases.zip witnesses).all (fits (templates.map leaf).toArray frames.toArray) = true := by
  decide +kernel

theorem opening_counts :
    [true,false].map (fun v => (cases.filter (fun (_,o) => onBodyDiagonal o == v)).length) =
      [27,125] := by decide +kernel

end FiveCube.SliceOpenings
