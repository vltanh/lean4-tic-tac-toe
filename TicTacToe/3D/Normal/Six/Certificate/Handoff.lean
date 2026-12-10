module

public import TicTacToe.Common.LocalMoves
public import TicTacToe.«3D».Normal.Six.Certificate.Geometry

/-! Defenses for opening positions using the assigned components. -/

@[expose] public section

namespace SixCube.Certificate

open TicTacToe.LocalFamilies (Defense Part PartsProofs Win marked)
open TicTacToe
open TicTacToe.Bitboard (mask)
open SixCube (LocalBook)

def lineId (i : Fin 148) : LineId := Fin.cast (by decide +kernel) i

structure Component where
  part : Part 216
  defended : Defense part.points.length part.family
  assigned : List LineId
  covers : ∀ i ∈ assigned, ∃ t ∈ part.family,
    Bitboard.contains targets[i.val] (part.image t) = true

def Component.checked (part : Part 216) (defended : Defense part.points.length part.family)
    (assigned : List LineId)
    (checked : assigned.all (fun i => part.family.any (fun t =>
      Bitboard.contains targets[i.val] (part.image t))) = true) : Component where
  part := part
  defended := defended
  assigned := assigned
  covers := fun i hi => List.any_eq_true.mp (List.all_eq_true.mp checked i hi)

private theorem allDefended (blocks : List Component) : PartsProofs (blocks.map Component.part) := by
  induction blocks with
  | nil => trivial
  | cons head tail ih => exact ⟨head.defended, ih⟩

def assignments : List Component → Nat
  | [] => 0
  | part :: rest => mask part.assigned ||| assignments rest

private theorem assigned_here {blocks : List Component} {i : LineId}
    (h : (assignments blocks).testBit i.val = true) :
    ∃ component ∈ blocks, i ∈ component.assigned := by
  induction blocks with
  | nil => simp [assignments] at h
  | cons head tail ih =>
    simp only [assignments, Nat.testBit_or, Bool.or_eq_true] at h
    rcases h with first | other
    · obtain ⟨j, hj, eq⟩ := (Bitboard.mask_bit ..).mp first
      exact ⟨head, List.mem_cons_self, Fin.ext eq ▸ hj⟩
    · obtain ⟨part, member, assigned⟩ := ih other
      exact ⟨part, List.mem_cons_of_mem _ member, assigned⟩

theorem handoff (a b : Nat) (replies : List Point) (components : List Component)
    (position : b = mask replies)
    (separate : (a &&& b == 0) = true)
    (collisionFree :
      TicTacToe.LocalFamilies.freshPoints 0 (components.flatMap (·.part.points)) = true)
    (available : (components.flatMap (·.part.points)).all (Bitboard.vacant a b) = true)
    (covered : Bitboard.contains (hits replies ||| assignments components) (2 ^ targets.size - 1) = true) :
    LocalBook (@Win 216 targets.toList) (marked a) (marked b) := by
  let parts := components.map Component.part
  have same : parts.flatMap Part.points = components.flatMap (·.part.points) := by
    simp [parts, List.flatMap_map]
  apply TicTacToe.LocalFamilies.compose_of _ a b parts (allDefended components) separate
    (by simpa only [same] using collisionFree) (by simpa only [same] using available)
  intro t seen
  obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp seen
  let j : LineId := ⟨i, by simpa using hi⟩
  have indexEq : targets.toList[i] = targets[j.val] := by simp [j]
  rw [indexEq]
  refine ⟨target_bound j, ?_⟩
  have bitOn : (2 ^ targets.size - 1).testBit j.val = true := by simp [j.isLt]
  have found := TicTacToe.Ordinary.contains_bits.mp covered j.val bitOn
  simp only [Nat.testBit_or, Bool.or_eq_true] at found
  rcases found with hit | assigned
  · exact .inl (position.symm ▸ hit_meets replies j hit)
  · obtain ⟨part, inParts, assignedHere⟩ := assigned_here assigned
    obtain ⟨small, inFamily, check⟩ := part.covers j assignedHere
    exact .inr ⟨part.part, List.mem_map.mpr ⟨part, inParts, rfl⟩, small, inFamily, check⟩

theorem at_marks {a b a' b' : Nat} (first : a' = a) (second : b' = b)
    (book : LocalBook (@Win 216 targets.toList) (marked a') (marked b')) :
    LocalBook (@Win 216 targets.toList) (marked a) (marked b) := by
  rwa [first, second] at book

end SixCube.Certificate
