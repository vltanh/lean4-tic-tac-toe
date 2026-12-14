import FiveCube.CounterDefense

namespace FiveCube.CounterDefense

/-- A one-hole O counter is enough when its forced X endpoint has a pure
local book.  The extra safety check handles the one cell occupied by the
book's O reply, which the virtual book cannot itself test as an X move. -/
theorem one_endpoint_nonloss_of_book (fuel : Nat) (x o : Marks) (a q : Cell)
    (freeA : Free x o a)
    (freeQ : Free (put x a) o q)
    (counter : HasLine (put o a))
    (safeQ : ¬HasLine (put x q))
    (book : SixCube.LocalBook HasLine (put x a) (put o q)) :
    ¬XWins fuel true x o := by
  have safe : ¬HasLine x := by
    intro win
    exact (book.to_book.play 0)
      (line_mono (fun _ marked => Or.inr marked) win)
  apply replies_nonloss fuel x o safe
  intro p hp n
  by_cases pa : p = a
  · subst p
    exact LocalDefense.reply_nonloss n _ _ q freeQ book
  have legalA : Free (put x p) o a :=
    ⟨fun h => h.elim (fun eq => pa eq.symm) freeA.1, freeA.2⟩
  have safeP : ¬HasLine (put x p) := by
    by_cases pq : p = q
    · simpa only [pq] using safeQ
    have virtualFree : Free (put x a) (put o q) p :=
      ⟨fun h => h.elim pa hp.1, fun h => h.elim pq hp.2⟩
    have virtualSafe : ¬HasLine (put (put x a) p) :=
      ((book.to_book.play 1).2 p virtualFree).1
    intro win
    apply virtualSafe
    apply line_mono (x := put x p) (y := put (put x a) p) _ win
    intro u marked
    exact marked.elim Or.inl (fun old => Or.inr (Or.inr old))
  apply reply_nonloss n _ _ a safeP legalA
  intro k
  exact after_win k _ _ safeP counter

/-- The ordinary geometric predicate agrees with the existing finite bitboard
checker.  This helper only reflects a kernel-checked Boolean equation. -/
theorem no_line_of_bitboard_check (m : Nat)
    (checked : TicTacToe.Bitboard.hasLine
      (TicTacToe.Bitboard.lineMasks 5 3) m = false) :
    ¬HasLine (BitboardDefense.marks m) := by
  intro win
  have wrong : TicTacToe.Bitboard.hasLine
      (TicTacToe.Bitboard.lineMasks 5 3) m = true :=
    (TicTacToe.Bitboard.hasLine_iff m).mpr ((common_iff m).mpr win)
  rw [checked] at wrong
  cases wrong

end FiveCube.CounterDefense
