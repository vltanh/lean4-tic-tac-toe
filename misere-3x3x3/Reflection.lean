import Std.Tactic.BVDecide

/-!
# Reflection in two-colour misère cubic tic-tac-toe

A bitboard names the cells owned by one player. Cell (x,y,z) has bit
x + 3*y + 9*z. Reversing all 27 bits reflects through the central cell.
The checked theorems below give the board geometry, rule out a full drawn
colouring and establish the safety invariant for the centre strategy.
-/

namespace CubicMisere

abbrev Board := BitVec 27

/-- Enumerate triples by their ordered endpoints and integral midpoint. -/
def geometricLineMasks : List Board := Id.run do
  let mut result : List Board := []
  for a in [:27] do
    for c in [a + 1:27] do
      let sx := a % 3 + c % 3
      let sy := a / 3 % 3 + c / 3 % 3
      let sz := a / 9 + c / 9
      if sx % 2 == 0 && sy % 2 == 0 && sz % 2 == 0 then
        let b := sx / 2 + 3 * (sy / 2) + 9 * (sz / 2)
        result := (BitVec.ofNat 27 (2^a + 2^b + 2^c)) :: result
  return result.reverse

/-- The explicit expansion keeps the Boolean proofs small. -/
def lineMasks : List Board :=
  [
    7, 73, 273, 262657, 1049601, 16781313,
    67117057, 146, 525314, 33562626, 84, 292,
    263172, 1050628, 16785412, 67125252, 56, 2101256,
    8396808, 4202512, 2105376, 8405024, 448, 266304,
    1056832, 16810048, 67174464, 532608, 33620096, 270592,
    1065216, 16843008, 67240192, 3584, 37376, 139776,
    74752, 43008, 149504, 28672, 229376, 1835008,
    19136512, 71565312, 38273024, 22020096, 76546048, 14680064,
    117440512
  ]

set_option maxRecDepth 10000 in
theorem geometry : geometricLineMasks = lineMasks := by decide +kernel

theorem lineCount : lineMasks.length = 49 := by decide

def hasLine (s : Board) : Bool := lineMasks.any fun l => (s &&& l) == l

def center : Board := 8192

/-- Every complete two-colouring of the cube contains a monochromatic triple. -/
theorem noDraw (s : Board) : (hasLine s || hasLine (~~~s)) = true := by
  simp only [hasLine, lineMasks, List.any_cons, List.any_nil, Bool.or_false]
  bv_decide

/-- If O has no opposite pair and no line, mirroring O and adding the central
cell leaves X line-free. This is the invariant after every completed reply. -/
theorem mirrorSafe (o : Board)
    (disjoint : o &&& o.reverse = 0) (safe : hasLine o = false) :
    hasLine (o.reverse ||| center) = false := by
  simp only [hasLine, lineMasks, List.any_cons, List.any_nil, Bool.or_false, center] at safe ⊢
  bv_decide

/-- If X holds the centre and the mirrors of O's stones, any available
noncentral move for O has a separate available mirror for X. Here the move
is encoded as a one-hot mask. -/
theorem replyAvailable (o move : Board)
    (oneHot : move ≠ 0 ∧ move &&& (move - 1) = 0)
    (free : move &&& (o ||| o.reverse ||| center) = 0) :
    move.reverse ≠ move ∧ move.reverse &&& (o ||| o.reverse ||| center ||| move) = 0 := by
  unfold center at *
  bv_decide

/-- A safe O move and its reflected X reply re-establish the invariant. -/
theorem mirrorStep (o move : Board)
    (disjoint : o &&& o.reverse = 0)
    (oneHot : move ≠ 0 ∧ move &&& (move - 1) = 0)
    (free : move &&& (o ||| o.reverse ||| center) = 0)
    (safe : hasLine (o ||| move) = false) :
    (o ||| move) &&& (o ||| move).reverse = 0 ∧
    o.reverse ||| center ||| move.reverse = (o ||| move).reverse ||| center ∧
    hasLine (o.reverse ||| center ||| move.reverse) = false := by
  have hd : (o ||| move) &&& (o ||| move).reverse = 0 := by
    unfold center at free
    bv_decide
  have he : o.reverse ||| center ||| move.reverse = (o ||| move).reverse ||| center := by
    unfold center
    bv_decide
  exact ⟨hd, he, he ▸ mirrorSafe (o ||| move) hd safe⟩

/-- A line-free O position under this strategy cannot exhaust the board. -/
theorem spaceRemains (o : Board)
    (disjoint : o &&& o.reverse = 0) (safe : hasLine o = false) :
    o ||| o.reverse ||| center ≠ BitVec.allOnes 27 := by
  intro full
  have complement : ~~~o = o.reverse ||| center := by
    unfold center at *
    bv_decide
  have mono := noDraw o
  rw [safe, complement, mirrorSafe o disjoint safe] at mono
  contradiction

end CubicMisere
