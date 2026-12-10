module

public import TicTacToe.Common.PairingTable

/-! Extend pairing strategies by grouping cells according to the coordinates outside a central interval. -/

namespace TicTacToe

open SixCube (Marks empty)

private def inner (pad : Nat) (p : Fin k) : Fin (k + 2 * pad) :=
  ⟨pad + p.val, by omega⟩

private def trim (k pad : Nat) (p : Fin (k + 2 * pad)) : Option (Fin k) :=
  if h : pad ≤ p.val ∧ p.val < pad + k then some ⟨p.val - pad, by omega⟩ else none

private theorem inner_rev (pad : Nat) (p : Fin k) :
    inner pad p.rev = (inner pad p).rev := by
  apply Fin.ext
  simp only [inner, Fin.val_rev]
  omega

@[simp] private theorem trim_inner (pad : Nat) (p : Fin k) :
    trim k pad (inner pad p) = some p := by
  unfold trim
  split
  · congr 1
    apply Fin.ext
    simp [inner]
  · rename_i h
    exact (h (by simp only [inner]; omega)).elim

private theorem inner_trim {p : Fin (k + 2 * pad)} {q : Fin k}
    (h : trim k pad p = some q) : inner pad q = p := by
  unfold trim at h
  split at h
  · rename_i bounds
    have eq : p.val - pad = q.val := congrArg Fin.val (Option.some.inj h)
    apply Fin.ext
    simp only [inner]
    omega
  · contradiction

private structure Slice (k pad d : Nat) where
  outside : Fin d → Option (Fin (k + 2 * pad))
  outside_trim : ∀ i x, outside i = some x → trim k pad x = none

private def Slice.axes (b : Slice k pad d) : List (Fin d) :=
  (List.finRange d).filter fun i => (b.outside i).isNone

private def Slice.dim (b : Slice k pad d) : Nat := b.axes.length

private theorem Slice.active_iff (b : Slice k pad d) (i : Fin d) :
    i ∈ b.axes ↔ b.outside i = none := by
  simp [Slice.axes, Option.isNone_iff_eq_none]

private theorem Slice.dim_le (b : Slice k pad d) : b.dim ≤ d := by
  simpa [Slice.dim, Slice.axes] using
    (List.length_filter_le (fun i => (b.outside i).isNone) (List.finRange d))

private def Slice.index (b : Slice k pad d) (i : Fin d) (h : b.outside i = none) : Fin b.dim :=
  ⟨b.axes.idxOf i, List.idxOf_lt_length_iff.mpr ((b.active_iff i).mpr h)⟩

private def Slice.axis (b : Slice k pad d) (j : Fin b.dim) : Fin d :=
  b.axes[j.val]'j.isLt

private theorem Slice.axis_active (b : Slice k pad d) (j : Fin b.dim) :
    b.outside (b.axis j) = none :=
  (b.active_iff _).mp (List.getElem_mem j.isLt)

@[simp] private theorem Slice.axis_index (b : Slice k pad d) (i : Fin d)
    (active : b.outside i = none) : b.axis (b.index i active) = i :=
  List.getElem_idxOf (List.idxOf_lt_length_iff.mpr ((b.active_iff i).mpr active))

@[simp] private theorem Slice.index_axis (b : Slice k pad d) (j : Fin b.dim) :
    b.index (b.axis j) (b.axis_active j) = j := by
  have nd : b.axes.Nodup := (List.nodup_finRange _).filter _
  exact Fin.ext (nd.idxOf_getElem j.val j.isLt)

private def slice (k pad : Nat) (p : Cell (k + 2 * pad) d) : Slice k pad d where
  outside i := match trim k pad (p i) with
    | none => some (p i)
    | some _ => none
  outside_trim := by
    intro i x hx
    cases ht : trim k pad (p i)
    · have eq : p i = x := Option.some.inj (by simpa [ht] using hx)
      exact eq ▸ ht
    · simp [ht] at hx

private theorem Slice.outside_inj {a b : Slice k pad d} (h : a.outside = b.outside) : a = b := by
  cases a with
  | mk ao ha =>
    cases b with
    | mk bo hb =>
      change ao = bo at h
      cases h
      rfl

private def pack (b : Slice k pad d) (p : Cell k b.dim) : Cell (k + 2 * pad) d :=
  fun i => if h : b.outside i = none then inner pad (p (b.index i h))
    else (b.outside i).get (Option.isSome_iff_ne_none.mpr h)

