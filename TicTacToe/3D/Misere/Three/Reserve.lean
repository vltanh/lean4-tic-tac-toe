module

public import TicTacToe.«3D».Misere.Three.Endgame

/-! A reserve strategy for misère endgames. -/

@[expose] public section

namespace CubicMisere.Replay

open TicTacToe.LocalFamilies (Win)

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

/-- A safe first-player choice uses one turn of the reserve and uses another cell if it lies
    in the reserve. The second player can reply while the weighted budget permits it. -/
theorem reservedPlay {a b : Marks} (cell : Fin size → Cell) (injective : Function.Injective cell)
    (reserve : List (Fin size)) (distinct : reserve.Nodup)
    (vacant : ∀ p ∈ reserve, free a b (cell p)) (initialSafe : ¬ hasLine a)
    (firstAllowed : Fin size → Prop)
    (covered : ∀ q, free a b q → ¬ hasLine (insert a q) →
      ∃ p, cell p = q ∧ firstAllowed p)
    (safeReserve : ¬ hasLine (place b cell reserve))
    (budget : ∀ xs : List (Fin size), xs.Nodup → (∀ p ∈ xs, firstAllowed p) →
      ¬ hasLine (place a cell xs) → reserveCost reserve xs ≤ reserve.length) :
    Outcome false a b := by
  let xMarks := place a cell
  let yMarks := place b cell
  have bSafe {ys : List (Fin size)} (reserved : ys ⊆ reserve) :
      ¬ hasLine (yMarks ys) := by
    intro line
    apply safeReserve (line_mono ?_ line)
    rintro q (h | ⟨i, eq, hi⟩)
    · exact .inl h
    · exact .inr ⟨i, eq, reserved hi⟩
  have run (fuel : Nat) : ∀ xs ys : List (Fin size),
      xs.Nodup → (∀ p ∈ xs, firstAllowed p) → ys.Nodup → ys ⊆ reserve → ys.length = xs.length →
      ys.length + fuel = reserve.length → ¬ hasLine (xMarks xs) →
      Outcome false (xMarks xs) (yMarks ys) := by
    induction fuel using Nat.strongRecOn with
    | ind fuel ih =>
      intro xs ys uniqueX allowedX uniqueY reserved count remaining safeX
      apply Outcome.lose (spaceRemains safeX (bSafe reserved))
      intro point freePoint safe
      have initialFree : free a b point :=
        ⟨fun h => freePoint.1 (.inl h), fun h => freePoint.2 (.inl h)⟩
      have safeInitialMove : ¬ hasLine (insert a point) := fun h =>
        safe (line_mono (fun _ own => own.elim Or.inl (fun prior => .inr (.inl prior))) h)
      obtain ⟨p, rfl, hp⟩ := covered point initialFree safeInitialMove
      have freshX : p ∉ xs := fun mem => freePoint.1 (.inr ⟨p, rfl, mem⟩)
      let nextX := p :: xs
      have uniqueNext : nextX.Nodup := List.nodup_cons.mpr ⟨freshX, uniqueX⟩
      have allowedNext : ∀ i ∈ nextX, firstAllowed i := by
        intro i mem
        rcases List.mem_cons.mp mem with rfl | mem
        · exact hp
        · exact allowedX i mem
      have safeNext : ¬ hasLine (xMarks nextX) := by
        simpa only [xMarks, nextX, place_cons] using safe
      have within := budget nextX uniqueNext allowedNext safeNext
      have moved : nextX.length = ys.length + 1 := by simp [nextX, count]
      obtain ⟨q, inReserve, freshQ, newQ⟩ := reserve_available distinct within moved
      have legal : free (yMarks ys) (xMarks nextX) (cell q) := by
        refine ⟨?_, ?_⟩
        · rintro (h | ⟨i, eq, mem⟩)
          · exact (vacant q inReserve).2 h
          · exact newQ (injective eq ▸ mem)
        · rintro (h | ⟨i, eq, mem⟩)
          · exact (vacant q inReserve).1 h
          · exact freshQ (injective eq ▸ mem)
      have reserveNext : (q :: ys) ⊆ reserve := by
        intro i mem
        rcases List.mem_cons.mp mem with rfl | mem
        · exact inReserve
        · exact reserved mem
      have space : (q :: ys).length ≤ reserve.length :=
        (List.nodup_cons.mpr ⟨newQ, uniqueY⟩).length_le_of_subset reserveNext
      have after := ih (fuel - 1) (by simp at space; omega) nextX (q :: ys)
        uniqueNext allowedNext (List.nodup_cons.mpr ⟨newQ, uniqueY⟩) reserveNext
        (by simpa using moved.symm) (by simp at space ⊢; omega) safeNext
      have correct := Outcome.win (cell q) legal
        (by simpa [yMarks, place_cons] using bSafe reserveNext)
        (by simpa [yMarks, place_cons] using after)
      simpa [xMarks, nextX, place_cons] using correct
  simpa only [xMarks, yMarks, place_nil] using run reserve.length [] [] List.nodup_nil (by simp)
    List.nodup_nil (by simp) rfl (by simp) (by simpa only [xMarks, place_nil] using initialSafe)

