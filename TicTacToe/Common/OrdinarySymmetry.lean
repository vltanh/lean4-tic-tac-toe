module

public import TicTacToe.Common.OrdinaryMoves

/-! Transport an ordinary winning strategy along a line-preserving permutation. -/

@[expose] public section

namespace TicTacToe.Ordinary

open Bitboard (cell index lineMask lineMasks marks mask)
open SixCube (Marks add free)

structure Permutation (size : Nat) where
  forward : Fin size → Fin size
  backward : Fin size → Fin size
  back_forward : ∀ p, backward (forward p) = p
  forward_back : ∀ p, forward (backward p) = p

def Permutation.inverse (P : Permutation size) : Permutation size :=
  ⟨P.backward, P.forward, P.forward_back, P.back_forward⟩

def Permutation.compose (P Q : Permutation size) : Permutation size where
  forward := P.forward ∘ Q.forward
  backward := Q.backward ∘ P.backward
  back_forward p := by simp [Function.comp_apply, P.back_forward, Q.back_forward]
  forward_back p := by simp [Function.comp_apply, P.forward_back, Q.forward_back]

def image (f : Fin size → Fin size) (m : Nat) : Nat :=
  mask (((List.finRange size).filter fun p => m.testBit p.val).map f)

theorem Permutation.image_bit (P : Permutation size) (m : Nat) (p : Fin size) :
    (image P.forward m).testBit p.val = true ↔ m.testBit (P.backward p).val = true := by
  rw [image, Bitboard.mask_bit]
  constructor
  · rintro ⟨pt, hpt, atP⟩
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hpt
    obtain ⟨_, old⟩ := List.mem_filter.mp hx
    have eq : P.forward x = p := Fin.ext atP
    simpa only [← eq, P.back_forward] using old
  · intro old
    refine ⟨P.forward (P.backward p), List.mem_map.mpr ⟨P.backward p, ?_, rfl⟩, ?_⟩
    · exact List.mem_filter.mpr ⟨List.mem_finRange _, old⟩
    · rw [P.forward_back]

private theorem image_bit_outside (f : Fin size → Fin size) (m i : Nat) (outside : size ≤ i) :
    (image f m).testBit i = false := by
  cases h : (image f m).testBit i with
  | false => rfl
  | true =>
    obtain ⟨p, _, e⟩ := (Bitboard.mask_bit ..).mp h
    have := p.isLt
    omega

theorem Permutation.image_compose (P Q : Permutation size) (m : Nat) :
    image (P.compose Q).forward m = image P.forward (image Q.forward m) := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases inside : i < size
  · let p : Fin size := ⟨i, inside⟩
    change (image (P.compose Q).forward m).testBit p.val =
      (image P.forward (image Q.forward m)).testBit p.val
    apply Bool.eq_iff_iff.mpr
    rw [(P.compose Q).image_bit, P.image_bit, Q.image_bit]
    rfl
  · rw [image_bit_outside _ _ _ (Nat.le_of_not_gt inside),
      image_bit_outside _ _ _ (Nat.le_of_not_gt inside)]

def Permutation.push (hn : 0 < n) (P : Permutation (n ^ d))
    (m : Marks (Cell n d)) : Marks (Cell n d) :=
  fun p => m (cell hn (P.backward (index p)))

theorem Permutation.push_marks (hn : 0 < n) (P : Permutation (n ^ d)) (m : Nat) :
    P.push hn (marks m) = marks (image P.forward m) := by
  funext p
  apply propext
  simp only [push, marks, image_bit, Bitboard.index_cell]

def Preserves (n d : Nat) (P : Permutation (n ^ d)) : Prop :=
  ∀ l ∈ lineMasks n d, image P.forward l ∈ lineMasks n d

theorem preserves_of_check (P : Permutation (n ^ d))
    (check : (lineMasks n d).all (fun l => (lineMasks n d).contains (image P.forward l)) = true) :
    Preserves n d P := fun l hl => by
  simpa using (List.all_eq_true.mp check l hl)

theorem preserves_compose {P Q : Permutation (n ^ d)}
    (hP : Preserves n d P) (hQ : Preserves n d Q) : Preserves n d (P.compose Q) := by
  intro l hl
  rw [Permutation.image_compose]
  exact hP _ (hQ _ hl)

/-- A symmetry and line preservation in both directions. -/
structure Symmetry (n d : Nat) extends Permutation (n ^ d) where
  preserves : Preserves n d toPermutation
  back_preserves : Preserves n d toPermutation.inverse

def Symmetry.compose (P Q : Symmetry n d) : Symmetry n d where
  toPermutation := P.toPermutation.compose Q.toPermutation
  preserves := preserves_compose P.preserves Q.preserves
  back_preserves := preserves_compose Q.back_preserves P.back_preserves

