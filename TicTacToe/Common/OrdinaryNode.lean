module

public import TicTacToe.Common.OrdinaryAcross

/-! A strategic move followed by forcing sequences or certified child positions. -/

@[expose] public section

namespace TicTacToe.Ordinary

open Bitboard (bit contains hasLine lineMasks mask put vacant)

def availableMask (size a b : Nat) : Nat := missing (2 ^ size - 1) (a ||| b)

def tacticReplies (plans : List (Nat × Tactic size)) : Nat :=
  plans.foldr (fun rule rest => rule.1 ||| rest) 0

namespace NodeCheck

/-- Evaluate a board mask before repeated line tests use it. -/
def withMask (board : Nat) (use : Nat → α) : α :=
  match board with
  | 0 => use 0
  | n + 1 => use (n + 1)

theorem withMask_eq (board : Nat) (use : Nat → α) :
    withMask board use = use board := by
  cases board <;> rfl

def lineFast (targets : List Nat) (move : Nat) : Bool :=
  withMask move fun marked => hasLine targets marked

def repliesFast (targets : List Nat) (a b : Nat) : Bool :=
  withMask (a ||| b) fun occupied =>
    targets.all fun line =>
      withMask (missing line b) fun holes => holes != 0 &&
        (holes != 2 ^ holes.log2 || contains occupied holes)

def acrossFast (targets : List Nat) (a b variants : Nat) : Bool :=
  (a &&& (b ||| variants) == 0) && targets.all fun line =>
    (line &&& a != 0) ||
      withMask (missing line b) fun holes =>
        withMask (clearHigh holes) fun first =>
          first != 0 && ((holes &&& variants == 0) || clearHigh first != 0)

def tacticFast (targets : List Nat) (variants : Nat) : Tactic size → Nat → Nat → Nat → Bool
  | .win p, k, a, b => k != 0 && vacant a (b ||| variants) p && lineFast targets (put a p)
  | .fork p q r, k, a, b => withMask (put a p) fun after =>
      2 ≤ k && vacant a (b ||| variants) p && vacant after (b ||| variants) q &&
      vacant after (b ||| variants) r && q != r && acrossFast targets after b variants &&
      lineFast targets (put after q) && lineFast targets (put after r)
  | .force p q tail, k, a, b => withMask (put a p) fun after =>
      k != 0 && vacant a (b ||| variants) p && vacant after (b ||| variants) q &&
      acrossFast targets after b variants && lineFast targets (put after q) &&
      withMask (put b q) fun response => tacticFast targets variants tail (k - 1) after response

private theorem missing_zero (l b : Nat) : missing l b = 0 ↔ contains b l = true := by
  constructor
  · intro empty
    apply contains_bits.mpr
    intro i on
    have hit := congrArg (fun n : Nat => n.testBit i) empty
    simpa [missing_bit, on] using hit
  · intro covered
    apply Nat.eq_of_testBit_eq
    intro i
    cases on : l.testBit i with
    | false => simp [missing_bit, on]
    | true => simp [missing_bit, on, contains_bits.mp covered i on]

private theorem contains_or (b x y : Nat) :
    contains b (x ||| y) = (contains b x && contains b y) := by
  apply Bool.eq_iff_iff.mpr
  simp only [Bool.and_eq_true_iff, contains_bits, Nat.testBit_or, Bool.or_eq_true]
  constructor
  · intro h
    exact ⟨fun i hit => h i (.inl hit), fun i hit => h i (.inr hit)⟩
  · rintro ⟨left, right⟩ i (hit | hit)
    · exact left i hit
    · exact right i hit

private theorem localReply (line a b : Nat) :
    (missing line b != 0 &&
      (missing line b != 2 ^ (missing line b).log2 || contains (a ||| b) (missing line b))) =
    (!contains b line && contains (a ||| b) (singleMissing line b)) := by
  have holes : (missing line b == 0) = contains b line :=
    Bool.eq_iff_iff.mpr (by simpa using missing_zero line b)
  change (!(missing line b == 0) &&
    (!(missing line b == 2 ^ (missing line b).log2) || contains (a ||| b) (missing line b))) = _
  rw [holes]
  cases h : (missing line b == 2 ^ (missing line b).log2) <;>
    simp [singleMissing, h, contains]

