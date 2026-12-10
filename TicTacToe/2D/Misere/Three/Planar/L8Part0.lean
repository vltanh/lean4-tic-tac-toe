module
public import TicTacToe.«2D».Misere.Three.Planar.Level7
@[expose] public section
namespace Plane
theorem pos0_1_0_1 : canForce false 8 true 0 1 = false :=
  allMoves (continued rfl pos0_0_1_16) (terminal rfl) (continued rfl pos0_0_1_256) (continued rfl pos0_0_1_4) (continued rfl pos0_0_1_64) (continued rfl pos0_0_1_2) (continued rfl pos0_0_1_128) (continued rfl pos0_0_1_8) (continued rfl pos0_0_1_32)

theorem pos0_1_0_2 : canForce false 8 true 0 2 = false :=
  allMoves (continued rfl pos0_0_2_16) (continued rfl pos0_0_2_1) (continued rfl pos0_0_2_256) (continued rfl pos0_0_2_4) (continued rfl pos0_0_2_64) (terminal rfl) (continued rfl pos0_0_2_128) (continued rfl pos0_0_2_8) (continued rfl pos0_0_2_32)

theorem pos0_1_0_4 : canForce false 8 true 0 4 = false :=
  allMoves (continued rfl pos0_0_4_16) (continued rfl pos0_0_4_1) (continued rfl pos0_0_4_256) (terminal rfl) (continued rfl pos0_0_4_64) (continued rfl pos0_0_4_2) (continued rfl pos0_0_4_128) (continued rfl pos0_0_4_8) (continued rfl pos0_0_4_32)

theorem pos0_1_0_8 : canForce false 8 true 0 8 = false :=
  allMoves (continued rfl pos0_0_8_16) (continued rfl pos0_0_8_1) (continued rfl pos0_0_8_256) (continued rfl pos0_0_8_4) (continued rfl pos0_0_8_64) (continued rfl pos0_0_8_2) (continued rfl pos0_0_8_128) (terminal rfl) (continued rfl pos0_0_8_32)

theorem pos0_1_0_16 : canForce false 8 true 0 16 = false :=
  allMoves (terminal rfl) (continued rfl pos0_0_16_1) (continued rfl pos0_0_16_256) (continued rfl pos0_0_16_4) (continued rfl pos0_0_16_64) (continued rfl pos0_0_16_2) (continued rfl pos0_0_16_128) (continued rfl pos0_0_16_8) (continued rfl pos0_0_16_32)

theorem pos0_1_0_32 : canForce false 8 true 0 32 = false :=
  allMoves (continued rfl pos0_0_32_16) (continued rfl pos0_0_32_1) (continued rfl pos0_0_32_256) (continued rfl pos0_0_32_4) (continued rfl pos0_0_32_64) (continued rfl pos0_0_32_2) (continued rfl pos0_0_32_128) (continued rfl pos0_0_32_8) (terminal rfl)

theorem pos0_1_0_64 : canForce false 8 true 0 64 = false :=
  allMoves (continued rfl pos0_0_64_16) (continued rfl pos0_0_64_1) (continued rfl pos0_0_64_256) (continued rfl pos0_0_64_4) (terminal rfl) (continued rfl pos0_0_64_2) (continued rfl pos0_0_64_128) (continued rfl pos0_0_64_8) (continued rfl pos0_0_64_32)

theorem pos0_1_0_128 : canForce false 8 true 0 128 = false :=
  allMoves (continued rfl pos0_0_128_16) (continued rfl pos0_0_128_1) (continued rfl pos0_0_128_256) (continued rfl pos0_0_128_4) (continued rfl pos0_0_128_64) (continued rfl pos0_0_128_2) (terminal rfl) (continued rfl pos0_0_128_8) (continued rfl pos0_0_128_32)

theorem pos0_1_0_256 : canForce false 8 true 0 256 = false :=
  allMoves (continued rfl pos0_0_256_16) (continued rfl pos0_0_256_1) (terminal rfl) (continued rfl pos0_0_256_4) (continued rfl pos0_0_256_64) (continued rfl pos0_0_256_2) (continued rfl pos0_0_256_128) (continued rfl pos0_0_256_8) (continued rfl pos0_0_256_32)

theorem pos0_0_0_1 : canForce false 8 false 0 1 = true :=
  oneMove (p := 16) (by decide) (continued rfl pos0_1_1_16)

theorem pos0_0_0_2 : canForce false 8 false 0 2 = true :=
  oneMove (p := 16) (by decide) (continued rfl pos0_1_2_16)

