module

public import TicTacToe.«3D».Misere.Three.CubicMisere
public import TicTacToe.Common.LocalFamilies

/-! Certificates for misère defenses on residual target families. -/

@[expose] public section

namespace CubicMisere.Replay

open TicTacToe.Bitboard (bit mask contains)
open TicTacToe.LocalFamilies (Complete Win marked)
open TicTacToe.Ordinary (contains_bits)

structure Position where
  size : Nat
  first : List Nat
  second : List Nat

def extend (m : Marks) (f : Fin size → Cell) (owned : Fin size → Prop) : Marks :=
  fun q => m q ∨ ∃ i, f i = q ∧ owned i

def place (m : Marks) (f : Fin size → Cell) (xs : List (Fin size)) : Marks :=
  extend m f (· ∈ xs)

theorem place_nil (m : Marks) (f : Fin size → Cell) : place m f [] = m := by
  funext q
  apply propext
  simp [place, extend]

theorem place_cons (m : Marks) (f : Fin size → Cell) (p : Fin size) (xs : List (Fin size)) :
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

/-- The abstract board gives the first player extra options and restricts the second player's
    options. A second-player defense for it also applies to the represented position. -/
structure Represents (P : Position) (a b : Marks) where
  cell : Fin P.size → Cell
  injective : Function.Injective cell
  vacant : ∀ i, free a b (cell i)
  omitted : ∀ q, free a b q → (∀ i, cell i ≠ q) → hasLine (insert a q)
  firstLine : ∀ owned, Win P.first owned → hasLine (extend a cell owned)
  secondLine : ∀ owned, hasLine (extend b cell owned) → Win P.second owned
  bounded : ∀ t ∈ P.second, t < 2 ^ P.size
  firstSafe : ¬ hasLine a
  secondSafe : ¬ hasLine b

def Certified (P : Position) : Prop :=
  ∀ ⦃a b : Marks⦄, Represents P a b → Outcome false a b

private theorem extend_one (m : Marks) (f : Fin size → Cell) (p : Fin size) :
    extend m f (marked (bit p)) = insert m (f p) := by
  funext q
  apply propext
  rw [TicTacToe.LocalFamilies.marked_one]
  change (m q ∨ ∃ i, f i = q ∧ (i = p ∨ False)) ↔ q = f p ∨ m q
  constructor
  · rintro (h | ⟨i, rfl, rfl | h⟩)
    · exact .inr h
    · exact .inl rfl
    · exact False.elim h
  · rintro (rfl | h)
    · exact .inr ⟨p, rfl, .inl rfl⟩
    · exact .inl h

theorem win_marked {size : Nat} {family : List Nat} {m : Nat}
    (bounded : ∀ t ∈ family, t < 2 ^ size) :
    Win (size := size) family (marked m) ↔ TicTacToe.Bitboard.hasLine family m = true := by
  rw [TicTacToe.Bitboard.hasLine, List.any_eq_true]
  constructor
  · rintro ⟨t, ht, owned⟩
    refine ⟨t, ht, contains_bits.mpr ?_⟩
    intro i hi
    have inside : i < size := by
      apply Nat.lt_of_not_ge
      intro large
      have off := Nat.testBit_lt_two_pow
        (Nat.lt_of_lt_of_le (bounded t ht) (Nat.pow_le_pow_right (by decide) large))
      simp [off] at hi
    exact owned ⟨i, inside⟩ hi
  · rintro ⟨t, ht, owned⟩
    exact ⟨t, ht, fun i hi => contains_bits.mp owned i.val hi⟩

private theorem cannot_play {P : Position} {a b : Marks} (board : Represents P a b)
    {p : Fin P.size} (bad : TicTacToe.Bitboard.hasLine P.first (bit p) = true) :
    hasLine (insert a (board.cell p)) := by
  rw [← extend_one]
  obtain ⟨t, ht, covered⟩ := List.any_eq_true.mp bad
  exact board.firstLine _ ⟨t, ht, fun j hj => contains_bits.mp covered j.val hj⟩

