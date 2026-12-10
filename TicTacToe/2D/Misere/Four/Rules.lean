module

public import TicTacToe.Common.MisereBook

/-! The four-by-four misère certificate uses row-major bit masks. -/

@[expose] public section

namespace TicTacToe.FourSquare

open Misere (Nonloss successors follow coversReplies)

def targets : List Nat := [15, 240, 3840, 61440, 4369, 8738, 17476, 34952, 33825, 4680]

private theorem geometry : Bitboard.lineMasks 4 2 = targets := by
  decide +kernel

theorem node {a b : Nat} (replies : successors 16)
    (checked : coversReplies targets (List.finRange 16) a b replies = true)
    (next : follow 4 2 a b replies) : Nonloss 4 2 a b :=
  Misere.play_node (n := 4) (d := 2) (by decide) replies (geometry.symm ▸ checked) next

end TicTacToe.FourSquare
