module

public import TicTacToe.«3D».Misere.Three.Replay

/-! Matching replies for residual misère positions. -/

@[expose] public section

namespace CubicMisere.Replay

open TicTacToe.Bitboard (bit contains mask)
open TicTacToe.LocalFamilies (Win)
open TicTacToe.Ordinary (contains_bits)

abbrev Mates (size : Nat) := Fin size → Option (Fin size)

def targetCells (size target : Nat) : List (Fin size) :=
  (List.finRange size).filter fun i => target.testBit i.val

private theorem mem_targetCells {p : Fin size} {target : Nat} :
    p ∈ targetCells size target ↔ target.testBit p.val = true := by
  simp [targetCells]

def matchingCell (P : Position) (mate : Mates P.size) (p : Fin P.size) : Bool :=
  match mate p with
  | none => P.first.contains (bit p)
  | some q => q != p && mate q == some p

def matchingTarget (P : Position) (mate : Mates P.size) (t : Nat) : Bool :=
  let cells := targetCells P.size t
  (cells.any fun p =>
    match mate p with
    | none => true
    | some q => t.testBit q.val) ||
    TicTacToe.Bitboard.hasLine P.first (mask (cells.filterMap mate))

/-- A safe first move has a mate. A second-player target either crosses a pair, needs an
    unpaired cell, or reflects to a set containing a first-player target. -/
def checkMatching (P : Position) (mate : Mates P.size) : Bool :=
  (List.finRange P.size).all (matchingCell P mate) && P.second.all (matchingTarget P mate)

private theorem matchedSafe {P : Position} {mate : Mates P.size}
    (targets : P.second.all (matchingTarget P mate) = true)
    (symmetric : ∀ p q, mate p = some q → mate q = some p)
    {xs : List (Fin P.size)}
    (separate : ∀ p q, mate p = some q → p ∈ xs → q ∉ xs)
    (safe : ¬ Win P.first (· ∈ xs)) : ¬ Win P.second (· ∈ xs.filterMap mate) := by
  rintro ⟨t, ht, covered⟩
  have image (p : Fin P.size) (on : t.testBit p.val = true) :
      ∃ q, q ∈ xs ∧ mate q = some p ∧ mate p = some q := by
    obtain ⟨q, hq, eq⟩ := List.mem_filterMap.mp (covered p on)
    exact ⟨q, hq, eq, symmetric q p eq⟩
  have proof := List.all_eq_true.mp targets t ht
  unfold matchingTarget at proof
  rcases Bool.or_eq_true_iff.mp proof with excluded | lined
  · obtain ⟨p, hp, found⟩ := List.any_eq_true.mp excluded
    obtain ⟨q, hq, qp, pq⟩ := image p (mem_targetCells.mp hp)
    simp only [pq] at found
    obtain ⟨r, hr, _, qr⟩ := image q found
    have eq : p = r := Option.some.inj (qp.symm.trans qr)
    exact separate q p qp hq (eq ▸ hr)
  · obtain ⟨u, hu, contained⟩ := List.any_eq_true.mp lined
    apply safe
    refine ⟨u, hu, fun i hi => ?_⟩
    have hit := contains_bits.mp contained i.val hi
    obtain ⟨j, hj, eq⟩ := (TicTacToe.Bitboard.mask_bit ..).mp hit
    obtain ⟨p, hp, pj⟩ := List.mem_filterMap.mp hj
    obtain ⟨q, hq, _, pq⟩ := image p (mem_targetCells.mp hp)
    exact (Fin.ext eq : j = i) ▸ (Option.some.inj (pq.symm.trans pj) ▸ hq)