structure Reply (size : Nat) where
  play : Fin size
  keep : List (Fin size)
  first : List Nat
  second : List Nat

abbrev Reply.child (r : Reply size) : Position :=
  ⟨r.keep.length, r.first, r.second⟩

def transportMask (points : List (Fin size)) (t : Nat) : Nat :=
  match points with
  | [] => 0
  | p :: rest => (if t.testBit 0 then bit p else 0) ||| transportMask rest (t >>> 1)

def restrictMask (points : List (Fin size)) (t : Nat) : Nat :=
  match points with
  | [] => 0
  | p :: rest => (if t.testBit p.val then 1 else 0) ||| (restrictMask rest t <<< 1)

abbrev Reply.image (r : Reply size) (t : Nat) : Nat := transportMask r.keep t

abbrev Reply.preimage (r : Reply size) (t : Nat) : Nat := restrictMask r.keep t

private def liftChoice (keep : List (Fin size)) (taken : Fin size)
    (owned : Fin keep.length → Prop) (p : Fin size) : Prop :=
  p = taken ∨ ∃ i, keep.get i = p ∧ owned i

private theorem extend_choice (m : Marks) (f : Fin size → Cell)
    (keep : List (Fin size)) (taken : Fin size) (owned : Fin keep.length → Prop) :
    extend (insert m (f taken)) (fun i => f (keep.get i)) owned =
      extend m f (liftChoice keep taken owned) := by
  funext q
  apply propext
  change ((q = f taken ∨ m q) ∨ ∃ i, f (keep.get i) = q ∧ owned i) ↔
    (m q ∨ ∃ p, f p = q ∧ (p = taken ∨ ∃ i, keep.get i = p ∧ owned i))
  constructor
  · rintro ((rfl | h) | ⟨i, hi, own⟩)
    · exact .inr ⟨taken, rfl, .inl rfl⟩
    · exact .inl h
    · exact .inr ⟨keep.get i, hi, .inr ⟨i, rfl, own⟩⟩
  · rintro (h | ⟨p, hp, rfl | ⟨i, rfl, own⟩⟩)
    · exact .inl (.inr h)
    · exact .inl (.inl hp.symm)
    · exact .inr ⟨i, hp, own⟩

private theorem transportMask_on (points : List (Fin size)) (t : Nat) (p : Fin size) :
    (transportMask points t).testBit p.val = true ↔
      ∃ i : Fin points.length, points.get i = p ∧ t.testBit i.val = true := by
  induction points generalizing t with
  | nil => simp [transportMask]
  | cons a points ih =>
    rw [transportMask, Nat.testBit_or, Bool.or_eq_true, ih]
    constructor
    · rintro (atHead | ⟨i, hi, on⟩)
      · cases hit : t.testBit 0
        · simp [hit] at atHead
        · have eq : a = p := Fin.ext (by
            simpa only [hit, ite_true, bit, Nat.testBit_two_pow, decide_eq_true_eq] using atHead)
          exact ⟨0, eq, hit⟩
      · exact ⟨i.succ, hi, by simpa [Nat.add_comm] using on⟩
    · rintro ⟨i, eq, on⟩
      cases i using Fin.cases with
      | zero =>
        left
        change t.testBit 0 = true at on
        change a = p at eq
        simpa only [on, ite_true, bit, Nat.testBit_two_pow, decide_eq_true_eq] using congrArg Fin.val eq
      | succ i =>
        exact .inr ⟨i, eq, by simpa [Nat.add_comm] using on⟩

