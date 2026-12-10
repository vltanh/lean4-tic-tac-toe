module

public import TicTacToe.«3D».Misere.Three.Replay

/-! A reserve strategy for misère endgames. -/

@[expose] public section

namespace CubicMisere.Replay

open TicTacToe.LocalFamilies (Win)

private def place (m : Marks) (f : Fin size → Cell) (xs : List (Fin size)) : Marks :=
  extend m f (· ∈ xs)

private theorem place_nil (m : Marks) (f : Fin size → Cell) : place m f [] = m := by
  funext q
  apply propext
  simp [place, extend]

private theorem place_cons (m : Marks) (f : Fin size → Cell) (p : Fin size) (xs : List (Fin size)) :
    place m f (p :: xs) = insert (place m f xs) (f p) := by
  funext q
  apply propext
  simp only [place, extend, List.mem_cons, insert]
  constructor
  · rintro (owned | ⟨i, eq, rfl | listed⟩)
    · exact .inr (.inl owned)
    · exact .inl eq.symm
    · exact .inr (.inr ⟨i, eq, listed⟩)
  · rintro (rfl | owned | ⟨i, eq, listed⟩)
    · exact .inr ⟨p, rfl, .inl rfl⟩
    · exact .inl owned
    · exact .inr ⟨i, eq, .inr listed⟩

def reserveCost (reserve xs : List (Fin size)) : Nat :=
  xs.length + (reserve.filter fun i => decide (i ∈ xs)).length

private theorem filterLength (xs : List α) (p : α → Bool) :
    (xs.filter p).length + (xs.filter fun i => !p i).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases h : p x <;> simp [h] <;> omega

private theorem reserve_available {reserve xs ys : List (Fin size)}
    (distinct : reserve.Nodup) (bound : reserveCost reserve xs ≤ reserve.length)
    (moved : xs.length = ys.length + 1) :
    ∃ q ∈ reserve, q ∉ xs ∧ q ∉ ys := by
  classical
  apply Classical.byContradiction
  intro none
  let used (p : Fin size) : Bool := decide (p ∈ xs)
  have covered : (reserve.filter fun p => !used p) ⊆ ys := by
    intro p hp
    have notFirst : p ∉ xs := by simpa [used] using (List.mem_filter.mp hp).2
    exact Classical.byContradiction (fun notSecond =>
      none ⟨p, (List.mem_filter.mp hp).1, notFirst, notSecond⟩)
  have le := (List.Nodup.sublist List.filter_sublist distinct).length_le_of_subset covered
  have split := filterLength reserve used
  change xs.length + (reserve.filter used).length ≤ reserve.length at bound
  omega

/-- The second player plays inside a reserved line-free set. Every safe first-player
    choice uses one turn of the reserve and uses one extra cell if it lies in the reserve. -/
