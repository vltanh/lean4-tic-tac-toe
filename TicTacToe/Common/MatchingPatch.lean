module

public import TicTacToe.Common.Matching

/-! A reserve matching certificate, recorded as edits to a shared matching. -/

@[expose] public section

namespace TicTacToe.Matching

abbrev Patch (size : Nat) := List (Nat × Fin size)

def baselineCheck (count : Nat) (base : Nat → Fin size) (inverse : Fin size → Nat)
    (allowed : Fin size → Bool) (edge : Nat → Fin size → Bool) : Bool :=
  (List.range count).all fun i =>
    let p := base i
    allowed p && edge i p && inverse p == i

def patched (base : Nat → Fin size) (edits : Patch size) (i : Nat) : Fin size :=
  match edits.find? (fun e => e.1 == i) with
  | some e => e.2
  | none => base i

def patchCheck (count spare root : Nat) (inverse : Fin size → Nat)
    (allowed : Fin size → Bool) (edge : Nat → Fin size → Bool) (edits : Patch size) : Bool :=
  (edits.all fun (i, p) =>
    allowed p && edge (if i < count then i else root) p &&
      (count ≤ inverse p || edits.any fun e => e.1 == inverse p)) &&
    decide (edits.map Prod.snd).Nodup &&
    (List.range' count spare).all fun i => edits.any fun e => e.1 == i

theorem assignment_of_patch {count spare root size : Nat}
    (base : Nat → Fin size) (inverse : Fin size → Nat)
    (allowed : Fin size → Bool) (edge : Nat → Fin size → Bool) (edits : Patch size)
    (baseline : baselineCheck count base inverse allowed edge = true)
    (checked : patchCheck count spare root inverse allowed edge edits = true) :
    Assignment ((List.finRange count).map Sum.inl ++ (List.finRange spare).map Sum.inr)
      ((List.finRange size).filter allowed)
      (fun i p => edge (i.elim Fin.val (fun _ => root)) p = true) := by
  let key (i : Fin count ⊕ Fin spare) := i.elim Fin.val (fun j => count + j.val)
  have key_inj : Function.Injective key := by
    intro i j h
    cases i with
    | inl p =>
      cases j with
      | inl q => exact congrArg Sum.inl (Fin.ext h)
      | inr q =>
        have lt := p.isLt
        change p.val = count + q.val at h
        omega
    | inr p =>
      cases j with
      | inl q =>
        have lt := q.isLt
        change count + p.val = q.val at h
        omega
      | inr q =>
        apply congrArg Sum.inr
        apply Fin.ext
        exact Nat.add_left_cancel h
  have goodBase (i : Nat) (hi : i < count) :
      allowed (base i) = true ∧ edge i (base i) = true ∧ inverse (base i) = i := by
    have eq := List.all_eq_true.mp baseline i (List.mem_range.mpr hi)
    simpa [Bool.and_eq_true_iff, and_assoc] using eq
  simp only [patchCheck, Bool.and_eq_true_iff, decide_eq_true_eq] at checked
  obtain ⟨⟨rules, unique⟩, total⟩ := checked
  have find_member (i : Nat) (e : Nat × Fin size)
      (h : edits.find? (fun e => e.1 == i) = some e) : e ∈ edits ∧ e.1 = i :=
    ⟨List.mem_of_find?_eq_some h,
      beq_iff_eq.mp (List.find?_some (p := fun v : Nat × Fin size => v.1 == i) h)⟩
  have no_edit (i : Nat) (h : edits.find? (fun e => e.1 == i) = none) :
      ∀ e ∈ edits, e.1 ≠ i := by
    intro e he eq
    have n := List.find?_eq_none.mp h e he
    simp [eq] at n
  have unchanged (i : Fin count ⊕ Fin spare)
      (h : edits.find? (fun e => e.1 == key i) = none) : key i < count := by
    cases i with
    | inl p => exact p.isLt
    | inr p =>
      have member : key (.inr p) ∈ List.range' count spare :=
        List.mem_range'_1.mpr ⟨Nat.le_add_right .., Nat.add_lt_add_left p.isLt _⟩
      obtain ⟨e, he, hkey⟩ := List.any_eq_true.mp (List.all_eq_true.mp total _ member)
      exact False.elim (no_edit _ h e he (beq_iff_eq.mp hkey))
  have no_collision (i : Fin count ⊕ Fin spare)
      (hi : edits.find? (fun e => e.1 == key i) = none)
      (e : Nat × Fin size) (he : e ∈ edits) (eq : e.2 = base (key i)) : False := by
    have lt := unchanged i hi
    have changed := (Bool.and_eq_true_iff.mp (List.all_eq_true.mp rules e he)).2
    rw [eq, (goodBase _ lt).2.2] at changed
    rcases Bool.or_eq_true_iff.mp changed with impossible | affected
    · exact (Nat.not_le.mpr lt) (of_decide_eq_true impossible)
    · obtain ⟨f, hf, keyF⟩ := List.any_eq_true.mp affected
      exact no_edit _ hi f hf (beq_iff_eq.mp keyF)
  have p_inj : Function.Injective fun i : Fin count ⊕ Fin spare => patched base edits (key i) := by
    intro i j eq
    apply key_inj
    unfold patched at eq
    cases ei : edits.find? (fun e => e.1 == key i) with
    | none =>
      cases ej : edits.find? (fun e => e.1 == key j) with
      | none =>
        simp only [ei, ej] at eq
        have same := congrArg inverse eq
        simpa [(goodBase _ (unchanged _ ei)).2.2, (goodBase _ (unchanged _ ej)).2.2] using same
      | some e =>
        simp only [ei, ej] at eq
        exact False.elim (no_collision i ei e (find_member _ e ej).1 eq.symm)
    | some e =>
      obtain ⟨he, ekey⟩ := find_member _ e ei
      cases ej : edits.find? (fun e => e.1 == key j) with
      | none =>
        simp only [ei, ej] at eq
        exact False.elim (no_collision j ej e he eq)
      | some f =>
        simp only [ei, ej] at eq
        obtain ⟨hf, fkey⟩ := find_member _ f ej
        have same : e = f := by
          obtain ⟨a, ha, rfl⟩ := List.mem_iff_getElem.mp he
          obtain ⟨b, hb, rfl⟩ := List.mem_iff_getElem.mp hf
          have indices := unique.eq_of_getElem_eq (i := a) (j := b)
            (by simpa using ha) (by simpa using hb) (by simpa using eq)
          subst b
          rfl
        exact ekey.symm.trans (same ▸ fkey)
  refine ⟨fun i => patched base edits (key i.val), ?_, ?_⟩
  · intro i j eq
    exact Subtype.ext (p_inj eq)
  · intro i
    have label : (if key i.val < count then key i.val else root) =
        i.val.elim Fin.val (fun _ => root) := by
      obtain ⟨i, _⟩ := i
      cases i with
      | inl p => simp [key, p.isLt]
      | inr p => simp [key, Nat.not_lt.mpr (Nat.le_add_right count p.val)]
    change patched base edits (key i.val) ∈ _ ∧
      edge (i.val.elim Fin.val (fun _ => root)) (patched base edits (key i.val)) = true
    cases e : edits.find? (fun e => e.1 == key i.val) with
    | none =>
      have small := unchanged i.val e
      have good := goodBase _ small
      simp only [patched, e, ← label, ite_eq_left small]
      exact ⟨List.mem_filter.mpr ⟨List.mem_finRange _, good.1⟩, good.2.1⟩
    | some t =>
      obtain ⟨ht, htKey⟩ := find_member _ t e
      have rule := List.all_eq_true.mp rules t ht
      obtain ⟨allow, adj⟩ := Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp rule).1
      rw [htKey, label] at adj
      simp only [patched, e]
      exact ⟨List.mem_filter.mpr ⟨List.mem_finRange _, allow⟩, adj⟩

end TicTacToe.Matching
