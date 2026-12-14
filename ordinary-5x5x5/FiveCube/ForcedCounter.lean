import FiveCube.CounterDefense

namespace FiveCube.ForcedCounter

open BitboardDefense CounterDefense

/-!
A two-endpoint counter may have a finite set of unsafe first arrivals.
Those arrivals receive explicit ordinary continuations; the remaining moves
use the two permanent endpoint books.  No external response table is assumed.
-/

/-- The incidence check is needed only for the selected first X move. -/
theorem across_safe_at (x o variants : Nat)
    (checked : TicTacToe.Ordinary.noWinAcross
      (TicTacToe.Bitboard.lineMasks 5 3) o x variants = true)
    (p q : Cell) (selected : variants.testBit (idOf p).val = true)
    (legal : Free (put (marks x) p) (marks o) q) :
    ¬HasLine (put (put (marks x) p) q) := by
  have second : TicTacToe.Bitboard.vacant o
      (TicTacToe.Bitboard.put x (idOf p)) (idOf q) = true := by
    apply (CounterDefense.vacant_cell _ _ q).mpr
    refine ⟨legal.2, ?_⟩
    simpa only [marks_put, cell_id] using legal.1
  intro win
  have wrong : TicTacToe.HasLine (@TicTacToe.Bitboard.marks 5 3
      (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x (idOf p)) (idOf q))) := by
    apply (CounterDefense.common_iff _).mpr
    simpa only [marks_put, cell_id] using win
  exact TicTacToe.Ordinary.checked_across_safe
    (n := 5) (d := 3) (a := o) (b := x) (variants := variants)
    (idOf p) (idOf q) checked selected second wrong

/-- After a selected quiet arrival, play the first counter endpoint.  Every
other arrival has its own supplied continuation, which may make a forced
block before returning to another counter state.  The endpoint books are
pure defenses, so their virtual O lines are never used as actual wins. -/
theorem two_endpoint_nonloss (fuel : Nat) (x o : Marks) (a b : Cell)
    (quiet : Cell → Prop)
    (different : a ≠ b) (freeA : Free x o a) (freeB : Free x o b)
    (safeTwo : ∀ p q, Free x o p → quiet p → Free (put x p) o q →
      ¬HasLine (put (put x p) q))
    (counter : HasLine (put (put o a) b))
    (left : SixCube.LocalBook HasLine (put x a) (put o b))
    (right : SixCube.LocalBook HasLine (put x b) (put o a))
    (other : ∀ p, Free x o p → ¬quiet p → ∀ n,
      ¬XWins n false (put x p) o) :
    ¬XWins fuel true x o := by
  classical
  have safe : ¬HasLine x := by
    intro win
    exact (left.to_book.play 0) (line_mono (fun _ => Or.inr) win)
  apply replies_nonloss fuel x o safe
  intro p hp n
  by_cases pa : p = a
  · subst p
    apply LocalDefense.reply_nonloss n _ _ b
    · exact ⟨fun h => h.elim (fun eq => different eq.symm) freeB.1, freeB.2⟩
    · exact left
  by_cases pb : p = b
  · subst p
    apply LocalDefense.reply_nonloss n _ _ a
    · exact ⟨fun h => h.elim different freeA.1, freeA.2⟩
    · exact right
  by_cases selected : quiet p
  · have legalA : Free (put x p) o a :=
      ⟨fun h => h.elim (fun eq => pa eq.symm) freeA.1, freeA.2⟩
    have safeP : ¬HasLine (put x p) := by
      intro win
      exact safeTwo p a hp selected legalA (line_mono (fun _ => Or.inr) win)
    apply reply_nonloss n _ _ a safeP legalA
    intro k
    apply replies_nonloss k _ _ safeP
    intro q hq r
    have freeQ : Free (put x p) o q := ⟨hq.1, fun old => hq.2 (Or.inr old)⟩
    have safeQ := safeTwo p q hp selected freeQ
    by_cases qb : q = b
    · subst q
      have freeP : Free (put x b) (put o a) p :=
        ⟨fun h => h.elim pb hp.1, fun h => h.elim pa hp.2⟩
      intro win
      by_cases already : HasLine (put o a)
      · cases r with
        | zero => exact safeQ win
        | succ r => exact win.elim safeQ (fun h => h.1 already)
      · apply LocalDefense.book_nonloss (r + 1) _ _ right
        apply Or.inr
        refine ⟨already, p, freeP, ?_⟩
        simpa only [put_comm x p b] using win
    · have legalB : Free (put (put x p) q) (put o a) b := by
        refine ⟨?_, ?_⟩
        · intro h
          rcases h with eq | eq | old
          · exact qb eq.symm
          · exact pb eq.symm
          · exact freeB.1 old
        · intro h
          exact h.elim (fun eq => different eq.symm) freeB.2
      exact reply_nonloss r _ _ b safeQ legalB (fun k => after_win k _ _ safeQ counter)
  · exact other p hp selected n

end FiveCube.ForcedCounter