private theorem pack_interior (b : Slice k pad d) (p : Cell k b.dim) (i : Fin d)
    (h : b.outside i = none) : pack b p i = inner pad (p (b.index i h)) := by
  simp [pack, h]

private theorem pack_exterior (b : Slice k pad d) (p : Cell k b.dim) (i : Fin d)
    (x : Fin (k + 2 * pad)) (h : b.outside i = some x) : pack b p i = x := by
  simp [pack, h]

@[simp] private theorem slice_pack (b : Slice k pad d) (p : Cell k b.dim) :
    slice k pad (pack b p) = b := by
  apply Slice.outside_inj
  funext i
  cases h : b.outside i with
  | none => simp [slice, pack_interior b p i h]
  | some x => simp [slice, pack_exterior b p i x h, b.outside_trim i x h]

private theorem some_trim_axis (p : Cell (k + 2 * pad) d) (j : Fin (slice k pad p).dim) :
    ∃ x, trim k pad (p ((slice k pad p).axis j)) = some x := by
  let i := (slice k pad p).axis j
  have h := (slice k pad p).axis_active j
  change (match trim k pad (p i) with | none => some (p i) | some _ => none) = none at h
  change ∃ x, trim k pad (p i) = some x
  cases ht : trim k pad (p i)
  · simp [ht] at h
  · exact ⟨_, rfl⟩

private noncomputable def inside (k pad : Nat) (p : Cell (k + 2 * pad) d) :
    Cell k (slice k pad p).dim :=
  fun j => Classical.choose (some_trim_axis p j)

private theorem trim_inside (p : Cell (k + 2 * pad) d) (j : Fin (slice k pad p).dim) :
    trim k pad (p ((slice k pad p).axis j)) = some (inside k pad p j) :=
  Classical.choose_spec (some_trim_axis p j)

@[simp] private theorem pack_inside (p : Cell (k + 2 * pad) d) :
    pack (slice k pad p) (inside k pad p) = p := by
  funext i
  cases h : (slice k pad p).outside i with
  | some x =>
    rw [pack_exterior _ _ _ x h]
    cases ht : trim k pad (p i)
    · exact Option.some.inj (by simpa [slice, ht] using h.symm)
    · simp [slice, ht] at h
  | none =>
    rw [pack_interior _ _ _ h]
    apply inner_trim
    simpa using trim_inside p ((slice k pad p).index i h)

private theorem packed_trim (b : Slice k pad d) (p : Cell k b.dim) (j : Fin b.dim) :
    trim k pad (pack b p (b.axis j)) = some (p j) := by
  rw [pack_interior b p _ (b.axis_active j), b.index_axis, trim_inner]

private noncomputable def unpack (k pad : Nat) (p : Cell (k + 2 * pad) d) :
    Σ b : Slice k pad d, Cell k b.dim := ⟨slice k pad p, inside k pad p⟩

private theorem unpack_eq {a b : Slice k pad d} (eq : a = b) {p : Cell k a.dim}
    {q : Cell k b.dim} {x : Cell (k + 2 * pad) d}
    (hp : ∀ j, trim k pad (x (a.axis j)) = some (p j))
    (hq : ∀ j, trim k pad (x (b.axis j)) = some (q j)) :
    (⟨a, p⟩ : Σ c : Slice k pad d, Cell k c.dim) = ⟨b, q⟩ := by
  subst b
  congr 1
  funext j
  exact Option.some.inj ((hp j).symm.trans (hq j))

private theorem unpack_pack (b : Slice k pad d) (p : Cell k b.dim) :
    unpack k pad (pack b p) = ⟨b, p⟩ :=
  unpack_eq (slice_pack b p) (trim_inside (pack b p)) (packed_trim b p)

private def lineSlice (k pad : Nat) (l : Line (k + 2 * pad) d) : Slice k pad d where
  outside i := match l i with
    | .fixed x => match trim k pad x with
      | none => some x
      | some _ => none
    | _ => none
  outside_trim := by
    intro i x h
    cases e : l i with
    | fixed y =>
      cases ht : trim k pad y
      · have eq : y = x := Option.some.inj (by simpa [e, ht] using h)
        exact eq ▸ ht
      · simp [e, ht] at h
    | rising => simp [e] at h
    | falling => simp [e] at h