private theorem restrictMask_on (points : List (Fin size)) (t : Nat) (i : Fin points.length) :
    (restrictMask points t).testBit i.val = true ↔ t.testBit (points.get i).val = true := by
  induction points with
  | nil => exact i.elim0
  | cons a points ih =>
    cases i using Fin.cases with
    | zero =>
      cases hit : t.testBit a.val <;> simp [restrictMask, hit]
    | succ i =>
      have h : (restrictMask points t).testBit i.val = t.testBit (points.get i).val :=
        Bool.eq_iff_iff.mpr (ih i)
      have high : (1 : Nat).testBit (i.val + 1) = false :=
        Nat.testBit_lt_two_pow (Nat.one_lt_two_pow (by omega))
      cases hit : t.testBit a.val <;> simp [restrictMask, hit, Nat.testBit_shiftLeft, high, h]

private theorem first_refinement {P : Position} {p : Fin P.size} {r : Reply P.size}
    (check : r.first.all (fun t => P.first.any (contains (bit p ||| r.image t))) = true)
    (owned : Fin r.keep.length → Prop) :
    Win r.first owned → Win P.first (liftChoice r.keep p owned) := by
  rintro ⟨t, ht, full⟩
  obtain ⟨u, hu, subset⟩ := List.any_eq_true.mp (List.all_eq_true.mp check t ht)
  refine ⟨u, hu, fun i hi => ?_⟩
  have on := contains_bits.mp subset i.val hi
  rw [Nat.testBit_or, Bool.or_eq_true] at on
  rcases on with taken | inside
  · left
    simpa [bit, Nat.testBit_two_pow, Fin.ext_iff, eq_comm] using taken
  · right
    obtain ⟨j, hj, hit⟩ := (transportMask_on r.keep t i).mp inside
    exact ⟨j, hj, full j hit⟩

private theorem second_refinement {P : Position} {r : Reply P.size}
    (bounded : ∀ t ∈ P.second, t < 2 ^ P.size)
    (different : ∀ i, r.keep.get i ≠ r.play)
    (injective : Function.Injective r.keep.get)
    (check : P.second.all (fun t =>
      !contains (bit r.play ||| mask r.keep) t ||
      r.second.any (contains (r.preimage t))) = true)
    (owned : Fin r.keep.length → Prop) :
    Win P.second (liftChoice r.keep r.play owned) → Win r.second owned := by
  rintro ⟨t, ht, full⟩
  have covered : contains (bit r.play ||| mask r.keep) t = true := by
    apply contains_bits.mpr
    intro j hit
    have inside : j < P.size := by
      apply Nat.lt_of_not_ge
      intro large
      have off := Nat.testBit_lt_two_pow
        (Nat.lt_of_lt_of_le (bounded t ht) (Nat.pow_le_pow_right (by decide) large))
      simp [off] at hit
    rw [Nat.testBit_or, Bool.or_eq_true]
    rcases full ⟨j, inside⟩ hit with same | ⟨i, hi, _⟩
    · left
      have eq := congrArg Fin.val same
      simpa [bit, Nat.testBit_two_pow] using eq.symm
    · right
      exact (TicTacToe.Bitboard.mask_bit ..).mpr ⟨r.keep.get i, List.get_mem _ _, congrArg Fin.val hi⟩
  have route := List.all_eq_true.mp check t ht
  simp only [covered, Bool.not_true, Bool.false_or] at route
  obtain ⟨u, hu, subset⟩ := List.any_eq_true.mp route
  refine ⟨u, hu, fun i hi => ?_⟩
  have on := (restrictMask_on r.keep t i).mp (contains_bits.mp subset i.val hi)
  rcases full _ on with atPlay | ⟨j, hj, owns⟩
  · exact False.elim (different i atPlay)
  · exact injective hj ▸ owns

/-- Check a reply and the target families of its continuation. A cell outside the continuation
    must be occupied or unsafe for the first player. -/
