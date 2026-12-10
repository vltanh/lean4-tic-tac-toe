module

public import TicTacToe.Common.Bitboard

/-! Full line-free colorings that split every antipodal pair. -/

@[expose] public section

namespace TicTacToe

/-- A full coloring in which both colors are line-free, the center has the first
color when it exists, and all antipodal pairs are split. -/
def AntipodalDrawColoring (n d : Nat) : Prop :=
  ∃ s : SixCube.Marks (Cell n d),
    (∀ p, antipode p = p → s p) ∧
    (∀ p, antipode p ≠ p → (s (antipode p) ↔ ¬ s p)) ∧
    ¬ HasLine s ∧ ¬ HasLine (fun p => ¬ s p)

end TicTacToe

namespace TicTacToe.DrawColoring

open Bitboard (cell index marks hasLine lineMasks)

private def checksColor (hn : 0 < n) (a b : Nat) : Bool :=
  (List.finRange (n ^ 3)).all fun i =>
    let j := index (antipode (cell hn (d := 3) i))
    (a.testBit i.val != b.testBit i.val) &&
    (if i == j then a.testBit i.val else a.testBit i.val != a.testBit j.val)

private theorem ofMasks (hn : 0 < n) {a b : Nat}
    (hc : checksColor hn a b = true)
    (ha : hasLine (lineMasks n 3) a = false) (hb : hasLine (lineMasks n 3) b = false) :
    AntipodalDrawColoring n 3 := by
  have checked (p : Cell n 3) :=
    List.all_eq_true.mp hc (index p) (List.mem_finRange (index p))
  simp only [Bitboard.cell_index] at checked
  have parts (p : Cell n 3) := Bool.and_eq_true_iff.mp (checked p)
  have safe (m : Nat) (h : hasLine (lineMasks n 3) m = false) :
      ¬ HasLine (marks (n := n) (d := 3) m) := by
    intro line
    exact Bool.false_ne_true (h.symm.trans ((Bitboard.hasLine_iff ..).mpr line))
  refine ⟨marks a, ?_, ?_, safe a ha, ?_⟩
  · intro p fixed
    simpa [fixed, marks] using (parts p).2
  · intro p ne
    have different : index p ≠ index (antipode p) := by
      intro same
      exact ne (by simpa only [Bitboard.cell_index] using congrArg (cell hn (d := 3)) same.symm)
    have values := (parts p).2
    simp only [beq_eq_false_iff_ne.mpr different, Bool.false_eq_true, ite_false] at values
    unfold marks
    revert values
    cases a.testBit (index p).val <;> cases a.testBit (index (antipode p)).val <;> decide
  · have complement : (fun p : Cell n 3 => ¬ marks a p) = marks b := by
      funext p
      apply propext
      have values := (parts p).1
      unfold marks
      revert values
      cases a.testBit (index p).val <;> cases b.testBit (index p).val <;> decide
    rw [complement]
    exact safe b hb

private theorem sideFour : AntipodalDrawColoring 4 3 :=
  ofMasks (by decide) (a := 0xb56c6c1aa7c9c952) (b := 0x4a9393e5583636ad)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem sideFive : AntipodalDrawColoring 5 3 :=
  ofMasks (by decide) (a := 0x1143a9d0f145ddcdc9888bae1e8d47ae) (b := 0xebc562f0eba223236777451e172b851)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

private def compress (hk : 0 < k) (pad : Nat) (t : Fin (k + 2 * pad)) : Fin k :=
  ⟨min (k - 1) (t.val - pad), by omega⟩

private theorem compress_rev (hk : 0 < k) (pad : Nat) (t : Fin (k + 2 * pad)) :
    compress hk pad t.rev = (compress hk pad t).rev := by
  apply Fin.ext
  simp only [compress, Fin.val_rev]
  omega

private theorem compress_fixed (hk : 2 ≤ k) (pad : Nat) (t : Fin (k + 2 * pad))
    (h : (compress (by omega : 0 < k) pad t).rev = compress (by omega : 0 < k) pad t) :
    t.rev = t := by
  have h := congrArg Fin.val h
  apply Fin.ext
  simp only [compress, Fin.val_rev] at h ⊢
  omega

private theorem compress_surjective (hk : 0 < k) (pad : Nat) :
    Function.Surjective (compress hk pad) := by
  intro t
  refine ⟨⟨pad + t.val, by omega⟩, Fin.ext ?_⟩
  simp only [compress]
  omega

private theorem hasLine_compress (hk : 0 < k) {pad : Nat} {s : SixCube.Marks (Cell k d)}
    (h : HasLine (fun p : Cell (k + 2 * pad) d => s (fun i => compress hk pad (p i)))) :
    HasLine s := by
  obtain ⟨l, ⟨i, hi⟩, full⟩ := h
  let l' : Line k d := fun j => match l j with
    | .fixed t => .fixed (compress hk pad t)
    | .rising => .rising
    | .falling => .falling
  refine ⟨l', ⟨i, ?_⟩, fun t => ?_⟩
  · cases e : l i <;> simp [l', e, Axis.varies] at hi ⊢
  obtain ⟨q, rfl⟩ := compress_surjective hk pad t
  have same : point l' (compress hk pad q) = fun i => compress hk pad (point l q i) := by
    funext j
    cases e : l j <;> simp [l', point, e, Axis.eval, compress_rev]
  rw [same]
  exact full q

private theorem extend (hk : 2 ≤ k) {pad : Nat} (h : AntipodalDrawColoring k d) :
    AntipodalDrawColoring (k + 2 * pad) d := by
  let c (p : Cell (k + 2 * pad) d) : Cell k d := fun i => compress (by omega) pad (p i)
  have commute (p : Cell (k + 2 * pad) d) : c (antipode p) = antipode (c p) :=
    funext fun i => compress_rev (by omega) pad (p i)
  obtain ⟨s, center, split, red, blue⟩ := h
  refine ⟨fun p => s (c p), ?_, ?_, fun h => red (hasLine_compress (by omega) h),
    fun h => blue (hasLine_compress (by omega) (s := fun p => ¬ s p) h)⟩
  · intro p fixed
    exact center (c p) ((commute p).symm.trans (congrArg c fixed))
  · intro p different
    change s (c (antipode p)) ↔ ¬ s (c p)
    rw [commute]
    apply split
    intro fixed
    exact different (funext fun i => compress_fixed hk pad (p i) (congrFun fixed i))

end TicTacToe.DrawColoring

namespace TicTacToe

/-- On a cube of side at least four, central reflection can lead to a full line-free board. -/
theorem cube_antipodal_draw_coloring (hn : 4 ≤ n) : AntipodalDrawColoring n 3 := by
  by_cases even : n % 2 = 0
  · have size : n = 4 + 2 * ((n - 4) / 2) := by omega
    rw [size]
    exact DrawColoring.extend (by decide) DrawColoring.sideFour
  · have size : n = 5 + 2 * ((n - 5) / 2) := by omega
    rw [size]
    exact DrawColoring.extend (by decide) DrawColoring.sideFive

end TicTacToe
