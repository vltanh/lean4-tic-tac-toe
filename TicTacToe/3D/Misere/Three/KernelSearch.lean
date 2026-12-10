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

theorem twoStoneSearch (p q : Cell) :
    Outcome (search 27 (2 ^ p.val) (2^q.val)) (singleton p) (singleton q) := by
  rw [←initMarks p, ←initMarks q]
  apply search_spec _ _ _ (List.finRange 27)
  · rw [initMarks]; exact singleton_safe p
  · rw [initMarks]; exact singleton_safe q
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

/-- A sequence of legal, line-free moves from one position to another, with the mover listed first. -/
def SafeHistory : Marks → Marks → List Cell → Marks → Marks → Prop
  | a, b, [], u, v => a = u ∧ b = v
  | a, b, p :: moves, u, v =>
      free a b p ∧ ¬ hasLine (insert a p) ∧ SafeHistory b (insert a p) moves u v

private def follow : Nat → Nat → List Cell → Option (Nat × Nat)
  | a, b, [] => some (a, b)
  | a, b, p :: moves =>
      if safePlay a b p then follow b (addBit a p) moves else none

private theorem follow_sound {a b u v : Nat} {moves : List Cell}
    (h : follow a b moves = some (u, v)) : SafeHistory (marks a) (marks b) moves (marks u) (marks v) := by
  induction moves generalizing a b with
  | nil =>
    simp only [follow, Option.some.injEq, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl⟩
    exact ⟨rfl, rfl⟩
  | cons p moves ih =>
    simp only [follow] at h
    split at h
    · rename_i played
      obtain ⟨vacant, safe⟩ := (can_play a b p).mp played
      rw [read_add] at safe
      exact ⟨vacant, safe, read_add a p ▸ ih h⟩
    · cases h

/-- After this center opening and sequence of antipodal replies, cell 2 is a winning reply to 21. -/
theorem nonAntipodalReply :
    ∃ a b : Marks,
      SafeHistory empty empty [13, 0, 26, 1, 25, 3, 23, 4, 22, 10, 16, 11, 15, 14, 12, 18, 8, 21] a b ∧
      (2 : Cell).val ≠ 26 - (21 : Cell).val ∧
      free a b 2 ∧ ¬ hasLine (insert a 2) ∧ Outcome false b (insert a 2) := by
  let first := 0x6c1b100
  let second := 0x244c1b
  refine ⟨marks first, marks second, ?_, by decide +kernel, ?_, ?_, ?_⟩
  · have checked :
        follow 0 0 [13, 0, 26, 1, 25, 3, 23, 4, 22, 10, 16, 11, 15, 14, 12, 18, 8, 21] =
          some (first, second) := by decide +kernel
    have blank : marks 0 = empty := by funext p; simp [marks, empty]
    simpa only [blank] using follow_sound checked
  · exact ((can_play first second 2).mp (by decide +kernel)).1
  · rw [← read_add]
    exact ((can_play first second 2).mp (by decide +kernel)).2
  · rw [← read_add]
    apply Outcome.lose ⟨5, (available_iff second (addBit first 2) 5).mp (by decide +kernel)⟩
    intro p vacant safe
    rw [← read_add] at safe
    have played := (can_play second (addBit first 2) p).mpr ⟨vacant, safe⟩
    have exhausted : (List.finRange 27).all (fun p => !(safePlay second (addBit first 2) p)) = true :=
      by decide +kernel
    have forbidden := List.all_eq_true.mp exhausted p (List.mem_finRange p)
    simp [played] at forbidden

end CubicMisere