def Reply.check {P : Position} (r : Reply P.size) (p : Fin P.size) : Bool :=
  (r.play != p) &&
    (!TicTacToe.Bitboard.hasLine P.second (bit r.play) &&
    ((r.keep.all fun i => i != p && i != r.play) &&
    (decide r.keep.Nodup &&
    ((r.second.all fun t => t < 2 ^ r.keep.length) &&
    ((r.first.all fun t => P.first.any (contains (bit p ||| r.image t))) &&
    ((P.second.all fun t =>
        !contains (bit r.play ||| mask r.keep) t ||
        r.second.any (contains (r.preimage t))) &&
      (List.finRange P.size).all fun i =>
        i == p || i == r.play || (mask r.keep).testBit i.val ||
        TicTacToe.Bitboard.hasLine P.first (bit p ||| bit i)))))))

theorem line_mono {a b : Marks} (inc : ∀ q, a q → b q) (h : hasLine a) :
    hasLine b := by
  obtain ⟨l, hl, h₁, h₂, h₃⟩ := h
  exact ⟨l, hl, inc _ h₁, inc _ h₂, inc _ h₃⟩

private theorem unsafeAfter {P : Position} {a b : Marks} (board : Represents P a b)
    (p i : Fin P.size)
    (unavailable : TicTacToe.Bitboard.hasLine P.first (bit p ||| bit i) = true) :
    hasLine (insert (insert a (board.cell p)) (board.cell i)) := by
  obtain ⟨t, ht, subset⟩ := List.any_eq_true.mp unavailable
  apply line_mono _ (board.firstLine (marked (bit p ||| bit i))
    ⟨t, ht, fun j atJ => contains_bits.mp subset j.val atJ⟩)
  rintro q (h | ⟨j, rfl, on⟩)
  · exact .inr (.inr h)
  change (bit p ||| bit i).testBit j.val = true at on
  simp only [Nat.testBit_or, bit, Nat.testBit_two_pow, Bool.or_eq_true, decide_eq_true_eq] at on
  rcases on with ep | ei
  · exact .inr (.inl (congrArg board.cell (Fin.ext ep.symm)))
  · exact .inl (congrArg board.cell (Fin.ext ei.symm))

