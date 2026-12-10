module

public import TicTacToe.«3D».Misere.Three.FastReplay
public import TicTacToe.«3D».Misere.Three.SparseMatching

/-! Reply checks that accumulate coverage while validating the recorded moves. -/

@[expose] public section

namespace CubicMisere.Replay

open TicTacToe.Bitboard (bit put mask contains mask_bit)
open TicTacToe.Ordinary (contains_bits)

/-- Add the retained cells to the occupied mask, rejecting repetitions. -/
def distinctMask : List (Fin size) → Nat → Option Nat
  | [], occupied => some occupied
  | p :: rest, occupied =>
    if occupied.testBit p.val then none
    else withMask (put occupied p) fun next => distinctMask rest next

private theorem distinctMask_spec {points : List (Fin size)} {start stop : Nat}
    (ok : distinctMask points start = some stop) :
    points.Nodup ∧ (∀ p ∈ points, start.testBit p.val = false) ∧
      stop = mask points ||| start := by
  induction points generalizing start with
  | nil => simpa [distinctMask, mask] using ok.symm
  | cons p rest ih =>
    simp only [distinctMask, withMask_eq] at ok
    split at ok
    · cases ok
    · rename_i off
      obtain ⟨distinct, spare, eq⟩ := ih ok
      have avoided (q : Fin size) (hq : q ∈ rest) :
          (bit p).testBit q.val = false ∧ start.testBit q.val = false := by
        simpa [put, Nat.testBit_or, and_comm] using spare q hq
      constructor
      · apply List.nodup_cons.mpr
        refine ⟨fun repeated => ?_, distinct⟩
        have rejected := (avoided p repeated).1
        simp [bit] at rejected
      · constructor
        · intro q member
          rcases List.mem_cons.mp member with rfl | member
          · simpa using off
          · exact (avoided q member).2
        · simp only [eq, mask, List.foldr_cons, put]
          ac_rfl

def Reply.checkDistinct {P : Position} (r : Reply P.size) (p : Fin P.size) : Bool :=
  (r.play != p) && (!TicTacToe.Bitboard.hasLine P.second (bit r.play) &&
    match distinctMask r.keep (bit p ||| bit r.play) with
    | none => false
    | some covered =>
      r.checkTargets (P := P) p (missing (bit p ||| bit r.play) covered))

theorem Reply.check_of_distinct {P : Position} (r : Reply P.size) (p : Fin P.size)
    (checked : r.checkDistinct (P := P) p = true) : r.checkFast (P := P) p = true := by
  simp only [Reply.checkDistinct, Bool.and_eq_true] at checked
  obtain ⟨different, safe, checked⟩ := checked
  split at checked
  · cases checked
  · rename_i covered hit
    obtain ⟨nodup, kept, eq⟩ := distinctMask_spec hit
    have exactMask : missing (bit p ||| bit r.play) covered = mask r.keep := by
      apply Nat.eq_of_testBit_eq
      intro i
      have separate : (mask r.keep).testBit i = true →
          (bit p ||| bit r.play).testBit i = false := by
        intro inside
        obtain ⟨q, listed, rfl⟩ := (TicTacToe.Bitboard.mask_bit ..).mp inside
        exact kept q listed
      rw [missing_bit, eq, Nat.testBit_or]
      cases on : (mask r.keep).testBit i
      · cases ((bit p ||| bit r.play).testBit i) <;> rfl
      · rw [separate on]
        rfl
    rw [exactMask] at checked
    have valid : (r.keep.all fun i => i != p && i != r.play) = true := by
      apply List.all_eq_true.mpr
      intro i hi
      have absent : (bit p).testBit i.val = false ∧ (bit r.play).testBit i.val = false := by
        simpa [Nat.testBit_or] using kept i hi
      have different (j : Fin P.size) (off : (bit j).testBit i.val = false) : i ≠ j := by
        intro eq
        subst i
        simp [bit] at off
      exact Bool.and_eq_true_iff.mpr
        ⟨by simpa using different p absent.1, by simpa using different r.play absent.2⟩
    simpa [Reply.checkFast, different, safe, valid, nodup] using checked

def Link.checkDistinct {P : Position} (lookup : Nat → Option Position)
    (p : Fin P.size) (link : Link P.size) : Bool :=
  match lookup link.child with
  | none => false
  | some child => (link.keep.length == child.size) &&
      (link.reply child).checkDistinct (P := P) p

