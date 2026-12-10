module

public import TicTacToe.Common.GuardEmbedding
public import TicTacToe.Common.OrdinarySymmetry
public import TicTacToe.Common.Pairing

/-! Finite target families and disjoint components on a common board. -/

@[expose] public section

namespace TicTacToe.LocalFamilies

open SixCube (Marks Guard LocalBook empty add free restrictMarks localMarks)
open Ordinary (contains_bits)
open Bitboard (bit vacant)

def marked (b : Nat) : Marks (Fin size) := fun p => b.testBit p.val = true

def Complete (m : Marks (Fin size)) (target : Nat) : Prop :=
  ∀ p : Fin size, target.testBit p.val = true → m p

def Win (family : List Nat) (m : Marks (Fin size)) : Prop :=
  ∃ t ∈ family, Complete m t

abbrev Defense (size : Nat) (family : List Nat) : Prop :=
  LocalBook (@Win size family) empty empty

@[simp] theorem marked_zero : marked (size := size) 0 = empty := by
  funext p
  simp [marked, empty]

theorem marked_one (p : Fin size) : marked (bit p) = add empty p := by
  funext q
  simp [marked, bit, add, empty, Nat.testBit_two_pow, Fin.ext_iff, eq_comm]

theorem available (a b : Nat) (p : Fin size) :
    vacant a b p = true ↔ free (marked a) (marked b) p := by
  simp [vacant, free, marked]

structure Part (size : Nat) where
  points : List (Fin size)
  family : List Nat

def Part.image (part : Part size) (t : Nat) : Nat :=
  Bitboard.mask (((List.finRange part.points.length).filter
    fun i => t.testBit i.val).map part.points.get)

def freshPoints (seen : Nat) : List (Fin size) → Bool
  | [] => true
  | p :: rest => !seen.testBit p.val && freshPoints (Bitboard.put seen p) rest

private theorem checked_fresh {seen : Nat} {ps : List (Fin size)}
    (h : freshPoints seen ps = true) :
    ps.Nodup ∧ ∀ q ∈ ps, seen.testBit q.val = false := by
  induction ps generalizing seen with
  | nil => simp
  | cons p ps ih =>
    obtain ⟨unused, rest⟩ := Bool.and_eq_true_iff.mp h
    obtain ⟨nd, newRest⟩ := ih rest
    have noP : p ∉ ps := by
      intro member
      have vacant := newRest p member
      simp [Bitboard.put, bit] at vacant
    refine ⟨List.nodup_cons.mpr ⟨noP, nd⟩, fun q belongs => ?_⟩
    rcases List.mem_cons.mp belongs with rfl | later
    · simpa using unused
    · have notBoth := newRest q later
      simp only [Bitboard.put, Nat.testBit_or, Bool.or_eq_false_iff] at notBoth
      exact notBoth.1

def checkParts (family : List Nat) (a b : Nat) (parts : List (Part size)) : Bool :=
  let all := parts.flatMap Part.points
  (a &&& b == 0) &&
    freshPoints 0 all &&
    all.all (vacant a b) &&
    family.all fun t =>
      t < 2 ^ size && (t &&& b != 0 || parts.any fun part =>
        part.family.any fun small => Bitboard.contains t (part.image small))

def PartsProofs : List (Part size) → Prop
  | [] => True
  | part :: rest => Defense part.points.length part.family ∧ PartsProofs rest

theorem PartsProofs.atPart {parts : List (Part size)} (proofs : PartsProofs parts)
    {part : Part size} (member : part ∈ parts) : Defense part.points.length part.family := by
  induction parts with
  | nil => exact False.elim (List.not_mem_nil member)
  | cons head tail ih =>
    rcases List.mem_cons.mp member with rfl | more
    · exact proofs.1
    · exact ih proofs.2 more