theorem reserveDefense {P : Position} (reserve : List (Fin P.size))
    (distinct : reserve.Nodup) (safeReserve : ¬ Win P.second (· ∈ reserve))
    (budget : ∀ xs : List (Fin P.size), xs.Nodup → ¬ Win P.first (· ∈ xs) →
      reserveCost reserve xs ≤ reserve.length) : Certified P := by
  classical
  intro a b board
  refine reservedPlay board.cell board.injective reserve distinct (fun p _ => board.vacant p)
    board.firstSafe (fun _ => True) ?_ (fun line => safeReserve (board.secondLine _ line)) ?_
  · intro q vacant safe
    by_cases image : ∃ p, board.cell p = q
    · obtain ⟨p, eq⟩ := image
      exact ⟨p, eq, trivial⟩
    · exact False.elim (safe (board.omitted q vacant (fun i eq => image ⟨i, eq⟩)))
  · intro xs unique _ safe
    exact budget xs unique (fun win => safe (board.firstLine _ win))

open TicTacToe.Bitboard (bit contains mask)
open TicTacToe.Ordinary (contains_bits)

def cellsOfMask (size bits : Nat) : List (Fin size) :=
  (List.finRange size).filter fun p => bits.testBit p.val

def availableCost (reserve : List (Fin size)) (allowed : Nat) : Nat :=
  ((List.finRange size).filter fun p => allowed.testBit p.val).length +
    (reserve.filter fun p => allowed.testBit p.val).length

theorem cost_le_availableCost {reserve xs : List (Fin size)} {allowed : Nat}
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

def disjointSavings (stock : Nat) : List Nat → Nat → Nat
  | [], _ => 0
  | target :: rest, allowed =>
    if contains allowed target then
      (if contains stock target then 2 else 1) + disjointSavings stock rest (allowed ^^^ target)
    else disjointSavings stock rest allowed

def orderedTargets (stock : Nat) (family : List Nat) : List Nat :=
  family.filter (contains stock) ++ family.filter (fun t => !contains stock t)

/-- Each disjoint losing target forces a missing cell. A target entirely in the reserve
    forces a missing cell counted twice in the available cost. -/
def checkDisjointBudget (P : Position) (reserve : List (Fin P.size)) (allowed : Nat) : Bool :=
  let stock := mask reserve
  decide (availableCost reserve allowed ≤
    reserve.length + disjointSavings stock (orderedTargets stock P.first) allowed)

