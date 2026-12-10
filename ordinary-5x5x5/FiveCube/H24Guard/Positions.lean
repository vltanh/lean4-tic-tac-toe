import FiveCube.CounterDefense

namespace FiveCube.H24Guard

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def x6 : Nat := 0x11000001000001000001000000000002
def o5 : Nat := 0x80000004000000201000001
def reply6 : Fin 125 := 100
def o6 : Nat := TicTacToe.Bitboard.put o5 reply6

def variants : Nat := 0xeffffeef7fffeffbffefffdfefffffc
theorem counter_safe : TicTacToe.Ordinary.noWinAcross
    (TicTacToe.Bitboard.lineMasks 5 3) o6 x6 variants = true := by
  decide +kernel

theorem variants_cover : ∀ p : Fin 125,
    TicTacToe.Bitboard.vacant x6 o6 p = true → variants.testBit p.val = true := by
  decide +kernel

def counter_o : Nat := TicTacToe.Bitboard.put
  (TicTacToe.Bitboard.put o6 (43 : Fin 125)) (81 : Fin 125)

theorem counter_wins : HasLine (BitboardDefense.marks counter_o) := by
  apply (CounterDefense.common_iff counter_o).mp
  apply (TicTacToe.Bitboard.hasLine_iff ..).mp
  decide +kernel

def x7_43 : Nat := TicTacToe.Bitboard.put x6 (43 : Fin 125)
def o7_43 : Nat := TicTacToe.Bitboard.put o6 (81 : Fin 125)

def moves43 : List (Fin 125 × Fin 125) :=
  [(2, 46), (3, 46), (4, 46), (5, 46), (6, 46), (7, 46), (8, 46), (9, 46), (10, 46), (11, 46), (12, 46), (13, 46), (14, 46), (15, 46), (16, 46), (17, 46), (18, 46), (19, 46), (20, 46), (21, 46), (22, 46), (23, 46), (25, 46), (26, 46), (27, 46), (28, 46), (29, 46), (30, 46), (31, 46), (32, 46), (34, 46), (35, 46), (36, 46), (37, 46), (38, 46), (39, 46), (40, 46), (41, 46), (42, 46), (44, 46), (45, 46), (46, 98), (47, 46), (49, 46), (50, 46), (51, 46), (52, 46), (53, 46), (54, 46), (55, 46), (56, 46), (57, 46), (58, 46), (59, 46), (60, 46), (61, 46), (63, 46), (64, 46), (65, 46), (66, 46), (67, 46), (68, 46), (69, 46), (70, 46), (71, 46), (73, 46), (74, 46), (75, 46), (76, 46), (77, 46), (78, 98), (79, 46), (80, 46), (82, 46), (83, 46), (84, 46), (85, 46), (86, 46), (87, 46), (88, 46), (89, 46), (90, 46), (92, 46), (93, 46), (94, 46), (95, 46), (97, 46), (98, 46), (99, 46), (101, 46), (102, 46), (103, 46), (104, 46), (105, 46), (106, 46), (107, 46), (108, 46), (109, 46), (110, 46), (111, 46), (112, 46), (113, 46), (114, 46), (115, 46), (116, 46), (117, 46), (118, 46), (119, 46), (121, 46), (122, 46), (123, 46)]

theorem moves_checked43 : checksMoves BitboardDefense.targets x7_43 o7_43 moves43 = true := by
  decide +kernel

def x7_81 : Nat := TicTacToe.Bitboard.put x6 (81 : Fin 125)
def o7_81 : Nat := TicTacToe.Bitboard.put o6 (43 : Fin 125)

def moves81 : List (Fin 125 × Fin 125) :=
  [(2, 46), (3, 46), (4, 46), (5, 46), (6, 46), (7, 46), (8, 46), (9, 46), (10, 46), (11, 46), (12, 46), (13, 46), (14, 46), (15, 46), (16, 46), (17, 46), (18, 46), (19, 46), (20, 46), (21, 46), (22, 46), (23, 46), (25, 46), (26, 46), (27, 46), (28, 46), (29, 46), (30, 46), (31, 46), (32, 46), (34, 46), (35, 46), (36, 46), (37, 46), (38, 46), (39, 46), (40, 46), (41, 46), (42, 46), (44, 46), (45, 46), (46, 98), (47, 46), (49, 46), (50, 46), (51, 46), (52, 46), (53, 46), (54, 46), (55, 46), (56, 46), (57, 46), (58, 46), (59, 46), (60, 46), (61, 46), (63, 46), (64, 46), (65, 46), (66, 46), (67, 46), (68, 46), (69, 46), (70, 46), (71, 46), (73, 46), (74, 46), (75, 46), (76, 46), (77, 46), (78, 98), (79, 46), (80, 46), (82, 46), (83, 46), (84, 46), (85, 46), (86, 46), (87, 46), (88, 46), (89, 98), (90, 46), (92, 46), (93, 46), (94, 46), (95, 46), (97, 46), (98, 46), (99, 46), (101, 46), (102, 46), (103, 46), (104, 46), (105, 46), (106, 46), (107, 46), (108, 46), (109, 46), (110, 46), (111, 46), (112, 46), (113, 46), (114, 46), (115, 46), (116, 46), (117, 46), (118, 46), (119, 46), (121, 46), (122, 46), (123, 46)]

theorem moves_checked81 : checksMoves BitboardDefense.targets x7_81 o7_81 moves81 = true := by
  decide +kernel


end FiveCube.H24Guard
