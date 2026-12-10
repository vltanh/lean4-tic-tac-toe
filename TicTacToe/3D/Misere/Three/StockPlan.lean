module

public import TicTacToe.«3D».Misere.Three.Restricted

/-! Explicit reply certificates for play confined to a line-free reserve. -/

@[expose] public section

namespace CubicMisere.Replay.StockPlan

open TicTacToe.Bitboard (put)

structure Choice (size : Nat) where
  move : Fin size
  reply : Fin size
  child : Nat

structure State (size : Nat) where
  first : Nat
  second : Nat
  choices : List (Choice size)

def Choice.check (choice : Choice size) (replyMask x y index : Nat)
    (lookup : Nat → Option (State size)) : Bool :=
  (choice.reply != choice.move) && replyMask.testBit choice.reply.val &&
    (choice.child < index) && (lookup choice.child).any (fun next =>
      next.first == put x choice.move && next.second == put y choice.reply)

/-- Each legal move has one checked reply, unless the reserve budget finishes the defense. -/
def State.check (P : Position) (reserve : Nat) (state : State P.size)
    (lookup : Nat → Option (State P.size)) (index : Nat) : Bool :=
  withMask (safeMoves P.size P.first state.first state.second) fun first =>
    first == 0 || withMask (restrictedReplies P.size reserve state.first state.second) fun second =>
      stockBudget P.size reserve state.first state.second first second ||
        (List.finRange P.size).all (fun p =>
          !first.testBit p.val ||
            (state.choices.find? (fun c => c.move == p)).any
              (fun c => c.check second state.first state.second index lookup))

