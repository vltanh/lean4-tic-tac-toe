module

public import Std

/-! The finite marriage theorem for a relation between two enumerated sets. -/

public section

namespace TicTacToe.Matching

@[expose] def Assignment (left : List α) (right : List β) (edge : α → β → Prop) : Prop :=
  ∃ f : {x // x ∈ left} → β, Function.Injective f ∧
    ∀ x, f x ∈ right ∧ edge x.val (f x)

noncomputable def neighbors (right : List β) (left : List α) (edge : α → β → Prop) :
    List β := by
  classical
  exact right.filter fun y => decide (∃ x ∈ left, edge x y)

@[simp] theorem mem_neighbors :
    y ∈ neighbors right left edge ↔ y ∈ right ∧ ∃ x ∈ left, edge x y := by
  classical
  simp [neighbors]

def Hall (left : List α) (right : List β) (edge : α → β → Prop) : Prop :=
  ∀ s : List α, s.Nodup → s ⊆ left → s.length ≤ (neighbors right s edge).length

noncomputable def without (l excluded : List α) : List α := by
  classical
  exact l.filter fun x => decide (x ∉ excluded)

@[simp] theorem mem_without : x ∈ without l excluded ↔ x ∈ l ∧ x ∉ excluded := by
  classical
  simp [without]

private theorem filter_length_partition (p : α → Bool) (l : List α) :
    (l.filter p).length + (l.filter fun x => !p x).length = l.length := by
  simpa only [List.length_append] using (List.filter_append_perm p l).length_eq

private theorem restrict_neighbors {s t : List α} (sub : t ⊆ s)
    (r : List β) (edge : α → β → Prop) :
    neighbors (neighbors r s edge) t edge = neighbors r t edge := by
  classical
  simp only [neighbors, List.filter_filter]
  apply List.filter_congr
  intro y _
  by_cases h : ∃ x ∈ t, edge x y
  · obtain ⟨x, hx, e⟩ := h
    simp [show ∃ z ∈ t, edge z y from ⟨x, hx, e⟩,
      show ∃ z ∈ s, edge z y from ⟨x, sub hx, e⟩]
  · simp [h]

private theorem neighbors_append_length (r : List β) (s t : List α)
    (edge : α → β → Prop) :
    (neighbors r (s ++ t) edge).length =
      (neighbors r s edge).length +
        (neighbors (without r (neighbors r s edge)) t edge).length := by
  classical
  let near := neighbors r (s ++ t) edge
  let first (y : β) := decide (y ∈ neighbors r s edge)
  have part := filter_length_partition first near
  have p₁ : near.filter first = neighbors r s edge := by
    simp only [near, first, neighbors, List.filter_filter]
    apply List.filter_congr
    intro y hy
    simp only [List.mem_filter, hy, true_and, Bool.and_eq_left_iff_imp,
      decide_eq_true_eq]
    by_cases h : ∃ x ∈ s, edge x y
    · obtain ⟨x, hx, e⟩ := h
      exact fun _ => ⟨x, List.mem_append_left _ hx, e⟩
    · simp [h]
  have p₂ : (near.filter fun y => !first y) =
      neighbors (without r (neighbors r s edge)) t edge := by
    simp only [near, first, without, neighbors, List.filter_filter]
    apply List.filter_congr
    intro y hy
    simp only [List.mem_filter, hy, true_and, decide_eq_true_eq, decide_not]
    by_cases h : ∃ x ∈ s, edge x y
    · simp [h]
    · have eq : (∃ x ∈ s ++ t, edge x y) ↔ ∃ x ∈ t, edge x y := by
        constructor
        · rintro ⟨x, hx, e⟩
          exact ⟨x, (List.mem_append.mp hx).resolve_left (fun m => h ⟨x, m, e⟩), e⟩
        · rintro ⟨x, hx, e⟩
          exact ⟨x, List.mem_append_right _ hx, e⟩
      simp only [h, decide_false, Bool.not_false, Bool.true_and, Bool.and_true]
      by_cases existsNear : ∃ x ∈ t, edge x y
      · exact (decide_eq_true (eq.mpr existsNear)).trans (decide_eq_true existsNear).symm
      · exact (decide_eq_false (fun hh => existsNear (eq.mp hh))).trans (decide_eq_false existsNear).symm
  rw [p₁, p₂] at part
  exact part.symm

private theorem join {left s t : List α} {right r₁ r₂ : List β}
    {edge : α → β → Prop} (covered : ∀ x ∈ left, x ∈ s ∨ x ∈ t)
    (hr₁ : r₁ ⊆ right) (hr₂ : r₂ ⊆ right) (disjoint : ∀ y ∈ r₁, y ∉ r₂)
    (a : Assignment s r₁ edge) (b : Assignment t r₂ edge) :
    Assignment left right edge := by
  classical
  obtain ⟨f, fi, fe⟩ := a
  obtain ⟨g, gi, ge⟩ := b
  let choose (x : {x // x ∈ left}) :=
    if h : x.val ∈ s then f ⟨x.val, h⟩
    else g ⟨x.val, (covered _ x.property).resolve_left h⟩
  refine ⟨choose, ?_, ?_⟩
  · intro x y eq
    apply Subtype.ext
    by_cases hx : x.val ∈ s <;> by_cases hy : y.val ∈ s <;> simp [choose, hx, hy] at eq
    · exact congrArg (fun v : {v // v ∈ s} => v.val) (fi eq)
    · exact False.elim (disjoint _ (fe ⟨_, hx⟩).1 (eq ▸ (ge ⟨_, _⟩).1))
    · exact False.elim (disjoint _ (fe ⟨_, hy⟩).1 (eq ▸ (ge ⟨_, _⟩).1))
    · exact congrArg (fun v : {v // v ∈ t} => v.val) (gi eq)
  · intro x
    by_cases h : x.val ∈ s
    · simpa [choose, h] using And.intro (hr₁ (fe ⟨x.val, h⟩).1) (fe ⟨x.val, h⟩).2
    · let ht := (covered x.val x.property).resolve_left h
      simpa [choose, h] using And.intro (hr₂ (ge ⟨x.val, ht⟩).1) (ge ⟨x.val, ht⟩).2

/-- If every subset has enough neighbors, there is an injective assignment. -/
theorem of_hall {left : List α} {right : List β} {edge : α → β → Prop}
    (dl : left.Nodup) (dr : right.Nodup) (h : Hall left right edge) :
    Assignment left right edge := by
  classical
  induction size : left.length using Nat.strongRecOn generalizing left right with
  | ind size ih =>
    by_cases tight : ∃ s : List α, s.Nodup ∧ s ⊆ left ∧ s ≠ [] ∧ s.length < left.length ∧
        (neighbors right s edge).length = s.length
    · obtain ⟨s, ds, sub, nonempty, short, exactSize⟩ := tight
      let t := left.filter fun x => decide (x ∉ s)
      let r := neighbors right s edge
      let u := without right r
      have small : t.length < left.length := by
        have count := filter_length_partition (fun x => decide (x ∈ s)) left
        have nonzero : (left.filter fun x => decide (x ∈ s)).length > 0 := by
          have incl : s ⊆ left.filter (fun x => decide (x ∈ s)) := fun _ hx => by
            simp [sub hx, hx]
          have := ds.length_le_of_subset incl
          have := List.length_pos_iff.mpr nonempty
          omega
        change (left.filter (fun x => decide (x ∈ s))).length + t.length = left.length at count
        omega
      have first : Hall s r edge := by
        intro w dw sw
        exact restrict_neighbors sw right edge ▸ h w dw (fun _ hw => sub (sw hw))
      have second : Hall t u edge := by
        intro w dw sw
        have left₁ : w ⊆ left := fun _ hw => (List.mem_filter.mp (sw hw)).1
        have separate : ∀ a ∈ s, a ∉ w := by
          intro a ha hw
          exact (of_decide_eq_true (List.mem_filter.mp (sw hw)).2) ha
        have app : (s ++ w).Nodup :=
          List.nodup_append.mpr ⟨ds, dw, fun a ha _ hb eq => separate a ha (eq.symm ▸ hb)⟩
        have hall := h (s ++ w) app (fun _ hm =>
          (List.mem_append.mp hm).elim (fun hs => sub hs) (fun ht => left₁ ht))
        rw [List.length_append, neighbors_append_length, exactSize] at hall
        change _ ≤ s.length + (neighbors u w edge).length at hall
        omega
      apply join (s := s) (t := t) (r₁ := r) (r₂ := u)
      · intro x hx
        by_cases hs : x ∈ s
        · exact .inl hs
        · exact .inr (by simp [t, hx, hs])
      · exact fun _ hy => (mem_neighbors.mp hy).1
      · exact fun _ hy => (List.mem_filter.mp hy).1
      · intro y hy yin
        exact (of_decide_eq_true (List.mem_filter.mp yin).2) hy
      · exact ih s.length (size ▸ short) ds (dr.filter _) first rfl
      · exact ih t.length (size ▸ small) (dl.filter _) (dr.filter _) second rfl
    · cases left with
      | nil =>
        exact ⟨fun x => False.elim (by simpa using x.property),
          fun x _ _ => False.elim (by simpa using x.property),
          fun x => False.elim (by simpa using x.property)⟩
      | cons x t =>
        have onlyX : [x] ⊆ x :: t := by intro z hz; simp_all
        have single := h [x] (by simp) onlyX
        have found : neighbors right [x] edge ≠ [] := by
          exact List.length_pos_iff.mp (show 0 < (neighbors right [x] edge).length from single)
        obtain ⟨y, hy⟩ := List.exists_mem_of_ne_nil _ found
        obtain ⟨yr, xy⟩ : y ∈ right ∧ edge x y := by simpa using mem_neighbors.mp hy
        let u := right.filter fun z => decide (z ≠ y)
        have reduced : Hall t u edge := by
          intro w dw wt
          cases w with
          | nil => simp
          | cons z w =>
            have sub : z :: w ⊆ x :: t := fun _ hz => List.mem_cons_of_mem _ (wt hz)
            have enough := h (z :: w) dw sub
            have short : (z :: w).length < (x :: t).length := by
              simpa only [List.length_cons, Nat.lt_succ_iff] using dw.length_le_of_subset wt
            have slack : (z :: w).length < (neighbors right (z :: w) edge).length := by
              by_cases enoughRoom : (z :: w).length < (neighbors right (z :: w) edge).length
              · exact enoughRoom
              · exact False.elim (tight ⟨z :: w, dw, sub, by simp, short, by omega⟩)
            let near := neighbors right (z :: w) edge
            have keep : neighbors u (z :: w) edge = near.filter (fun q => decide (q ≠ y)) := by
              simp only [u, near, neighbors, List.filter_filter, Bool.and_comm]
            have removed : (near.filter fun q => decide (q = y)).length ≤ 1 := by
              have nd : near.Nodup := dr.filter _
              have subOne : near.filter (fun q => decide (q = y)) ⊆ [y] := by
                intro q hq
                simpa using (List.mem_filter.mp hq).2
              exact List.Nodup.length_le_of_subset (nd.filter _) subOne
            have count := filter_length_partition (fun q => decide (q = y)) near
            rw [keep]
            simpa only [Ne, decide_not] using (show
              (z :: w).length ≤ (near.filter fun q => !decide (q = y)).length from by
                change (z :: w).length < near.length at slack
                omega)
        apply join (s := [x]) (t := t) (r₁ := [y]) (r₂ := u)
        · intro z hz
          simpa using hz
        · intro z hz
          simpa using (show z = y from by simpa using hz) ▸ yr
        · exact fun _ hy => (List.mem_filter.mp hy).1
        · intro z hz hzu
          have : z = y := by simpa using hz
          exact (of_decide_eq_true (List.mem_filter.mp hzu).2) this
        · refine ⟨fun _ => y, ?_, ?_⟩
          · intro a b _
            apply Subtype.ext
            have ax : a.val = x := by simpa using a.property
            have bx : b.val = x := by simpa using b.property
            exact ax.trans bx.symm
          · intro q
            have qx : q.val = x := by simpa using q.property
            exact ⟨by simp, qx.symm ▸ xy⟩
        · exact ih t.length (by simp at size; omega) dl.of_cons (dr.filter _) reduced rfl

theorem Assignment.card_le {left : List α} {right : List β} {edge : α → β → Prop}
    (h : Assignment left right edge) (nd : left.Nodup) : left.length ≤ right.length := by
  obtain ⟨f, injective, assigns⟩ := h
  let images := left.pmap (fun x hx => f ⟨x, hx⟩) (fun _ h => h)
  have distinct : images.Nodup := nd.pmap _ (by
    intro x hx y hy ne eq
    exact ne (congrArg Subtype.val (injective eq)))
  have subset : images ⊆ right := by
    intro y hy
    obtain ⟨x, hx, rfl⟩ := List.mem_pmap.mp hy
    exact (assigns ⟨x, hx⟩).1
  simpa [images] using distinct.length_le_of_subset subset

/-- Assign the original requests and any extra copies of one selected request. -/
@[expose] def Spare (k : Nat) (left : List α) (right : List β) (edge : α → β → Prop) : Prop :=
  ∀ root ∈ left, Assignment (left.map Sum.inl ++ (List.finRange k).map Sum.inr) right
    (fun x y => edge (x.elim id (fun _ => root)) y)

private theorem spare_neighbors {k : Nat} {left t : List α} {right : List β}
    {edge : α → β → Prop} (spare : Spare k left right edge)
    (nd : t.Nodup) (sub : t ⊆ left) (root : α) (ht : root ∈ t) :
    t.length + k ≤ (neighbors right t edge).length := by
  let enlarged := t.map (@Sum.inl α (Fin k)) ++ (List.finRange k).map Sum.inr
  let compatible (i : α ⊕ Fin k) y := edge (i.elim id (fun _ => root)) y
  obtain ⟨f, fi, fe⟩ := spare root (sub ht)
  have embeds : enlarged ⊆ left.map Sum.inl ++ (List.finRange k).map Sum.inr := by
    intro i hi
    cases i with
    | inl x =>
      simp [enlarged] at hi ⊢
      exact sub hi
    | inr j => simp
  have enlargedNodup : enlarged.Nodup := by
    apply List.nodup_append.mpr
    refine ⟨?_, ?_, ?_⟩
    · exact List.pairwise_map.mpr (nd.imp fun ne eq => ne (Sum.inl.inj eq))
    · exact List.pairwise_map.mpr ((List.nodup_finRange k).imp fun ne eq => ne (Sum.inr.inj eq))
    · intro a ha b hb eq
      obtain ⟨x, _, rfl⟩ := List.mem_map.mp ha
      obtain ⟨q, _, rfl⟩ := List.mem_map.mp hb
      cases eq
  have assign : Assignment enlarged (neighbors right t edge) compatible := by
    refine ⟨fun x => f ⟨x.val, embeds x.property⟩, ?_, ?_⟩
    · intro x y eq
      apply Subtype.ext
      exact Subtype.mk.inj (fi eq)
    intro x
    have assigned := fe ⟨x.val, embeds x.property⟩
    refine ⟨mem_neighbors.mpr ⟨assigned.1, ?_⟩, assigned.2⟩
    obtain ⟨x, member⟩ := x
    cases x with
    | inl x =>
      exact ⟨x, by simpa [enlarged] using member, assigned.2⟩
    | inr x => exact ⟨root, ht, assigned.2⟩
  simpa [enlarged] using assign.card_le enlargedNodup

/-- Spare assignments imply that a matching still exists after the allowed cell deletions. -/
theorem Spare.delete {k : Nat} {left : List α} {right removed : List β}
    {edge : α → β → Prop} (spare : Spare k left right edge)
    (ndLeft : left.Nodup) (ndRight : right.Nodup) (bound : removed.length ≤ k) :
    Assignment left (without right removed) edge := by
  classical
  apply of_hall ndLeft (ndRight.filter _)
  intro t nd sub
  cases t with
  | nil => simp
  | cons root rest =>
    let near := neighbors right (root :: rest) edge
    have many : (root :: rest).length + k ≤ near.length :=
      spare_neighbors spare nd sub root (by simp)
    have lost : (near.filter fun p => decide (p ∈ removed)).length ≤ removed.length :=
      List.Nodup.length_le_of_subset (List.Pairwise.filter _ (ndRight.filter _))
        (fun _ hm => of_decide_eq_true (List.mem_filter.mp hm).2)
    have split := filter_length_partition (fun p => decide (p ∈ removed)) near
    have same : neighbors (without right removed) (root :: rest) edge = without near removed := by
      simp only [without, neighbors, near, List.filter_filter, Bool.and_comm]
    change _ ≤ (neighbors (without right removed) (root :: rest) edge).length
    rw [same]
    change _ + (without near removed).length = _ at split
    omega

end TicTacToe.Matching
