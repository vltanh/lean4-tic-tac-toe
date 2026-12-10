module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank12

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1024004748808_1100842240810081 : Winning 22 0x1024004748808 0x1100842240810081 :=
  nodePacked 32 1 false
    [(0xee6e6004ba0a7666, .force 44 35 (.force 36 40 (.fork 4 52 55))),
    (0x10191801000110, .force 14 50 (.force 12 13 (.fork 6 9 54))),
    (0x8000000000, .force 55 4 (.force 6 54 (.force 12 9 (.fork 14 13 50))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024104748808_1180842240810081,
     True.intro⟩

public theorem win_1024004748808_1180042240810081 : Winning 22 0x1024004748808 0x1180042240810081 :=
  nodePacked 39 1 false
    [(0xee76691433027776, .force 51 27 (.fork 35 19 44)),
    (0x8100888080000, .force 14 50 (.force 12 13 (.fork 6 9 54)))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102c004748808_1180042340810081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102c004748808_1180842240810081,
     True.intro⟩

public theorem win_1024404682120_a002002071013 : Winning 22 0x1024404682120 0xa002002071013 :=
  nodePacked 33 2 false
    [(0x4, .force 3 60 (.fork 35 32 44)),
    (0xfff4ed90f990cec0, .fork 35 32 44),
    (0x100900000000, .force 56 11 (.fork 60 3 52))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024604682120_a00200207101b,
     True.intro⟩

public theorem win_1024604682020_a00200207100b : Winning 22 0x1024604682020 0xa00200207100b :=
  nodePacked 2 4 false
    [(0xedb4ed90f990ce80, .force 6 54 (.fork 35 32 44)),
    (0x1240100900000100, .force 4 55 (.fork 42 46 62))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024604682024_a00200207101b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024604682024_a00200207104b,
     True.intro⟩

public theorem win_1024604682020_a002002071013 : Winning 22 0x1024604682020 0xa002002071013 :=
  nodePacked 8 2 false
    [(0x4, .force 3 60 (.fork 35 32 44)),
    (0xfff4ed90f990cec0, .fork 35 32 44),
    (0x100900000000, .force 56 11 (.fork 60 3 52))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024604682120_a00200207101b,
     True.intro⟩

public theorem win_1024881009181_1110101006200a10 : Winning 22 0x1024881009181 0x1110101006200a10 :=
  nodePacked 20 1 false
    [(0xeeeeeca648cc646e, .fork 16 28 32),
    (0x10000, .force 47 63 (.force 39 43 (.force 23 55 (.fork 27 19 51)))),
    (0x10010000000, .force 32 16 (.force 33 34 (.force 37 45 (.fork 47 42 63))))]
    [17, 29, 32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024881109181_1110101006220a10,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024881109181_1110101026200a10,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024881109181_1110101106200a10,
     True.intro⟩

public theorem win_1024a08721000_100a102007800011 : Winning 22 0x1024a08721000 0x100a102007800011 :=
  nodePacked 13 1 false
    [(0xedb4ed95f009cda6, .force 3 18 (.fork 6 9 54)),
    (0x8, .force 14 15 (.force 34 32 (.force 42 46 (.force 2 62 (.fork 6 10 54))))),
    (0x40240, .force 61 1 (.force 29 45 (.force 46 63 (.fork 34 32 42)))),
    (0x200000000000000, .force 54 6 (.force 18 3 (.force 34 32 (.force 2 50 (.fork 42 46 62)))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024a08723000_104a102007800011,
     True.intro⟩

public theorem win_1024a08721000_1048102007800011 : Winning 22 0x1024a08721000 0x1048102007800011 :=
  nodePacked 57 1 false
    [(0x2000000000000002, .force 34 32 (.force 42 46 (.force 18 3 (.fork 2 50 62)))),
    (0xcdb4ed95f00dcfec, .fork 1 49 61),
    (0x2000, .force 49 1 (.force 34 32 (.force 42 46 (.force 18 3 (.fork 2 50 62)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_104644a002608_a428104448801,
     True.intro⟩

public theorem win_1024b06201001_1008142401110108 : Winning 22 0x1024b06201001 0x1008142401110108 :=
  nodePacked 28 1 false
    [(0xecb6e8900880eef6, .force 29 17 (.force 30 31 (.fork 22 18 19))),
    (0x40000020020000, .force 57 9 (.force 61 1 (.force 53 49 (.force 58 63 (.fork 56 11 59))))),
    (0x100c04c0000, .force 56 11 (.force 17 29 (.fork 1 49 61)))]
    [56, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024b16201001_1108142401110108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024b16201001_1208142401110108,
     True.intro⟩

public theorem win_1024b06201001_1008142411010108 : Winning 22 0x1024b06201001 0x1008142411010108 :=
  nodePacked 20 1 false
    [(0x20020100c0000002, .force 56 11 (.force 29 17 (.force 63 46 (.force 58 53 (.fork 57 9 59))))),
    (0xccb4e89008cceef4, .force 17 29 (.fork 1 49 61)),
    (0x40000020020000, .force 57 9 (.force 61 1 (.force 53 49 (.force 58 63 (.fork 56 11 59)))))]
    [56, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024b06301001_1108142411010108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024b06301001_1208142411010108,
     True.intro⟩

public theorem win_1024b06201001_1108142401010108 : Winning 22 0x1024b06201001 0x1108142401010108 :=
  nodePacked 40 1 false
    [(0x2, .force 57 9 (.force 29 17 (.force 14 50 (.force 13 15 (.force 63 46 (.force 53 58 (.fork 61 45 49))))))),
    (0xccb4e890c8cceef4, .force 17 29 (.fork 1 49 61)),
    (0x2000020020000, .force 1 61 (.force 14 50 (.force 13 15 (.fork 9 5 57)))),
    (0x40000000000000, .force 57 9 (.force 17 29 (.fork 1 49 61))),
    (0x2000000000000000, .force 17 29 (.force 1 49 (.force 14 50 (.force 13 15 (.fork 9 5 57)))))]
    [20, 28, 57] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_102640420404d_c040b00429402,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_102640420404d_e040b00409402,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_102640420404d_c048b00409402,
     True.intro⟩

public theorem win_1024b06201001_1208142401010108 : Winning 22 0x1024b06201001 0x1208142401010108 :=
  nodePacked 54 1 false
    [(0x2002010020020002, .force 56 11 (.force 50 14 (.force 55 4 (.force 53 52 (.fork 58 62 63))))),
    (0xccb4e890c8cceef4, .force 17 29 (.fork 1 49 61))]
    [20, 28, 56] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_102600c20404d_c048300429402,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_102600c20404d_e048300409402,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_102600c20404d_c048b00409402,
     True.intro⟩

public theorem win_1024b06201001_1208143400010108 : Winning 22 0x1024b06201001 0x1208143400010108 :=
  nodePacked 54 1 false
    [(0x2002000020020002, .force 6 22 (.force 14 50 (.force 15 13 (.fork 10 2 5)))),
    (0xcdb4e980d9dceef4, .force 17 29 (.fork 1 49 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_102600822a014_8000010711002b : Winning 22 0x102600822a014 0x8000010711002b :=
  nodePacked 28 6 false
    [(0xef76fc0ee0cc5fc0, .fork 39 36 51),
    (0x8009000000000, .force 12 14 (.fork 44 35 60))]
    [40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102601822a014_8001010711002b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102601822a014_108000010711002b,
     True.intro⟩

public theorem win_102600822a014_8000011701002b : Winning 22 0x102600822a014 0x8000011701002b :=
  nodePacked 20 6 false
    [(0xff76fd0ee0845fc0, .fork 39 36 51),
    (0x8009000080000, .force 22 23 (.force 7 52 (.force 14 12 (.fork 6 10 54))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102600832a014_8000011741002b,
     True.intro⟩

public theorem win_10260083c8200_1d7410021 : Winning 22 0x10260083c8200 0x1d7410021 :=
  nodePacked 29 1 false
    [(0xfffedd9c00827dd6, .fork 33 3 45),
    (0x200200000008, .fork 39 36 51)]
    [] (by decide +kernel)
    True.intro

public theorem win_1026082600484_843004001480000b : Winning 22 0x1026082600484 0x843004001480000b :=
  nodePacked 43 4 false
    [(0x7b0ef19f691fbb30, .fork 6 14 54),
    (0x40000000004040, .force 55 4 (.force 35 44 (.fork 39 36 47))),
    (0x80000000000000, .force 54 6 (.force 36 39 (.fork 12 24 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026100aa8002_2008000e04440029 : Winning 22 0x1026100aa8002 0x2008000e04440029 :=
  nodePacked 30 2 false
    [(0x80009000000090, .force 29 25 (.fork 31 27 28)),
    (0xdf72fd00bb117f40, .force 39 36 (.fork 55 4 7))]
    [2, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1026138308010_1080111007001121,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1026138308010_1180111007001021,
     True.intro⟩

public theorem win_1026180a00a01_80008c0202018128 : Winning 22 0x1026180a00a01 0x80008c0202018128 :=
  nodePacked 59 1 false
    [(0x777e710c7d5e7446, .force 39 36 (.fork 55 4 7)),
    (0x80009000000090, .force 35 44 (.force 56 26 (.force 60 52 (.fork 20 22 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026180a00a01_8800880202018128 : Winning 22 0x1026180a00a01 0x8800880202018128 :=
  nodePacked 42 1 false
    [(0x7776710c7d5e7446, .force 39 36 (.fork 55 4 7)),
    (0x9000000090, .force 35 44 (.force 20 22 (.force 56 26 (.fork 60 40 52)))),
    (0x8000000000000, .force 55 4 (.fork 39 7 36))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1066180a00a01_8880880202018128,
     True.intro⟩

public theorem win_1026808201a04_10020702801b : Winning 22 0x1026808201a04 0x10020702801b :=
  nodePacked 49 5 false
    [(0x889000000020, .force 10 8 (.force 50 51 (.force 34 18 (.force 6 14 (.force 22 54 (.fork 42 46 62)))))),
    (0xf7f46101f0dd60c0, .force 43 59 (.fork 39 36 47)),
    (0x40400000100, .force 51 50 (.force 39 36 (.fork 43 47 59))),
    (0x800000000000400, .force 5 53 (.force 50 51 (.force 34 18 (.force 39 36 (.force 42 46 (.fork 43 40 47))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1028a06203804_10800700001822b,
     True.intro⟩

public theorem win_1026808201a04_210020700801b : Winning 22 0x1026808201a04 0x210020700801b :=
  nodePacked 17 5 false
    [(0x20, .force 10 8 (.force 39 36 (.fork 43 47 59))),
    (0xf7fc6105f0dd60c0, .force 43 59 (.fork 39 36 47)),
    (0x40000000500, .force 5 53 (.force 39 36 (.fork 43 47 59))),
    (0x889000000000, .force 53 5 (.force 10 8 (.force 63 58 (.force 46 29 (.force 42 34 (.force 6 14 (.fork 22 54 62)))))))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026808221a04_80210020700801b,
     True.intro⟩

public theorem win_1026808201a04_80010020700801b : Winning 22 0x1026808201a04 0x80010020700801b :=
  nodePacked 42 5 false
    [(0x20889100000020, .force 10 8 (.force 6 14 (.fork 22 54 62))),
    (0xf7dc6004f0dd65c0, .force 5 53 (.force 47 32 (.fork 43 39 40))),
    (0x10000000000, .force 46 34 (.force 63 29 (.fork 53 5 58)))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_10460086c1082_1800018700044d,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_10460086c1082_1800018700404d,
     True.intro⟩

public theorem win_1026808221204_210020700801b : Winning 22 0x1026808221204 0x210020700801b :=
  nodePacked 11 5 false
    [(0x20, .force 10 8 (.force 39 36 (.fork 43 47 59))),
    (0xf7fc6105f0dd60c0, .force 43 59 (.fork 39 36 47)),
    (0x40000000500, .force 5 53 (.force 39 36 (.fork 43 47 59))),
    (0x889000000000, .force 53 5 (.force 10 8 (.force 63 58 (.force 46 29 (.force 42 34 (.force 6 14 (.fork 22 54 62)))))))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026808221a04_80210020700801b,
     True.intro⟩

public theorem win_10280046030a2_2080007002018209 : Winning 22 0x10280046030a2 0x2080007002018209 :=
  nodePacked 42 2 false
    [(0x4000000000004044, .force 30 18 (.force 56 11 (.force 60 52 (.force 28 44 (.force 29 31 (.force 63 46 (.fork 58 10 53))))))),
    (0x10, .force 30 18 (.force 58 10 (.force 62 2 (.force 63 53 (.fork 46 14 29))))),
    (0x9b6ef90ff98e0900, .force 10 58 (.force 6 4 (.fork 2 14 62))),
    (0x400000000000400, .force 6 4 (.force 43 40 (.force 47 35 (.force 30 18 (.force 62 2 (.force 46 14 (.force 44 45 (.force 29 63 (.fork 28 31 60))))))))),
    (0x10000000100000, .force 2 62 (.force 10 58 (.fork 6 4 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1028206203804_10000700001822b : Winning 22 0x1028206203804 0x10000700001822b :=
  nodePacked 10 4 false
    [(0xf2fef00df0de40d0, .force 42 58 (.force 59 8 (.fork 27 24 43))),
    (0x800090009000100, .force 58 42 (.force 63 53 (.fork 29 17 46))),
    (0x400040000000000, .force 27 24 (.force 29 17 (.force 45 61 (.force 46 63 (.force 47 44 (.fork 43 35 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102a061600011_105820100e108000 : Winning 22 0x102a061600011 0x105820100e108000 :=
  nodePacked 57 1 false
    [(0x2002004000000022, .force 12 8 (.fork 63 42 46)),
    (0xcd84dd0f908f6fcc, .force 53 5 (.fork 61 1 49)),
    (0x1000, .force 38 55 (.force 53 5 (.fork 63 42 58))),
    (0x20000000000000, .force 55 38 (.force 12 8 (.fork 63 42 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_102a061600011_121820100e108000 : Winning 22 0x102a061600011 0x121820100e108000 :=
  nodePacked 54 1 false
    [(0xed26dd0f908f7fae, .fork 38 6 55),
    (0x80004000000040, .force 12 8 (.fork 63 42 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_102c041284009_800200e45b000 : Winning 22 0x102c041284009 0x800200e45b000 :=
  nodePacked 49 1 false
    [(0x2000000000000006, .force 46 62 (.fork 42 34 63)),
    (0xdfe4fd1fb0920f70, .fork 1 2 61)]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_302c041284009_800200e45b080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_302c041284009_1800200e45b000,
     True.intro⟩

public theorem win_102c104628004_808c842480040001 : Winning 22 0x102c104628004 0x808c842480040001 :=
  nodePacked 59 1 false
    [(0x6662791a7b9977f2, .force 56 11 (.fork 60 3 52)),
    (0x1010000000000008, .force 56 11 (.force 57 58 (.fork 25 9 29))),
    (0x100000000000800, .force 25 29 (.force 24 27 (.force 44 35 (.fork 36 12 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102e0822a0004_a00182444000b : Winning 22 0x102e0822a0004 0xa00182444000b :=
  nodePacked 30 4 false
    [(0x80000008800090, .force 53 5 (.force 63 58 (.force 15 47 (.fork 45 33 60)))),
    (0xff74fd071111ff60, .force 23 27 (.fork 55 4 7))]
    [] (by decide +kernel)
    True.intro

public theorem win_102e0c2220004_a00182444000b : Winning 22 0x102e0c2220004 0xa00182444000b :=
  nodePacked 19 4 false
    [(0x80000008800090, .force 53 5 (.force 63 58 (.force 15 47 (.fork 45 33 60)))),
    (0xff74fd071111ff60, .force 23 27 (.fork 55 4 7))]
    [] (by decide +kernel)
    True.intro

public theorem win_10400026450a2_40000000401874d : Winning 22 0x10400026450a2 0x40000000401874d :=
  nodePacked 11 4 false
    [(0xfbcefbdff99a2010, .fork 37 52 53),
    (0x30002000000000, .force 17 29 (.force 49 33 (.fork 51 38 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040006c04a11_40020012094e8 : Winning 22 0x1040006c04a11 0x40020012094e8 :=
  nodePacked 53 1 false
    [(0xfcdaf9dff81f2106, .fork 41 56 57),
    (0x300020000000000, .force 30 18 (.fork 62 2 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040006c04a11_240000012094e8 : Winning 22 0x1040006c04a11 0x240000012094e8 :=
  nodePacked 37 1 false
    [(0xfcdaf9dff81f2106, .fork 41 56 57),
    (0x300020000000000, .fork 32 16 47)]
    [] (by decide +kernel)
    True.intro

public theorem win_1040006c04a21_40040012091d8 : Winning 22 0x1040006c04a21 0x40040012091d8 :=
  nodePacked 55 1 false
    [(0xbe7ababbb81b2402, .force 30 18 (.fork 62 2 46)),
    (0x4000410440040004, .force 56 41 (.force 58 10 (.force 59 57 (.fork 63 51 53))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_1048094121089_801040be88100,
     True.intro⟩

public theorem win_1040006c04a21_840000012091d8 : Winning 22 0x1040006c04a21 0x840000012091d8 :=
  nodePacked 38 1 false
    [(0xbe7ababbb81b2402, .force 30 18 (.fork 46 34 62)),
    (0x4000410440040004, .force 56 41 (.force 32 16 (.force 37 47 (.fork 13 1 49))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044006c04a21_1840000012091d8,
     True.intro⟩

public theorem win_1040006c04a21_1040000012091d8 : Winning 22 0x1040006c04a21 0x1040000012091d8 :=
  nodePacked 40 1 false
    [(0xfc7af0bff81f2406, .fork 41 43 57),
    (0x2000a0000000000, .force 30 18 (.fork 62 2 46))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1040426404861_10402000024b20e,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1040426404861_210400000024b20e,
     True.intro⟩

public theorem win_104004c502128_1000100104d415 : Winning 22 0x104004c502128 0x1000100104d415 :=
  nodePacked 6 1 false
    [(0x3000020000000202, .force 21 23 (.force 25 59 (.fork 37 49 53))),
    (0xcfeaf9ebb20b0880, .force 1 9 (.force 21 23 (.fork 41 60 61))),
    (0xa00000, .force 41 60 (.force 11 56 (.fork 43 40 59)))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104004c502168_1000140104d415,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104004c502168_1400100104d415,
     True.intro⟩

public theorem win_104011c502120_100011100100d405 : Winning 22 0x104011c502120 0x100011100100d405 :=
  nodePacked 6 1 false
    [(0x8040004020c0008, .force 1 9 (.force 21 23 (.fork 37 47 53))),
    (0xe7faeaeaa0a30a90, .force 30 18 (.fork 25 19 59))]
    [1, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104011c502160_100011100100d407,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104011c502160_100011104100d405,
     True.intro⟩

public theorem win_104011c502120_100011104100d401 : Winning 22 0x104011c502120 0x100011104100d401 :=
  nodePacked 45 1 false
    [(0xa7fe8aeea0a70a9a, .fork 25 19 59),
    (0x800000002080000, .force 21 23 (.fork 37 47 53))]
    [2, 6, 46, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10481460a00a4_8000e08048d09,
     moveForcesPacked 2 62 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10481460a01a4_808000e08048e09),
     moveForcesPacked 62 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym99 (by decide +kernel) (by decide +kernel) win_30484460801a4_808000208068e0b),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10481460a00a4_808000e08048c09,
     True.intro⟩

public theorem win_1040206284228_2200005b503 : Winning 22 0x1040206284228 0x2200005b503 :=
  nodePacked 4 2 false
    [(0xff7af99df9d208c4, .fork 38 50 55),
    (0x84004000000000, .force 27 24 (.force 23 31 (.fork 22 20 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040256600810_4002320010c1101 : Winning 22 0x1040256600810 0x4002320010c1101 :=
  nodePacked 56 1 false
    [(0xfafed8dd0800e6ee, .force 20 23 (.fork 31 16 29)),
    (0x80010000, .force 17 29 (.force 52 60 (.fork 20 23 36))),
    (0x20020000, .force 16 31 (.force 52 60 (.fork 20 23 36))),
    (0x900000, .force 60 52 (.fork 29 17 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040256600810_5002220010c1101 : Winning 22 0x1040256600810 0x5002220010c1101 :=
  nodePacked 40 1 false
    [(0xf0fed8dd0890e6ee, .fork 29 17 31),
    (0x80010000, .force 17 29 (.force 38 55 (.force 14 50 (.fork 62 2 46)))),
    (0x20020000, .force 16 31 (.force 38 55 (.force 14 50 (.fork 46 34 62))))]
    [57, 59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_104140e684002_44400e01104000d,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_104140e684002_440400e01104000d,
     True.intro⟩

public theorem win_1040406805013_4404400040740104 : Winning 22 0x1040406805013 0x4404400040740104 :=
  nodePacked 54 3 false
    [(0xbbbabbdbb90b0ee8, .fork 15 13 37),
    (0x200000a000, .fork 51 17 38)]
    [] (by decide +kernel)
    True.intro

public theorem win_104040e684002_40400701104000d : Winning 22 0x104040e684002 0x40400701104000d :=
  nodePacked 39 4 false
    [(0xbbbafb0b6002bff0, .fork 23 20 31),
    (0x80010000, .force 20 23 (.force 59 8 (.force 41 61 (.fork 43 11 40)))),
    (0x900000, .force 16 31 (.force 41 61 (.force 59 8 (.fork 43 11 40))))]
    [54, 62] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_1044886420424_44280020013d0008,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_1044886420424_44280020112d0008,
     True.intro⟩

public theorem win_104040e684002_40400e01104000d : Winning 22 0x104040e684002 0x40400e01104000d :=
  nodePacked 36 4 false
    [(0xbbbafb0b6002bff0, .fork 23 20 31),
    (0x80010000, .force 20 23 (.force 41 61 (.force 11 56 (.fork 59 8 43)))),
    (0x900000, .force 16 31 (.force 41 61 (.force 11 56 (.fork 43 40 59))))]
    [54, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104140e684002_44400e01104000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104140e684002_440400e01104000d,
     True.intro⟩

public theorem win_104040e684002_44400601104000d : Winning 22 0x104040e684002 0x44400601104000d :=
  nodePacked 62 4 false
    [(0xbbbafb0b6002bff0, .fork 23 20 31),
    (0x80010000, .force 20 23 (.force 41 61 (.force 43 40 (.fork 59 8 11)))),
    (0x900000, .force 16 31 (.force 41 61 (.force 11 56 (.fork 59 8 43))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_1044896420404_44280020013d0008,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_1044896420404_44080020013d0028,
     True.intro⟩

public theorem win_104040e684002_440400601104000d : Winning 22 0x104040e684002 0x440400601104000d :=
  nodePacked 54 4 false
    [(0xbbbafb0b6002bff0, .fork 23 20 31),
    (0x80010000, .force 20 23 (.force 41 61 (.force 43 40 (.fork 59 8 11)))),
    (0x900000, .force 16 31 (.force 41 61 (.force 11 56 (.fork 59 8 43))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_1044886520404_44280020112d0008,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_1044886520404_44080020112d0028,
     True.intro⟩

public theorem win_10404c4c21080_800048020805c808 : Winning 22 0x10404c4c21080 0x800048020805c808 :=
  nodePacked 59 0 false
    [(0x8000032000427, .force 39 55 (.force 37 52 (.fork 36 24 38))),
    (0x77f6b3f901302250, .force 51 0 (.force 28 29 (.fork 25 8 19))),
    (0x100, .force 51 0 (.force 28 29 (.fork 25 19 38))),
    (0x80000, .force 51 0 (.force 28 29 (.fork 25 8 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_104084e011082_a0002010e8809 : Winning 22 0x104084e011082 0xa0002010e8809 :=
  nodePacked 34 2 false
    [(0x7bd4bbb190f06354, .force 46 38 (.force 63 29 (.fork 58 10 53))),
    (0x20, .force 10 58 (.force 31 21 (.force 29 28 (.fork 46 38 63)))),
    (0x8420000020000000, .force 38 46 (.force 41 44 (.fork 21 31 61))),
    (0x404000000000, .force 31 21 (.force 28 29 (.force 60 44 (.force 56 52 (.force 59 8 (.fork 58 10 57))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040c4e011082_a0002010e8c09,
     True.intro⟩

public theorem win_1040c24c11002_80040022e001d : Winning 22 0x1040c24c11002 0x80040022e001d :=
  nodePacked 55 5 false
    [(0x7b56bbb3d910ebe0, .force 63 46 (.fork 58 10 53)),
    (0x8420400000000400, .force 32 33 (.fork 37 15 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040c24c11002_880040022e000d : Winning 22 0x1040c24c11002 0x880040022e000d :=
  nodePacked 4 5 false
    [(0x7b56bbb3d910ebe0, .force 63 46 (.fork 58 10 53)),
    (0x420400000000400, .force 32 33 (.fork 37 15 47))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040c24c11012_80880040022e000d,
     True.intro⟩

public theorem win_1040c24c11010_880040022e000d : Winning 22 0x1040c24c11010 0x880040022e000d :=
  nodePacked 1 5 false
    [(0x7b56bbb3d910ebe0, .force 63 46 (.fork 58 10 53)),
    (0x420400000000400, .force 32 33 (.fork 37 15 47))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040c24c11012_80880040022e000d,
     True.intro⟩

public theorem win_1040c24c11010_80880040022e0009 : Winning 22 0x1040c24c11010 0x80880040022e0009 :=
  nodePacked 59 1 false
    [(0x2002300000002, .force 2 62 (.force 36 24 (.force 52 20 (.force 58 10 (.fork 56 57 60))))),
    (0x77747b90d9106fe0, .force 32 33 (.fork 37 15 47)),
    (0x8000, .force 32 33 (.force 36 24 (.force 52 20 (.fork 37 7 47)))),
    (0x800000000000, .force 32 33 (.force 36 24 (.force 52 20 (.fork 37 7 15))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_204a441085009_d00400e448044,
     True.intro⟩

public theorem win_1040ca4411010_880040022e000d : Winning 22 0x1040ca4411010 0x880040022e000d :=
  nodePacked 1 5 false
    [(0x7f763b9359906fe0, .force 63 46 (.fork 15 37 47)),
    (0xc02000008000, .force 28 30 (.fork 24 20 36))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040ca4411012_80880040022e000d,
     True.intro⟩

public theorem win_1040ca4411010_80880040022e0009 : Winning 22 0x1040ca4411010 0x80880040022e0009 :=
  nodePacked 59 1 false
    [(0x1051100002, .force 2 62 (.force 37 15 (.fork 32 33 47))),
    (0x7776f3a30800efe0, .force 28 30 (.fork 24 20 36))]
    [2, 23, 43] (by decide +kernel)
    ⟨transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_204a441025009_d00400e448044,
     transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_204a441025009_d00400e4c8004,
     transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_204a441025009_d00401e448004,
     True.intro⟩

public theorem win_1041486400482_40000e00804880d : Winning 22 0x1041486400482 0x40000e00804880d :=
  nodePacked 51 4 false
    [(0xf3f0f30951987370, .force 21 16 (.force 17 29 (.fork 49 33 50))),
    (0x6080200030000, .force 59 8 (.force 63 55 (.force 12 24 (.force 29 46 (.fork 28 19 30))))),
    (0x20200000, .force 59 8 (.force 55 63 (.force 12 24 (.force 28 19 (.force 60 44 (.force 54 57 (.fork 52 53 56)))))))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2027040218148_1008b04441031,
     True.intro⟩

public theorem win_1042006601c40_42000400101c08d : Winning 22 0x1042006601c40 0x42000400101c08d :=
  nodePacked 1 4 false
    [(0xf3d6fb97e8902030, .force 28 19 (.fork 8 9 59)),
    (0x8080008100e0300, .force 20 23 (.fork 41 56 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_1042006c04a10_240000012094e8 : Winning 22 0x1042006c04a10 0x240000012094e8 :=
  nodePacked 0 1 false
    [(0xfcdaf9dff81f2106, .fork 41 56 57),
    (0x300020000000000, .fork 32 16 47)]
    [] (by decide +kernel)
    True.intro

public theorem win_1044006c04a20_840000012091d8 : Winning 22 0x1044006c04a20 0x840000012091d8 :=
  nodePacked 0 1 false
    [(0xbe7ababbb81b2402, .force 30 18 (.fork 46 34 62)),
    (0x4000410440040004, .force 56 41 (.force 32 16 (.force 37 47 (.fork 13 1 49))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044006c04a21_1840000012091d8,
     True.intro⟩

public theorem win_104404080a489_4000402000704864 : Winning 22 0x104404080a489 0x4000402000704864 :=
  nodePacked 53 1 false
    [(0x3bdeb39fbf0f1312, .fork 63 43 58),
    (0x8400080000000000, .force 55 39 (.force 60 45 (.fork 52 54 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044084001e09_8400820402488140 : Winning 22 0x1044084001e09 0x8400820402488140 :=
  nodePacked 28 1 false
    [(0x7bfe79ba699660b6, .fork 16 21 32),
    (0x100210000, .force 1 2 (.force 50 14 (.force 49 51 (.fork 33 17 18))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044084001e09_8400820412408140 : Winning 22 0x1044084001e09 0x8400820412408140 :=
  nodePacked 19 1 false
    [(0x7bfe79ba699660b6, .fork 16 21 32),
    (0x100210000, .force 50 14 (.fork 51 35 49))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
