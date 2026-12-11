module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_80108000000 : Winning 30 0x200003 0x80108000000 :=
  nodePacked 11 2 false
    [(0x8c, .force 41 61 (.force 26 56 (.force 31 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))))),
    (0x5eff71fe73de7770, .force 3 2 (.force 15 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8000, .force 42 63 (.force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 56 26 (.force 8 24 (.force 25 59 (.fork 9 10 57))))))))),
    (0x8100840084010000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x2000020000000000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80120000000 : Winning 30 0x200003 0x80120000000 :=
  nodePacked 15 2 false
    [(0x7bde73de5bde7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8421842084010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80180000000 : Winning 30 0x200003 0x80180000000 :=
  nodePacked 25 2 false
    [(0xdfddd0de5ddddddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022232000002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x40020020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80200002000 : Winning 30 0x200003 0x80200002000 :=
  nodePacked 12 2 false
    [(0x7775b399fdddceec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x8880442000000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0xa004402020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 16 24 (.force 26 31 (.force 56 11 (.fork 48 32 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80202000000 : Winning 30 0x200003 0x80202000000 :=
  nodePacked 15 2 false
    [(0x800000000003bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8000420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xf7fff7fdf5df4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80208000000 : Winning 30 0x200003 0x80208000000 :=
  nodePacked 11 2 false
    [(0x40cc, .force 41 61 (.force 63 42 (.force 26 56 (.force 31 16 (.force 15 47 (.force 5 10 (.fork 37 48 53))))))),
    (0xdedef5ddf3df3310, .force 3 2 (.force 15 7 (.force 5 10 (.force 41 61 (.force 26 56 (.fork 37 48 53)))))),
    (0x21002000008020, .force 3 2 (.force 41 61 (.force 42 63 (.force 56 26 (.force 60 22 (.force 40 20 (.force 8 24 (.force 25 59 (.fork 9 10 57))))))))),
    (0x4000400, .force 3 2 (.force 7 15 (.force 41 61 (.force 22 60 (.force 37 52 (.force 5 53 (.force 6 4 (.fork 9 12 13)))))))),
    (0x2100020000000000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80220000000 : Winning 30 0x200003 0x80220000000 :=
  nodePacked 15 2 false
    [(0x7bde73dcdbde7bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8421842104010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80280000000 : Winning 30 0x200003 0x80280000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0xfffff7fd7fdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80408000000 : Winning 30 0x200003 0x80408000000 :=
  nodePacked 11 2 false
    [(0x5ede311273de73dc, .force 41 61 (.force 26 56 (.force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.fork 37 48 53))))))),
    (0x20002000008420, .force 3 2 (.force 41 61 (.force 22 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))),
    (0x8101c4c084010000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x2000020900000000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80480000000 : Winning 30 0x200003 0x80480000000 :=
  nodePacked 12 2 false
    [(0x7777b3bb5dddeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8888444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80800002000 : Winning 30 0x200003 0x80800002000 :=
  nodePacked 48 2 false
    [(0x7bde70567bde0bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0x8420050000005420, .force 3 2 (.force 16 32 (.force 33 18 (.force 41 61 (.force 26 31 (.fork 37 15 45)))))),
    (0x22184018000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [39, 47] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_10400040004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_4010400000004000,
     True.intro⟩

public theorem win_200003_80802000000 : Winning 30 0x200003 0x80802000000 :=
  nodePacked 48 2 false
    [(0x7bde735079de7fdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420042000000020, .force 16 32 (.force 3 2 (.force 33 18 (.force 41 61 (.force 26 31 (.force 56 11 (.fork 60 22 52))))))),
    (0x184018000, .force 3 2 (.force 41 61 (.force 33 18 (.force 37 45 (.force 53 5 (.fork 63 42 58)))))),
    (0x600000000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32)))))]
    [39, 47] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_402040004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_4000402000004000,
     True.intro⟩

public theorem win_200003_80808000000 : Winning 30 0x200003 0x80808000000 :=
  nodePacked 51 2 false
    [(0xd5d55550d5ddd5dc, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x2220222222002220, .force 2 3 (.force 34 17 (.force 50 18 (.force 48 49 (.force 16 32 (.force 26 31 (.force 38 14 (.fork 42 46 63)))))))),
    (0x2000500020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 54 (.force 25 9 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))))]
    [11, 39, 47, 59] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_88800000800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_88008000800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_800088000000800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_888000000800,
     True.intro⟩

public theorem win_200003_80820000000 : Winning 30 0x200003 0x80820000000 :=
  nodePacked 48 2 false
    [(0x7bde73500bde7fdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x420042000000020, .force 3 2 (.force 41 61 (.force 22 60 (.force 16 32 (.force 26 31 (.fork 18 30 33)))))),
    (0x5d0018000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45)))))),
    (0x8000000204000000, .force 3 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 52 56 (.force 4 36 (.force 55 38 (.force 54 53 (.force 57 51 (.force 9 25 (.fork 12 6 8)))))))))))]
    [39, 47] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_20400040004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_4020400000004000,
     True.intro⟩

public theorem win_200003_80880000000 : Winning 30 0x200003 0x80880000000 :=
  nodePacked 15 2 false
    [(0x3adc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 22 60 (.force 26 56 (.force 48 37 (.fork 18 30 33))))))),
    (0xffff77777fdf4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [39, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_88880000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_880880000000,
     True.intro⟩

public theorem win_200003_81000002000 : Winning 30 0x200003 0x81000002000 :=
  nodePacked 48 2 false
    [(0xa808e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xfff47760ffd0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_81000008000 : Winning 30 0x200003 0x81000008000 :=
  nodePacked 25 2 false
    [(0xddfdd5cddddd5ddc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_81002000000 : Winning 30 0x200003 0x81002000000 :=
  nodePacked 48 2 false
    [(0xa808e000e000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0xfff47760fdd0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_81008000000 : Winning 30 0x200003 0x81008000000 :=
  nodePacked 11 2 false
    [(0x5ede714673de73dc, .force 41 61 (.force 63 42 (.force 26 56 (.force 31 16 (.force 15 47 (.force 5 10 (.fork 37 48 53))))))),
    (0x20002000008420, .force 3 2 (.force 41 61 (.force 22 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))),
    (0x8101848984010000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x2000020000000000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_81020000000 : Winning 30 0x200003 0x81020000000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0xfff0f7e0dfd8fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_81080000000 : Winning 30 0x200003 0x81080000000 :=
  nodePacked 25 2 false
    [(0xdfddd0cf5ddddddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022230000002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x42020020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_82000002000 : Winning 30 0x200003 0x82000002000 :=
  nodePacked 25 2 false
    [(0x7f77309eddddceec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080c74000001110, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x120020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61)))))),
    (0x8000000000000, .force 29 17 (.force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.fork 63 42 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_82008000000 : Winning 30 0x200003 0x82008000000 :=
  nodePacked 12 2 false
    [(0x7777b31fd5dd66ec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x8800c000008110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8000440022020000, .force 4 8 (.force 3 2 (.force 9 6 (.force 41 61 (.force 38 55 (.force 44 35 (.fork 60 22 28)))))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_402040004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_4000402040000000,
     True.intro⟩

public theorem win_200003_82020000000 : Winning 30 0x200003 0x82020000000 :=
  nodePacked 38 2 false
    [(0x7775b39bddddceec, .force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x80000000001110, .force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63)))))),
    (0x880a440402022000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 22 54 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_82080000000 : Winning 30 0x200003 0x82080000000 :=
  nodePacked 12 2 false
    [(0x7777b39f5dddeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x800000000000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_84000002000 : Winning 30 0x200003 0x84000002000 :=
  nodePacked 48 2 false
    [(0x7bde739e7bde0fdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x842004208400d020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_84000008000 : Winning 30 0x200003 0x84000008000 :=
  nodePacked 25 2 false
    [(0xddfdd59ddddd5ddc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202220022020, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57)))))),
    (0x2200020000000200, .force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 42 63 (.fork 37 13 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_84008000000 : Winning 30 0x200003 0x84008000000 :=
  nodePacked 11 2 false
    [(0xc, .force 41 61 (.force 26 56 (.force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.fork 37 48 53))))))),
    (0x7bde739f73de3310, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))),
    (0x42084200000c4e0, .force 3 2 (.force 41 61 (.force 22 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))),
    (0x8001000084010000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_84020000000 : Winning 30 0x200003 0x84020000000 :=
  nodePacked 37 2 false
    [(0xddddd59ddddddddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_84080000000 : Winning 30 0x200003 0x84080000000 :=
  nodePacked 37 2 false
    [(0xddddd59d7ddddddc, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x2202220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_88000001000 : Winning 30 0x200003 0x88000001000 :=
  nodePacked 37 2 false
    [(0x7bde7356fbde6bdc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8401040104018400, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))]
    [35, 47] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_808802000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_880802000000,
     True.intro⟩

public theorem win_200003_88000002000 : Winning 30 0x200003 0x88000002000 :=
  nodePacked 35 2 false
    [(0xc, .force 63 42 (.force 41 61 (.force 38 44 (.force 55 4 (.force 51 59 (.force 17 34 (.fork 25 12 29))))))),
    (0xdff3c533ddd1cff0, .force 41 61 (.force 3 2 (.force 51 19 (.force 17 34 (.force 38 44 (.fork 25 12 29)))))),
    (0x4020001000, .force 3 2 (.force 51 19 (.force 17 34 (.force 49 33 (.force 50 48 (.force 61 41 (.force 57 53 (.force 60 54 (.fork 63 42 62))))))))),
    (0xc0004020e0000, .force 3 2 (.force 41 61 (.force 22 60 (.force 38 44 (.force 4 55 (.force 12 8 (.fork 6 9 54))))))),
    (0x20000000000, .force 42 63 (.force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))))),
    (0x2000300000000000, .force 3 2 (.force 51 19 (.force 17 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_88008000000 : Winning 30 0x200003 0x88008000000 :=
  nodePacked 15 2 false
    [(0x32dc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xf7ff7777f7df4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [11, 35, 47, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_88008000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_88808000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_888008000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_800088008000000,
     True.intro⟩

public theorem win_200003_88020000000 : Winning 30 0x200003 0x88020000000 :=
  nodePacked 48 2 false
    [(0xe00060006000c, .force 63 42 (.force 16 32 (.force 53 58 (.force 37 5 (.fork 26 15 31))))),
    (0xfff07770dfd8fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [35, 47] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_20400040004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_4020400040000000,
     True.intro⟩

public theorem win_200003_88080000000 : Winning 30 0x200003 0x88080000000 :=
  nodePacked 35 2 false
    [(0x5777e13355dde6ec, .force 63 42 (.force 41 61 (.force 38 44 (.force 55 4 (.force 51 59 (.force 17 34 (.fork 25 12 29))))))),
    (0x8880144000001910, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 41 61 (.force 57 9 (.fork 60 22 54))))))),
    (0x800042a020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 38 44 (.force 4 55 (.force 12 8 (.fork 6 9 54))))))),
    (0x2000020000000000, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_90000000100 : Winning 30 0x200003 0x90000000100 :=
  nodePacked 37 2 false
    [(0xdeddd4dddcdddcdc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [24, 56] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000b0000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000e0000000,
     True.intro⟩

public theorem win_200003_90000002000 : Winning 30 0x200003 0x90000002000 :=
  nodePacked 51 2 false
    [(0x57f790bbddddceec, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x2800624022001110, .force 42 63 (.force 3 2 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000040400020000, .force 41 61 (.force 3 2 (.force 35 19 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_90000008000 : Winning 30 0x200003 0x90000008000 :=
  nodePacked 25 2 false
    [(0xddfdd4dddddd5ddc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 42 63 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 8 4 59))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_90002000000 : Winning 30 0x200003 0x90002000000 :=
  nodePacked 15 2 false
    [(0x7bde70df79de7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x8000040000000420, .force 41 61 (.force 3 2 (.force 11 7 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x421822084010000, .force 42 63 (.force 3 2 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_90008000000 : Winning 30 0x200003 0x90008000000 :=
  nodePacked 11 2 false
    [(0x12022002404040cc, .force 63 42 (.force 41 61 (.force 26 56 (.force 31 16 (.force 15 47 (.force 5 10 (.fork 37 48 53))))))),
    (0xcdddd4ddb79f3310, .force 41 61 (.force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 45 33 (.fork 60 22 30))))))),
    (0x20002000008420, .force 41 61 (.force 3 2 (.force 22 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))),
    (0x2000020000000000, .force 42 63 (.force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_90020000000 : Winning 30 0x200003 0x90020000000 :=
  nodePacked 37 2 false
    [(0xddddd4dddddddddc, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 42 63 (.force 5 53 (.force 15 10 (.force 48 26 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_90080000000 : Winning 30 0x200003 0x90080000000 :=
  nodePacked 25 2 false
    [(0xddddf4dd5ddddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 38 51 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_a0000002000 : Winning 30 0x200003 0xa0000002000 :=
  nodePacked 48 2 false
    [(0x7bde70de7bde0fdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x842080008400d020, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x12100010000, .force 42 63 (.force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_10444000000000,
     True.intro⟩

public theorem win_200003_a0000100000 : Winning 30 0x200003 0xa0000100000 :=
  nodePacked 25 2 false
    [(0x800000000000c, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))))),
    (0xfff4f0f1ddc0fff0, .force 3 2 (.force 17 29 (.force 33 49 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x3010e200f0000, .force 42 63 (.force 3 2 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000800000018000,
     True.intro⟩

public theorem win_200003_a0000800000 : Winning 30 0x200003 0xa0000800000 :=
  nodePacked 12 2 false
    [(0xee64, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x10000000110, .force 42 63 (.force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xfffff0ffff5f0080, .force 3 2 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [3, 42] (by decide +kernel)
    ⟨moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym179 (by decide +kernel) (by decide +kernel) win_2004408400_1840100000001),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_444020000000,
     True.intro⟩

public theorem win_200003_a0008000000 : Winning 30 0x200003 0xa0008000000 :=
  nodePacked 25 2 false
    [(0x7777b0bbd5dde7ec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8080404000001010, .force 3 2 (.force 17 29 (.force 33 49 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x8010400000000, .force 42 63 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))))]
    [11, 17, 29, 42, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_808800008000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004208088_1000000460820)),
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 59 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004218088_21000080460800))),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000800800008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_880800008000,
     True.intro⟩

public theorem win_200003_a0020000000 : Winning 30 0x200003 0xa0020000000 :=
  nodePacked 37 2 false
    [(0x7bde70df5bde7bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20010000000420, .force 42 63 (.force 3 2 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))))))),
    (0x8401800084010000, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000800000008100,
     True.intro⟩

public theorem win_200003_a0080000000 : Winning 30 0x200003 0xa0080000000 :=
  nodePacked 5 2 false
    [(0x10000003ad4, .force 42 63 (.force 15 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x8408, .force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0xfffff0ff7fdf4100, .force 3 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_e0080000000,
     True.intro⟩

public theorem win_200003_c0000000100 : Winning 30 0x200003 0xc0000000100 :=
  nodePacked 25 2 false
    [(0xddfdd1dddddddcdc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200202000002220, .force 17 29 (.force 3 2 (.force 51 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))),
    (0x2000220020000, .force 41 61 (.force 3 2 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000800000808000,
     True.intro⟩

public theorem win_200003_c0000002000 : Winning 30 0x200003 0xc0000002000 :=
  nodePacked 48 2 false
    [(0x400004, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 53 5 (.force 56 11 (.force 52 60 (.force 55 54 (.force 38 4 (.force 36 39 (.force 50 14 (.force 12 24 (.fork 51 25 49))))))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 52 60 (.force 37 15 (.force 7 22 (.force 5 53 (.force 4 6 (.force 36 20 (.fork 38 39 55))))))))))),
    (0xbff47070ff90dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800100010000, .force 41 61 (.force 3 2 (.force 18 33 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0x400a018e000e0000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_10444000000000,
     True.intro⟩

public theorem win_200003_c0008000000 : Winning 30 0x200003 0xc0008000000 :=
  nodePacked 25 2 false
    [(0xd5ddf1ddd5ddd5dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2220002000002220, .force 17 29 (.force 3 2 (.force 51 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [11, 41, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000808800000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000800800008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000880800000000,
     True.intro⟩

public theorem win_200003_c0020000000 : Winning 30 0x200003 0xc0020000000 :=
  nodePacked 37 2 false
    [(0xddddd1dddddddddc, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x20000000000220, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202200202022000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000800000008100,
     True.intro⟩

public theorem win_200003_c0080000000 : Winning 30 0x200003 0xc0080000000 :=
  nodePacked 5 2 false
    [(0xddddd1dd7ddddddc, .force 41 61 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25))))),
    (0x2200, .force 41 61 (.force 3 2 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 37 48 53)))))),
    (0x2222202202020000, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_e0080000000,
     True.intro⟩

public theorem win_200003_100000000108 : Winning 30 0x200003 0x100000000108 :=
  nodePacked 51 2 false
    [(0x7777abbbddddeee4, .force 17 34 (.force 25 29 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x8880444000001010, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x422020000, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000002008 : Winning 30 0x200003 0x100000002008 :=
  nodePacked 51 2 false
    [(0x7777ebbbddddcee4, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x420021110, .force 61 41 (.force 63 42 (.force 60 62 (.force 57 54 (.force 53 49 (.force 59 55 (.fork 58 48 56))))))),
    (0x880004002000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26)))))))),
    (0x8000040000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 61 41 (.force 53 57 (.force 37 5 (.force 26 15 (.fork 16 31 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000100100 : Winning 30 0x200003 0x100000100100 :=
  nodePacked 37 2 false
    [(0x7fde6bdefbce70dc, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x8001840104018e00, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000102000 : Winning 30 0x200003 0x100000102000 :=
  nodePacked 48 2 false
    [(0x7bdeeace7bce5bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420053084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000400100 : Winning 30 0x200003 0x100000400100 :=
  nodePacked 37 2 false
    [(0x7bde6bdf7b9e70dc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.force 3 2 (.fork 33 18 45)))))),
    (0x8401840084018e00, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000402000 : Winning 30 0x200003 0x100000402000 :=
  nodePacked 48 2 false
    [(0x7bfe6ace7b9e5bdc, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x8400813080008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 33 17 (.fork 3 2 18)))))),
    (0x4000000, .force 32 16 (.force 3 2 (.force 41 61 (.force 42 63 (.force 37 47 (.fork 33 18 45)))))),
    (0x40000000000, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100002000008 : Winning 30 0x200003 0x100002000008 :=
  nodePacked 37 2 false
    [(0x7bde6bdef0de7bd4, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x40000000d018420, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 42 63 (.fork 32 35 47)))))),
    (0x1800100000000, .force 61 41 (.force 5 53 (.force 15 10 (.force 63 42 (.force 60 62 (.force 45 30 (.fork 13 9 29))))))),
    (0x40000000000, .force 5 53 (.force 61 41 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.force 60 62 (.force 45 30 (.fork 13 9 29))))))))),
    (0x20000000000000, .force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.fork 40 20 43)))))))),
    (0x8000000000000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.force 15 10 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100002100000 : Winning 30 0x200003 0x100002100000 :=
  nodePacked 48 2 false
    [(0x73deebde79ce7adc, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0x8c20042084008520, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100008000004 : Winning 30 0x200003 0x100008000004 :=
  nodePacked 25 3 false
    [(0xddfdedddd5ddddd8, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 43 40 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100008000008 : Winning 30 0x200003 0x100008000008 :=
  nodePacked 25 2 false
    [(0xddddedddd5ddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 11 10 (.force 56 26 (.fork 40 24 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100008100000 : Winning 30 0x200003 0x100008100000 :=
  nodePacked 25 2 false
    [(0xddfdedddd5cddddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
