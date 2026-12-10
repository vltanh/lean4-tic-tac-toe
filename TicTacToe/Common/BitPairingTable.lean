module

public import TicTacToe.Common.Bitboard
public import TicTacToe.Common.Pairing

/-! Check a packed partner table and a reserved pair on each line. -/

@[expose] public section

namespace TicTacToe.BitPairing

open Bitboard (cell index lineMask)
open SixCube (empty)

def mate (positive : 0 < size) (width table : Nat) (p : Fin size) : Fin size :=
  ⟨((table >>> (width * p.val)) &&& (2 ^ width - 1)) % size, Nat.mod_lt _ positive⟩

private def pairing (hn : 0 < n) (width table : Nat)
    (checkSwap : (List.finRange (n ^ d)).all (fun p =>
      let paired := mate (Nat.pow_pos hn) width table
      paired (paired p) == p) = true) : Pairing (Cell n d) where
  mate q := cell hn (mate (Nat.pow_pos hn) width table (index q))
  swap q := by
    have same := beq_iff_eq.mp (List.all_eq_true.mp checkSwap (index q) (List.mem_finRange _))
    simp only [Bitboard.index_cell, same, Bitboard.cell_index]

private theorem table_covers (hn : 0 < n) (width table : Nat)
    (covered : List (Nat × Fin (n ^ d)))
    (geometry : covered.map Prod.fst = Bitboard.lineMasks n d)
    (checkSwap : (List.finRange (n ^ d)).all (fun p =>
      let paired := mate (Nat.pow_pos hn) width table
      paired (paired p) == p) = true)
    (checkCover : covered.all (fun (l, p) =>
      let q := mate (Nat.pow_pos hn) width table p
      !(p == q) && l.testBit p.val && l.testBit q.val) = true) :
    (pairing hn width table checkSwap).Covers HasLine empty := by
  let paired : Fin (n ^ d) → Fin (n ^ d) := mate (Nat.pow_pos hn) width table
  let P := pairing hn width table checkSwap
  intro m _ owns
  obtain ⟨l, active, line⟩ := owns
  have inGeometry := Bitboard.lineMask_mem active
  rw [← geometry] at inGeometry
  obtain ⟨⟨_, p⟩, hp, rfl⟩ := List.mem_map.mp inGeometry
  have tests := List.all_eq_true.mp checkCover (lineMask l, p) hp
  simp only [Bool.and_eq_true_iff, Bool.not_eq_true', beq_eq_false_iff_ne] at tests
  obtain ⟨t, ht⟩ := (Bitboard.lineMask_bit p).mp tests.1.2
  obtain ⟨s, hs⟩ := (Bitboard.lineMask_bit (paired p)).mp tests.2
  have pOn : cell hn p = point l t := by
    simpa using congrArg (cell hn (d := d)) ht.symm
  have qOn : cell hn (paired p) = point l s := by
    simpa using congrArg (cell hn (d := d)) hs.symm
  have mateIs : P.mate (cell hn p) = cell hn (paired p) := by simp [P, pairing, paired]
  refine ⟨cell hn p, ?_, pOn.symm ▸ line t, (mateIs.trans qOn).symm ▸ line s⟩
  intro eq
  have same := congrArg (index (n := n) (d := d)) (mateIs.symm.trans eq)
  exact tests.1.1 (by simpa using same.symm)

theorem of_table (hn : 0 < n) (width table : Nat)
    (covered : List (Nat × Fin (n ^ d)))
    (geometry : covered.map Prod.fst = Bitboard.lineMasks n d)
    (checkSwap : (List.finRange (n ^ d)).all (fun p =>
      let paired := mate (Nat.pow_pos hn) width table
      paired (paired p) == p) = true)
    (checkCover : covered.all (fun (l, p) =>
      let q := mate (Nat.pow_pos hn) width table p
      !(p == q) && l.testBit p.val && l.testBit q.val) = true) :
    ∃ P : Pairing (Cell n d), P.Covers HasLine empty :=
  ⟨pairing hn width table checkSwap, table_covers hn width table covered geometry checkSwap checkCover⟩

/-- Each entry gives a partner table and a cell witnessing the pair on each full line. -/
def verify (positive : 0 < size) (width : Nat) (masks : List Nat)
    (entry : Nat × List (Fin size)) : Bool :=
  let paired := mate positive width entry.1
  (List.finRange size).all (fun p => paired (paired p) == p) &&
    ((masks.zip entry.2).map Prod.fst == masks) &&
    (masks.zip entry.2).all (fun (l, p) =>
      let q := paired p
      !(p == q) && l.testBit p.val && l.testBit q.val)

theorem of_omitting_tables (hn : 0 < n) (width : Nat) (masks : List Nat)
    (entries : List (Nat × List (Fin (n ^ d)))) (geometry : masks = Bitboard.lineMasks n d)
    (valid : entries.all (verify (Nat.pow_pos hn) width masks) = true)
    (omissions : (List.finRange (n ^ d)).all (fun p =>
      entries.any (fun entry => mate (Nat.pow_pos hn) width entry.1 p == p)) = true)
    (p : Cell n d) : ∃ P : Pairing (Cell n d), P.Covers HasLine empty ∧ P.mate p = p := by
  obtain ⟨⟨table, reserves⟩, member, fixed⟩ := List.any_eq_true.mp
    (List.all_eq_true.mp omissions (index p) (List.mem_finRange _))
  have checked := List.all_eq_true.mp valid _ member
  simp only [verify, Bool.and_eq_true_iff, beq_iff_eq] at checked
  obtain ⟨⟨swap, listed⟩, covers⟩ := checked
  refine ⟨pairing hn width table swap,
    table_covers hn width table _ (listed.trans geometry) swap covers, ?_⟩
  simp only [pairing, beq_iff_eq.mp fixed, Bitboard.cell_index]

end TicTacToe.BitPairing
