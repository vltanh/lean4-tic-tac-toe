module

public import TicTacToe.Common.CompletePairing
public import TicTacToe.Common.Enumeration

/-! Verify a table of reserved partners against the geometric board. -/

@[expose] public section

namespace TicTacToe

open SixCube (empty)

def tableMate (hn : 0 < n) (table : Array Nat) (p : Cell n d) : Cell n d :=
  match table[encode p]? with
  | some q => decode n d q hn
  | none => p

def tableInvolution (hn : 0 < n) (table : Array Nat) (d : Nat) : Bool :=
  (cells n d).all fun p => cellEq (tableMate hn table (tableMate hn table p)) p

def tableCover (hn : 0 < n) (table : Array Nat) (d : Nat)
    (blocked : List (Cell n d) := []) : Bool :=
  (lines n d).all fun l =>
    !((List.finRange d).any fun i => (l i).varies) ||
    ((List.finRange n).any (fun t => blocked.any (cellEq (point l t))) ||
      (List.finRange n).any fun t =>
        let p := point l t
        let q := tableMate hn table p
        !cellEq q p && (List.finRange n).any fun s => cellEq (point l s) q)

def pairingOfTable (hn : 0 < n) {d : Nat} (table : Array Nat)
    (checked : tableInvolution hn table d = true) : Pairing (Cell n d) where
  mate := tableMate hn table
  swap p := (cellEq_iff ..).mp (List.all_eq_true.mp checked p (mem_cells p))

theorem pairingOfTable_covers_blocked (hn : 0 < n) {d : Nat} (table : Array Nat)
    (checked : tableInvolution hn table d = true) (blocked : List (Cell n d))
    (covered : tableCover hn table d blocked = true) :
    (pairingOfTable hn table checked).Covers HasLine (· ∈ blocked) := by
  intro m disjoint h
  obtain ⟨l, ⟨i, direction⟩, owned⟩ := h
  have coverLine := List.all_eq_true.mp covered l (mem_lines l)
  have active : (List.finRange d).any (fun i => (l i).varies) = true := List.any_eq_true.mpr ⟨i, List.mem_finRange i, direction⟩
  simp only [active, Bool.not_true, Bool.false_or] at coverLine
  rcases Bool.or_eq_true_iff.mp coverLine with hit | paired
  · obtain ⟨t, _, ht⟩ := List.any_eq_true.mp hit
    obtain ⟨p, hp, eq⟩ := List.any_eq_true.mp ht
    exact False.elim (disjoint _ (owned t) ((cellEq_iff ..).mp eq ▸ hp))
  obtain ⟨t, _, ht⟩ := List.any_eq_true.mp paired
  obtain ⟨ne, onLine⟩ := Bool.and_eq_true_iff.mp ht
  obtain ⟨s, _, hs⟩ := List.any_eq_true.mp onLine
  have mate := (cellEq_iff ..).mp hs
  refine ⟨point l t, ?_, owned t, ?_⟩
  · intro eq
    change tableMate hn table (point l t) = point l t at eq
    simp [eq, cellEq] at ne
  · change m (tableMate hn table (point l t))
    exact mate ▸ owned s

theorem pairingOfTable_covers (hn : 0 < n) {d : Nat} (table : Array Nat)
    (checked : tableInvolution hn table d = true) (covered : tableCover hn table d = true) :
    (pairingOfTable hn table checked).Covers HasLine empty := by
  intro m _ h
  exact pairingOfTable_covers_blocked hn table checked [] covered m (by simp [Pairing.Consistent]) h

end TicTacToe
