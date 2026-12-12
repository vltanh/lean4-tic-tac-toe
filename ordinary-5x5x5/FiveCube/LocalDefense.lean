import FiveCube.Board
import TicTacToe.Common.GuardEmbedding

namespace FiveCube.LocalDefense

/-! Connect the repository's generic local defenses to the five-cube ordinary
winning predicate. A proved local book remains an explicit hypothesis; no
external certificate file or source census is assumed to have a Lean proof. -/

theorem survives_nonloss (rounds fuel : Nat) (x o : Marks)
    (enough : fuel ≤ 2 * rounds)
    (defense : SixCube.survives HasLine rounds x o) :
    ¬XWins fuel true x o := by
  induction rounds generalizing fuel x o with
  | zero =>
    have zero : fuel = 0 := by omega
    subst fuel
    exact defense
  | succ rounds ih =>
    cases fuel with
    | zero => exact defense.1
    | succ fuel =>
      intro win
      rcases win with immediate | ⟨_, p, hp, after⟩
      · exact defense.1 immediate
      obtain ⟨safe, reply, allowed, next⟩ := defense.2 p hp
      cases fuel with
      | zero => exact safe after
      | succ fuel =>
        rcases after with immediate | ⟨_, live, every⟩
        · exact safe immediate
        cases reply with
        | none =>
          obtain ⟨q, hq⟩ := live
          exact allowed q hq
        | some q =>
          exact ih fuel (put x p) (put o q) (by omega) next (every q allowed)

/-- A Lean-proved local book prevents an ordinary X win at every horizon. -/
theorem book_nonloss (fuel : Nat) (x o : Marks)
    (book : SixCube.LocalBook HasLine x o) :
    ¬XWins fuel true x o :=
  survives_nonloss fuel fuel x o (by omega) (book.to_book.play fuel)

/-- A legal O move into a proved book also gives an ordinary nonloss before
that reply. No reachability or external source theorem is implicit. -/
theorem reply_nonloss (fuel : Nat) (x o : Marks) (q : Cell)
    (legal : Free x o q) (book : SixCube.LocalBook HasLine x (put o q)) :
    ¬XWins fuel false x o := by
  have safe : ¬HasLine x := book.to_book.play 0
  cases fuel with
  | zero => exact safe
  | succ fuel =>
    rintro (immediate | ⟨_, _, every⟩)
    · exact safe immediate
    · exact book_nonloss fuel x (put o q) book (every q legal)

end FiveCube.LocalDefense
