module

public import TicTacToe.«3D».Misere.Three.CubicMisere

@[expose] public section

namespace CubicMisere

/-- A bit mask encodes exactly the occupied cells numbered 0 through 26. -/
def marks (a : Nat) : Marks := fun p => a.testBit p.val = true

def addBit (a : Nat) (p : Cell) := a ||| 2 ^ p.val

private theorem read_add (a : Nat) (p : Cell) : marks (addBit a p) = insert (marks a) p := by
  funext q; apply propext
  change ((a ||| (2 ^ p.val)).testBit q.val = true) ↔ q = p ∨ a.testBit q.val = true
  rw [Nat.testBit_or, Nat.testBit_two_pow]
  simp only [Bool.or_eq_true, decide_eq_true_eq, Fin.ext_iff]
  grind

def bad (a : Nat) : Bool :=
  lines.any fun l => a.testBit l.1.val && a.testBit l.2.1.val && a.testBit l.2.2.val

private theorem bad_iff (a : Nat) : bad a = true ↔ hasLine (marks a) := by
  simp [bad, hasLine, marks, List.any_eq_true, and_assoc]

def available (a b : Nat) (p : Cell) : Bool := !(a.testBit p.val || b.testBit p.val)

private theorem available_iff (a b : Nat) (p : Cell) :
    available a b p = true ↔ free (marks a) (marks b) p := by
  simp [available, free, marks, Bool.not_eq_true]

def safePlay (a b : Nat) (p : Cell) : Bool := available a b p && !(bad (addBit a p))

private theorem can_play (a b : Nat) (p : Cell) :
    safePlay a b p = true ↔
      free (marks a) (marks b) p ∧ ¬ hasLine (marks (addBit a p)) := by
  rw [safePlay, Bool.and_eq_true_iff, available_iff, ←bad_iff]
  cases bad (addBit a p) <;> simp

/-- Exact finite search. One can discard moves completing the mover's line;
where both players remain line-free a full board is impossible by noDraw. -/
def search : Nat → Nat → Nat → Bool
  | 0, _, _ => false
  | n + 1, a, b => (List.finRange 27).any fun p =>
      safePlay a b p && !(search n b (addBit a p))

private theorem search_spec (n a b : Nat) (rest : List Cell)
    (sa : ¬ hasLine (marks a)) (sb : ¬ hasLine (marks b))
    (cover : ∀ q, free (marks a) (marks b) q → q ∈ rest)
    (bound : rest.length ≤ n) : Outcome (search n a b) (marks a) (marks b) := by
  induction n generalizing a b rest with
  | zero =>
    obtain ⟨q, hq⟩ := spaceRemains sa sb
    have := List.length_pos_of_mem (cover q hq)
    omega
  | succ n ih =>
    have go (p : Cell) (fp : free (marks a) (marks b) p)
        (sp : ¬ hasLine (marks (addBit a p))) :
        Outcome (search n b (addBit a p)) (marks b) (marks (addBit a p)) := by
      apply ih _ _ (rest.erase p) sb sp
      · intro q fq
        rw [read_add] at fq
        exact (List.mem_erase_of_ne (fun e => fq.2 (Or.inl e))).mpr
          (cover q ⟨(fun k => fq.2 (Or.inr k)), fq.1⟩)
      · rw [List.length_erase_of_mem (cover p fp)]
        omega
    cases hv : search (n + 1) a b with
    | true =>
      obtain ⟨p, _, hp⟩ := List.any_eq_true.mp hv
      obtain ⟨ok, child⟩ := Bool.and_eq_true_iff.mp hp
      obtain ⟨fp, sp⟩ := (can_play a b p).mp ok
      have out := go p fp sp
      have hv' : search n b (addBit a p) = false := by simpa using child
      rw [hv', read_add] at out
      exact Outcome.win p fp (read_add a p ▸ sp) out
    | false =>
      apply Outcome.lose (spaceRemains sa sb)
      intro p fp sp
      rw [←read_add] at sp ⊢
      have ok := (can_play a b p).mpr ⟨fp, sp⟩
      have neg := List.any_eq_false.mp hv p (List.mem_finRange _)
      have val : search n b (addBit a p) = true := by
        change ¬(safePlay a b p && !(search n b (addBit a p))) = true at neg
        cases hh : search n b (addBit a p) <;> simp_all
      have out := go p fp sp
      rwa [val] at out

private theorem initMarks (p : Cell) : marks (2 ^ p.val) = singleton p := by
  funext q; apply propext
  change (2 ^ p.val).testBit q.val = true ↔ q = p ∨ False
  rw [Nat.testBit_two_pow]
  simp only [decide_eq_true_eq, or_false, Fin.ext_iff]
  exact eq_comm

private theorem single_safe (p : Cell) : ¬ hasLine (singleton p) := by
  rintro ⟨l, hl, ha, hb, _⟩
  have diff : l.1 ≠ l.2.1 := of_decide_eq_true (List.all_eq_true.mp
    (show lines.all (fun l => decide (l.1 ≠ l.2.1)) = true by decide) l hl)
  exact diff ((ha.resolve_right id).trans (hb.resolve_right id).symm)

theorem twoStoneSearch (p q : Cell) :
    Outcome (search 27 (2 ^ p.val) (2^q.val)) (singleton p) (singleton q) := by
  rw [←initMarks p, ←initMarks q]
  apply search_spec _ _ _ (List.finRange 27)
  · rw [initMarks]; exact single_safe p
  · rw [initMarks]; exact single_safe q
  · exact fun r _ => List.mem_finRange r
  · simp

/-- Uniqueness is reduced to three closed Boolean evaluations.
The theorem checks every step of that reduction in the kernel. -/
theorem uniqueness_of_evaluations
    (corner : search 27 1 16384 = false)
    (edge : search 27 2 8 = false)
    (face : search 27 16 16384 = false) :
    ∀ p : Cell, winsOpening p ↔ p = 13 := by
  apply uniqueness_of_three
  · have h := twoStoneSearch 0 14
    change Outcome (search 27 1 16384) _ _ at h
    rwa [corner] at h
  · have h := twoStoneSearch 1 3
    change Outcome (search 27 2 8) _ _ at h
    rwa [edge] at h
  · have h := twoStoneSearch 4 14
    change Outcome (search 27 16 16384) _ _ at h
    rwa [face] at h

end CubicMisere
