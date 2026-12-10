module

public import TicTacToe.Common.Enumeration

/-! A bit representation of finite boards and full lines. -/

@[expose] public section

namespace TicTacToe.Bitboard

open SixCube (Marks empty add free)

def index {n : Nat} : {d : Nat} → Cell n d → Fin (n ^ d)
  | 0, _ => 0
  | d + 1, p =>
    let tail := index (fun (i : Fin d) => p i.succ)
    ⟨n ^ d * (p 0).val + tail.val, by
      rw [Nat.pow_succ]
      calc
        _ < n ^ d * (p 0).val + n ^ d := Nat.add_lt_add_left tail.isLt _
        _ = n ^ d * ((p 0).val + 1) := (Nat.mul_succ ..).symm
        _ ≤ n ^ d * n := Nat.mul_le_mul_left _ (p 0).isLt⟩

def cell {n : Nat} (hn : 0 < n) : {d : Nat} → Fin (n ^ d) → Cell n d
  | 0, _ => Fin.elim0
  | d + 1, k =>
    Fin.cases
      ⟨k.val / n ^ d, Nat.div_lt_of_lt_mul (Nat.pow_succ n d ▸ k.isLt)⟩
      (cell hn (d := d) ⟨k.val % n ^ d, Nat.mod_lt _ (Nat.pow_pos hn)⟩)

@[simp] theorem cell_index (hn : 0 < n) (p : Cell n d) : cell hn (index p) = p := by
  induction d with
  | zero => funext i; exact i.elim0
  | succ d ih =>
    funext i
    cases i using Fin.cases with
    | zero =>
      apply Fin.ext
      change (n ^ d * (p 0).val + (index (fun i : Fin d => p i.succ)).val) / n ^ d = _
      rw [Nat.mul_add_div (Nat.pow_pos hn), Nat.div_eq_of_lt (index _).isLt, Nat.add_zero]
    | succ i =>
      have remainder :
          (⟨(index p).val % n ^ d, Nat.mod_lt _ (Nat.pow_pos hn)⟩ : Fin (n ^ d)) =
            index (fun j : Fin d => p j.succ) := by
        apply Fin.ext
        change (n ^ d * (p 0).val + (index (fun j : Fin d => p j.succ)).val) % n ^ d = _
        rw [Nat.mul_add_mod, Nat.mod_eq_of_lt (index _).isLt]
      change cell hn (d := d) _ i = _
      rw [remainder, ih]

@[simp] theorem index_cell (hn : 0 < n) (k : Fin (n ^ d)) : index (cell hn k) = k := by
  induction d with
  | zero =>
    apply Fin.ext
    change 0 = k.val
    have hk : k.val < 1 := k.isLt
    omega
  | succ d ih =>
    apply Fin.ext
    change n ^ d * (k.val / n ^ d) +
      (index (cell hn (d := d) ⟨k.val % n ^ d, Nat.mod_lt _ (Nat.pow_pos hn)⟩)).val = _
    rw [ih, Nat.add_comm, Nat.mod_add_div]

def bit (p : Fin size) : Nat := 2 ^ p.val

def marks (m : Nat) : Marks (Cell n d) := fun p => m.testBit (index p).val = true

def put (m : Nat) (p : Fin size) : Nat := m ||| bit p

def vacant (a b : Nat) (p : Fin size) : Bool := !(a ||| b).testBit p.val

@[simp] theorem marks_zero {n d : Nat} : marks (n := n) (d := d) 0 = empty := by
  funext p
  simp [marks, empty]

theorem marks_put (hn : 0 < n) (m : Nat) (p : Fin (n ^ d)) :
    marks (put m p) = add (marks m) (cell hn p) := by
  funext q
  simp only [marks, put, bit, add, Nat.testBit_or, Nat.testBit_two_pow, Bool.or_eq_true,
    decide_eq_true_eq]
  have same : p.val = (index q).val ↔ q = cell hn p := by
    constructor
    · intro e
      have h := congrArg (cell hn) (Fin.eq_of_val_eq e)
      simpa using h.symm
    · intro e
      subst q
      simp
  rw [same, or_comm]

