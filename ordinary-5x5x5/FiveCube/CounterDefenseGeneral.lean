import FiveCube.CounterDefense

namespace FiveCube.CounterDefense

/-!
A two-completion counter with repeated common replies.  This file proves only a
generic implication from two Lean LocalBooks.  It imports no external archive
and asserts no concrete source certificate or bounded handoff round.
-/

set_option maxHeartbeats 0

private theorem completion_safe {x o : Marks}
    (book : SixCube.LocalBook HasLine x o) : ¬HasLine x :=
  book.to_book.play 0

private theorem completion_after_safe {x o : Marks}
    (book : SixCube.LocalBook HasLine x o) (p : Cell) (hp : Free x o p) :
    ¬HasLine (put x p) :=
  ((book.to_book.play 1).2 p hp).1

/-- Normalize a local pass to an actual legal reply when any cell remains.
The child is still a LocalBook, using the existing extra-O-mark invariant. -/
private theorem completion_step {x o : Marks}
    (book : SixCube.LocalBook HasLine x o) (p : Cell) (hp : Free x o p) :
    ∃ r : Option Cell, SixCube.legal (put x p) o r ∧
      SixCube.LocalBook HasLine (put x p) (SixCube.record o r) := by
  classical
  let G := SixCube.LocalBook.guard HasLine
  have ready : G.holds x o := ⟨o, fun _ => id, book⟩
  obtain ⟨r, allowed, child⟩ := G.step ready p hp
  cases r with
  | some q =>
    exact ⟨some q, allowed q rfl, .leaf G child⟩
  | none =>
    by_cases live : ∃ q, Free (put x p) o q
    · obtain ⟨q, hq⟩ := live
      refine ⟨some q, hq, .leaf G ?_⟩
      exact G.extra child (fun _ old => Or.inr old)
    · exact ⟨none, fun q hq => live ⟨q, hq⟩, .leaf G child⟩

private theorem completion_swap_free (x o : Marks) (a b q : Cell)
    (h : Free (put x a) (put o b) q) :
    Free (put x b) (put o a) q := by
  refine ⟨?_, ?_⟩
  · intro marked
    exact marked.elim (fun eq => h.2 (Or.inl eq)) (fun old => h.1 (Or.inr old))
  · intro marked
    exact marked.elim (fun eq => h.1 (Or.inl eq)) (fun old => h.2 (Or.inr old))

private theorem completion_full_nonloss (fuel : Nat) (x o : Marks)
    (safe : ¬HasLine x) (full : ∀ q, ¬Free x o q) :
    ¬XWins fuel false x o := by
  cases fuel with
  | zero => exact safe
  | succ n =>
    rintro (immediate | ⟨_, ⟨q, hq⟩, _⟩)
    · exact safe immediate
    · exact full q hq

