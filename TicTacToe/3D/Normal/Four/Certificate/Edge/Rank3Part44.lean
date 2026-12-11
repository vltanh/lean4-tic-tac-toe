module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_1000000000082000 : Winning 30 0x200003 0x1000000000082000 :=
  nodePacked 48 2 false
    [(0x6bdefbde7bd65bdc, .force 63 42 (.force 53 58 (.force 16 32 (.force 37 5 (.fork 26 15 31))))),
    (0x8420040084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2100010000, .force 3 2 (.force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.fork 33 17 18))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000100100 : Winning 30 0x200003 0x1000000000100100 :=
  nodePacked 37 2 false
    [(0x63defbde79ce7adc, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000002000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8c01040184018400, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000102000 : Winning 30 0x200003 0x1000000000102000 :=
  nodePacked 48 2 false
    [(0x6bde7bde7bce5fdc, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000400100 : Winning 30 0x200003 0x1000000000400100 :=
  nodePacked 51 2 false
    [(0x4007000a000d0004, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x40000000008, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0xaff0fbf1ff90fef0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 41 61 (.force 3 2 (.force 35 19 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000402000 : Winning 30 0x200003 0x1000000000402000 :=
  nodePacked 51 2 false
    [(0x4003000b000d0004, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8, .force 41 61 (.force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29)))))),
    (0xaff4fbf0ff90dff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25)))))),
    (0x40000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.fork 61 41 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000800040 : Winning 30 0x200003 0x1000000000800040 :=
  nodePacked 51 2 false
    [(0x6777bbbbdd5defac, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x8880444022001010, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 41 61 (.force 3 2 (.force 63 42 (.force 35 19 (.force 38 44 (.fork 55 4 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000800080 : Winning 30 0x200003 0x1000000000800080 :=
  nodePacked 55 2 false
    [(0x6777bbbbdd5dee6c, .force 63 42 (.force 51 59 (.force 17 34 (.force 25 29 (.fork 38 4 12))))),
    (0x4000001010, .force 3 2 (.force 41 61 (.force 63 42 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.force 37 45 (.force 5 53 (.force 15 10 (.fork 48 18 26))))))))))),
    (0x400000000100, .force 38 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x808000402020000, .force 4 38 (.force 3 2 (.force 61 41 (.force 12 8 (.force 9 6 (.force 13 5 (.force 29 45 (.fork 63 42 46)))))))),
    (0x8000040020000000, .force 4 38 (.force 3 2 (.force 61 41 (.force 12 8 (.force 9 6 (.force 5 13 (.force 53 37 (.force 49 57 (.force 33 17 (.force 48 18 (.force 36 24 (.fork 52 20 54))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000800100 : Winning 30 0x200003 0x1000000000800100 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xeff4fff0ff50fef0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000800200 : Winning 30 0x200003 0x1000000000800200 :=
  nodePacked 51 2 false
    [(0x6777fbbbdd5decec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000800800 : Winning 30 0x200003 0x1000000000800800 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xeff4fff0ff50f7f0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000802000 : Winning 30 0x200003 0x1000000000802000 :=
  nodePacked 51 2 false
    [(0x6777fbbbdd5dceec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 55 59 (.force 38 4 (.fork 41 44 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000808000 : Winning 30 0x200003 0x1000000000808000 :=
  nodePacked 25 2 false
    [(0x6f779bbb9d5d6eec, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8088444400001110, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4004104000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4104004000,
     True.intro⟩

public theorem win_200003_1000000001000100 : Winning 30 0x200003 0x1000000001000100 :=
  nodePacked 48 2 false
    [(0x6afe7ade7ade7adc, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x8400842084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_8000700000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_8000b00000000,
     True.intro⟩

public theorem win_200003_1000000001002000 : Winning 30 0x200003 0x1000000001002000 :=
  nodePacked 48 2 false
    [(0x6bdefbde7ade5bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420042084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000001008000 : Winning 30 0x200003 0x1000000001008000 :=
  nodePacked 25 2 false
    [(0x67779bbb9cdd6fec, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x8888444400001010, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4004004080000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4004084000,
     True.intro⟩

public theorem win_200003_1000000002000040 : Winning 30 0x200003 0x1000000002000040 :=
  nodePacked 48 2 false
    [(0xa000e000e440c, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0xeff4fff0fdd0bbb0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000002000080 : Winning 30 0x200003 0x1000000002000080 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26))))),
    (0xeff4fff0fdd0ff70, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 3 2 (.force 33 18 (.fork 37 5 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000002000100 : Winning 30 0x200003 0x1000000002000100 :=
  nodePacked 37 2 false
    [(0x62ce7bdf79de70dc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0xd30000004000e20, .force 42 63 (.force 3 2 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))),
    (0x8000, .force 5 53 (.force 61 41 (.force 42 63 (.force 2 3 (.force 22 62 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))))),
    (0x8001800080010000, .force 5 53 (.force 61 41 (.force 9 13 (.force 3 2 (.force 15 10 (.force 6 12 (.fork 7 4 11)))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000000024001000,
     True.intro⟩

public theorem win_200003_1000000002002000 : Winning 30 0x200003 0x1000000002002000 :=
  nodePacked 37 2 false
    [(0x63defbde79de5adc, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0xc21000084018520, .force 41 61 (.force 2 3 (.force 42 63 (.force 62 22 (.force 47 32 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))))),
    (0x8000040100000000, .force 5 53 (.force 61 41 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000002040000 : Winning 30 0x200003 0x1000000002040000 :=
  nodePacked 15 2 false
    [(0xbde7bdef9da7bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xe421842104010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000002100000 : Winning 30 0x200003 0x1000000002100000 :=
  nodePacked 48 2 false
    [(0xa000e110e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xeff4fff0ecc0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000002800000 : Winning 30 0x200003 0x1000000002800000 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xeff4fff0fd50fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000003000000 : Winning 30 0x200003 0x1000000003000000 :=
  nodePacked 26 2 false
    [(0x6bfc7bde78de5bdc, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x8000000000000420, .force 3 2 (.force 16 31 (.force 48 32 (.force 15 37 (.force 11 7 (.fork 41 56 61)))))),
    (0x402840180012000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53)))))),
    (0x8000, .force 16 31 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 32 (.fork 18 30 33))))))),
    (0x1002000000000, .force 16 31 (.force 2 3 (.force 42 63 (.force 22 62 (.force 61 41 (.force 18 30 (.force 17 19 (.fork 34 50 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000004000100 : Winning 30 0x200003 0x1000000004000100 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0xeff4fff0fbd0fef0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000004002000 : Winning 30 0x200003 0x1000000004002000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xeff4fff0fbd0dff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000008000040 : Winning 30 0x200003 0x1000000008000040 :=
  nodePacked 51 2 false
    [(0xf77bbbbd5ddeeac, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xe080444022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000008000080 : Winning 30 0x200003 0x1000000008000080 :=
  nodePacked 12 2 false
    [(0xee6c, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xeffffffff7df0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000008000100 : Winning 30 0x200003 0x1000000008000100 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xeff4fff0f7d0fef0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000008000200 : Winning 30 0x200003 0x1000000008000200 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xeff4fff0f7d0fdf0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000008000800 : Winning 30 0x200003 0x1000000008000800 :=
  nodePacked 25 2 false
    [(0x67f7b3bbd5dde6ec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8008444400001110, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_808804000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_88804000000,
     True.intro⟩

public theorem win_200003_1000000008001000 : Winning 30 0x200003 0x1000000008001000 :=
  nodePacked 37 2 false
    [(0x6bdeebde63de6bdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8401040184018400, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_100007000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_10000e000000,
     True.intro⟩

public theorem win_200003_1000000008002000 : Winning 30 0x200003 0x1000000008002000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xeff4fff0f7d0dff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000008008000 : Winning 30 0x200003 0x1000000008008000 :=
  nodePacked 51 2 false
    [(0x67f79bbb95dd6eec, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8800444022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_1048008000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_1208008000000000,
     True.intro⟩

public theorem win_200003_1000000008040000 : Winning 30 0x200003 0x1000000008040000 :=
  nodePacked 15 2 false
    [(0x6bde7bdf73da7bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 41 61 (.force 3 2 (.force 63 42 (.force 11 7 (.force 26 56 (.fork 31 16 47)))))),
    (0x8421842084010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000008080000 : Winning 30 0x200003 0x1000000008080000 :=
  nodePacked 31 2 false
    [(0x6bde7bde73d67bdc, .force 63 42 (.force 15 47 (.force 5 10 (.force 37 53 (.fork 26 16 48))))),
    (0x420002100000420, .force 3 2 (.force 41 61 (.force 26 16 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x8000, .force 16 26 (.force 3 2 (.force 61 41 (.force 48 32 (.force 63 42 (.force 33 18 (.force 49 17 (.fork 53 57 58)))))))),
    (0x1000000010000, .force 3 2 (.force 63 42 (.force 15 47 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))))),
    (0x4000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 15 47 (.force 11 7 (.force 10 5 (.force 9 8 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 12 6 46))))))))))),
    (0x840000000000, .force 26 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))),
    (0x8000000000000000, .force 16 26 (.force 3 2 (.force 61 41 (.force 48 32 (.force 33 18 (.force 49 17 (.force 53 57 (.force 5 37 (.force 9 13 (.force 12 6 (.force 24 36 (.force 8 4 (.fork 10 11 15)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000008800000 : Winning 30 0x200003 0x1000000008800000 :=
  nodePacked 31 2 false
    [(0x6fde7bde735e7bdc, .force 26 16 (.force 63 42 (.force 15 47 (.force 5 10 (.fork 37 48 53))))),
    (0x20002100000420, .force 26 16 (.force 3 2 (.force 63 42 (.force 41 61 (.force 11 56 (.fork 15 7 47)))))),
    (0x840000008000, .force 16 26 (.force 3 2 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 41 61 (.force 9 57 (.force 13 5 (.force 12 6 (.fork 51 34 38))))))))))),
    (0x1000004010000, .force 3 2 (.force 41 61 (.force 63 42 (.force 15 47 (.force 11 7 (.force 10 5 (.force 9 8 (.force 25 57 (.force 17 29 (.force 51 34 (.fork 12 6 38))))))))))),
    (0x8000000000000000, .force 16 26 (.force 3 2 (.force 61 41 (.force 48 32 (.force 33 18 (.force 49 17 (.force 53 57 (.force 5 37 (.force 9 13 (.force 12 6 (.force 24 36 (.force 8 4 (.fork 10 11 15)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000000a000000 : Winning 30 0x200003 0x100000000a000000 :=
  nodePacked 26 2 false
    [(0x67de7bde71de7adc, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.fork 37 48 53))))),
    (0x8020000000000420, .force 3 2 (.force 16 31 (.force 48 32 (.force 15 37 (.force 11 7 (.fork 41 56 61)))))),
    (0x800840180010100, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53)))))),
    (0x8000, .force 16 31 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 32 (.fork 18 30 33))))))),
    (0x1002000000000, .force 16 31 (.force 2 3 (.force 42 63 (.force 22 62 (.force 61 41 (.force 18 30 (.force 34 50 (.fork 17 19 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000020000008 : Winning 30 0x200003 0x1000000020000008 :=
  nodePacked 37 2 false
    [(0x6bde79df5b9e7bd4, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x8401840084018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x400000, .force 41 61 (.force 5 53 (.force 13 9 (.force 49 25 (.fork 33 17 45))))),
    (0x20000000000000, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 5 10 (.force 13 9 (.force 49 25 (.force 17 33 (.fork 51 34 50)))))))))]
    [5, 41] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2004000102,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2004008100,
     True.intro⟩

public theorem win_200003_1000000020000040 : Winning 30 0x200003 0x1000000020000040 :=
  nodePacked 48 2 false
    [(0xa000e000e440c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0xeff4fff0dfd0bbb0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 3 2 (.force 33 18 (.fork 37 5 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000020000080 : Winning 30 0x200003 0x1000000020000080 :=
  nodePacked 37 2 false
    [(0xcddddddddddddd5c, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))),
    (0x2202220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000020000100 : Winning 30 0x200003 0x1000000020000100 :=
  nodePacked 15 2 false
    [(0x2000200000007adc, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 63 42 (.force 3 2 (.force 11 7 (.force 31 47 (.force 26 16 (.fork 41 56 61)))))),
    (0xcfffdfffdfdf0000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000020000200 : Winning 30 0x200003 0x1000000020000200 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xeff0fff0dfd8fdf0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000020000800 : Winning 30 0x200003 0x1000000020000800 :=
  nodePacked 48 2 false
    [(0x6bdefbde5bde73dc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420042084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000020008000 : Winning 30 0x200003 0x1000000020008000 :=
  nodePacked 12 2 false
    [(0x67779bbb9ddd6eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x88004000000110, .force 3 2 (.force 9 6 (.force 5 13 (.force 53 37 (.force 61 41 (.force 63 42 (.force 48 58 (.force 33 18 (.fork 49 17 57))))))))),
    (0x8800440402020000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000008808000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8008000808000,
     True.intro⟩

public theorem win_200003_1000000020040000 : Winning 30 0x200003 0x1000000020040000 :=
  nodePacked 15 2 false
    [(0x6bde7bdf5bda7bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 63 42 (.fork 31 16 47)))))),
    (0x8421842084010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000020080000 : Winning 30 0x200003 0x1000000020080000 :=
  nodePacked 48 2 false
    [(0x6bdefbde5bd67bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420042084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000020100000 : Winning 30 0x200003 0x1000000020100000 :=
  nodePacked 48 2 false
    [(0x6bdefbde5bce7bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420042084008420, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000020400000 : Winning 30 0x200003 0x1000000020400000 :=
  nodePacked 37 2 false
    [(0xcdddddddcd95ddd4, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x8, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x20020000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x22022002120a2200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000020800000 : Winning 30 0x200003 0x1000000020800000 :=
  nodePacked 15 2 false
    [(0x6bde7bdedb5e7bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 63 42 (.force 3 2 (.force 11 7 (.force 31 47 (.force 26 16 (.fork 41 56 61)))))),
    (0x8421842104010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000021000000 : Winning 30 0x200003 0x1000000021000000 :=
  nodePacked 48 2 false
    [(0x6bdefbde5ade7bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420042084008420, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000022000000 : Winning 30 0x200003 0x1000000022000000 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xeff4fff0ddd0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000024000000 : Winning 30 0x200003 0x1000000024000000 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 42 63 (.force 34 17 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xeff0fff1dbd0fff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000028000000 : Winning 30 0x200003 0x1000000028000000 :=
  nodePacked 37 2 false
    [(0x6bde7bdf53de7bdc, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x20000004000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))),
    (0x8401840080018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000080000040 : Winning 30 0x200003 0x1000000080000040 :=
  nodePacked 37 2 false
    [(0xcfdddddf5d9dcd94, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x2002220022423208, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 42 47 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000080000080 : Winning 30 0x200003 0x1000000080000080 :=
  nodePacked 37 2 false
    [(0xcddddddd7ddddd5c, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x2202220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000080000100 : Winning 30 0x200003 0x1000000080000100 :=
  nodePacked 37 2 false
    [(0x6bde7bde7bde70dc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x8401840104018e00, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000080000200 : Winning 30 0x200003 0x1000000080000200 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xeff4fff07fd0fdf0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000080000800 : Winning 30 0x200003 0x1000000080000800 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xeff0fff17fd0f7f0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000080001000 : Winning 30 0x200003 0x1000000080001000 :=
  nodePacked 15 2 false
    [(0x6bde6bde6bde6bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 63 42 (.force 41 61 (.force 3 2 (.force 11 7 (.force 23 43 (.force 26 56 (.force 22 20 (.force 18 30 (.fork 48 33 37))))))))),
    (0x20802100010000, .force 10 5 (.force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 42 58 63)))))),
    (0x401040004000000, .force 2 3 (.force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0x8000000000000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000000090001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000100080001000,
     True.intro⟩

public theorem win_200003_1000000080002000 : Winning 30 0x200003 0x1000000080002000 :=
  nodePacked 51 2 false
    [(0x6777fbbb5dddceec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 55 59 (.force 38 4 (.fork 41 44 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000080040000 : Winning 30 0x200003 0x1000000080040000 :=
  nodePacked 12 2 false
    [(0x6777bbbf5dd9eeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 3 2 (.force 9 6 (.force 41 61 (.force 63 42 (.force 29 46 (.fork 25 17 57)))))),
    (0x8888444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000080080000 : Winning 30 0x200003 0x1000000080080000 :=
  nodePacked 12 2 false
    [(0x6777bbbf5555eeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 3 2 (.force 9 6 (.fork 25 17 57)))))),
    (0x8888444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000b0000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000d0000000,
     True.intro⟩

public theorem win_200003_1000000080800000 : Winning 30 0x200003 0x1000000080800000 :=
  nodePacked 12 2 false
    [(0x6f77bbbb5555eeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0x8088444422020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [19, 27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000b0000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000e0000000,
     True.intro⟩

public theorem win_200003_1000000081000000 : Winning 30 0x200003 0x1000000081000000 :=
  nodePacked 51 2 false
    [(0x6777fbbb5cddeeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