theorem reserveDefense {P : Position} (reserve : List (Fin P.size))
    (distinct : reserve.Nodup) (safeReserve : ¬ Win P.second (· ∈ reserve))
    (budget : ∀ xs : List (Fin P.size), xs.Nodup → ¬ Win P.first (· ∈ xs) →
      reserveCost reserve xs ≤ reserve.length) :
    Certified P := by
  classical
  intro a b board
  let xMarks := place a board.cell
  let yMarks := place b board.cell
  have bSafe {ys : List (Fin P.size)} (reserved : ys ⊆ reserve) :
      ¬ hasLine (yMarks ys) := by
    intro line
    obtain ⟨t, ht, full⟩ := board.secondLine (· ∈ ys) line
    exact safeReserve ⟨t, ht, fun j hj => reserved (full j hj)⟩
  have run (fuel : Nat) : ∀ xs ys : List (Fin P.size),
      xs.Nodup → ys.Nodup → ys ⊆ reserve → ys.length = xs.length →
      ys.length + fuel = reserve.length → ¬ hasLine (xMarks xs) →
      Outcome false (xMarks xs) (yMarks ys) := by
    induction fuel using Nat.strongRecOn with
    | ind fuel ih =>
      intro xs ys uniqueX uniqueY reserved count remaining safeX
      apply Outcome.lose (spaceRemains safeX (bSafe reserved))
      intro point vacant safe
      by_cases available : ∃ p, board.cell p = point
      · obtain ⟨p, rfl⟩ := available
        have freshX : p ∉ xs := fun mem => vacant.1 (.inr ⟨p, rfl, mem⟩)
        let nextX := p :: xs
        have uniqueNext : nextX.Nodup := List.nodup_cons.mpr ⟨freshX, uniqueX⟩
        have safeNext : ¬ hasLine (xMarks nextX) := by
          simpa only [xMarks, nextX, place_cons] using safe
        have within := budget nextX uniqueNext (fun line => safeNext (board.firstLine _ line))
        have moved : nextX.length = ys.length + 1 := by simp [nextX, count]
        obtain ⟨q, inReserve, freshQ, newQ⟩ :=
          reserve_available distinct within moved
        have legal : free (yMarks ys) (xMarks nextX) (board.cell q) := by
          refine ⟨?_, ?_⟩
          · rintro (h | ⟨i, eq, mem⟩)
            · exact (board.vacant q).2 h
            · exact newQ (board.injective eq ▸ mem)
          · rintro (h | ⟨i, eq, mem⟩)
            · exact (board.vacant q).1 h
            · exact freshQ (board.injective eq ▸ mem)
        have reserveNext : (q :: ys) ⊆ reserve := by
          intro i mem
          rcases List.mem_cons.mp mem with rfl | mem
          · exact inReserve
          · exact reserved mem
        have space : (q :: ys).length ≤ reserve.length :=
          (List.nodup_cons.mpr ⟨newQ, uniqueY⟩).length_le_of_subset reserveNext
        have after := ih (fuel - 1) (by simp at space; omega) nextX (q :: ys)
          uniqueNext (List.nodup_cons.mpr ⟨newQ, uniqueY⟩) reserveNext
          (by simpa using moved.symm) (by simp at space ⊢; omega) safeNext
        have correct := Outcome.win (board.cell q) legal
          (by simpa [yMarks, place_cons] using bSafe reserveNext)
          (by simpa [yMarks, place_cons] using after)
        simpa [xMarks, nextX, place_cons] using correct
      · have current := board.omitted point
          ⟨fun h => vacant.1 (.inl h), fun h => vacant.2 (.inl h)⟩
          (fun i eq => available ⟨i, eq⟩)
        exact False.elim (safe (line_mono (fun _ h => h.elim Or.inl (fun own => .inr (.inl own))) current))
  simpa only [xMarks, yMarks, place_nil] using run reserve.length [] [] List.nodup_nil List.nodup_nil
    (by simp) rfl (by simp) (by simpa only [xMarks, place_nil] using board.firstSafe)

open TicTacToe.Bitboard (bit contains mask)

def availableCost (reserve : List (Fin size)) (allowed : Nat) : Nat :=
  ((List.finRange size).filter fun p => allowed.testBit p.val).length +
    (reserve.filter fun p => allowed.testBit p.val).length

private theorem cost_le_availableCost {reserve xs : List (Fin size)} {allowed : Nat}
    (distinct : reserve.Nodup) (unique : xs.Nodup)
    (included : ∀ p ∈ xs, allowed.testBit p.val = true) :
    reserveCost reserve xs ≤ availableCost reserve allowed := by
  apply Nat.add_le_add
  · apply unique.length_le_of_subset
    intro p hp
    exact List.mem_filter.mpr ⟨List.mem_finRange _, included p hp⟩
  · apply (List.Nodup.sublist List.filter_sublist distinct).length_le_of_subset
    intro p hp
    obtain ⟨belongs, inXs⟩ := List.mem_filter.mp hp
    exact List.mem_filter.mpr ⟨belongs, included p (of_decide_eq_true inXs)⟩