theorem repliesFast_eq (targets : List Nat) (a b : Nat) :
    repliesFast targets a b = noReplyWin targets a b := by
  simp only [repliesFast, withMask_eq, noReplyWin]
  induction targets with
  | nil => simp [hasLine, threats, contains]
  | cons l ls ih =>
    rw [List.all_cons, localReply, ih]
    simp only [hasLine, threats, List.any_cons, List.foldr_cons, contains_or, Bool.not_or]
    ac_rfl

theorem acrossFast_eq (targets : List Nat) (a b variants : Nat) :
    acrossFast targets a b variants = noWinAcross targets a b variants := by
  simp [acrossFast, noWinAcross, withMask_eq]

theorem tacticFast_eq (targets : List Nat) (variants : Nat) (tactic : Tactic size) (k a b : Nat) :
    tacticFast targets variants tactic k a b = tactic.check targets variants k a b := by
  induction tactic generalizing k a b <;>
    simp [tacticFast, Tactic.check, lineFast, withMask_eq, acrossFast_eq, *]

end NodeCheck

open NodeCheck in
def coversOrdinary (targets : List Nat) (k a b : Nat) (p witness : Fin size) (forced : Bool)
    (plans : List (Nat × Tactic size)) (links : List (Fin size)) : Bool :=
  withMask (put a p) fun after =>
    let needed := if forced then bit witness else availableMask size after b
    vacant a b p && repliesFast targets after b && vacant after b witness &&
      (!forced || lineFast targets (put after witness)) &&
      contains (tacticReplies plans ||| mask links) needed &&
      plans.all (fun (group, tactic) => tacticFast targets group tactic k after b)

private theorem coversOrdinary_eq (targets : List Nat) (k a b : Nat)
    (p witness : Fin size) (forced : Bool) (plans : List (Nat × Tactic size))
    (links : List (Fin size)) :
    coversOrdinary targets k a b p witness forced plans links =
      (let after := put a p
       let needed := if forced then bit witness else availableMask size after b
       vacant a b p && noReplyWin targets after b && vacant after b witness &&
         (!forced || hasLine targets (put after witness)) &&
         Bitboard.contains (tacticReplies plans ||| mask links) needed &&
         plans.all (fun (group, tactic) => tactic.check targets group k after b)) := by
  simp [coversOrdinary, NodeCheck.withMask_eq, NodeCheck.repliesFast_eq, NodeCheck.lineFast,
    NodeCheck.tacticFast_eq]

def linkProofs (n d k a b : Nat) : List (Fin (n ^ d)) → Prop
  | [] => True
  | q :: rest => MaskWin n d k a (put b q) ∧ linkProofs n d k a b rest

private theorem follow_link {n d k a b : Nat} (links : List (Fin (n ^ d)))
    (proofs : linkProofs n d k a b links) {q : Fin (n ^ d)} (member : q ∈ links) :
    MaskWin n d k a (put b q) := by
  induction links with
  | nil => exact False.elim (List.not_mem_nil member)
  | cons t ts ih =>
    rcases List.mem_cons.mp member with rfl | inRest
    · exact proofs.1
    · exact ih proofs.2 inRest

private theorem find_tactic {plans : List (Nat × Tactic size)}
    (h : (tacticReplies plans).testBit i = true) :
    ∃ (group : Nat) (t : Tactic size), (group, t) ∈ plans ∧ group.testBit i = true := by
  induction plans with
  | nil => simp [tacticReplies] at h
  | cons head tail ih =>
    obtain ⟨m, t⟩ := head
    change (m ||| tacticReplies tail).testBit i = true at h
    rcases Bool.or_eq_true_iff.mp (Nat.testBit_or .. ▸ h) with first | later
    · exact ⟨m, t, List.mem_cons_self, first⟩
    · obtain ⟨group, tactic, belongs, bit⟩ := ih later
      exact ⟨group, tactic, List.mem_cons_of_mem _ belongs, bit⟩