private theorem disjoint_injections (parts : List (Part size))
    (disjoint : (parts.flatMap Part.points).Nodup) :
    Function.Injective (fun q : Sigma (fun i : Fin parts.length => Fin (parts.get i).points.length) =>
      (parts.get q.1).points.get q.2) := by
  obtain ⟨single, between⟩ := List.pairwise_flatMap.mp disjoint
  intro ⟨i, p⟩ ⟨j, q⟩ same
  by_cases e : i = j
  · subst j
    have nd : (parts.get i).points.Nodup := single (parts.get i) (List.get_mem parts i)
    have eq : p = q := Fin.ext (nd.eq_of_getElem_eq p.isLt q.isLt same)
    subst q
    rfl
  · have no_eq : i.val ≠ j.val := fun v => e (Fin.ext v)
    rcases Nat.lt_or_gt_of_ne no_eq with lt | gt
    · exact False.elim (between.rel_getElem_of_lt i.isLt j.isLt lt
        _ (List.get_mem _ p) _ (List.get_mem _ q) same)
    · exact False.elim (between.rel_getElem_of_lt j.isLt i.isLt gt
        _ (List.get_mem _ q) _ (List.get_mem _ p) same.symm)

private theorem live_target {t b size : Nat} {m : Marks (Fin size)}
    (bounded : t < 2 ^ size) (consistent : ∀ p, m p → ¬ marked b p)
    (owned : Complete m t) : t &&& b = 0 := by
  apply Nat.eq_of_testBit_eq
  intro i
  simp only [Nat.testBit_and, Nat.zero_testBit]
  by_cases iLt : i < size
  · cases test : t.testBit i with
    | false => rfl
    | true =>
      have safe : b.testBit i ≠ true := consistent ⟨i, iLt⟩ (owned ⟨i, iLt⟩ test)
      simp [safe]
  · have off : t.testBit i = false := Nat.testBit_lt_two_pow
      (Nat.lt_of_lt_of_le bounded (Nat.pow_le_pow_right (by decide) (Nat.le_of_not_gt iLt)))
    simp [off]

private theorem owned_on_part {m : Marks (Fin size)} (part : Part size) {big small : Nat}
    (subset : Bitboard.contains big (part.image small) = true)
    (own : Complete m big) :
    Complete (restrictMarks (fun i => part.points.get i) m) small := by
  intro p on
  apply own
  apply contains_bits.mp subset
  change (Bitboard.mask (((List.finRange part.points.length).filter
    fun q => small.testBit q.val).map (fun q => part.points.get q))).testBit (part.points.get p).val = true
  apply (Bitboard.mask_bit ..).mpr
  refine ⟨part.points.get p, List.mem_map.mpr ⟨p, List.mem_filter.mpr ⟨List.mem_finRange _, on⟩, rfl⟩,
    rfl⟩

theorem compose_of (family : List Nat) (a b : Nat) (parts : List (Part size))
    (proofs : PartsProofs parts) (separate : (a &&& b == 0) = true)
    (collisionFree : freshPoints 0 (parts.flatMap Part.points) = true)
    (freeCells : (parts.flatMap Part.points).all (vacant a b) = true)
    (targets : ∀ t ∈ family, t < 2 ^ size ∧
      (t &&& b ≠ 0 ∨ ∃ part ∈ parts, ∃ small ∈ part.family,
        Bitboard.contains t (part.image small) = true)) :
    LocalBook (@Win size family) (marked a) (marked b) := by
  have distinct := (checked_fresh collisionFree).1
  let P (i : Fin parts.length) := parts.get i
  let Cell (i : Fin parts.length) := Fin (P i).points.length
  let label (u : Sigma Cell) := (P u.1).points.get u.2
  let target (i : Fin parts.length) : Marks (Cell i) → Prop := Win (P i).family
  let guard (i : Fin parts.length) := LocalBook.guard (target i)
  let combined := (SixCube.combined guard).embed label (disjoint_injections parts distinct)
  have covered (m : Marks (Fin size)) (consistent : ∀ p, m p → ¬ marked b p)
      (loss : Win family m) :
      ∃ i, target i (localMarks (restrictMarks label m) i) := by
    obtain ⟨t, known, full⟩ := loss
    obtain ⟨bounded, either⟩ := targets t known
    have stays := live_target bounded consistent full
    obtain ⟨part, member, small, listed, sub⟩ := either.resolve_left (fun ne => ne stays)
    obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp member
    exact ⟨⟨i, hi⟩, small, listed, owned_on_part _ sub full⟩
  apply LocalBook.leaf (combined.withBlocked (marked b) covered)
  refine ⟨fun _ h => h, ?_, fun i => ?_⟩
  · intro p a₀ b₀
    have m := congrArg (fun n : Nat => n.testBit p.val) (beq_iff_eq.mp separate)
    change a.testBit p.val = true at a₀
    change b.testBit p.val = true at b₀
    simp [a₀, b₀] at m
  · have freePart (p : Cell i) : free (marked a) (marked b) (label ⟨i, p⟩) := by
      apply (available ..).mp
      apply List.all_eq_true.mp freeCells
      exact List.mem_flatMap.mpr ⟨P i, List.get_mem parts i, List.get_mem (P i).points p⟩
    have e₁ : localMarks (restrictMarks label (marked a)) i = empty := by
      funext p
      simpa [localMarks, restrictMarks, empty] using (freePart p).1
    have e₂ : localMarks (restrictMarks label (marked b)) i = empty := by
      funext p
      simpa [localMarks, restrictMarks, empty] using (freePart p).2
    change (guard i).holds (localMarks (restrictMarks label (marked a)) i)
      (localMarks (restrictMarks label (marked b)) i)
    rw [e₁, e₂]
    exact ⟨empty, fun _ => id, proofs.atPart (List.get_mem parts i)⟩