theorem vacant_iff (hn : 0 < n) (a b : Nat) (p : Fin (n ^ d)) :
    vacant a b p = true ↔ free (marks a) (marks b) (cell hn p) := by
  simp [vacant, free, marks]

def mask (points : List (Fin size)) : Nat :=
  points.foldr (fun p m => put m p) 0

theorem mask_bit (points : List (Fin size)) (i : Nat) :
    (mask points).testBit i = true ↔ ∃ p ∈ points, p.val = i := by
  induction points with
  | nil => simp [mask]
  | cons p points ih =>
    change (put (mask points) p).testBit i = true ↔ _
    simp only [put, bit, Nat.testBit_or, Nat.testBit_two_pow, Bool.or_eq_true,
      decide_eq_true_eq, ih, List.mem_cons]
    constructor
    · rintro (⟨q, hq, eq⟩ | eq)
      · exact ⟨q, .inr hq, eq⟩
      · exact ⟨p, .inl rfl, eq⟩
    · rintro ⟨q, (rfl | hq), eq⟩
      · exact .inr eq
      · exact .inl ⟨q, hq, eq⟩

def contains (board target : Nat) : Bool := board &&& target == target

theorem contains_iff (points : List (Fin size)) (board : Nat) :
    contains board (mask points) = true ↔ ∀ p ∈ points, board.testBit p.val = true := by
  simp only [contains, beq_iff_eq]
  constructor
  · intro h p hp
    have eq := congrArg (fun m : Nat => m.testBit p.val) h
    have on : (mask points).testBit p.val = true := (mask_bit ..).mpr ⟨p, hp, rfl⟩
    simpa [on] using eq
  · intro h
    apply Nat.eq_of_testBit_eq
    intro i
    cases hi : (mask points).testBit i with
    | false => simp [hi]
    | true =>
      obtain ⟨p, hp, rfl⟩ := (mask_bit ..).mp hi
      simp [hi, h p hp]

def lineMask (l : Line n d) : Nat :=
  mask ((List.finRange n).map fun t => index (point l t))

/-- A line and its reversal have the same mask. -/
def lineMasks (n d : Nat) : List Nat :=
  (((lines n d).filter fun l => (List.finRange d).any fun i => (l i).varies).map lineMask).eraseDups

theorem lineMask_mem {l : Line n d} (active : ∃ i, (l i).varies = true) :
    lineMask l ∈ lineMasks n d := by
  obtain ⟨i, hi⟩ := active
  simp only [lineMasks, List.mem_eraseDups, List.mem_map, List.mem_filter]
  exact ⟨l, ⟨mem_lines l, List.any_eq_true.mpr ⟨i, List.mem_finRange i, hi⟩⟩, rfl⟩

theorem lineMask_bit {l : Line n d} (p : Fin (n ^ d)) :
    (lineMask l).testBit p.val = true ↔ ∃ t, index (point l t) = p := by
  rw [lineMask, mask_bit]
  constructor
  · rintro ⟨q, hq, ep⟩
    obtain ⟨t, _, rfl⟩ := List.mem_map.mp hq
    exact ⟨t, Fin.ext ep⟩
  · rintro ⟨t, rfl⟩
    exact ⟨_, List.mem_map.mpr ⟨t, List.mem_finRange t, rfl⟩, rfl⟩

def hasLine (targets : List Nat) (m : Nat) : Bool :=
  targets.any (contains m)

theorem hasLine_iff (m : Nat) :
    hasLine (lineMasks n d) m = true ↔ @HasLine n d (marks m) := by
  simp only [hasLine, lineMasks, lineMask, List.any_eq_true, List.mem_eraseDups, List.mem_map,
    List.mem_filter, List.mem_finRange, true_and, HasLine]
  constructor
  · rintro ⟨_, ⟨l, ⟨_, direction⟩, rfl⟩, covered⟩
    exact ⟨l, direction, fun t => (contains_iff ..).mp covered _ (by simp)⟩
  · rintro ⟨l, direction, covered⟩
    refine ⟨_, ⟨l, ⟨mem_lines l, direction⟩, rfl⟩, (contains_iff ..).mpr ?_⟩
    rintro _ hp
    obtain ⟨t, _, rfl⟩ := List.mem_map.mp hp
    exact covered t

end TicTacToe.Bitboard
