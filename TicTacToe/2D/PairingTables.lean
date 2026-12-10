module

public import TicTacToe.Common.PairingTable

/-! Base pairing tables verified against the full lines of small boards. -/

namespace TicTacToe

open SixCube (empty)

private def pairing5Dim2Table : Array Nat := #[
  2, 21, 0, 13, 8, 9, 18, 12, 4, 5, 11, 10, 7, 3, 19, 20, 17, 16,
  6, 14, 15, 1, 23, 22, 24]

set_option maxRecDepth 32768 in
set_option maxHeartbeats 0 in
public theorem pairing5Dim2 :
    ∃ P : Pairing (Cell 5 2), P.Covers HasLine empty := by
  have checked : tableInvolution (n := 5) (by decide) pairing5Dim2Table 2 = true :=
    by decide +kernel
  exact ⟨pairingOfTable _ _ checked,
    pairingOfTable_covers _ _ checked (by decide +kernel)⟩

private def pairing6Dim2Table : Array Nat := #[
  1, 0, 20, 9, 16, 10, 30, 14, 11, 3, 5, 8, 15, 25, 7, 12, 4, 23,
  19, 18, 2, 21, 22, 17, 26, 13, 24, 27, 28, 29, 6, 32, 31, 33, 34, 35]

set_option maxRecDepth 32768 in
set_option maxHeartbeats 0 in
public theorem pairing6Dim2 :
    ∃ P : Pairing (Cell 6 2), P.Covers HasLine empty := by
  have checked : tableInvolution (n := 6) (by decide) pairing6Dim2Table 2 = true :=
    by decide +kernel
  exact ⟨pairingOfTable _ _ checked,
    pairingOfTable_covers _ _ checked (by decide +kernel)⟩

private def pairing8Dim2Table : Array Nat := #[
  9, 33, 4, 19, 2, 13, 22, 14, 11, 0, 26, 8, 20, 5, 7, 23, 40, 18,
  17, 3, 12, 21, 6, 15, 25, 24, 10, 27, 28, 29, 30, 31, 34, 1, 32, 35,
  36, 37, 38, 39, 16, 42, 41, 43, 44, 45, 46, 47, 49, 48, 50, 51, 52, 53,
  54, 55, 57, 56, 58, 59, 60, 61, 62, 63]

set_option maxRecDepth 32768 in
set_option maxHeartbeats 0 in
public theorem pairing8Dim2 :
    ∃ P : Pairing (Cell 8 2), P.Covers HasLine empty := by
  have checked : tableInvolution (n := 8) (by decide) pairing8Dim2Table 2 = true :=
    by decide +kernel
  exact ⟨pairingOfTable _ _ checked,
    pairingOfTable_covers _ _ checked (by decide +kernel)⟩

private def pairing9Dim2Table : Array Nat := #[
  10, 37, 4, 21, 2, 14, 15, 25, 16, 12, 0, 29, 9, 22, 5, 6, 8, 26,
  45, 20, 19, 3, 13, 23, 24, 7, 17, 28, 27, 11, 30, 31, 32, 33, 34, 35,
  38, 1, 36, 39, 40, 41, 42, 43, 44, 18, 47, 46, 48, 49, 50, 51, 52, 53,
  55, 54, 56, 57, 58, 59, 60, 61, 62, 64, 63, 65, 66, 67, 68, 69, 70, 71,
  73, 72, 74, 75, 76, 77, 78, 79, 80]

set_option maxRecDepth 32768 in
set_option maxHeartbeats 0 in
public theorem pairing9Dim2 :
    ∃ P : Pairing (Cell 9 2), P.Covers HasLine empty := by
  have checked : tableInvolution (n := 9) (by decide) pairing9Dim2Table 2 = true :=
    by decide +kernel
  exact ⟨pairingOfTable _ _ checked,
    pairingOfTable_covers _ _ checked (by decide +kernel)⟩

end TicTacToe