private theorem checked_reply {P : Position} {a b : Marks} (board : Represents P a b)
    {p : Fin P.size} {r : Reply P.size} (ok : r.check (P := P) p = true)
    (firstSafe : ¬ hasLine (insert a (board.cell p))) :
    free b (insert a (board.cell p)) (board.cell r.play) ∧
      Nonempty (Represents r.child (insert a (board.cell p)) (insert b (board.cell r.play))) := by
  simp only [Reply.check, Bool.and_eq_true_iff] at ok
  obtain ⟨different, safe, kept, nd, bounded, left, right, omitted⟩ := ok
  have point_ne : r.play ≠ p := by simpa using different
  have secondSafe : ¬ hasLine (insert b (board.cell r.play)) := by
    intro line
    rw [← extend_one] at line
    have h := (win_marked board.bounded).mp (board.secondLine _ line)
    simp [h] at safe
  have noOpponent (i : Fin r.keep.length) : r.keep.get i ≠ p := by
    have h := List.all_eq_true.mp kept _ (List.get_mem _ i)
    simpa using (Bool.and_eq_true_iff.mp h).1
  have noReply (i : Fin r.keep.length) : r.keep.get i ≠ r.play := by
    have h := List.all_eq_true.mp kept _ (List.get_mem _ i)
    simpa using (Bool.and_eq_true_iff.mp h).2
  have inj : Function.Injective r.keep.get := by
    have distinct := of_decide_eq_true nd
    intro i j eq
    exact Fin.ext (distinct.eq_of_getElem_eq i.isLt j.isLt eq)
  refine ⟨⟨(board.vacant r.play).2, ?_⟩, ⟨?_⟩⟩
  · rintro (eq | h)
    · exact point_ne (board.injective eq)
    · exact (board.vacant r.play).1 h
  refine ⟨fun i => board.cell (r.keep.get i), fun _ _ eq => inj (board.injective eq),
    fun i => ?_, fun q qFree noImage => ?_, fun owned win => ?_,
    fun owned win => ?_, fun t ht => of_decide_eq_true (List.all_eq_true.mp bounded t ht),
    firstSafe, secondSafe⟩
  · refine ⟨?_, ?_⟩
    · rintro (eq | h)
      · exact noOpponent i (board.injective eq)
      · exact (board.vacant (r.keep.get i)).1 h
    · rintro (eq | h)
      · exact noReply i (board.injective eq)
      · exact (board.vacant (r.keep.get i)).2 h
  · classical
    by_cases inBoard : ∃ i, board.cell i = q
    · obtain ⟨i, rfl⟩ := inBoard
      have notTaken : (i == p) = false := by
        apply Bool.eq_false_iff.mpr
        intro eq
        exact qFree.1 (.inl (congrArg board.cell (beq_iff_eq.mp eq)))
      have notReply : (i == r.play) = false := by
        apply Bool.eq_false_iff.mpr
        intro eq
        exact qFree.2 (.inl (congrArg board.cell (beq_iff_eq.mp eq)))
      have notKept : (mask r.keep).testBit i.val = false := by
        apply Bool.eq_false_iff.mpr
        intro on
        obtain ⟨j, member, eq⟩ := (TicTacToe.Bitboard.mask_bit ..).mp on
        obtain ⟨k, hk, rfl⟩ := List.mem_iff_getElem.mp member
        exact noImage ⟨k, hk⟩ (congrArg board.cell (Fin.ext eq))
      have coverage := List.all_eq_true.mp omitted i (List.mem_finRange i)
      simp only [notTaken, notReply, notKept, Bool.false_or] at coverage
      exact unsafeAfter board p i coverage
    · have line := board.omitted q
        ⟨fun h => qFree.1 (.inr h), fun h => qFree.2 (.inr h)⟩
        (fun i eq => inBoard ⟨i, eq⟩)
      exact line_mono (fun _ h => h.elim Or.inl (fun own => .inr (.inr own))) line
  · rw [extend_choice]
    exact board.firstLine _ (first_refinement left owned win)
  · rw [extend_choice] at win
    exact second_refinement board.bounded noReply inj right _ (board.secondLine _ win)

/-- Verify the first player's loss by covering every safe choice with a certified reply. -/
theorem certify (P : Position)
    (replies : ∀ p : Fin P.size, TicTacToe.Bitboard.hasLine P.first (bit p) = true ∨
      ∃ r : Reply P.size, r.check (P := P) p = true ∧ Certified r.child) :
    Certified P := by
  classical
  intro a b board
  apply Outcome.lose (spaceRemains board.firstSafe board.secondSafe)
  intro q hq safe
  by_cases onBoard : ∃ p, board.cell p = q
  · obtain ⟨p, rfl⟩ := onBoard
    obtain ⟨r, checked, next⟩ := (replies p).resolve_left
      (fun bad => safe (cannot_play board bad))
    obtain ⟨legal, ⟨child⟩⟩ := checked_reply board checked safe
    exact Outcome.win (board.cell r.play) legal child.secondSafe (next child)
  · exact False.elim (safe (board.omitted q hq (fun i eq => onBoard ⟨i, eq⟩)))

def targets : List Nat :=
  lines.map fun l => mask [l.1, l.2.1, l.2.2]

abbrev emptyBoard : Position := ⟨27, targets, targets⟩

