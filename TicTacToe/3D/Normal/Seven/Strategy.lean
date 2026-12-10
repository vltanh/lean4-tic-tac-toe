module

public import TicTacToe.«3D».Normal.Seven.Plan
import TicTacToe.«3D».Normal.Seven.Cases.Noncentral555717
import TicTacToe.«3D».Normal.Seven.Cases.Noncentral555171
import TicTacToe.«3D».Normal.Seven.Cases.Noncentral555177
import TicTacToe.«3D».Normal.Seven.Cases.Noncentral555711
import TicTacToe.«3D».Normal.Seven.Cases.Noncentral333717
import TicTacToe.«3D».Normal.Seven.Cases.Noncentral333171
import TicTacToe.«3D».Normal.Seven.Cases.Noncentral333177
import TicTacToe.«3D».Normal.Seven.Cases.Noncentral333711
import TicTacToe.«3D».Normal.Seven.Cases.Noncentral222717
import TicTacToe.«3D».Normal.Seven.Cases.Noncentral222171
import TicTacToe.«3D».Normal.Seven.Cases.Noncentral222177
import TicTacToe.«3D».Normal.Seven.Cases.Noncentral222711
import TicTacToe.«3D».Normal.Seven.Cases.Central626117177
import TicTacToe.«3D».Normal.Seven.Cases.Central626117711
import TicTacToe.«3D».Normal.Seven.Cases.Central626117355
import TicTacToe.«3D».Normal.Seven.Cases.Central626117533
import TicTacToe.«3D».Normal.Seven.Cases.Central626771177
import TicTacToe.«3D».Normal.Seven.Cases.Central626771711
import TicTacToe.«3D».Normal.Seven.Cases.Central626771355
import TicTacToe.«3D».Normal.Seven.Cases.Central626771533
import TicTacToe.«3D».Normal.Seven.Cases.Central626226177
import TicTacToe.«3D».Normal.Seven.Cases.Central626226711
import TicTacToe.«3D».Normal.Seven.Cases.Central626226355
import TicTacToe.«3D».Normal.Seven.Cases.Central626226533
import TicTacToe.«3D».Normal.Seven.Cases.Central262117177
import TicTacToe.«3D».Normal.Seven.Cases.Central262117711
import TicTacToe.«3D».Normal.Seven.Cases.Central262117355
import TicTacToe.«3D».Normal.Seven.Cases.Central262117533
import TicTacToe.«3D».Normal.Seven.Cases.Central262771177
import TicTacToe.«3D».Normal.Seven.Cases.Central262771711
import TicTacToe.«3D».Normal.Seven.Cases.Central262771355
import TicTacToe.«3D».Normal.Seven.Cases.Central262771533
import TicTacToe.«3D».Normal.Seven.Cases.Central262226177
import TicTacToe.«3D».Normal.Seven.Cases.Central262226711
import TicTacToe.«3D».Normal.Seven.Cases.Central262226355
import TicTacToe.«3D».Normal.Seven.Cases.Central262226533

/-! The opening plan and the ordinary draw on the seven-cube. -/

namespace TicTacToe.SevenCube

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
private theorem noncentral : Plan [] [171] 1 := by
  refine .respond [228, 114, 57] (by decide) (by decide) (by decide) ?_ ?_
  · intro p hp
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl | rfl <;> decide +kernel
  · intro p hp
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl | rfl
    · refine .respond [300, 42, 48, 294] (by decide) (by decide) (by decide) ?_ ?_
      · intro p hp
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl | rfl <;> decide +kernel
      · intro p hp
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl | rfl
        · exact .finish noncentral555717
        · exact .finish noncentral555171
        · exact .finish noncentral555177
        · exact .finish noncentral555711
    · refine .respond [300, 42, 48, 294] (by decide) (by decide) (by decide) ?_ ?_
      · intro p hp
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl | rfl <;> decide +kernel
      · intro p hp
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl | rfl
        · exact .finish noncentral333717
        · exact .finish noncentral333171
        · exact .finish noncentral333177
        · exact .finish noncentral333711
    · refine .respond [300, 42, 48, 294] (by decide) (by decide) (by decide) ?_ ?_
      · intro p hp
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl | rfl <;> decide +kernel
      · intro p hp
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl | rfl
        · exact .finish noncentral222717
        · exact .finish noncentral222171
        · exact .finish noncentral222177
        · exact .finish noncentral222711

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
private theorem central : Plan [171] [228] 0 := by
  refine .respond [257, 85] (by decide) (by decide) (by decide) ?_ ?_
  · intro p hp
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl <;> decide +kernel
  · intro p hp
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl
    · refine .respond [6, 336, 61] (by decide) (by decide) (by decide) ?_ ?_
      · intro p hp
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl <;> decide +kernel
      · intro p hp
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl
        · refine .respond [48, 294, 130, 212] (by decide) (by decide) (by decide) ?_ ?_
          · intro p hp
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
            rcases hp with rfl | rfl | rfl | rfl <;> decide +kernel
          · intro p hp
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
            rcases hp with rfl | rfl | rfl | rfl
            · exact .finish central626117177
            · exact .finish central626117711
            · exact .finish central626117355
            · exact .finish central626117533
        · refine .respond [48, 294, 130, 212] (by decide) (by decide) (by decide) ?_ ?_
          · intro p hp
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
            rcases hp with rfl | rfl | rfl | rfl <;> decide +kernel
          · intro p hp
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
            rcases hp with rfl | rfl | rfl | rfl
            · exact .finish central626771177
            · exact .finish central626771711
            · exact .finish central626771355
            · exact .finish central626771533
        · refine .respond [48, 294, 130, 212] (by decide) (by decide) (by decide) ?_ ?_
          · intro p hp
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
            rcases hp with rfl | rfl | rfl | rfl <;> decide +kernel
          · intro p hp
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
            rcases hp with rfl | rfl | rfl | rfl
            · exact .finish central626226177
            · exact .finish central626226711
            · exact .finish central626226355
            · exact .finish central626226533
    · refine .respond [6, 336, 61] (by decide) (by decide) (by decide) ?_ ?_
      · intro p hp
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl <;> decide +kernel
      · intro p hp
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl
        · refine .respond [48, 294, 130, 212] (by decide) (by decide) (by decide) ?_ ?_
          · intro p hp
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
            rcases hp with rfl | rfl | rfl | rfl <;> decide +kernel
          · intro p hp
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
            rcases hp with rfl | rfl | rfl | rfl
            · exact .finish central262117177
            · exact .finish central262117711
            · exact .finish central262117355
            · exact .finish central262117533
        · refine .respond [48, 294, 130, 212] (by decide) (by decide) (by decide) ?_ ?_
          · intro p hp
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
            rcases hp with rfl | rfl | rfl | rfl <;> decide +kernel
          · intro p hp
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
            rcases hp with rfl | rfl | rfl | rfl
            · exact .finish central262771177
            · exact .finish central262771711
            · exact .finish central262771355
            · exact .finish central262771533
        · refine .respond [48, 294, 130, 212] (by decide) (by decide) (by decide) ?_ ?_
          · intro p hp
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
            rcases hp with rfl | rfl | rfl | rfl <;> decide +kernel
          · intro p hp
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
            rcases hp with rfl | rfl | rfl | rfl
            · exact .finish central262226177
            · exact .finish central262226711
            · exact .finish central262226355
            · exact .finish central262226533

/-- Both players can avoid a loss under ordinary play on the seven-cube. -/
public theorem ordinary_seven_cube_draw : OrdinaryDraw 7 3 :=
  SixCube.book_either_order (open_book central noncentral)

end TicTacToe.SevenCube
