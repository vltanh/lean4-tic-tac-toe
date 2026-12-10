module

public import TicTacToe.«3D».Misere.Three.Replay

/-! A reply row can refer directly to proved child positions. -/

@[expose] public section

namespace CubicMisere.Replay

structure ProvedReply (size : Nat) where
  move : Fin size
  response : Reply size
  child : Certified response.child

def ProvedReply.ofChild (move play : Fin size) (keep : List (Fin size))
    (child : Position) (aligned : keep.length = child.size) (proved : Certified child) :
    ProvedReply size where
  move := move
  response := ⟨play, keep, child.first, child.second⟩
  child := by
    cases child
    cases aligned
    exact proved

def checkReplies (P : Position) (replies : List (ProvedReply P.size)) : Bool :=
  (List.finRange P.size).all fun p =>
    TicTacToe.Bitboard.hasLine P.first (TicTacToe.Bitboard.bit p) ||
      (replies.find? (fun r => r.move == p)).any (fun r => r.response.check (P := P) p)

theorem checkedReplies (P : Position) (replies : List (ProvedReply P.size))
    (checked : checkReplies P replies = true) : Certified P := by
  apply certify P
  intro p
  have response := List.all_eq_true.mp checked p (List.mem_finRange p)
  rcases Bool.or_eq_true_iff.mp response with lost | found
  · exact .inl lost
  · cases chosen : replies.find? (fun r => r.move == p) with
    | none => simp [chosen] at found
    | some reply =>
      exact .inr ⟨reply.response, by simpa only [chosen, Option.any_some] using found, reply.child⟩

end CubicMisere.Replay