def checkRange (P : Position) (reserve : Nat) (lookup : Nat → Option (State P.size))
    (start count : Nat) : Bool :=
  (List.range' start count).all fun i =>
    (lookup i).any (fun state => state.check P reserve lookup i)

theorem checks_append {P : Position} {reserve start left right : Nat}
    {lookup : Nat → Option (State P.size)}
    (first : checkRange P reserve lookup start left = true)
    (second : checkRange P reserve lookup (start + left) right = true) :
    checkRange P reserve lookup start (left + right) = true := by
  simp only [checkRange] at first second ⊢
  rw [← List.range'_append_1, List.all_append, first, second]
  rfl

private theorem checkedState {P : Position} {reserve index fuel : Nat}
    {lookup : Nat → Option (State P.size)} {state : State P.size}
    (enough : index < fuel) (ok : state.check P reserve lookup index = true)
    (previous : ∀ i < index, ∀ next, lookup i = some next →
      searchEndgame P (restrictedReplies P.size reserve) (stockBudget P.size reserve)
        (fuel - 1) next.first next.second = true) :
    searchEndgame P (restrictedReplies P.size reserve) (stockBudget P.size reserve)
      fuel state.first state.second = true := by
  cases fuel with
  | zero => omega
  | succ fuel =>
    simp only [State.check, withMask_eq] at ok
    simp only [searchEndgame, withMask_eq]
    rcases Bool.or_eq_true_iff.mp ok with noMove | plan
    · simp [noMove]
    apply Bool.or_eq_true_iff.mpr
    right
    rcases Bool.or_eq_true_iff.mp plan with budget | moves
    · simp [budget]
    apply Bool.or_eq_true_iff.mpr
    right
    apply List.all_eq_true.mpr
    intro p hp
    have response := List.all_eq_true.mp moves p hp
    cases legal : (safeMoves P.size P.first state.first state.second).testBit p.val
    · simp
    simp only [legal, Bool.not_true, Bool.false_or] at response ⊢
    cases chosen : state.choices.find? (fun c => c.move == p) with
    | none => simp [chosen] at response
    | some choice =>
      have foundMove : (fun c : Choice P.size => c.move == p) choice = true :=
        List.find?_some (p := fun c : Choice P.size => c.move == p) (a := choice) chosen
      have move : choice.move = p := beq_iff_eq.mp foundMove
      simp only [chosen, Option.any_some, Choice.check, Bool.and_eq_true_iff] at response
      obtain ⟨⟨⟨distinct, reply⟩, lower⟩, available⟩ := response
      cases found : lookup choice.child with
      | none => simp [found] at available
      | some child =>
        obtain ⟨first, second⟩ := by
          simpa only [found, Option.any_some, Bool.and_eq_true_iff, beq_iff_eq] using available
        have rest := previous choice.child (of_decide_eq_true lower) child found
        rw [Nat.succ_sub_one, first, second, move] at rest
        exact List.any_eq_true.mpr ⟨choice.reply, List.mem_finRange _, by
          exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨move ▸ distinct, reply⟩, rest⟩⟩

private theorem replay {P : Position} {reserve count : Nat}
    {lookup : Nat → Option (State P.size)} (checked : checkRange P reserve lookup 0 count = true)
    {index fuel : Nat} {state : State P.size} (inside : index < count)
    (enough : index < fuel) (known : lookup index = some state) :
    searchEndgame P (restrictedReplies P.size reserve) (stockBudget P.size reserve)
      fuel state.first state.second = true := by
  induction index using Nat.strongRecOn generalizing fuel state with
  | ind index ih =>
    have listed := List.mem_range'_1.mpr ⟨Nat.zero_le index, by simpa using inside⟩
    have ok := List.all_eq_true.mp checked index listed
    simp only [known, Option.any_some] at ok
    refine checkedState enough ok fun i lower next found => ?_
    exact ih i lower (Nat.lt_trans lower inside) (by omega) found

theorem checkedPlan (P : Position) (reserve : Nat) {lookup : Nat → Option (State P.size)}
    {count index : Nat} {root : State P.size}
    (safe : TicTacToe.Bitboard.hasLine P.second reserve = false)
    (checked : checkRange P reserve lookup 0 count = true)
    (inside : index < count) (known : lookup index = some root)
    (first : root.first = 0) (second : root.second = 0) : Certified P := by
  have direct := replay checked inside inside known
  rw [first, second] at direct
  apply checkedRestricted P reserve count safe
  by_cases small : P.size ≤ 13
  · simpa [checkRestricted, small] using direct
  · have memo := (EndgameCache.searchUsing_sound P (restrictedReplies P.size reserve)
      (stockBudget P.size reserve) (2 * P.size) count 0 0 .empty True.intro).1
    simpa [checkRestricted, small] using memo.trans direct

/-- A block stores consecutive states of the same endgame. Offsets delimit their slices. -/
structure Block where
  count : Nat
  offsetBits : Nat
  offsets : Nat
  data : Nat

def field (data start width : Nat) : Nat :=
  (data >>> start) &&& ((1 <<< width) - 1)

def readChoices {size : Nat} (positive : 0 < size) (cellBits referenceBits data : Nat) :
    Nat → Nat → List (Choice size)
  | 0, _ => []
  | count + 1, start =>
    let p := field data start cellBits
    let q := field data (start + cellBits) cellBits
    let child := field data (start + 2 * cellBits) referenceBits
    ⟨⟨p % size, Nat.mod_lt _ positive⟩, ⟨q % size, Nat.mod_lt _ positive⟩, child⟩ ::
      readChoices positive cellBits referenceBits data count (start + 2 * cellBits + referenceBits)

def readState (size referenceBits data : Nat) : State size :=
  let first := field data 0 size
  let second := field data size size
  let choices := if positive : 0 < size then
    readChoices positive ((size - 1).log2 + 1) referenceBits data
      (field data (2 * size) 5) (2 * size + 5)
    else []
  ⟨first, second, choices⟩

def Block.lookup (block : Block) (size referenceBits index : Nat) : Option (State size) :=
  if index < block.count then
    withMask (field block.offsets (block.offsetBits * index) block.offsetBits) fun start =>
      withMask (field block.offsets (block.offsetBits * (index + 1)) block.offsetBits) fun stop =>
        if start < stop then
          withMask (field block.data start (stop - start)) (fun row =>
            some (readState size referenceBits row))
        else none
  else none

structure Book where
  count : Nat
  blockSize : Nat
  referenceBits : Nat
  blocks : Nat → Option Block

def Book.lookup (book : Book) (size index : Nat) : Option (State size) :=
  (book.blocks (index / book.blockSize)).bind fun block =>
    block.lookup size book.referenceBits (index % book.blockSize)

def Book.check (book : Book) (P : Position) (reserve : Nat) : Bool :=
  match book.count with
  | 0 => false
  | root + 1 =>
    !TicTacToe.Bitboard.hasLine P.second reserve &&
      ((book.lookup P.size root).any (fun state => state.first == 0 && state.second == 0) &&
        checkRange P reserve (book.lookup P.size) 0 book.count)

theorem checkedBook (P : Position) (reserve : Nat) (book : Book)
    (checked : book.check P reserve = true) : Certified P := by
  cases h : book.count with
  | zero => simp [Book.check, h] at checked
  | succ root =>
    simp only [Book.check, h, Bool.and_eq_true_iff] at checked
    obtain ⟨safe, initial, checked⟩ := checked
    cases known : book.lookup P.size root with
    | none => simp [known] at initial
    | some state =>
      have origin : state.first = 0 ∧ state.second = 0 := by
        simpa only [known, Option.any_some, Bool.and_eq_true_iff, beq_iff_eq] using initial
      exact checkedPlan P reserve (by simpa using safe) checked (by omega) known origin.1 origin.2

end CubicMisere.Replay.StockPlan
