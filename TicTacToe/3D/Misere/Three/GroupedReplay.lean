module

public import TicTacToe.«3D».Misere.Three.Packed
public import TicTacToe.«3D».Misere.Three.StockPlan

/-! Batches of positions with replies to positions certified by other batches. -/

@[expose] public section

namespace CubicMisere.Replay

structure ProvedPosition where
  position : Position
  certified : Certified position

def Position.same (first second : Position) : Bool :=
  first.size == second.size && first.first == second.first && first.second == second.second

theorem ProvedPosition.certifyAt (known : ProvedPosition) {target : Position}
    (same : known.position.same target = true) : Certified target := by
  obtain ⟨⟨width, left, right⟩, proof⟩ := known
  obtain ⟨width', left', right'⟩ := target
  simp only [Position.same, Bool.and_eq_true_iff, beq_iff_eq] at same
  obtain ⟨⟨rfl, rfl⟩, rfl⟩ := same
  exact proof

structure ProofGroup where
  count : Nat
  rows : Nat → Option Row
  children : Nat → Option ProvedPosition
  stockBooks : Nat → Option StockPlan.Book

def ProofGroup.positions (group : ProofGroup) (i : Nat) : Option Position :=
  (group.children i).map ProvedPosition.position

def ProofGroup.checkRow (group : ProofGroup) (i : Nat) (row : Row) : Bool :=
  match row.step with
  | .replies links => CubicMisere.Replay.checkRow group.positions row.position links
  | .restricted reserve _ =>
    match group.stockBooks i with
    | some book => book.check row.position reserve
    | none => row.check (fun _ => none) 0
  | _ => row.check (fun _ => none) 0

def ProofGroup.check (group : ProofGroup) : Bool :=
  (List.range group.count).all fun i => (group.rows i).any (group.checkRow i)

private theorem ProofGroup.rowSound {group : ProofGroup} {i : Nat} {row : Row}
    (checked : group.checkRow i row = true) : Certified row.position := by
  obtain ⟨P, step⟩ := row
  cases step with
  | replies links =>
    refine checkedRow (lookup := group.positions) ?_ P links checked
    intro j position hit
    cases found : group.children j with
    | none => simp [ProofGroup.positions, found] at hit
    | some solved =>
      have same : solved.position = position := by simpa [ProofGroup.positions, found] using hit
      exact same ▸ solved.certified
  | reserve cells => exact checkedReserve P cells checked
  | endgame fuel => exact checkedEndgame P fuel checked
  | memoized fuel depth => exact checkedMemoEndgame P fuel depth checked
  | restricted reserve fuel =>
    cases h : group.stockBooks i with
    | none =>
      obtain ⟨safe, search⟩ := Bool.and_eq_true_iff.mp (show
        (!TicTacToe.Bitboard.hasLine P.second reserve && checkRestricted P reserve fuel 0 0) = true by
          simpa only [ProofGroup.checkRow, h, Row.check] using checked)
      exact checkedRestricted P reserve fuel (by simpa using safe) search
    | some book =>
      exact StockPlan.checkedBook P reserve book (by simpa only [ProofGroup.checkRow, h] using checked)
  | matching mate => exact checkedMatching P mate checked

theorem ProofGroup.checkedAt {group : ProofGroup} {row : Row} {i : Nat}
    (checked : group.check = true) (inside : i < group.count) (known : group.rows i = some row) :
    Certified row.position := by
  have seen := List.all_eq_true.mp checked i (List.mem_range.mpr inside)
  exact ProofGroup.rowSound (by simpa only [known, Option.any_some] using seen)

def ProofGroup.result (group : ProofGroup) (checked : group.check = true) (i : Fin group.count) :
    ProvedPosition :=
  match known : group.rows i.val with
  | some row => ⟨row.position, ProofGroup.checkedAt checked i.isLt known⟩
  | none => False.elim (by
      have seen := List.all_eq_true.mp checked i.val (List.mem_range.mpr i.isLt)
      simp [known] at seen)

end CubicMisere.Replay