private theorem split_availableCost (reserve : List (Fin size)) {all part : Nat}
    (subset : contains all part = true) :
    availableCost reserve all = availableCost reserve (all ^^^ part) + availableCost reserve part := by
  have split (points : List (Fin size)) :
      (points.filter fun i => all.testBit i.val).length =
        (points.filter fun i => (all ^^^ part).testBit i.val).length +
          (points.filter fun i => part.testBit i.val).length := by
    induction points with
    | nil => rfl
    | cons p rest ih =>
      simp only [List.filter_cons, Nat.testBit_xor] at ih ⊢
      cases h : part.testBit p.val
      · cases on : all.testBit p.val <;>
          simp only [Bool.xor_false, Bool.false_eq_true, ite_false, ite_true, List.length_cons] <;>
          omega
      · have on := contains_bits.mp subset p.val h
        simp only [on, Bool.xor_self, Bool.false_eq_true, ite_false, ite_true, List.length_cons]
        omega
  unfold availableCost
  rw [split (List.finRange size), split reserve]
  omega

private theorem savings_sound {P : Position} (reserve : List (Fin P.size)) (family : List Nat)
    (subfamily : family ⊆ P.first) (xs : List (Fin P.size)) (safe : ¬ Win P.first (· ∈ xs))
    (allowed : Nat) :
    ∃ missing, contains allowed missing = true ∧
      (∀ p ∈ xs, missing.testBit p.val = false) ∧
      disjointSavings (mask reserve) family allowed ≤ availableCost reserve missing := by
  classical
  induction family generalizing allowed with
  | nil =>
    refine ⟨0, contains_bits.mpr (by simp), by simp, by simp [disjointSavings]⟩
  | cons target rest ih =>
    have subrest : rest ⊆ P.first := fun t ht => subfamily (List.mem_cons_of_mem _ ht)
    by_cases fits : contains allowed target = true
    · obtain ⟨missing, still, absent, bound⟩ := ih subrest (allowed ^^^ target)
      have notAll : ∃ p : Fin P.size, target.testBit p.val = true ∧ p ∉ xs := by
        apply Classical.byContradiction
        intro none
        exact safe ⟨target, subfamily (.head _), fun p hp =>
          Classical.byContradiction fun no => none ⟨p, hp, no⟩⟩
      obtain ⟨p, inTarget, notOwned⟩ := notAll
      have inAllowed := contains_bits.mp fits p.val inTarget
      have already (i : Nat) (on : missing.testBit i = true) : allowed.testBit i = true := by
        have next := contains_bits.mp still i on
        rw [Nat.testBit_xor] at next
        cases h : allowed.testBit i
        · have off : target.testBit i = false :=
            Bool.eq_false_iff.mpr fun t => Bool.false_ne_true (h.symm.trans (contains_bits.mp fits i t))
          simp [h, off] at next
        · rfl
      have notMissing : missing.testBit p.val = false := by
        apply Bool.eq_false_iff.mpr
        intro on
        have impossible := contains_bits.mp still p.val on
        simp [inAllowed, inTarget] at impossible
      have elementary : 1 ≤
          ((List.finRange P.size).filter fun q => (bit p).testBit q.val).length :=
        List.length_pos_of_mem (List.mem_filter.mpr ⟨List.mem_finRange p, by simp [bit]⟩)
      have discount : (if contains (mask reserve) target then 2 else 1) ≤
          availableCost reserve (bit p) := by
        by_cases rich : contains (mask reserve) target = true
        · have held := contains_bits.mp rich p.val inTarget
          obtain ⟨q, hq, same⟩ := (TicTacToe.Bitboard.mask_bit ..).mp held
          have hp : p ∈ reserve := Fin.ext same ▸ hq
          have extra : 1 ≤ (reserve.filter fun q => (bit p).testBit q.val).length :=
            List.length_pos_of_mem (List.mem_filter.mpr ⟨hp, by simp [bit]⟩)
          simp only [rich, ite_true, availableCost]
          omega
        · simp only [rich, Bool.false_eq_true, ite_false, availableCost]
          omega
      refine ⟨missing ||| bit p, contains_bits.mpr ?_, ?_, ?_⟩
      · intro i on
        rw [Nat.testBit_or] at on
        rcases Bool.or_eq_true_iff.mp on with prior | current
        · exact already i prior
        · have eq : p.val = i := by simpa only [bit, Nat.testBit_two_pow, decide_eq_true_eq] using current
          exact eq ▸ inAllowed
      · intro q hq
        have diff : p.val ≠ q.val := fun eq => notOwned ((Fin.ext eq).symm ▸ hq)
        simp [bit, absent q hq, diff]
      · have includeBit : contains (missing ||| bit p) (bit p) = true :=
          contains_bits.mpr (by intro i hit; simp [hit])
        have clearBit : (missing ||| bit p) ^^^ bit p = missing := by
          apply Nat.eq_of_testBit_eq
          intro i
          by_cases eq : p.val = i
          · subst i
            simp [notMissing, bit]
          · simp only [Nat.testBit_xor, Nat.testBit_or, bit, Nat.testBit_two_pow, eq, decide_false]
            cases missing.testBit i <;> rfl
        rw [split_availableCost reserve includeBit, clearBit]
        simp only [disjointSavings, fits, ite_true]
        omega
    · obtain ⟨missing, subset, absent, bound⟩ := ih subrest allowed
      exact ⟨missing, subset, absent, by simpa [disjointSavings, fits] using bound⟩

