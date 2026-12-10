module
public import TicTacToe.«2D».Misere.Three.Planar.Level6
@[expose] public section
namespace Plane
theorem pos0_1_8_16 : canForce false 7 true 8 16 = false :=
  allMoves (terminal rfl) (continued rfl pos0_0_16_9) (continued rfl pos0_0_16_264) (continued rfl pos0_0_16_12) (continued rfl pos0_0_16_72) (continued rfl pos0_0_16_10) (continued rfl pos0_0_16_136) (terminal rfl) (continued rfl pos0_0_16_40)

theorem pos0_1_16_1 : canForce false 7 true 16 1 = false :=
  allMoves (terminal rfl) (terminal rfl) (continued rfl pos0_0_1_272) (continued rfl pos0_0_1_20) (continued rfl pos0_0_1_80) (continued rfl pos0_0_1_18) (continued rfl pos0_0_1_144) (continued rfl pos0_0_1_24) (continued rfl pos0_0_1_48)

theorem pos0_1_32_16 : canForce false 7 true 32 16 = false :=
  allMoves (terminal rfl) (continued rfl pos0_0_16_33) (continued rfl pos0_0_16_288) (continued rfl pos0_0_16_36) (continued rfl pos0_0_16_96) (continued rfl pos0_0_16_34) (continued rfl pos0_0_16_160) (continued rfl pos0_0_16_40) (terminal rfl)

theorem pos0_1_64_16 : canForce false 7 true 64 16 = false :=
  allMoves (terminal rfl) (continued rfl pos0_0_16_65) (continued rfl pos0_0_16_320) (continued rfl pos0_0_16_68) (terminal rfl) (continued rfl pos0_0_16_66) (continued rfl pos0_0_16_192) (continued rfl pos0_0_16_72) (continued rfl pos0_0_16_96)

theorem pos0_1_128_16 : canForce false 7 true 128 16 = false :=
  allMoves (terminal rfl) (continued rfl pos0_0_16_129) (continued rfl pos0_0_16_384) (continued rfl pos0_0_16_132) (continued rfl pos0_0_16_192) (continued rfl pos0_0_16_130) (terminal rfl) (continued rfl pos0_0_16_136) (continued rfl pos0_0_16_160)

theorem pos0_1_256_16 : canForce false 7 true 256 16 = false :=
  allMoves (terminal rfl) (continued rfl pos0_0_16_257) (terminal rfl) (continued rfl pos0_0_16_260) (continued rfl pos0_0_16_320) (continued rfl pos0_0_16_258) (continued rfl pos0_0_16_384) (continued rfl pos0_0_16_264) (continued rfl pos0_0_16_288)

theorem pos1_0_1_2 : canForce true 7 false 1 2 = false :=
  allMoves (continued rfl pos1_1_2_17) (terminal rfl) (continued rfl pos1_1_2_257) (continued rfl pos1_1_2_5) (continued rfl pos1_1_2_65) (terminal rfl) (continued rfl pos1_1_2_129) (continued rfl pos1_1_2_9) (continued rfl pos1_1_2_33)

theorem pos1_0_2_256 : canForce true 7 false 2 256 = false :=
  allMoves (continued rfl pos1_1_256_18) (continued rfl pos1_1_256_3) (terminal rfl) (continued rfl pos1_1_256_6) (continued rfl pos1_1_256_66) (terminal rfl) (continued rfl pos1_1_256_130) (continued rfl pos1_1_256_10) (continued rfl pos1_1_256_34)

theorem pos1_0_4_2 : canForce true 7 false 4 2 = false :=
  allMoves (continued rfl pos1_1_2_20) (continued rfl pos1_1_2_5) (continued rfl pos1_1_2_260) (terminal rfl) (continued rfl pos1_1_2_68) (terminal rfl) (continued rfl pos1_1_2_132) (continued rfl pos1_1_2_12) (continued rfl pos1_1_2_36)

theorem pos1_0_8_256 : canForce true 7 false 8 256 = false :=
  allMoves (continued rfl pos1_1_256_24) (continued rfl pos1_1_256_9) (terminal rfl) (continued rfl pos1_1_256_12) (continued rfl pos1_1_256_72) (continued rfl pos1_1_256_10) (continued rfl pos1_1_256_136) (terminal rfl) (continued rfl pos1_1_256_40)

theorem pos1_0_16_1 : canForce true 7 false 16 1 = true :=
  oneMove (p := 256) (by decide) (continued rfl pos1_1_1_272)

theorem pos1_0_16_256 : canForce true 7 false 16 256 = true :=
  oneMove (p := 1) (by decide) (continued rfl pos1_1_256_17)

theorem pos1_0_16_4 : canForce true 7 false 16 4 = true :=
  oneMove (p := 64) (by decide) (continued rfl pos1_1_4_80)

theorem pos1_0_16_64 : canForce true 7 false 16 64 = true :=
  oneMove (p := 4) (by decide) (continued rfl pos1_1_64_20)

theorem pos1_0_16_2 : canForce true 7 false 16 2 = true :=
  oneMove (p := 128) (by decide) (continued rfl pos1_1_2_144)

theorem pos1_0_16_128 : canForce true 7 false 16 128 = true :=
  oneMove (p := 2) (by decide) (continued rfl pos1_1_128_18)

theorem pos1_0_16_8 : canForce true 7 false 16 8 = true :=
  oneMove (p := 32) (by decide) (continued rfl pos1_1_8_48)