theorem compose (family : List Nat) (a b : Nat) (parts : List (Part size))
    (proofs : PartsProofs parts) (ok : checkParts family a b parts = true) :
    LocalBook (@Win size family) (marked a) (marked b) := by
  simp only [checkParts, Bool.and_eq_true_iff] at ok
  obtain ⟨⟨⟨separate, collisionFree⟩, freeCells⟩, targets⟩ := ok
  refine compose_of family a b parts proofs separate collisionFree freeCells (fun t listed => ?_)
  have check := List.all_eq_true.mp targets t listed
  obtain ⟨valid, checked⟩ := Bool.and_eq_true_iff.mp check
  refine ⟨of_decide_eq_true valid, ?_⟩
  rcases Bool.or_eq_true_iff.mp checked with blocked | belongs
  · exact .inl (by simpa using blocked)
  · obtain ⟨part, member, within⟩ := List.any_eq_true.mp belongs
    obtain ⟨small, hs, enough⟩ := List.any_eq_true.mp within
    exact .inr ⟨part, member, small, hs, enough⟩

theorem no_targets : Defense size [] := by
  let G : Guard (Fin size) (Win []) := {
    holds := fun _ _ => True
    safe := by
      intro a b _ h
      obtain ⟨t, member, _⟩ := h
      exact List.not_mem_nil member
    extra := fun _ _ => trivial
    step := by
      intro a b ready p hp
      exact ⟨none, by simp, trivial⟩
  }
  exact .leaf G trivial

theorem split_pair : Defense 2 [3] := by
  let P : Pairing (Fin 2) := ⟨Fin.rev, Fin.rev_rev⟩
  have cover : P.Covers (Win [3]) empty := by
    intro m _ h
    obtain ⟨t, ht, yes⟩ := h
    rw [List.mem_singleton.mp ht] at yes
    exact ⟨0, by decide, yes 0 (by decide +kernel), yes 1 (by decide +kernel)⟩
  exact .leaf (P.guard cover) ⟨fun _ => id, fun _ _ contra => contra, fun _ _ h => h.elim⟩

theorem from_parts (family : List Nat) (parts : List (Part size)) (body : PartsProofs parts)
    (ok : checkParts family 0 0 parts = true) : Defense size family := by
  simpa only [marked_zero] using compose family 0 0 parts body ok

def ReplyProofs (family : List Nat) : List (Fin size × Fin size) → Prop
  | [] => True
  | (p, q) :: more => LocalBook (@Win size family) (marked (bit p)) (marked (bit q)) ∧
      ReplyProofs family more

theorem reply_from {family : List Nat} {moves : List (Fin size × Fin size)}
    (body : ReplyProofs family moves) {p q : Fin size} (atMove : (p, q) ∈ moves) :
    LocalBook (@Win size family) (marked (bit p)) (marked (bit q)) := by
  induction moves with
  | nil => exact False.elim (List.not_mem_nil atMove)
  | cons pair more ih =>
    obtain ⟨x, y⟩ := pair
    rcases List.mem_cons.mp atMove with eq | next
    · cases eq
      exact body.1
    · exact ih body.2 next

