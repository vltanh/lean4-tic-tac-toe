module

public import TicTacToe.«3D».Misere.Three.Packed

/-! Sparse bit transforms for masks of residual lines. -/

@[expose] public section

namespace CubicMisere.Replay.MaskTransform

open TicTacToe.Bitboard (bit)

def forwardData (width : Nat) : List (Fin size) → Nat
  | [] => 0
  | p :: rest => bit p ||| (forwardData width rest <<< width)

def inverseData (width : Nat) : List (Fin size) → Nat → Nat
  | [], _ => 0
  | p :: rest, i => (1 <<< (p.val * width + i)) ||| inverseData width rest (i + 1)

/-- Apply a precomputed transform to the set bits of a mask. The ordinary transform
    handles the suffix if the mask has more bits than the sparse loop processes. -/
def sparseMap (width data : Nat) (fallback : Nat → Nat) : Nat → Nat → Nat
  | 0, target => fallback target
  | _ + 1, 0 => 0
  | fuel + 1, target + 1 =>
    let index := (target + 1).log2
    Packed.field data (width * index) width |||
      sparseMap width data fallback fuel ((target + 1) ^^^ (1 <<< index))

private theorem field_bit (data offset width i : Nat) :
    (Packed.field data offset width).testBit i =
      (data.testBit (offset + i) && decide (i < width)) := by
  simp [Packed.field, Bool.and_comm]

private theorem sparseMap_eq {width data : Nat} (fallback : Nat → Nat)
    (empty : fallback 0 = 0)
    (union : ∀ a b, fallback (a ||| b) = fallback a ||| fallback b)
    (field : ∀ i, Packed.field data (width * i) width = fallback (1 <<< i))
    (fuel target : Nat) : sparseMap width data fallback fuel target = fallback target := by
  induction fuel generalizing target with
  | zero => rfl
  | succ fuel ih =>
    cases target with
    | zero => exact empty.symm
    | succ target =>
      let index := (target + 1).log2
      have on : (target + 1 : Nat).testBit index = true := Nat.testBit_log2 (by omega)
      have join : (1 <<< index) ||| ((target + 1) ^^^ (1 <<< index)) = target + 1 := by
        apply Nat.eq_of_testBit_eq
        intro j
        by_cases same : index = j
        · subst j
          simp [Nat.shiftLeft_eq, on]
        · simp [Nat.shiftLeft_eq, same]
      simp only [sparseMap, ih, field, ← union]
      exact congrArg fallback join

private theorem forwardData_get (points : List (Fin size)) (i : Nat) :
    Packed.field (forwardData size points) (size * i) size = ((points.map bit)[i]?).getD 0 := by
  induction points generalizing i with
  | nil => simp [forwardData, Packed.field]
  | cons p points ih =>
    apply Nat.eq_of_testBit_eq
    intro j
    cases i with
    | zero =>
      simp only [Nat.mul_zero, field_bit, Nat.zero_add, forwardData, Nat.testBit_or,
        Nat.testBit_shiftLeft, List.map_cons, List.getElem?_cons_zero, Option.getD_some]
      by_cases small : j < size
      · simp [small, Nat.not_le_of_gt small]
      · have high := Nat.testBit_lt_two_pow (Nat.pow_lt_pow_right (by decide : 1 < 2)
          (Nat.lt_of_lt_of_le p.isLt (Nat.le_of_not_gt small)))
        simpa only [small, decide_false, Bool.and_false, bit] using high.symm
    | succ i =>
      have tail := congrArg (fun word : Nat => word.testBit j) (ih i)
      rw [field_bit] at tail
      have offset : size * (i + 1) + j = size + (size * i + j) := by
        rw [Nat.mul_succ]
        omega
      have high : (2 ^ p.val : Nat).testBit (size + (size * i + j)) = false :=
        Nat.testBit_lt_two_pow (Nat.pow_lt_pow_right (by decide : 1 < 2)
          (by have := p.isLt; omega))
      simpa [field_bit, forwardData, Nat.testBit_or, Nat.testBit_shiftLeft, offset, bit, high] using tail

private theorem transport_zero (points : List (Fin size)) : transportMask points 0 = 0 := by
  induction points with
  | nil => rfl
  | cons p points ih => simp [transportMask, ih]

private theorem transport_union (points : List (Fin size)) (a b : Nat) :
    transportMask points (a ||| b) = transportMask points a ||| transportMask points b := by
  induction points generalizing a b with
  | nil => simp [transportMask]
  | cons p points ih =>
    simp only [transportMask, Nat.testBit_or, Nat.shiftRight_or_distrib, ih]
    cases a.testBit 0 <;> cases b.testBit 0 <;>
      apply Nat.eq_of_testBit_eq <;> intro j <;>
      simp [Bool.or_assoc, Bool.or_comm, Bool.or_left_comm]