/-- If the available cells exceed the reserve's capacity, a complete target identifies
    cells that the first player cannot take together. -/
def checkBudget (P : Position) (reserve : List (Fin P.size)) : Nat → Nat → Bool
  | 0, allowed => decide (availableCost reserve allowed ≤ reserve.length)
  | fuel + 1, allowed =>
    if availableCost reserve allowed ≤ reserve.length then true else
      match P.first.find? (contains allowed) with
      | none => false
      | some target => (List.finRange P.size).all fun p =>
          !target.testBit p.val || checkBudget P reserve fuel (allowed ^^^ bit p)

private theorem budget_sound (P : Position) (reserve : List (Fin P.size))
    (distinct : reserve.Nodup) (fuel allowed : Nat) (checked : checkBudget P reserve fuel allowed = true)
    (xs : List (Fin P.size)) (unique : xs.Nodup) (safe : ¬ Win P.first (· ∈ xs))
    (present : ∀ p ∈ xs, allowed.testBit p.val = true) :
    reserveCost reserve xs ≤ reserve.length := by
  induction fuel generalizing allowed with
  | zero =>
    exact Nat.le_trans (cost_le_availableCost distinct unique present) (of_decide_eq_true checked)
  | succ fuel ih =>
    by_cases within : availableCost reserve allowed ≤ reserve.length
    · exact Nat.le_trans (cost_le_availableCost distinct unique present) within
    simp [checkBudget, within] at checked
    cases found : P.first.find? (contains allowed) with
    | none => simp [found] at checked
    | some target =>
      have known := List.mem_of_find?_eq_some found
      have missing : ∃ p : Fin P.size, target.testBit p.val = true ∧ p ∉ xs := by
        classical
        apply Classical.byContradiction
        intro no
        exact safe ⟨target, known, fun p atP =>
          Classical.byContradiction fun absent => no ⟨p, atP, absent⟩⟩
      obtain ⟨p, atP, absent⟩ := missing
      simp only [found] at checked
      have remaining := List.all_eq_true.mp checked p (List.mem_finRange p)
      simp only [atP, Bool.not_true, Bool.false_or] at remaining
      apply ih _ remaining
      intro q hq
      have diff : q.val ≠ p.val := fun same => absent (Fin.ext same ▸ hq)
      simp [bit, Ne.symm diff, present q hq]

def checkReserve (P : Position) (reserve : List (Fin P.size)) : Bool :=
  decide reserve.Nodup &&
    (!TicTacToe.Bitboard.hasLine P.second (mask reserve) &&
      checkBudget P reserve P.size (2 ^ P.size - 1))

theorem checkedReserve (P : Position) (reserve : List (Fin P.size))
    (checked : checkReserve P reserve = true) : Certified P := by
  intro a b board
  simp only [checkReserve, Bool.and_eq_true_iff] at checked
  obtain ⟨nd, safe, budget⟩ := checked
  have membership (p : Fin P.size) : (mask reserve).testBit p.val = true ↔ p ∈ reserve := by
    rw [TicTacToe.Bitboard.mask_bit]
    exact ⟨fun ⟨q, hq, same⟩ => Fin.ext same ▸ hq, fun h => ⟨p, h, rfl⟩⟩
  refine reserveDefense reserve (of_decide_eq_true nd) ?_ ?_ board
  · rintro ⟨t, ht, full⟩
    have won := (win_marked board.bounded).mp
      ⟨t, ht, fun p hp => (membership p).mpr (full p hp)⟩
    simp [won] at safe
  · intro xs unique noWin
    exact budget_sound P reserve (of_decide_eq_true nd) _ _ budget xs unique noWin
      (fun p _ => by simp [p.isLt])

end CubicMisere.Replay
