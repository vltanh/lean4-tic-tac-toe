module

public import TicTacToe.«3D».Misere.Three.EndgameCache
public import TicTacToe.«3D».Misere.Three.Matching
public import TicTacToe.«3D».Misere.Three.Reserve
public import TicTacToe.«3D».Misere.Three.Restricted

/-! Acyclic tables of replies and verified endgame leaves. -/

@[expose] public section

namespace CubicMisere.Replay

inductive Step (size : Nat) where
  | replies (links : List (Fin size × Link size))
  | reserve (cells : List (Fin size))
  | endgame (fuel : Nat)
  | memoized (fuel depth : Nat)
  | restricted (reserve fuel : Nat)
  | matching (mate : Mates size)

structure Row where
  position : Position
  step : Step position.size

def earlier (lookup : Nat → Option Row) (index : Nat) (child : Nat) : Option Position :=
  if child < index then (lookup child).map Row.position else none

def Row.check (row : Row) (lookup : Nat → Option Row) (index : Nat) : Bool :=
  match row.step with
  | .replies links => checkRow (earlier lookup index) row.position links
  | .reserve cells => checkReserve row.position cells
  | .endgame fuel => checkEndgame row.position fuel 0 0
  | .memoized fuel depth => (EndgameCache.search row.position depth fuel 0 0 .empty).1
  | .restricted reserve fuel =>
    !TicTacToe.Bitboard.hasLine row.position.second reserve &&
      checkRestricted row.position reserve fuel 0 0
  | .matching mate => checkMatching row.position mate

private theorem Row.sound {row : Row} {lookup : Nat → Option Row} {index : Nat}
    (checked : row.check lookup index = true)
    (previous : ∀ child < index, ∀ next, lookup child = some next → Certified next.position) :
    Certified row.position := by
  obtain ⟨P, method⟩ := row
  cases method with
  | replies links =>
    refine checkedRow (lookup := earlier lookup index) ?_ P links checked
    intro child position hit
    by_cases lower : child < index
    · cases known : lookup child with
      | none => simp [earlier, lower, known] at hit
      | some next =>
        simp [earlier, lower, known] at hit
        exact hit ▸ previous child lower next known
    · simp [earlier, lower] at hit
  | reserve cells => exact checkedReserve P cells checked
  | endgame fuel => exact checkedEndgame P fuel checked
  | memoized fuel depth => exact checkedMemoEndgame P fuel depth checked
  | restricted reserve fuel =>
    obtain ⟨safe, search⟩ := Bool.and_eq_true_iff.mp checked
    exact checkedRestricted P reserve fuel (by simpa using safe) search
  | matching mate => exact checkedMatching P mate checked

/-- Check an interval of rows so a large table can be verified in separate batches. -/
def checkRange (lookup : Nat → Option Row) (start count : Nat) : Bool :=
  (List.range' start count).all fun i =>
    match lookup i with
    | none => false
    | some row => row.check lookup i

theorem checkRange_append {lookup : Nat → Option Row} {start left right : Nat}
    (first : checkRange lookup start left = true)
    (second : checkRange lookup (start + left) right = true) :
    checkRange lookup start (left + right) = true := by
  simp only [checkRange] at first second ⊢
  rw [← List.range'_append_1, List.all_append, first, second]
  rfl

theorem checkedRange {lookup : Nat → Option Row} {start count index : Nat} {row : Row}
    (check : checkRange lookup start count = true)
    (inside : start ≤ index ∧ index < start + count) (given : lookup index = some row) :
    row.check lookup index = true := by
  have seen := List.all_eq_true.mp check index (List.mem_range'_1.mpr inside)
  simpa only [given] using seen

abbrev checkTable (lookup : Nat → Option Row) (count : Nat) : Bool :=
  checkRange lookup 0 count

theorem checkedRows {lookup : Nat → Option Row} {count : Nat}
    (check : ∀ i < count, ∀ next, lookup i = some next → next.check lookup i = true)
    {index : Nat} {row : Row}
    (inside : index < count) (given : lookup index = some row) : Certified row.position := by
  induction index using Nat.strongRecOn generalizing row with
  | ind index ih =>
    exact Row.sound (check index inside row given)
      (fun i lt child known => ih i lt (Nat.lt_trans lt inside) known)

theorem checkedTable {lookup : Nat → Option Row} {count : Nat}
    (check : checkTable lookup count = true) {index : Nat} {row : Row}
    (inside : index < count) (given : lookup index = some row) : Certified row.position := by
  apply checkedRows (count := count) ?_ inside given
  intro i hi next found
  exact checkedRange check ⟨Nat.zero_le i, by simpa using hi⟩ found

theorem openingFromTable {p : Cell} {reply : Reply 27} {lookup : Nat → Option Row}
    {count index : Nat} {row : Row} (table : checkTable lookup count = true)
    (inside : index < count) (given : lookup index = some row) (same : row.position = reply.child)
    (opening : reply.check (P := emptyBoard) p = true) :
    Outcome false (singleton p) (singleton reply.play) := by
  apply refute_opening opening
  rw [← same]
  exact checkedTable table inside given

end CubicMisere.Replay