theorem pos1_0_16_32 : canForce true 7 false 16 32 = true :=
  oneMove (p := 8) (by decide) (continued rfl pos1_1_32_24)

theorem pos1_0_32_1 : canForce true 7 false 32 1 = false :=
  allMoves (continued rfl pos1_1_1_48) (terminal rfl) (continued rfl pos1_1_1_288) (continued rfl pos1_1_1_36) (continued rfl pos1_1_1_96) (continued rfl pos1_1_1_34) (continued rfl pos1_1_1_160) (continued rfl pos1_1_1_40) (terminal rfl)

theorem pos1_0_64_2 : canForce true 7 false 64 2 = false :=
  allMoves (continued rfl pos1_1_2_80) (continued rfl pos1_1_2_65) (continued rfl pos1_1_2_320) (continued rfl pos1_1_2_68) (terminal rfl) (terminal rfl) (continued rfl pos1_1_2_192) (continued rfl pos1_1_2_72) (continued rfl pos1_1_2_96)

theorem pos1_0_128_1 : canForce true 7 false 128 1 = false :=
  allMoves (continued rfl pos1_1_1_144) (terminal rfl) (continued rfl pos1_1_1_384) (continued rfl pos1_1_1_132) (continued rfl pos1_1_1_192) (continued rfl pos1_1_1_130) (terminal rfl) (continued rfl pos1_1_1_136) (continued rfl pos1_1_1_160)

theorem pos1_0_256_2 : canForce true 7 false 256 2 = false :=
  allMoves (continued rfl pos1_1_2_272) (continued rfl pos1_1_2_257) (terminal rfl) (continued rfl pos1_1_2_260) (continued rfl pos1_1_2_320) (terminal rfl) (continued rfl pos1_1_2_384) (continued rfl pos1_1_2_264) (continued rfl pos1_1_2_288)

theorem pos1_1_1_16 : canForce true 7 true 1 16 = false :=
  allMoves (terminal rfl) (terminal rfl) (continued rfl pos1_0_16_257) (continued rfl pos1_0_16_5) (continued rfl pos1_0_16_65) (continued rfl pos1_0_16_3) (continued rfl pos1_0_16_129) (continued rfl pos1_0_16_9) (continued rfl pos1_0_16_33)

theorem pos1_1_2_1 : canForce true 7 true 2 1 = false :=
  allMoves (continued rfl pos1_0_1_18) (terminal rfl) (continued rfl pos1_0_1_258) (continued rfl pos1_0_1_6) (continued rfl pos1_0_1_66) (terminal rfl) (continued rfl pos1_0_1_130) (continued rfl pos1_0_1_10) (continued rfl pos1_0_1_34)

theorem pos1_1_4_16 : canForce true 7 true 4 16 = false :=
  allMoves (terminal rfl) (continued rfl pos1_0_16_5) (continued rfl pos1_0_16_260) (terminal rfl) (continued rfl pos1_0_16_68) (continued rfl pos1_0_16_6) (continued rfl pos1_0_16_132) (continued rfl pos1_0_16_12) (continued rfl pos1_0_16_36)

theorem pos1_1_8_1 : canForce true 7 true 8 1 = false :=
  allMoves (continued rfl pos1_0_1_24) (terminal rfl) (continued rfl pos1_0_1_264) (continued rfl pos1_0_1_12) (continued rfl pos1_0_1_72) (continued rfl pos1_0_1_10) (continued rfl pos1_0_1_136) (terminal rfl) (continued rfl pos1_0_1_40)

theorem pos1_1_16_1 : canForce true 7 true 16 1 = false :=
  allMoves (terminal rfl) (terminal rfl) (continued rfl pos1_0_1_272) (continued rfl pos1_0_1_20) (continued rfl pos1_0_1_80) (continued rfl pos1_0_1_18) (continued rfl pos1_0_1_144) (continued rfl pos1_0_1_24) (continued rfl pos1_0_1_48)

theorem pos1_1_32_1 : canForce true 7 true 32 1 = false :=
  allMoves (continued rfl pos1_0_1_48) (terminal rfl) (continued rfl pos1_0_1_288) (continued rfl pos1_0_1_36) (continued rfl pos1_0_1_96) (continued rfl pos1_0_1_34) (continued rfl pos1_0_1_160) (continued rfl pos1_0_1_40) (terminal rfl)

theorem pos1_1_64_16 : canForce true 7 true 64 16 = false :=
  allMoves (terminal rfl) (continued rfl pos1_0_16_65) (continued rfl pos1_0_16_320) (continued rfl pos1_0_16_68) (terminal rfl) (continued rfl pos1_0_16_66) (continued rfl pos1_0_16_192) (continued rfl pos1_0_16_72) (continued rfl pos1_0_16_96)

theorem pos1_1_128_1 : canForce true 7 true 128 1 = false :=
  allMoves (continued rfl pos1_0_1_144) (terminal rfl) (continued rfl pos1_0_1_384) (continued rfl pos1_0_1_132) (continued rfl pos1_0_1_192) (continued rfl pos1_0_1_130) (terminal rfl) (continued rfl pos1_0_1_136) (continued rfl pos1_0_1_160)

theorem pos1_1_256_16 : canForce true 7 true 256 16 = false :=
  allMoves (terminal rfl) (continued rfl pos1_0_16_257) (terminal rfl) (continued rfl pos1_0_16_260) (continued rfl pos1_0_16_320) (continued rfl pos1_0_16_258) (continued rfl pos1_0_16_384) (continued rfl pos1_0_16_264) (continued rfl pos1_0_16_288)
end Plane
