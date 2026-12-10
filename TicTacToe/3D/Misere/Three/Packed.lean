module

public import TicTacToe.«3D».Misere.Three.Certificate

/-! Packed rows for the misère certificate. The table checker verifies the decoded moves
    and target families. -/

@[expose] public section

namespace CubicMisere.Replay.Packed

def field (data offset width : Nat) : Nat :=
  (data >>> offset) &&& (2 ^ width - 1)

def fields (data offset width count : Nat) : List Nat :=
  (List.range count).map fun i => field data (offset + width * i) width

def cellBits (size : Nat) : Nat := (size - 1).log2 + 1

def cellAt {size : Nat} (positive : 0 < size) (data offset : Nat) : Fin size :=
  ⟨field data offset (cellBits size) % size, Nat.mod_lt _ positive⟩

def readLinks {size : Nat} (positive : 0 < size) (referenceBits data : Nat) :
    Nat → Nat → List (Fin size × Link size)
  | 0, _ => []
  | length + 1, offset =>
    let width := cellBits size
    let p := cellAt positive data offset
    let q := cellAt positive data (offset + width)
    let child := field data (offset + 2 * width) referenceBits
    let keepAt := offset + 2 * width + referenceBits
    let count := field data keepAt 5
    let keep := (List.range count).map fun i => cellAt positive data (keepAt + 5 + i * width)
    (p, ⟨q, keep, child⟩) :: readLinks positive referenceBits data length (keepAt + 5 + count * width)

def reserveCells (size reserve : Nat) : List (Fin size) :=
  (List.finRange size).filter fun p => reserve.testBit p.val

/-- Each entry holds a mate's index plus one, with zero for an unpaired cell. -/
def readMates (size data offset : Nat) : Mates size := fun p =>
  let width := cellBits (size + 1)
  let label := field data (offset + p.val * width) width
  if inside : 0 < label ∧ label ≤ size then some ⟨label - 1, by omega⟩ else none

def readStep (size referenceBits data offset tag : Nat) : Option (Step size) :=
  match tag with
  | 0 =>
    let links := if positive : 0 < size then
      readLinks positive referenceBits data (field data offset 5) (offset + 5) else []
    some (.replies links)
  | 1 => some (.reserve (reserveCells size (field data offset size)))
  | 2 => some (.endgame (field data offset 5))
  | 3 => some (.memoized (field data offset 5) (field data (offset + 5) 6))
  | 4 => some (.restricted (field data offset size) (field data (offset + size) 5))
  | 5 => some (.matching (readMates size data offset))
  | _ => none

/-- The header records the width, target counts, and proof method. Target masks use the
    width of their position. A reply stores the child index and the retained cell labels. -/
def readRow (referenceBits data : Nat) : Option Row :=
  let size := field data 0 5
  let firstCount := field data 5 6
  let secondCount := field data 11 6
  let tag := field data 17 3
  let first := fields data 20 size firstCount
  let second := fields data (20 + size * firstCount) size secondCount
  let proofAt := 20 + size * (firstCount + secondCount)
  (readStep size referenceBits data proofAt tag).map fun step => ⟨⟨size, first, second⟩, step⟩

structure Block where
  count : Nat
  offsetBits : Nat
  offsets : Nat
  data : Nat

/-- Consecutive offsets delimit a row's slice in the packed bytes. -/
def Block.row (block : Block) (referenceBits index : Nat) : Option Row :=
  if index < block.count then
    let start := field block.offsets (block.offsetBits * index) block.offsetBits
    let stop := field block.offsets (block.offsetBits * (index + 1)) block.offsetBits
    if start < stop then readRow referenceBits (field block.data start (stop - start)) else none
  else none

/-- A block lookup keeps each numeric literal small enough for random access. -/
def lookup (block : Nat → Option Block) (step referenceBits index : Nat) : Option Row :=
  match block (index / step) with
  | none => none
  | some rows => rows.row referenceBits (index % step)

end CubicMisere.Replay.Packed