private theorem target_geometry (owned : Marks) :
    Win targets owned ↔ hasLine owned := by
  constructor
  · rintro ⟨t, listed, full⟩
    obtain ⟨l, hl, rfl⟩ := List.mem_map.mp listed
    have take (p : Cell) (hp : p ∈ [l.1, l.2.1, l.2.2]) : owned p :=
      full p ((TicTacToe.Bitboard.mask_bit ..).mpr ⟨p, hp, rfl⟩)
    exact ⟨l, hl, take _ (by simp), take _ (by simp), take _ (by simp)⟩
  · rintro ⟨l, hl, h₁, h₂, h₃⟩
    refine ⟨_, List.mem_map.mpr ⟨l, hl, rfl⟩, fun p hp => ?_⟩
    obtain ⟨q, hq, eq⟩ := (TicTacToe.Bitboard.mask_bit ..).mp hp
    have same : q = p := Fin.ext eq
    subst p
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hq
    rcases hq with rfl | rfl | rfl
    · exact h₁
    · exact h₂
    · exact h₃

private theorem extend_empty (owned : Marks) : extend empty id owned = owned := by
  funext p
  apply propext
  change (False ∨ ∃ i, i = p ∧ owned i) ↔ owned p
  simp

private def represents_empty : Represents emptyBoard empty empty where
  cell := id
  injective := fun _ _ eq => eq
  vacant := fun _ => ⟨id, id⟩
  omitted := fun p _ h => False.elim (h p rfl)
  firstLine := fun owned proof => by simpa only [extend_empty] using (target_geometry owned).mp proof
  secondLine := fun owned proof => (target_geometry owned).mpr (by simpa only [extend_empty] using proof)
  bounded := fun t ht => of_decide_eq_true (List.all_eq_true.mp
    (show targets.all (fun x => x < 2 ^ 27) = true by decide +kernel) t ht)
  firstSafe := by rintro ⟨l, hl, impossible, _⟩; exact impossible
  secondSafe := by rintro ⟨l, hl, impossible, _⟩; exact impossible

theorem refute_opening {p : Cell} {r : Reply 27} (check : r.check (P := emptyBoard) p = true)
    (defense : Certified r.child) : Outcome false (singleton p) (singleton r.play) := by
  obtain ⟨_, ⟨board⟩⟩ := checked_reply represents_empty check (singleton_safe p)
  exact defense board

structure Link (size : Nat) where
  play : Fin size
  keep : List (Fin size)
  child : Nat

def Link.reply (link : Link size) (child : Position) : Reply size :=
  ⟨link.play, link.keep, child.first, child.second⟩

def Link.check {P : Position} (lookup : Nat → Option Position)
    (p : Fin P.size) (link : Link P.size) : Bool :=
  match lookup link.child with
  | none => false
  | some child => (link.keep.length == child.size) &&
      (link.reply child).check (P := P) p

/-- Verify a row using positions supplied by an indexed table of earlier rows. -/
def checkRow (lookup : Nat → Option Position) (P : Position)
    (links : List (Fin P.size × Link P.size)) : Bool :=
  (List.finRange P.size).all fun p =>
    TicTacToe.Bitboard.hasLine P.first (bit p) ||
      match links.find? (fun pair => pair.1 == p) with
      | none => false
      | some pair => pair.2.check (P := P) lookup p

theorem checkedRow {lookup : Nat → Option Position}
    (certified : ∀ i child, lookup i = some child → Certified child) (P : Position)
    (links : List (Fin P.size × Link P.size)) (ok : checkRow lookup P links = true) :
    Certified P := by
  apply certify P
  intro p
  have checked := List.all_eq_true.mp ok p (List.mem_finRange p)
  rcases Bool.or_eq_true_iff.mp checked with bad | good
  · exact .inl bad
  · cases found : links.find? (fun pair => pair.1 == p) with
    | none => simp [found] at good
    | some pair =>
      cases hit : lookup pair.2.child with
      | none => simp [found, Link.check, hit] at good
      | some child =>
        simp only [found, Link.check, hit, Bool.and_eq_true_iff, beq_iff_eq] at good
        rcases good with ⟨size, checked⟩
        have same : (pair.2.reply child).child = child := by
          cases child
          cases size
          rfl
        refine .inr ⟨pair.2.reply child, checked, ?_⟩
        rw [same]
        exact certified _ _ hit

end CubicMisere.Replay