private theorem disjointBudget_sound {P : Position} {reserve xs : List (Fin P.size)}
    {allowed : Nat} (checked : checkDisjointBudget P reserve allowed = true)
    (distinct : reserve.Nodup) (unique : xs.Nodup) (safe : ¬ Win P.first (· ∈ xs))
    (present : ∀ p ∈ xs, allowed.testBit p.val = true) : reserveCost reserve xs ≤ reserve.length := by
  have relevant : orderedTargets (mask reserve) P.first ⊆ P.first := by
    intro t ht
    rcases List.mem_append.mp ht with h | h <;> exact (List.mem_filter.mp h).1
  obtain ⟨missing, subset, absent, savings⟩ := savings_sound reserve _ relevant xs safe allowed
  have bound := cost_le_availableCost distinct unique (allowed := allowed ^^^ missing)
    (fun p hp => by simp [present p hp, absent p hp])
  have budget := of_decide_eq_true checked
  have split := split_availableCost reserve subset
  omega

/-- If the available cells exceed the reserve's capacity, a complete target identifies
    cells that the first player cannot take together. -/
def checkBudget (P : Position) (reserve : List (Fin P.size)) : Nat → Nat → Bool
  | 0, allowed => decide (availableCost reserve allowed ≤ reserve.length)
  | fuel + 1, allowed =>
    if checkDisjointBudget P reserve allowed then true else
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
    by_cases within : checkDisjointBudget P reserve allowed = true
    · exact disjointBudget_sound within distinct unique safe present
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
      withMask (safeMoves P.size P.first 0 0) fun allowed =>
        checkBudget P reserve P.size allowed)

theorem checkedReserve (P : Position) (reserve : List (Fin P.size))
    (checked : checkReserve P reserve = true) : Certified P := by
  intro a b board
  simp only [checkReserve, withMask_eq, Bool.and_eq_true_iff] at checked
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
    have present (p : Fin P.size) (hp : p ∈ xs) :
        (safeMoves P.size P.first 0 0).testBit p.val = true := by
      refine (safeMoves_bit p P.first 0 0).mpr ⟨by simp, Bool.eq_false_iff.mpr ?_⟩
      intro possible
      obtain ⟨t, ht, full⟩ := List.any_eq_true.mp possible
      refine noWin ⟨t, ht, fun q hq => ?_⟩
      have containsQ := contains_bits.mp full q.val hq
      have eq : p.val = q.val := by
        simpa [TicTacToe.Bitboard.put, bit, Nat.testBit_two_pow] using containsQ
      exact Fin.ext eq ▸ hp
    exact budget_sound P reserve (of_decide_eq_true nd) _ _ budget xs unique noWin present

end CubicMisere.Replay