/-- Two pure virtual completions and a real two-cell O counter suffice for
ordinary nonloss.  Equal preview replies are made immediately and restore the
invariant; unequal replies imply that the counter cannot be declined by an X
win.  There is no safeTwo hypothesis and no uniform handoff-round assertion. -/
theorem two_endpoint_nonloss_of_books :
    ∀ (fuel : Nat) (x o : Marks) (a b : Cell),
      a ≠ b → Free x o a → Free x o b →
      HasLine (put (put o a) b) →
      SixCube.LocalBook HasLine (put x a) (put o b) →
      SixCube.LocalBook HasLine (put x b) (put o a) →
      ¬XWins fuel true x o := by
  classical
  intro fuel
  induction fuel using Nat.strong_induction_on with
  | h fuel ih =>
    intro x o a b different freeA freeB counter left right
    have safe : ¬HasLine x := by
      intro win
      exact completion_safe left (line_mono (fun _ old => Or.inr old) win)
    cases fuel with
    | zero => exact safe
    | succ n =>
      intro win
      rcases win with immediate | ⟨_, p, hp, after⟩
      · exact safe immediate
      by_cases pa : p = a
      · subst p
        have legalB : Free (put x a) o b :=
          ⟨fun h => h.elim (fun eq => different eq.symm) freeB.1, freeB.2⟩
        exact LocalDefense.reply_nonloss n _ _ b legalB left after
      by_cases pb : p = b
      · subst p
        have legalA : Free (put x b) o a :=
          ⟨fun h => h.elim different freeA.1, freeA.2⟩
        exact LocalDefense.reply_nonloss n _ _ a legalA right after
      have freePL : Free (put x a) (put o b) p :=
        ⟨fun h => h.elim pa hp.1, fun h => h.elim pb hp.2⟩
      have freePR : Free (put x b) (put o a) p :=
        ⟨fun h => h.elim pb hp.1, fun h => h.elim pa hp.2⟩
      obtain ⟨rL, legalL, childL⟩ := completion_step left p freePL
      obtain ⟨rR, legalR, childR⟩ := completion_step right p freePR
      rw [put_comm x a p] at legalL childL
      rw [put_comm x b p] at legalR childR
      have safeP : ¬HasLine (put x p) := by
        intro immediate
        exact completion_safe childL (line_mono (fun _ old => Or.inr old) immediate)
      have freeAP : Free (put x p) o a :=
        ⟨fun h => h.elim (fun eq => pa eq.symm) freeA.1, freeA.2⟩
      have freeBP : Free (put x p) o b :=
        ⟨fun h => h.elim (fun eq => pb eq.symm) freeB.1, freeB.2⟩
      cases rL with
      | none =>
        change (∀ q, ¬Free (put (put x p) a) (put o b) q) at legalL
        change SixCube.LocalBook HasLine (put (put x p) a) (put o b) at childL
        have defend : ¬XWins n false (put x p) o := by
          apply reply_nonloss n _ _ b safeP freeBP
          intro k
          apply replies_nonloss k _ _ safeP
          intro t ht r
          by_cases ta : t = a
          · subst t
            exact completion_full_nonloss r _ _ (completion_safe childL) legalL
          · exact False.elim (legalL t
              ⟨fun h => h.elim ta ht.1, ht.2⟩)
        exact defend after
      | some qL =>
        change Free (put (put x p) a) (put o b) qL at legalL
        change SixCube.LocalBook HasLine (put (put x p) a)
          (put (put o b) qL) at childL
        cases rR with
        | none =>
          change (∀ q, ¬Free (put (put x p) b) (put o a) q) at legalR
          exact legalR qL (completion_swap_free (put x p) o a b qL legalL)
        | some qR =>
          change Free (put (put x p) b) (put o a) qR at legalR
          change SixCube.LocalBook HasLine (put (put x p) b)
            (put (put o a) qR) at childR
          by_cases same : qL = qR
          · subst qR
            have legalQ : Free (put x p) o qL :=
              ⟨fun old => legalL.1 (Or.inr old), fun old => legalL.2 (Or.inr old)⟩
            have nextA : Free (put x p) (put o qL) a := by
              refine ⟨freeAP.1, ?_⟩
              intro marked
              exact marked.elim (fun eq => legalL.1 (Or.inl eq.symm)) freeA.2
            have nextB : Free (put x p) (put o qL) b := by
              refine ⟨freeBP.1, ?_⟩
              intro marked
              exact marked.elim (fun eq => legalL.2 (Or.inl eq.symm)) freeB.2
            have nextCounter : HasLine (put (put (put o qL) a) b) := by
              apply line_mono (y := put (put (put o qL) a) b) ?_ counter
              intro u marked
              rcases marked with atB | atA | old
              · exact Or.inl atB
              · exact Or.inr (Or.inl atA)
              · exact Or.inr (Or.inr (Or.inr old))
            rw [put_comm o b qL] at childL
            rw [put_comm o a qL] at childR
            cases n with
            | zero => exact safeP after
            | succ k =>
              rcases after with immediate | ⟨_, _, every⟩
              · exact safeP immediate
              · exact ih k (by omega) (put x p) (put o qL) a b
                  different nextA nextB nextCounter childL childR (every qL legalQ)
          · have safeNext : ∀ t, Free (put x p) o t →
                ¬HasLine (put (put x p) t) := by
              intro t ht immediate
              by_cases ta : t = a
              · subst t
                exact completion_safe childL immediate
              by_cases tb : t = b
              · subst t
                exact completion_safe childR immediate
              have forcedL : t = qL := by
                by_cases other : t = qL
                · exact other
                · have available : Free (put (put x p) a) (put (put o b) qL) t :=
                    ⟨fun h => h.elim ta ht.1,
                     fun h => h.elim other (fun old => old.elim tb ht.2)⟩
                  exact False.elim (completion_after_safe childL t available
                    (line_mono
                      (fun _ marked => marked.elim Or.inl (fun old => Or.inr (Or.inr old)))
                      immediate))
              have forcedR : t = qR := by
                by_cases other : t = qR
                · exact other
                · have available : Free (put (put x p) b) (put (put o a) qR) t :=
                    ⟨fun h => h.elim tb ht.1,
                     fun h => h.elim other (fun old => old.elim ta ht.2)⟩
                  exact False.elim (completion_after_safe childR t available
                    (line_mono
                      (fun _ marked => marked.elim Or.inl (fun old => Or.inr (Or.inr old)))
                      immediate))
              exact same (forcedL.symm.trans forcedR)
            have defend : ¬XWins n false (put x p) o := by
              apply reply_nonloss n _ _ b safeP freeBP
              intro k
              apply replies_nonloss k _ _ safeP
              intro t ht r
              have freeT : Free (put x p) o t :=
                ⟨ht.1, fun old => ht.2 (Or.inr old)⟩
              have safeT := safeNext t freeT
              by_cases ta : t = a
              · subst t
                exact LocalDefense.reply_nonloss r _ _ qL legalL childL
              · have legalA : Free (put (put x p) t) (put o b) a :=
                  ⟨fun h => h.elim (fun eq => ta eq.symm) freeAP.1,
                   fun h => h.elim different freeA.2⟩
                have won : HasLine (put (put o b) a) := by
                  simpa only [put_comm o a b] using counter
                exact reply_nonloss r _ _ a safeT legalA
                  (fun k => after_win k _ _ safeT won)
            exact defend after

end FiveCube.CounterDefense