private theorem transport_single (points : List (Fin size)) (i : Nat) :
    transportMask points (1 <<< i) = ((points.map bit)[i]?).getD 0 := by
  induction points generalizing i with
  | nil => simp [transportMask]
  | cons p points ih =>
    cases i with
    | zero => simp [transportMask, transport_zero]
    | succ i =>
      have half : (1 <<< (i + 1) : Nat) >>> 1 = 1 <<< i := by
        simp only [Nat.shiftLeft_eq, Nat.one_mul, Nat.shiftRight_eq_div_pow, Nat.pow_succ]
        simp
      simpa [transportMask, Nat.testBit_shiftLeft, half] using ih i

theorem sparseForward (points : List (Fin size)) (target : Nat) :
    sparseMap size (forwardData size points) (transportMask points) 3 target =
      transportMask points target :=
  sparseMap_eq _ (transport_zero points) (transport_union points)
    (fun i => (forwardData_get points i).trans (transport_single points i).symm) _ _

private theorem inverseData_bit (points : List (Fin size)) (width start i : Nat) :
    (inverseData width points start).testBit i = true ↔
      ∃ j : Fin points.length, (points.get j).val * width + start + j.val = i := by
  induction points generalizing start with
  | nil => simp [inverseData]
  | cons p rest ih =>
    simp only [inverseData, Nat.testBit_or, Nat.shiftLeft_eq, Nat.one_mul, Nat.testBit_two_pow,
      Bool.or_eq_true, decide_eq_true_eq, ih]
    constructor
    · rintro (head | ⟨j, heq⟩)
      · exact ⟨0, by simpa using head⟩
      · exact ⟨j.succ, by simpa [Nat.add_assoc, Nat.add_comm 1] using heq⟩
    · rintro ⟨j, heq⟩
      cases j using Fin.cases with
      | zero => exact .inl (by simpa using heq)
      | succ j => exact .inr ⟨j, by simpa [Nat.add_assoc, Nat.add_comm 1] using heq⟩

private theorem restrict_testBit (points : List (Fin size)) (t j : Nat) :
    (restrictMask points t).testBit j =
      if h : j < points.length then t.testBit points[j].val else false := by
  induction points generalizing j with
  | nil => simp [restrictMask]
  | cons p rest ih =>
    cases j with
    | zero =>
      cases h : t.testBit p.val <;> simp [restrictMask, h]
    | succ j =>
      have high : (1 : Nat).testBit (j + 1) = false :=
        Nat.testBit_lt_two_pow (Nat.one_lt_two_pow (by omega))
      cases h : t.testBit p.val <;>
        simp [restrictMask, h, Nat.testBit_shiftLeft, high, ih, Nat.succ_lt_succ_iff]

private theorem inverseData_get (points : List (Fin size)) (i : Nat) :
    Packed.field (inverseData points.length points 0) (points.length * i) points.length =
      restrictMask points (1 <<< i) := by
  apply Nat.eq_of_testBit_eq
  intro j
  rw [field_bit, restrict_testBit]
  by_cases inside : j < points.length
  · simp only [inside, decide_true, Bool.and_true, dite_true, Nat.shiftLeft_eq, Nat.one_mul,
      Nat.testBit_two_pow]
    apply Bool.eq_iff_iff.mpr
    rw [inverseData_bit, decide_eq_true_eq]
    constructor
    · rintro ⟨k, hit⟩
      simp only [Nat.add_zero] at hit
      have index : k.val = j := by
        have remainder := congrArg (fun n : Nat => n % points.length) hit
        simpa [Nat.mul_comm, Nat.add_comm, Nat.mod_eq_of_lt inside, Nat.mod_eq_of_lt k.isLt]
          using remainder
      have positive : 0 < points.length := by omega
      have swapped : k.val + points.length * (points.get k).val = j + points.length * i := by
        simpa [Nat.mul_comm, Nat.add_comm] using hit
      have cell := congrArg (fun n : Nat => n / points.length) swapped
      have eq : (points.get k).val = i := by
        simpa only [Nat.add_mul_div_left _ _ positive, Nat.zero_add,
          Nat.div_eq_of_lt inside, Nat.div_eq_of_lt k.isLt] using cell
      rw [show k = ⟨j, inside⟩ from Fin.ext index] at eq
      exact eq.symm
    · intro eq
      exact ⟨⟨j, inside⟩, by simp [eq, Nat.mul_comm]⟩
  · simp [inside]

private theorem restrict_zero (points : List (Fin size)) : restrictMask points 0 = 0 := by
  apply Nat.eq_of_testBit_eq
  intro j
  simp [restrict_testBit]

private theorem restrict_union (points : List (Fin size)) (a b : Nat) :
    restrictMask points (a ||| b) = restrictMask points a ||| restrictMask points b := by
  apply Nat.eq_of_testBit_eq
  intro j
  by_cases inside : j < points.length <;> simp [restrict_testBit, inside, Nat.testBit_or]

theorem sparseInverse (points : List (Fin size)) (target : Nat) :
    sparseMap points.length (inverseData points.length points 0) (restrictMask points) 3 target =
      restrictMask points target :=
  sparseMap_eq _ (restrict_zero points) (restrict_union points) (inverseData_get points) _ _

end CubicMisere.Replay.MaskTransform
