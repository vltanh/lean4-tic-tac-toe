module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_1000000082000000 : Winning 30 0x200003 0x1000000082000000 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xeff4fff07dd0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000088000000 : Winning 30 0x200003 0x1000000088000000 :=
  nodePacked 12 2 false
    [(0x6f77bbbb5555eeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0x8088444422020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [19, 23] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000d0000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000e0000000,
     True.intro⟩

public theorem win_200003_10000000a0000000 : Winning 30 0x200003 0x10000000a0000000 :=
  nodePacked 15 2 false
    [(0x6bde7bde0bde7bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 63 42 (.force 41 61 (.force 3 2 (.force 23 43 (.force 22 20 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 18 30 33))))))))),
    (0x8421842104010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_10000000b0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_10000000e0000000,
     True.intro⟩

public theorem win_200003_1000000100000100 : Winning 30 0x200003 0x1000000100000100 :=
  nodePacked 15 2 false
    [(0x58dc, .force 5 10 (.force 9 13 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))),
    (0x2620, .force 3 2 (.force 41 61 (.force 11 7 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xeffffffeffdf0000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000100000200 : Winning 30 0x200003 0x1000000100000200 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xeff0fff0ffd0fdf0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000100000800 : Winning 30 0x200003 0x1000000100000800 :=
  nodePacked 25 2 false
    [(0x67f7bbb0dddde6ec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444e00001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000100001000 : Winning 30 0x200003 0x1000000100001000 :=
  nodePacked 37 2 false
    [(0x6bde6bde6bde6bdc, .force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 15 26 (.force 7 11 (.force 22 52 (.force 23 20 (.fork 63 42 43))))))))),
    (0x8401840084018400, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45)))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_7800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_e800000,
     True.intro⟩

public theorem win_200003_1000000100002000 : Winning 30 0x200003 0x1000000100002000 :=
  nodePacked 51 2 false
    [(0xf77bbbaddddceec, .force 42 63 (.force 34 17 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xe080444020001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x402020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000100008000 : Winning 30 0x200003 0x1000000100008000 :=
  nodePacked 25 2 false
    [(0x67f79bb09ddd6eec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808404000001110, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x40e20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4004024000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4024004000,
     True.intro⟩

public theorem win_200003_1000000101000000 : Winning 30 0x200003 0x1000000101000000 :=
  nodePacked 25 2 false
    [(0x67f7bbb0dcddeeec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444e00001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000102000000 : Winning 30 0x200003 0x1000000102000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xeffffffefddf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000104000000 : Winning 30 0x200003 0x1000000104000000 :=
  nodePacked 25 2 false
    [(0xcdddddd0d9dddfdc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2222222000002020, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xe20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000108000000 : Winning 30 0x200003 0x1000000108000000 :=
  nodePacked 15 2 false
    [(0x6bde7bde73de7bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8421842084010000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000120000000 : Winning 30 0x200003 0x1000000120000000 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 42 63 (.force 34 17 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xeff0fff0dfd0fff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 55 59 (.force 38 4 (.fork 41 44 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000180000000 : Winning 30 0x200003 0x1000000180000000 :=
  nodePacked 25 2 false
    [(0x6f773b9a5dddeeec, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8088c44400001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2020020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000200002000 : Winning 30 0x200003 0x1000000200002000 :=
  nodePacked 15 2 false
    [(0x6bde7bdd7bde5bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x421002004010420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8000840080000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000202000000 : Winning 30 0x200003 0x1000000202000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xeffffffdfddf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000208000000 : Winning 30 0x200003 0x1000000208000000 :=
  nodePacked 15 2 false
    [(0x6bde7bdd73de7bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8421842084010000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000220000000 : Winning 30 0x200003 0x1000000220000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 63 42 (.force 3 2 (.force 11 7 (.force 31 47 (.force 26 16 (.fork 41 56 61)))))),
    (0xeffffffddfdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000280000000 : Winning 30 0x200003 0x1000000280000000 :=
  nodePacked 12 2 false
    [(0x6f77bbb95dddeeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0x8088444422020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000800002000 : Winning 30 0x200003 0x1000000800002000 :=
  nodePacked 15 2 false
    [(0xbdefbd67bde5bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x2421002104010420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xc000040080000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000802000000 : Winning 30 0x200003 0x1000000802000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xeffffff7fddf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000808000000 : Winning 30 0x200003 0x1000000808000000 :=
  nodePacked 25 2 false
    [(0x6f77bbb3d5ddeeec, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8088444000001110, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x420020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000820000000 : Winning 30 0x200003 0x1000000820000000 :=
  nodePacked 37 2 false
    [(0x6bde7bd6dbde7bdc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000880000000 : Winning 30 0x200003 0x1000000880000000 :=
  nodePacked 37 2 false
    [(0x6bde7bd67bde7bdc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000001000002000 : Winning 30 0x200003 0x1000001000002000 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xeff4ffe0ffd0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000001000008000 : Winning 30 0x200003 0x1000001000008000 :=
  nodePacked 25 2 false
    [(0x6f779bab9ddd6eec, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8088440400001110, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x4020020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 8 4 (.fork 42 59 63))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4004014000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4014004000,
     True.intro⟩

public theorem win_200003_1000001002000000 : Winning 30 0x200003 0x1000001002000000 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26))))),
    (0xeff4ffe0fdd0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000001008000000 : Winning 30 0x200003 0x1000001008000000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26))))),
    (0xeff0ffe0f7d8fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000001020000000 : Winning 30 0x200003 0x1000001020000000 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0xeff4ffe0dfd0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000001080000000 : Winning 30 0x200003 0x1000001080000000 :=
  nodePacked 37 2 false
    [(0x6bde7bce7bde7bdc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000002000002000 : Winning 30 0x200003 0x1000002000002000 :=
  nodePacked 25 2 false
    [(0x6f773b9addddceec, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x88000000000110, .force 29 17 (.force 41 61 (.force 3 2 (.force 63 42 (.force 12 46 (.fork 9 6 57)))))),
    (0x8000040000001000, .force 17 29 (.force 61 41 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))))),
    (0xc04520020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000002008000000 : Winning 30 0x200003 0x1000002008000000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xeff4ffd0f7d0fff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000002020000000 : Winning 30 0x200003 0x1000002020000000 :=
  nodePacked 51 2 false
    [(0x1000b000d000c, .force 42 63 (.force 34 17 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xeff4ffd0dfd0fff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x2000400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000002080000000 : Winning 30 0x200003 0x1000002080000000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0xeff4ffd07fd0fff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000004000002000 : Winning 30 0x200003 0x1000004000002000 :=
  nodePacked 48 2 false
    [(0xa120e000e000c, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0xeff4edb0ffd0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.force 33 18 (.fork 41 45 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000004000008000 : Winning 30 0x200003 0x1000004000008000 :=
  nodePacked 25 2 false
    [(0xcddddd9d9ddd0fdc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2220022000007020, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000220020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 3 2 (.force 9 6 (.fork 41 57 61))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1004004004000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000004004004000,
     True.intro⟩

public theorem win_200003_1000004020000000 : Winning 30 0x200003 0x1000004020000000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0xeff0ffb0dfd8fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000004080000000 : Winning 30 0x200003 0x1000004080000000 :=
  nodePacked 37 2 false
    [(0xcddddd9f5ddddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x2202220022022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000008000001000 : Winning 30 0x200003 0x1000008000001000 :=
  nodePacked 37 2 false
    [(0x6bde6b5eebde6bdc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45)))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_807000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_80e000000,
     True.intro⟩

public theorem win_200003_1000008000002000 : Winning 30 0x200003 0x1000008000002000 :=
  nodePacked 51 2 false
    [(0x6777fb3bddddceec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 55 59 (.force 38 4 (.fork 41 44 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000008000008000 : Winning 30 0x200003 0x1000008000008000 :=
  nodePacked 51 2 false
    [(0x6777db3b9ddd6eec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_1048000008000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_1208000008000000,
     True.intro⟩

public theorem win_200003_1000008008000000 : Winning 30 0x200003 0x1000008008000000 :=
  nodePacked 15 2 false
    [(0x6ece7b5f73de7bdc, .force 5 10 (.force 37 53 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8131842084010000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000008020000000 : Winning 30 0x200003 0x1000008020000000 :=
  nodePacked 37 2 false
    [(0x6bde7b5edbde7bdc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000008080000000 : Winning 30 0x200003 0x1000008080000000 :=
  nodePacked 37 2 false
    [(0xcddddd5d7ddddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x2202220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000010000000100 : Winning 30 0x200003 0x1000010000000100 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xeef0fef0fed8fef0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [24, 56] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_8000700000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_8000d00000000,
     True.intro⟩

public theorem win_200003_1000010000002000 : Winning 30 0x200003 0x1000010000002000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xeff4fef0ffd0dff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 55 59 (.force 38 4 (.fork 41 44 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000010000008000 : Winning 30 0x200003 0x1000010000008000 :=
  nodePacked 25 2 false
    [(0x67f79abb9ddd6eec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444400001110, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4004084000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4084004000,
     True.intro⟩

public theorem win_200003_1000010002000000 : Winning 30 0x200003 0x1000010002000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xeffffefffddf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000010008000000 : Winning 30 0x200003 0x1000010008000000 :=
  nodePacked 51 2 false
    [(0x67f7babbd5ddeeec, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8800444022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000010020000000 : Winning 30 0x200003 0x1000010020000000 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xeff4fef0dfd0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000010080000000 : Winning 30 0x200003 0x1000010080000000 :=
  nodePacked 37 2 false
    [(0x6bde7ade7bde7bdc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000020000000100 : Winning 30 0x200003 0x1000020000000100 :=
  nodePacked 17 2 false
    [(0x7000b00050004, .force 25 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0xeff0fdf0ffd8fef0, .force 3 2 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x8000400000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_2004808000,
     True.intro⟩

public theorem win_200003_1000020000100000 : Winning 30 0x200003 0x1000020000100000 :=
  nodePacked 25 2 false
    [(0x8000000000004, .force 63 42 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))))),
    (0xedb4fdf0ddc8fff0, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x243000f20070000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2004018000,
     True.intro⟩

public theorem win_200003_1000020008000000 : Winning 30 0x200003 0x1000020008000000 :=
  nodePacked 37 2 false
    [(0x8004, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0x20000000007f70, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xefdffddff7df0080, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_102004008000,
     True.intro⟩

public theorem win_200003_1000020080000000 : Winning 30 0x200003 0x1000020080000000 :=
  nodePacked 25 2 false
    [(0x8000000000004, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))))),
    (0xeff0fdf00dd8fff0, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x7000f70070000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2404008000,
     True.intro⟩

public theorem win_200003_1000040000000100 : Winning 30 0x200003 0x1000040000000100 :=
  nodePacked 25 2 false
    [(0xcdddd9dddddddedc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x222002200000020, .force 17 29 (.force 51 34 (.force 38 12 (.force 3 2 (.force 41 61 (.fork 35 19 44)))))),
    (0x200000002000, .force 3 2 (.force 61 41 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51))))))),
    (0x20000, .force 3 2 (.force 41 61 (.force 9 57 (.force 6 12 (.force 5 13 (.force 7 4 (.fork 15 10 11))))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 3 2 (.force 12 6 (.fork 51 34 38)))))))),
    (0x20000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x2000000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 3 2 (.force 12 6 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000040020000000 : Winning 30 0x200003 0x1000040020000000 :=
  nodePacked 48 2 false
    [(0x400000000040000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.fork 51 34 50)))))))),
    (0xaff4fbf0df90fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 35 32 (.force 41 61 (.force 38 44 (.force 4 55 (.force 12 8 (.force 36 24 (.fork 37 39 45))))))))))),
    (0xa000e000e0000, .force 16 32 (.force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.fork 15 7 37)))))),
    (0x100000000, .force 3 2 (.force 33 18 (.force 49 17 (.force 41 61 (.force 37 45 (.force 13 25 (.fork 5 9 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000080000000100 : Winning 30 0x200003 0x1000080000000100 :=
  nodePacked 51 2 false
    [(0x6777a3bbcdddeeec, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880544032001010, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000080000002000 : Winning 30 0x200003 0x1000080000002000 :=
  nodePacked 51 2 false
    [(0x3808b000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xeff47770ffd0dff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000080008000000 : Winning 30 0x200003 0x1000080008000000 :=
  nodePacked 11 2 false
    [(0x400000000040008c, .force 63 42 (.force 41 61 (.force 26 56 (.force 31 16 (.force 15 47 (.force 5 10 (.fork 37 48 53))))))),
    (0xeee71ff739e7770, .force 41 61 (.force 63 42 (.force 3 2 (.force 15 7 (.force 26 56 (.fork 31 16 47)))))),
    (0x8000, .force 3 2 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 33 18 (.force 63 42 (.force 53 58 (.fork 37 5 45))))))))),
    (0x8111840084010000, .force 3 2 (.force 15 7 (.force 5 10 (.force 13 9 (.force 14 12 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))))),
    (0x2000020000000000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000080020000000 : Winning 30 0x200003 0x1000080020000000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0xeff0f7f0dfd8fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000080080000000 : Winning 30 0x200003 0x1000080080000000 :=
  nodePacked 37 2 false
    [(0xcdddd5df5ddddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x2202220022022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000100000000100 : Winning 30 0x200003 0x1000100000000100 :=
  nodePacked 12 2 false
    [(0xc, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 9 57 (.force 5 13 (.force 53 37 (.force 48 58 (.force 24 36 (.force 26 27 (.fork 16 31 32))))))))))),
    (0xd95edbbdd9da8b0, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x2020000000004640, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))),
    (0x24a024422420000, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xc000000000000000, .force 3 2 (.force 9 6 (.force 13 5 (.force 61 41 (.force 29 45 (.force 17 25 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