theorem Link.checkFast_of_distinct {P : Position} (lookup : Nat → Option Position)
    (p : Fin P.size) (link : Link P.size) (h : link.checkDistinct (P := P) lookup p = true) :
    link.checkFast (P := P) lookup p = true := by
  cases found : lookup link.child with
  | none => simp [Link.checkDistinct, found] at h
  | some child =>
    simp only [Link.checkDistinct, Link.checkFast, found, Bool.and_eq_true] at h ⊢
    exact ⟨h.1, Reply.check_of_distinct _ _ h.2⟩

/-- Add each verified first move to the covered mask. -/
def checkedMoves (lookup : Nat → Option Position) (P : Position) :
    List (Fin P.size × Link P.size) → Nat → Option Nat
  | [], covered => some covered
  | (p, link) :: rest, covered =>
    if link.checkDistinct (P := P) lookup p then
      withMask (put covered p) fun next => checkedMoves lookup P rest next
    else none

private theorem checkedMoves_spec {lookup : Nat → Option Position} {P : Position}
    {links : List (Fin P.size × Link P.size)} {start stop : Nat}
    (ok : checkedMoves lookup P links start = some stop) :
    (∀ pair ∈ links, pair.2.checkDistinct (P := P) lookup pair.1 = true) ∧
      stop = mask (links.map Prod.fst) ||| start := by
  induction links generalizing start with
  | nil => simpa [checkedMoves, mask] using ok.symm
  | cons head tail ih =>
    obtain ⟨p, link⟩ := head
    simp only [checkedMoves, withMask_eq] at ok
    split at ok
    · rename_i valid
      obtain ⟨checked, eq⟩ := ih ok
      constructor
      · intro pair member
        rcases List.mem_cons.mp member with rfl | other
        · exact valid
        · exact checked _ other
      · simp only [eq, List.map_cons, mask, List.foldr_cons, put]
        ac_rfl
    · cases ok

def checkRowCovered (lookup : Nat → Option Position) (P : Position)
    (links : List (Fin P.size × Link P.size)) : Bool :=
  match checkedMoves lookup P links (forbiddenMoves P.size P.first 0) with
  | none => false
  | some covered => contains covered (2 ^ P.size - 1)

theorem checkRow_of_covered {lookup : Nat → Option Position} {P : Position}
    {links : List (Fin P.size × Link P.size)} (checked : checkRowCovered lookup P links = true) :
    checkRow lookup P links = true := by
  simp only [checkRowCovered] at checked
  split at checked
  · cases checked
  · rename_i covered moves
    obtain ⟨good, eq⟩ := checkedMoves_spec moves
    apply List.all_eq_true.mpr
    intro p _
    have inside : (2 ^ P.size - 1 : Nat).testBit p.val = true := by simp [p.isLt]
    have coveredAt := contains_bits.mp checked p.val inside
    simp only [eq, Nat.testBit_or, Bool.or_eq_true] at coveredAt
    rcases coveredAt with replied | poison
    · obtain ⟨q, attached, eq⟩ := (mask_bit ..).mp replied
      obtain ⟨pair, listed, rfl⟩ := List.mem_map.mp attached
      have same : pair.1 = p := Fin.ext eq
      cases found : links.find? (fun pair => pair.1 == p) with
      | none => exact False.elim (List.find?_eq_none.mp found pair listed (beq_iff_eq.mpr same))
      | some pair =>
        have atP : pair.1 = p := beq_iff_eq.mp (List.find?_some (p := fun (x : Fin P.size × Link P.size) => x.1 == p) found)
        have good := good pair (List.mem_of_find?_eq_some found)
        have fast := Link.checkFast_of_distinct lookup pair.1 pair.2 good
        rw [Link.checkFast_eq, atP] at fast
        simp [fast]
    · have forbidden := (forbiddenMoves_bit p P.first 0).mp poison
      simp only [put, Nat.zero_or] at forbidden
      simp [forbidden]

def ProofGroup.checkCovered (group : ProofGroup) : Bool :=
  (List.range group.count).all fun i => (group.rows i).any fun row =>
    match row.step with
    | .replies links => checkRowCovered group.positions row.position links
    | .matching mate => checkMatchingFast row.position mate
    | _ => group.checkRow i row

theorem ProofGroup.checkedCovered {group : ProofGroup} (checked : group.checkCovered = true) :
    group.check = true := by
  apply List.all_eq_true.mpr
  intro i member
  have row := List.all_eq_true.mp checked i member
  cases found : group.rows i with
  | none => simp [found] at row
  | some rowData =>
    obtain ⟨position, step⟩ := rowData
    cases step <;> simp_all [ProofGroup.checkRow, ProofGroup.checkCovered, checkRow_of_covered,
      checkMatchingFast_eq, Row.check]

end CubicMisere.Replay