theorem pos0_0_0_4 : canForce false 8 false 0 4 = true :=
  oneMove (p := 16) (by decide) (continued rfl pos0_1_4_16)

theorem pos0_0_0_8 : canForce false 8 false 0 8 = true :=
  oneMove (p := 16) (by decide) (continued rfl pos0_1_8_16)

theorem pos0_0_0_16 : canForce false 8 false 0 16 = true :=
  oneMove (p := 1) (by decide) (continued rfl pos0_1_16_1)

theorem pos0_0_0_32 : canForce false 8 false 0 32 = true :=
  oneMove (p := 16) (by decide) (continued rfl pos0_1_32_16)

theorem pos0_0_0_64 : canForce false 8 false 0 64 = true :=
  oneMove (p := 16) (by decide) (continued rfl pos0_1_64_16)

theorem pos0_0_0_128 : canForce false 8 false 0 128 = true :=
  oneMove (p := 16) (by decide) (continued rfl pos0_1_128_16)

theorem pos0_0_0_256 : canForce false 8 false 0 256 = true :=
  oneMove (p := 16) (by decide) (continued rfl pos0_1_256_16)

theorem pos1_1_0_1 : canForce true 8 true 0 1 = true :=
  oneMove (p := 2) (by decide) (continued rfl pos1_0_1_2)

theorem pos1_1_0_2 : canForce true 8 true 0 2 = true :=
  oneMove (p := 256) (by decide) (continued rfl pos1_0_2_256)

theorem pos1_1_0_4 : canForce true 8 true 0 4 = true :=
  oneMove (p := 2) (by decide) (continued rfl pos1_0_4_2)

theorem pos1_1_0_8 : canForce true 8 true 0 8 = true :=
  oneMove (p := 256) (by decide) (continued rfl pos1_0_8_256)

theorem pos1_1_0_16 : canForce true 8 true 0 16 = false :=
  allMoves (terminal rfl) (continued rfl pos1_0_16_1) (continued rfl pos1_0_16_256) (continued rfl pos1_0_16_4) (continued rfl pos1_0_16_64) (continued rfl pos1_0_16_2) (continued rfl pos1_0_16_128) (continued rfl pos1_0_16_8) (continued rfl pos1_0_16_32)

theorem pos1_1_0_32 : canForce true 8 true 0 32 = true :=
  oneMove (p := 1) (by decide) (continued rfl pos1_0_32_1)

theorem pos1_1_0_64 : canForce true 8 true 0 64 = true :=
  oneMove (p := 2) (by decide) (continued rfl pos1_0_64_2)

theorem pos1_1_0_128 : canForce true 8 true 0 128 = true :=
  oneMove (p := 1) (by decide) (continued rfl pos1_0_128_1)

theorem pos1_1_0_256 : canForce true 8 true 0 256 = true :=
  oneMove (p := 2) (by decide) (continued rfl pos1_0_256_2)

theorem pos1_0_0_1 : canForce true 8 false 0 1 = true :=
  oneMove (p := 16) (by decide) (continued rfl pos1_1_1_16)

theorem pos1_0_0_2 : canForce true 8 false 0 2 = true :=
  oneMove (p := 1) (by decide) (continued rfl pos1_1_2_1)

theorem pos1_0_0_4 : canForce true 8 false 0 4 = true :=
  oneMove (p := 16) (by decide) (continued rfl pos1_1_4_16)

theorem pos1_0_0_8 : canForce true 8 false 0 8 = true :=
  oneMove (p := 1) (by decide) (continued rfl pos1_1_8_1)

theorem pos1_0_0_16 : canForce true 8 false 0 16 = true :=
  oneMove (p := 1) (by decide) (continued rfl pos1_1_16_1)

theorem pos1_0_0_32 : canForce true 8 false 0 32 = true :=
  oneMove (p := 1) (by decide) (continued rfl pos1_1_32_1)

theorem pos1_0_0_64 : canForce true 8 false 0 64 = true :=
  oneMove (p := 16) (by decide) (continued rfl pos1_1_64_16)

theorem pos1_0_0_128 : canForce true 8 false 0 128 = true :=
  oneMove (p := 1) (by decide) (continued rfl pos1_1_128_1)

theorem pos1_0_0_256 : canForce true 8 false 0 256 = true :=
  oneMove (p := 16) (by decide) (continued rfl pos1_1_256_16)
end Plane
