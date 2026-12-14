import FiveCube.RegularTwoH7.Leaves6

namespace FiveCube.RegularTwoH7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def moves_2251 : List (Fin 125 × Fin 125) :=
  [(3, 100), (5, 100), (6, 100), (7, 100), (8, 100), (9, 100), (10, 100), (11, 100), (12, 100), (13, 100), (14, 100), (15, 100), (16, 100), (17, 100), (18, 100), (19, 100), (21, 100), (22, 100), (23, 100), (25, 100), (26, 100), (28, 100), (29, 100), (35, 100), (36, 100), (37, 100), (38, 100), (39, 100), (40, 104), (41, 100), (42, 100), (43, 100), (44, 100), (45, 100), (46, 100), (47, 100), (48, 100), (49, 100), (50, 100), (51, 100), (52, 100), (53, 100), (54, 100), (55, 100), (56, 100), (57, 100), (58, 100), (59, 100), (61, 100), (63, 100), (64, 100), (65, 100), (66, 100), (67, 100), (68, 100), (69, 100), (70, 100), (71, 100), (72, 100), (73, 100), (74, 100), (75, 100), (76, 100), (77, 100), (78, 100), (79, 100), (80, 104), (81, 100), (82, 100), (83, 100), (84, 100), (85, 100), (86, 100), (87, 100), (88, 100), (89, 100), (90, 104), (92, 100), (93, 100), (94, 100), (95, 104), (96, 100), (97, 100), (98, 100), (99, 100), (100, 104), (101, 100), (102, 100), (103, 100), (104, 100), (105, 104), (106, 100), (107, 100), (108, 100), (109, 100), (110, 104), (111, 100), (112, 100), (113, 100), (114, 100), (115, 100), (116, 100), (117, 100), (118, 100), (119, 100), (121, 100), (122, 100), (123, 100), (124, 100)]

theorem moves_2251_proofs : MoveProofs BitboardDefense.targets
    (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (2 : Fin 125)) moves_2251 :=
  ⟨response0, response1, response2, response3, response4, response5, response6, response7, response8, response9, response10, response11, response12, response13, response14, response15, response16, response17, response18, response19, response20, response21, response22, response23, response24, response25, response26, response27, response28, response29, response30, response31, response32, response33, response34, response35, response36, response37, response38, response39, response40, response41, response42, response43, response44, response45, response46, response47, response48, response49, response50, response51, response52, response53, response54, response55, response56, response57, response58, response59, response60, response61, response62, response63, response64, response65, response66, response67, response68, response69, response70, response71, response72, response73, response74, response75, response76, response77, response78, response79, response80, response81, response82, response83, response84, response85, response86, response87, response88, response89, response90, response91, response92, response93, response94, response95, response96, response97, response98, response99, response100, response101, response102, response103, response104, response105, response106, response107, response108, True.intro⟩

theorem complete_book_2251 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (2 : Fin 125))) :=
  BitboardDefense.moves_book (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (2 : Fin 125)) moves_2251
    (by decide +kernel) moves_2251_proofs

def moves_142514 : List (Fin 125 × Fin 125) :=
  [(3, 20), (5, 20), (6, 20), (8, 20), (9, 20), (10, 20), (11, 20), (12, 20), (13, 20), (14, 20), (15, 20), (16, 20), (17, 20), (18, 20), (19, 20), (20, 24), (21, 20), (22, 20), (23, 20), (24, 20), (25, 20), (26, 20), (27, 20), (28, 20), (29, 20), (35, 20), (36, 20), (37, 20), (38, 20), (39, 20), (40, 24), (41, 20), (42, 20), (43, 20), (44, 20), (45, 24), (46, 20), (47, 20), (48, 20), (49, 20), (50, 20), (51, 20), (52, 20), (53, 20), (54, 20), (55, 20), (56, 20), (57, 20), (58, 20), (59, 20), (61, 20), (63, 20), (64, 20), (65, 20), (66, 20), (67, 20), (68, 20), (69, 20), (70, 24), (71, 20), (72, 20), (73, 20), (74, 20), (75, 20), (76, 20), (77, 20), (78, 20), (79, 20), (80, 24), (81, 20), (82, 20), (83, 20), (84, 20), (85, 20), (86, 20), (87, 20), (88, 20), (89, 20), (90, 24), (92, 20), (93, 20), (94, 20), (95, 20), (96, 20), (97, 20), (98, 20), (99, 20), (101, 20), (102, 20), (103, 20), (105, 20), (106, 20), (107, 20), (108, 20), (109, 20), (110, 20), (111, 20), (112, 20), (113, 20), (114, 20), (115, 24), (116, 20), (117, 20), (118, 20), (119, 20), (121, 20), (122, 20), (123, 20), (124, 20)]

theorem moves_142514_proofs : MoveProofs BitboardDefense.targets
    (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (2 : Fin 125)) moves_142514 :=
  ⟨response109, response110, response111, response112, response113, response114, response115, response116, response117, response118, response119, response120, response121, response122, response123, response124, response125, response126, response127, response128, response129, response130, response131, response132, response133, response134, response135, response136, response137, response138, response139, response140, response141, response142, response143, response144, response145, response146, response147, response148, response149, response150, response151, response152, response153, response154, response155, response156, response157, response158, response159, response160, response161, response162, response163, response164, response165, response166, response167, response168, response169, response170, response171, response172, response173, response174, response175, response176, response177, response178, response179, response180, response181, response182, response183, response184, response185, response186, response187, response188, response189, response190, response191, response192, response193, response194, response195, response196, response197, response198, response199, response200, response201, response202, response203, response204, response205, response206, response207, response208, response209, response210, response211, response212, response213, response214, response215, response216, response217, True.intro⟩

theorem complete_book_142514 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (2 : Fin 125))) :=
  BitboardDefense.moves_book (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (2 : Fin 125)) moves_142514
    (by decide +kernel) moves_142514_proofs


end FiveCube.RegularTwoH7
