module

public import TicTacToe.Common.OrdinaryNode
public import TicTacToe.Common.OrdinarySymmetry

/-! Interpret the Qubic certificate on the geometric four-cube. -/

@[expose] public section

namespace TicTacToe.Qubic

open Bitboard (hasLine lineMasks put vacant)
open Ordinary (MaskWin Symmetry coversOrdinary image linkProofs noReplyWin)

abbrev Point := Fin 64

abbrev Winning := MaskWin 4 3

private theorem width_pos : 0 < 4 := by decide

def targets : List Nat := [
  0xf, 0xf0, 0xf00, 0xf000, 0x1111, 0x2222,
  0x4444, 0x8888, 0x8421, 0x1248, 0xf0000, 0xf00000,
  0xf000000, 0xf0000000, 0x11110000, 0x22220000, 0x44440000, 0x88880000,
  0x84210000, 0x12480000, 0xf00000000, 0xf000000000, 0xf0000000000, 0xf00000000000,
  0x111100000000, 0x222200000000, 0x444400000000, 0x888800000000, 0x842100000000, 0x124800000000,
  0xf000000000000, 0xf0000000000000, 0xf00000000000000, 0xf000000000000000, 0x1111000000000000, 0x2222000000000000,
  0x4444000000000000, 0x8888000000000000, 0x8421000000000000, 0x1248000000000000, 0x1000100010001, 0x2000200020002,
  0x4000400040004, 0x8000800080008, 0x8000400020001, 0x1000200040008, 0x10001000100010, 0x20002000200020,
  0x40004000400040, 0x80008000800080, 0x80004000200010, 0x10002000400080, 0x100010001000100, 0x200020002000200,
  0x400040004000400, 0x800080008000800, 0x800040002000100, 0x100020004000800, 0x1000100010001000, 0x2000200020002000,
  0x4000400040004000, 0x8000800080008000, 0x8000400020001000, 0x1000200040008000, 0x1000010000100001, 0x2000020000200002,
  0x4000040000400004, 0x8000080000800008, 0x8000040000200001, 0x1000020000400008, 0x1001001001000, 0x2002002002000,
  0x4004004004000, 0x8008008008000, 0x8004002001000, 0x1002004008000
]

theorem target_geometry : lineMasks 4 3 = targets := by
  decide +kernel

theorem move_wins {a b k : Nat} (p : Point)
    (valid : vacant a b p = true) (complete : hasLine targets (put a p) = true) :
    Winning (k + 1) a b :=
  Ordinary.play_win (n := 4) (d := 3) width_pos p valid (target_geometry.symm ▸ complete)

theorem move_forks {a b k : Nat} (p q r : Point) (different : q ≠ r)
    (valid : vacant a b p = true) (qFree : vacant (put a p) b q = true)
    (rFree : vacant (put a p) b r = true) (safe : noReplyWin targets (put a p) b = true)
    (winQ : hasLine targets (put (put a p) q) = true)
    (winR : hasLine targets (put (put a p) r) = true) :
    Winning (k + 2) a b :=
  Ordinary.play_fork_safe (n := 4) (d := 3) width_pos p q r different valid qFree rFree
    (fun s => Ordinary.checked_reply_safe s (target_geometry.symm ▸ safe))
    (target_geometry.symm ▸ winQ) (target_geometry.symm ▸ winR)

theorem move_forces {a b k : Nat} (p q : Point) (valid : vacant a b p = true)
    (qFree : vacant (put a p) b q = true) (safe : noReplyWin targets (put a p) b = true)
    (winQ : hasLine targets (put (put a p) q) = true)
    (child : Winning (k + 1) (put a p) (put b q)) : Winning (k + 2) a b :=
  Ordinary.play_threat_safe (n := 4) (d := 3) width_pos p q valid qFree
    (fun r => Ordinary.checked_reply_safe r (target_geometry.symm ▸ safe))
    (target_geometry.symm ▸ winQ) child

theorem node {a b k : Nat} (p witness : Point) (forced : Bool)
    (plans : List (Nat × Ordinary.Tactic 64)) (links : List Point)
    (checked : coversOrdinary targets k a b p witness forced plans links = true)
    (proofs : linkProofs 4 3 k (put a p) b links) : Winning (k + 1) a b :=
  Ordinary.play_node (n := 4) (d := 3) width_pos p witness forced plans links
    (target_geometry.symm ▸ checked) proofs

theorem transported {a b a' b' k : Nat} (g : Symmetry 4 3)
    (x : image g.forward a' = a) (o : image g.forward b' = b)
    (proven : Winning k a' b') : Winning k a b := by
  have shifted := g.toPermutation.play_masks (n := 4) (d := 3) width_pos
    g.preserves g.back_preserves proven
  rwa [x, o] at shifted

end TicTacToe.Qubic