theorem checkedMatching (P : Position) (mate : Mates P.size)
    (checked : checkMatching P mate = true) : Certified P := by
  classical
  intro a b board
  obtain ⟨pairs, targets⟩ := Bool.and_eq_true_iff.mp checked
  have paired (p q : Fin P.size) (eq : mate p = some q) :
      q ≠ p ∧ mate q = some p := by
    have check := List.all_eq_true.mp pairs p (List.mem_finRange _)
    simpa [matchingCell, eq, Bool.and_eq_true] using check
  have symmetric (p q : Fin P.size) (eq : mate p = some q) : mate q = some p :=
    (paired p q eq).2
  let xMarks := place a board.cell
  let yMarks := place b board.cell
  have bSafe (xs : List (Fin P.size)) (separate : ∀ p q, mate p = some q → p ∈ xs → q ∉ xs)
      (safe : ¬ hasLine (xMarks xs)) : ¬ hasLine (yMarks (xs.filterMap mate)) := by
    intro h
    exact matchedSafe targets symmetric separate (fun line => safe (board.firstLine _ line))
      (board.secondLine _ h)
  have play (rest : List (Fin P.size)) :
      ∀ xs : List (Fin P.size), (∀ p, p ∉ xs → p ∈ rest) →
        (∀ p q, mate p = some q → p ∈ xs → q ∉ xs) →
        ¬ hasLine (xMarks xs) → Outcome false (xMarks xs) (yMarks (xs.filterMap mate)) := by
    induction hn : rest.length using Nat.strongRecOn generalizing rest with
    | ind n ih =>
      intro xs available separate safe
      apply Outcome.lose (spaceRemains safe (bSafe xs separate safe))
      intro point vacant safeMove
      by_cases represented : ∃ p, board.cell p = point
      · obtain ⟨p, rfl⟩ := represented
        have fresh : p ∉ xs := fun h => vacant.1 (.inr ⟨p, rfl, h⟩)
        have freshB : p ∉ xs.filterMap mate := fun h => vacant.2 (.inr ⟨p, rfl, h⟩)
        have nextSafe : ¬ hasLine (xMarks (p :: xs)) := by
          simpa only [xMarks, place_cons] using safeMove
        cases response : mate p with
        | none =>
          have check := List.all_eq_true.mp pairs p (List.mem_finRange _)
          simp only [matchingCell, response, List.contains_iff_mem] at check
          have line : Win P.first (· ∈ p :: xs) := by
            refine ⟨bit p, check, fun i hi => List.mem_cons.mpr (Or.inl ?_)⟩
            have same : p.val = i.val := by
              simpa only [bit, Nat.testBit_two_pow, decide_eq_true_eq] using hi
            exact (Fin.ext same).symm
          exact False.elim (nextSafe (board.firstLine _ line))
        | some q =>
          obtain ⟨different, reverse⟩ := paired p q response
          have freshQ : q ∉ xs := fun h => freshB (List.mem_filterMap.mpr ⟨q, h, reverse⟩)
          have freshQB : q ∉ xs.filterMap mate := by
            intro h
            obtain ⟨i, hi, eq⟩ := List.mem_filterMap.mp h
            exact fresh (Option.some.inj (reverse.symm.trans (symmetric i q eq)) ▸ hi)
          have availableQ : free (yMarks (xs.filterMap mate))
              (insert (xMarks xs) (board.cell p)) (board.cell q) := by
            constructor
            · rintro (h | ⟨i, eq, hi⟩)
              · exact (board.vacant q).2 h
              · exact freshQB (board.injective eq ▸ hi)
            · rintro (eq | h | ⟨i, eq, hi⟩)
              · exact different (board.injective eq)
              · exact (board.vacant q).1 h
              · exact freshQ (board.injective eq ▸ hi)
          have nextSeparate (i j : Fin P.size) (eq : mate i = some j)
              (hi : i ∈ p :: xs) : j ∉ p :: xs := by
            intro hj
            rcases List.mem_cons.mp hi with currentI | oldI <;>
              rcases List.mem_cons.mp hj with currentJ | oldJ
            · subst i
              subst j
              exact different (Option.some.inj (response.symm.trans eq))
            · subst i
              exact freshQ (Option.some.inj (eq.symm.trans response) ▸ oldJ)
            · subst j
              have same : i = q := Option.some.inj ((symmetric i p eq).symm.trans response)
              exact freshQ (same ▸ oldI)
            · exact separate i j eq oldI oldJ
          have nextReply : (p :: xs).filterMap mate = q :: xs.filterMap mate := by
            simp [response]
          apply Outcome.win (board.cell q) availableQ
          · simpa only [yMarks, nextReply, place_cons] using bSafe (p :: xs) nextSeparate nextSafe
          · have inRest := available p fresh
            have smaller : (rest.erase p).length < n := by
              rw [List.length_erase_of_mem inRest, hn]
              have pos := List.length_pos_of_mem inRest
              omega
            have tail := ih _ smaller (rest.erase p) rfl (p :: xs)
              (fun i absent => (List.mem_erase_of_ne (fun eq => absent (List.mem_cons.mpr (.inl eq)))).mpr
                (available i (fun h => absent (List.mem_cons.mpr (.inr h))))) nextSeparate nextSafe
            simpa only [xMarks, yMarks, nextReply, place_cons] using tail
      · have bad := board.omitted point ⟨fun h => vacant.1 (.inl h), fun h => vacant.2 (.inl h)⟩
          (fun p eq => represented ⟨p, eq⟩)
        exact False.elim (safeMove (line_mono (fun _ h => h.elim Or.inl (fun old => .inr (.inl old))) bad))
  have startSafe : ¬ hasLine (xMarks []) := by simpa [xMarks, place_nil] using board.firstSafe
  simpa [xMarks, yMarks, place_nil] using play (List.finRange P.size) []
    (fun p _ => List.mem_finRange p) (by simp) startSafe

end CubicMisere.Replay