private theorem trim_line_fixed (l : Line (k + 2 * pad) d) (i : Fin d) (x : Fin (k + 2 * pad))
    (hf : l i = .fixed x) (hi : (lineSlice k pad l).outside i = none) :
    ∃ q, trim k pad x = some q := by
  cases ht : trim k pad x
  · simp [lineSlice, hf, ht] at hi
  · exact ⟨_, rfl⟩

private noncomputable def restrictAxis (a : Axis (k + 2 * pad))
    (inside : ∀ x, a = .fixed x → ∃ q, trim k pad x = some q) : Axis k :=
  match a with
  | .fixed x => .fixed (Classical.choose (inside x rfl))
  | .rising => .rising
  | .falling => .falling

private theorem restrictAxis_varies (a : Axis (k + 2 * pad)) (inside) :
    (restrictAxis a inside).varies = a.varies := by
  cases a <;> rfl

private theorem restrictAxis_eval (a : Axis (k + 2 * pad)) (inside) (t : Fin k) :
    inner pad ((restrictAxis a inside).eval t) = a.eval (inner pad t) := by
  cases a with
  | fixed x => exact inner_trim (Classical.choose_spec (inside x rfl))
  | rising => rfl
  | falling => exact inner_rev pad t

private noncomputable def shortAxis (l : Line (k + 2 * pad) d) (i : Fin d)
    (active : (lineSlice k pad l).outside i = none) : Axis k :=
  restrictAxis (l i) (fun x h => trim_line_fixed l i x h active)

private theorem shortAxis_varies (l : Line (k + 2 * pad) d) (i : Fin d)
    (active : (lineSlice k pad l).outside i = none) :
    (shortAxis l i active).varies = (l i).varies :=
  restrictAxis_varies _ _

private theorem shortAxis_eval (l : Line (k + 2 * pad) d) (i : Fin d)
    (active : (lineSlice k pad l).outside i = none) (t : Fin k) :
    inner pad ((shortAxis l i active).eval t) = (l i).eval (inner pad t) :=
  restrictAxis_eval _ _ t

private noncomputable def shortLine (k pad : Nat) (l : Line (k + 2 * pad) d) :
    Line k (lineSlice k pad l).dim :=
  fun j => shortAxis l ((lineSlice k pad l).axis j) ((lineSlice k pad l).axis_active j)

private theorem short_varies (l : Line (k + 2 * pad) d) {i : Fin d} (hi : (l i).varies = true) :
    ∃ j, (shortLine k pad l j).varies = true := by
  have act : (lineSlice k pad l).outside i = none := by
    cases e : l i with
    | fixed _ => simp [e, Axis.varies] at hi
    | rising => simp [lineSlice, e]
    | falling => simp [lineSlice, e]
  exact ⟨(lineSlice k pad l).index i act, by simpa [shortLine, shortAxis_varies] using hi⟩

private theorem pack_shortLine (l : Line (k + 2 * pad) d) (t : Fin k) :
    pack (lineSlice k pad l) (point (shortLine k pad l) t) = point l (inner pad t) := by
  funext i
  cases h : (lineSlice k pad l).outside i with
  | some x =>
    rw [pack_exterior _ _ _ x h]
    change x = (l i).eval (inner pad t)
    cases e : l i with
    | fixed y =>
      change x = y
      cases trim_eq : trim k pad y
      · exact (Option.some.inj (by simpa [lineSlice, e, trim_eq] using h)).symm
      · simp [lineSlice, e, trim_eq] at h
    | rising => simp [lineSlice, e] at h
    | falling => simp [lineSlice, e] at h
  | none =>
    rw [pack_interior _ _ _ h]
    simp [point, shortLine, shortAxis_eval]

private def pairInside (pairs : ∀ b : Slice k pad d, Pairing (Cell k b.dim))
    (p : Σ b : Slice k pad d, Cell k b.dim) : Σ b : Slice k pad d, Cell k b.dim :=
  ⟨p.1, (pairs p.1).mate p.2⟩

private noncomputable def pairSlices
    (pairs : ∀ b : Slice k pad d, Pairing (Cell k b.dim)) : Pairing (Cell (k + 2 * pad) d) where
  mate p := let q := pairInside pairs (unpack k pad p)
    pack q.1 q.2
  swap p := by
    let q := pairInside pairs (unpack k pad p)
    change pack (pairInside pairs (unpack k pad (pack q.1 q.2))).1
      (pairInside pairs (unpack k pad (pack q.1 q.2))).2 = p
    rw [unpack_pack]
    have h : pairInside pairs ⟨q.1, q.2⟩ = unpack k pad p := by
      simp [q, pairInside, unpack]
    rw [h]
    exact pack_inside p