private theorem push_line (hn : 0 < n) (P : Permutation (n ^ d)) (perm : Preserves n d P)
    {m : Marks (Cell n d)} (old : HasLine m) : HasLine (P.push hn m) := by
  obtain ⟨l, real, owned⟩ := old
  have belongs := perm (lineMask l) (Bitboard.lineMask_mem real)
  simp only [Bitboard.lineMasks, List.mem_eraseDups, List.mem_map, List.mem_filter] at belongs
  obtain ⟨target, ⟨_, varies⟩, geometric⟩ := belongs
  refine ⟨target, ?_, fun t => ?_⟩
  · obtain ⟨i, _, hi⟩ := List.any_eq_true.mp varies
    exact ⟨i, hi⟩
  · let p := index (point target t)
    have atTarget : (lineMask target).testBit p.val = true :=
      (Bitboard.lineMask_bit p).mpr ⟨t, rfl⟩
    have before := (P.image_bit (lineMask l) p).mp (geometric ▸ atTarget)
    obtain ⟨s, e⟩ := (Bitboard.lineMask_bit (P.backward p)).mp before
    have same : point l s = cell hn (P.backward p) := by
      simpa using congrArg (cell hn (d := d)) e
    change m (cell hn (P.backward p))
    exact same ▸ owned s

theorem Permutation.push_hasLine (hn : 0 < n) (P : Permutation (n ^ d))
    (perm : Preserves n d P) (back : Preserves n d P.inverse) (m : Marks (Cell n d)) :
    HasLine (P.push hn m) ↔ HasLine m := by
  constructor
  · intro h
    have backLine := push_line hn P.inverse back h
    have same : P.inverse.push hn (P.push hn m) = m := by
      funext p
      simp only [push, inverse, Bitboard.index_cell, P.back_forward, Bitboard.cell_index]
    rwa [same] at backLine
  · exact push_line hn P perm

theorem Permutation.play (hn : 0 < n) (P : Permutation (n ^ d))
    (perm : Preserves n d P) (back : Preserves n d P.inverse)
    (k : Nat) {a b : Marks (Cell n d)} (h : Wins HasLine k a b) :
    Wins HasLine k (P.push hn a) (P.push hn b) := by
  have line_iff := P.push_hasLine hn perm back
  let forward (p : Cell n d) := cell hn (P.forward (index p))
  let backward (p : Cell n d) := cell hn (P.backward (index p))
  have inv₁ (p : Cell n d) : backward (forward p) = p := by
    simp only [backward, forward, Bitboard.index_cell, P.back_forward, Bitboard.cell_index]
  have inv₂ (p : Cell n d) : forward (backward p) = p := by
    simp only [backward, forward, Bitboard.index_cell, P.forward_back, Bitboard.cell_index]
  have free_forward {a b : Marks (Cell n d)} {p : Cell n d} (h : free a b p) :
      free (P.push hn a) (P.push hn b) (forward p) := by
    change free a b (backward (forward p))
    rwa [inv₁]
  have added (m : Marks (Cell n d)) (p : Cell n d) :
      add (P.push hn m) (forward p) = P.push hn (add m p) := by
    funext q
    change (q = forward p ∨ m (backward q)) = (backward q = p ∨ m (backward q))
    have eq : q = forward p ↔ backward q = p := by
      constructor
      · rintro rfl; exact inv₁ p
      · intro same; rw [← inv₂ q, same]
    rw [eq]
  induction k generalizing a b with
  | zero => exact h
  | succ k ih =>
    obtain ⟨p, legal, now | later⟩ := h
    · exact ⟨forward p, free_forward legal,
        .inl (added a p ▸ (line_iff _).mpr now)⟩
    · refine ⟨forward p, free_forward legal, .inr ?_⟩
      rw [added]
      obtain ⟨⟨q, qFree⟩, replies⟩ := later
      refine ⟨⟨forward q, free_forward qFree⟩, fun q legalReply => ?_⟩
      have qr : free (add a p) b (backward q) := legalReply
      obtain ⟨safe, result⟩ := replies (backward q) qr
      have eq : add (P.push hn b) q = P.push hn (add b (backward q)) := by
        simpa only [inv₂] using added b (backward q)
      rw [eq]
      exact ⟨fun bad => safe ((line_iff _).mp bad), ih result⟩

theorem Permutation.play_masks (hn : 0 < n) (P : Permutation (n ^ d))
    (perm : Preserves n d P) (back : Preserves n d P.inverse)
    {k a b : Nat} (h : MaskWin n d k a b) :
    MaskWin n d k (image P.forward a) (image P.forward b) := by
  simpa only [P.push_marks hn] using P.play hn perm back k h

end TicTacToe.Ordinary