theorem no_completed_target {family : List Nat}
    (valid : family.all (fun t => t != 0 && t < 2 ^ size) = true) :
    ¬ @Win size family empty := by
  rintro ⟨t, listed, owned⟩
  obtain ⟨nonzero, inside⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp valid t listed)
  have hn : t ≠ 0 := by simpa using nonzero
  have small : t.log2 < size := (Nat.log2_lt hn).mpr (of_decide_eq_true inside)
  exact owned ⟨t.log2, small⟩ (Nat.testBit_log2 hn)

theorem with_replies (family : List Nat) (moves : List (Fin size × Fin size))
    (valid : family.all (fun t => t != 0 && t < 2 ^ size) = true)
    (checks : moves.all (fun (p, q) => p != q) = true)
    (covers : (List.finRange size).all (fun p => moves.any (fun (x, _) => p == x)) = true)
    (body : ReplyProofs family moves) : Defense size family := by
  apply LocalBook.branch (no_completed_target valid)
  intro p _
  obtain ⟨⟨x, q⟩, member, point⟩ := List.any_eq_true.mp (List.all_eq_true.mp covers p (List.mem_finRange p))
  have e : p = x := beq_iff_eq.mp point
  subst x
  have ne : p ≠ q := by simpa using List.all_eq_true.mp checks (p, q) member
  refine ⟨some q, ?_, ?_⟩
  · rintro k eq
    have eq := Option.some.inj eq
    subst k
    exact ⟨fun h => h.elim (fun e => ne e.symm) id, id⟩
  · simpa only [marked_one, SixCube.record] using reply_from body member

theorem transport {size : Nat} {family : List Nat} {a b : Marks (Fin size)}
    (P : Ordinary.Permutation size)
    (preserves : ∀ t ∈ family, Ordinary.image P.backward t ∈ family)
    (h : LocalBook (Win family) a b) :
    LocalBook (Win family) (restrictMarks P.backward a) (restrictMarks P.backward b) := by
  have injective : Function.Injective P.forward := fun _ _ e =>
    (P.back_forward _).symm.trans ((congrArg P.backward e).trans (P.back_forward _))
  let G := (LocalBook.guard (Win family)).embed P.forward injective
  have enough (m : Marks (Fin size)) (allOwned : Win family m) :
      Win family (restrictMarks P.forward m) := by
    obtain ⟨t, used, full⟩ := allOwned
    refine ⟨Ordinary.image P.backward t, preserves t used, fun p hp => ?_⟩
    exact full (P.forward p) ((P.inverse.image_bit t p).mp hp)
  have cancel (m : Marks (Fin size)) :
      restrictMarks P.forward (restrictMarks P.backward m) = m := by
    funext p
    simp [restrictMarks, P.back_forward]
  apply LocalBook.leaf (G.cover enough)
  change ∃ shadow : Marks (Fin size),
    (∀ p, shadow p → restrictMarks P.forward (restrictMarks P.backward b) p) ∧
      LocalBook (Win family) (restrictMarks P.forward (restrictMarks P.backward a)) shadow
  simp only [cancel]
  exact ⟨b, fun _ => id, h⟩

theorem transport_after_opening {size : Nat} {family : List Nat} {p q : Fin size}
    (P : Ordinary.Permutation size)
    (preserves : ∀ t ∈ family, Ordinary.image P.backward t ∈ family)
    (h : LocalBook (Win family) (add empty p) (add empty q)) :
    LocalBook (Win family) (add empty (P.forward p)) (add empty (P.forward q)) := by
  have inj : Function.Injective P.backward := fun _ _ e =>
    (P.forward_back _).symm.trans ((congrArg P.forward e).trans (P.forward_back _))
  have single (x : Fin size) :
      restrictMarks P.backward (add empty x) = add empty (P.forward x) := by
    conv =>
      lhs
      rw [← P.back_forward x, SixCube.restrict_add P.backward inj, SixCube.restrict_empty]
  simpa only [single] using transport P preserves h

end TicTacToe.LocalFamilies