private theorem pairSlices_pack (pairs : ∀ b : Slice k pad d, Pairing (Cell k b.dim))
    (b : Slice k pad d) (q : Cell k b.dim) :
    (pairSlices pairs).mate (pack b q) = pack b ((pairs b).mate q) := by
  change pack (pairInside pairs (unpack k pad (pack b q))).1
    (pairInside pairs (unpack k pad (pack b q))).2 = _
  rw [unpack_pack]
  rfl

private theorem pack_inj (b : Slice k pad d) (p q : Cell k b.dim) :
    pack b p = pack b q → p = q := by
  intro he
  funext j
  apply Option.some.inj
  rw [← packed_trim b p j, ← packed_trim b q j, he]

private theorem pairSlices_cover (pairs : ∀ b : Slice k pad d, Pairing (Cell k b.dim))
    (covers : ∀ b, (pairs b).Covers HasLine empty) :
    (pairSlices pairs).Covers HasLine empty := by
  intro marks _ line
  obtain ⟨l, ⟨i, hi⟩, full⟩ := line
  let b := lineSlice k pad l
  let Q := pairs b
  have short : HasLine (fun p => marks (pack b p)) :=
    ⟨shortLine k pad l, short_varies l hi, fun t => by
      change marks (pack (lineSlice k pad l) (point (shortLine k pad l) t))
      rw [pack_shortLine]
      exact full (inner pad t)⟩
  have cover : Q.Covers HasLine empty := covers b
  obtain ⟨p, ne, own, both⟩ := cover _ (fun _ _ h => h) short
  refine ⟨pack b p, ?_, own, ?_⟩
  · rw [pairSlices_pack]
    exact fun eq => ne (pack_inj b _ _ eq)
  · rw [pairSlices_pack]
    exact both

/-- Enlarge a cube by adding the same number of levels at each end of each axis.
A line has its central segment in the slice determined by its fixed outer coordinates. -/
public theorem extend_pairing {k d pad : Nat}
    (base : ∀ m, m ≤ d → ∃ P : Pairing (Cell k m), P.Covers HasLine empty) :
    ∃ P : Pairing (Cell (k + 2 * pad) d), P.Covers HasLine empty := by
  let pairs (b : Slice k pad d) := Classical.choose (base b.dim b.dim_le)
  exact ⟨pairSlices pairs, pairSlices_cover pairs (fun b => Classical.choose_spec (base b.dim b.dim_le))⟩

/-- Keep the prescribed cell unpaired in the slice that contains it. -/
public theorem extend_pairing_omitting {k d pad : Nat} (hk : 0 < k)
    (base : ∀ m, m ≤ d → ∀ p : Cell k m,
      ∃ P : Pairing (Cell k m), P.Covers HasLine empty ∧ P.mate p = p)
    (p : Cell (k + 2 * pad) d) :
    ∃ P : Pairing (Cell (k + 2 * pad) d), P.Covers HasLine empty ∧ P.mate p = p := by
  classical
  let target := unpack k pad p
  let omitted (b : Slice k pad d) : Cell k b.dim :=
    if h : target.1 = b then h ▸ target.2 else fun _ => ⟨0, hk⟩
  let pairs (b : Slice k pad d) := Classical.choose (base b.dim b.dim_le (omitted b))
  refine ⟨pairSlices pairs, pairSlices_cover pairs (fun b => (Classical.choose_spec
    (base b.dim b.dim_le (omitted b))).1), ?_⟩
  have fixed := (Classical.choose_spec (base target.1.dim target.1.dim_le (omitted target.1))).2
  have same : omitted target.1 = target.2 := by simp [omitted]
  change (pairs target.1).mate (omitted target.1) = omitted target.1 at fixed
  rw [same] at fixed
  calc
    (pairSlices pairs).mate p = (pairSlices pairs).mate (pack target.1 target.2) :=
      congrArg _ (pack_inside p).symm
    _ = pack target.1 target.2 := by rw [pairSlices_pack, fixed]
    _ = p := pack_inside p

end TicTacToe