private theorem available_on {size a b : Nat} (r : Fin size)
    (h : vacant a b r = true) : (availableMask size a b).testBit r.val = true := by
  simpa only [availableMask, missing_bit, Nat.testBit_two_pow_sub_one, r.isLt,
    decide_true, Bool.true_and, vacant] using h

private theorem check_node (hn : 0 < n) {k a b : Nat} (p witness : Fin (n ^ d)) (forced : Bool)
    (plans : List (Nat × Tactic (n ^ d))) (links : List (Fin (n ^ d)))
    (checked : coversOrdinary (lineMasks n d) k a b p witness forced plans links = true)
    (proofs : linkProofs n d k (put a p) b links) :
    vacant a b p = true ∧ noReplyWin (lineMasks n d) (put a p) b = true ∧
    vacant (put a p) b witness = true ∧
    (!forced || hasLine (lineMasks n d) (put (put a p) witness)) = true ∧
    (∀ r : Fin (n ^ d),
      (if forced then bit witness else availableMask (n ^ d) (put a p) b).testBit r.val = true →
      MaskWin n d k (put a p) (put b r)) := by
  simp only [coversOrdinary_eq, Bool.and_eq_true_iff] at checked
  obtain ⟨⟨⟨⟨⟨play, harmless⟩, canReply⟩, immediate⟩, coverage⟩, verified⟩ := checked
  refine ⟨play, harmless, canReply, immediate, fun r covered => ?_⟩
  have found := contains_bits.mp coverage r.val covered
  rcases Bool.or_eq_true_iff.mp (Nat.testBit_or .. ▸ found) with recorded | linked
  · obtain ⟨group, program, listed, applies⟩ := find_tactic recorded
    exact Tactic.sound hn (List.all_eq_true.mp verified (group, program) listed) r applies
  · obtain ⟨q, onList, eq⟩ := (Bitboard.mask_bit ..).mp linked
    exact follow_link links proofs (Fin.ext eq ▸ onList)

theorem play_node (hn : 0 < n) {k a b : Nat} (p witness : Fin (n ^ d)) (forced : Bool)
    (plans : List (Nat × Tactic (n ^ d))) (links : List (Fin (n ^ d)))
    (checked : coversOrdinary (lineMasks n d) k a b p witness forced plans links = true)
    (proofs : linkProofs n d k (put a p) b links) :
    MaskWin n d (k + 1) a b := by
  obtain ⟨play, harmless, canReply, immediate, ready⟩ :=
    check_node hn p witness forced plans links checked proofs
  cases forced with
  | false =>
    exact play_replies hn p play harmless ⟨witness, canReply⟩
      (fun r hr => ready r (available_on r hr))
  | true =>
    have proceed := ready witness (Nat.testBit_two_pow_self)
    cases k with
    | zero => exact False.elim (show False from proceed)
    | succ k =>
      simp only [Bool.not_true, Bool.false_or] at immediate
      exact play_threat_safe hn p witness play canReply
        (fun r => checked_reply_safe r harmless) immediate proceed

/-- Check a prescribed opening by supplying a winning continuation against every reply. -/
theorem play_opening (hn : 0 < n) {k : Nat} (p witness : Fin (n ^ d))
    (plans : List (Nat × Tactic (n ^ d))) (links : List (Fin (n ^ d)))
    (checked : coversOrdinary (lineMasks n d) k 0 0 p witness false plans links = true)
    (proofs : linkProofs n d k (put 0 p) 0 links) :
    ∀ q : Fin (n ^ d), q ≠ p → MaskWin n d k (put 0 p) (put 0 q) := by
  obtain ⟨_, _, _, _, ready⟩ := check_node hn p witness false plans links checked proofs
  intro q ne
  have different : p.val ≠ q.val := fun h => ne (Fin.ext h.symm)
  exact ready q (available_on q (by simp [vacant, put, bit, different]))

end TicTacToe.Ordinary
