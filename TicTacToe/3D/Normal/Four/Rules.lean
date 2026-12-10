module

public import TicTacToe.Common.OrdinaryNode
public import TicTacToe.Common.OrdinarySymmetry
public import TicTacToe.«3D».Normal.Four.PackedChecks

/-! Interpret the Qubic certificate on the geometric four-cube. -/

@[expose] public section

namespace TicTacToe.Qubic

open Bitboard (hasLine put vacant)
open Ordinary (MaskWin Symmetry coversOrdinary image linkProofs noReplyWin)

abbrev Point := Fin 64

abbrev Winning := MaskWin 4 3

private theorem width_pos : 0 < 4 := by decide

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

/-- Verify a winning placement using the packed line masks. -/
theorem moveWinsPacked {a b k : Nat} (p : Point)
    (valid : vacant a b p = true) (complete : Lanes.hasLine (put a p) = true) :
    Winning (k + 1) a b :=
  move_wins p valid ((Lanes.hasLine_eq _) ▸ complete)

theorem moveForksPacked {a b k : Nat} (p q r : Point) (different : q ≠ r)
    (valid : vacant a b p = true) (qFree : vacant (put a p) b q = true)
    (rFree : vacant (put a p) b r = true) (safe : Lanes.safeReply (put a p) b = true)
    (winQ : Lanes.hasLine (put (put a p) q) = true)
    (winR : Lanes.hasLine (put (put a p) r) = true) : Winning (k + 2) a b :=
  move_forks p q r different valid qFree rFree ((Lanes.safeReply_eq _ _) ▸ safe)
    ((Lanes.hasLine_eq _) ▸ winQ) ((Lanes.hasLine_eq _) ▸ winR)

theorem moveForcesPacked {a b k : Nat} (p q : Point) (valid : vacant a b p = true)
    (qFree : vacant (put a p) b q = true) (safe : Lanes.safeReply (put a p) b = true)
    (winQ : Lanes.hasLine (put (put a p) q) = true)
    (child : Winning (k + 1) (put a p) (put b q)) : Winning (k + 2) a b :=
  move_forces p q valid qFree ((Lanes.safeReply_eq _ _) ▸ safe) ((Lanes.hasLine_eq _) ▸ winQ) child

theorem nodePacked {a b k : Nat} (p witness : Point) (forced : Bool)
    (plans : List (Nat × Ordinary.Tactic 64)) (links : List Point)
    (checked : Lanes.coverage k a b p witness forced plans links = true)
    (proofs : linkProofs 4 3 k (put a p) b links) : Winning (k + 1) a b :=
  node p witness forced plans links ((Lanes.coverage_eq _ _ _ _ _ _ _ _) ▸ checked) proofs

theorem openingPacked (p witness : Point)
    (plans : List (Nat × Ordinary.Tactic 64)) (links : List Point)
    (checked : Lanes.coverage 32 0 0 p witness false plans links = true)
    (proofs : linkProofs 4 3 32 (put 0 p) 0 links) :
    ∀ q : Point, q ≠ p → Winning 32 (put 0 p) (put 0 q) :=
  Ordinary.play_opening (n := 4) (d := 3) width_pos p witness plans links
    (target_geometry.symm ▸ (Lanes.coverage_eq _ _ _ _ _ _ _ _ ▸ checked)) proofs

theorem transported {a b a' b' k : Nat} (g : Symmetry 4 3)
    (x : image g.forward a' = a) (o : image g.forward b' = b)
    (proven : Winning k a' b') : Winning k a b := by
  have shifted := g.toPermutation.play_masks (n := 4) (d := 3) width_pos
    g.preserves g.back_preserves proven
  rwa [x, o] at shifted

end TicTacToe.Qubic
