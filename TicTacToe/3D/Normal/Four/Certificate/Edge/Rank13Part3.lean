module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank14

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_234041261c008_d026b04080801 : Winning 20 0x234041261c008 0xd026b04080801 :=
  nodePacked 56 1 false
    [(0xfef0c900e80637f6, .fork 20 23 24),
    (0x1900000, .fork 12 13 60)]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_9052818604890_1114124007001301,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_9052818604890_1314124007001101,
     True.intro⟩

public theorem win_234041261c008_d027b04080001 : Winning 20 0x234041261c008 0xd027b04080001 :=
  nodePacked 39 1 false
    [(0xeef0c900e99607f6, .fork 12 13 60),
    (0x1000, .force 24 20 (.force 46 47 (.fork 30 60 62))),
    (0x1100000000002000, .force 11 7 (.fork 20 23 24))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234841261c008_d027b04080801,
     True.intro⟩

public theorem win_234041261c008_d02eb04080001 : Winning 20 0x234041261c008 0xd02eb04080001 :=
  nodePacked 36 1 false
    [(0xeef00900a99627f6, .force 47 46 (.fork 60 12 30)),
    (0x1100400040001000, .force 11 7 (.fork 20 23 24))]
    [11, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234141261c008_d02eb04080801,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234141261c008_d82eb04080001,
     True.intro⟩

public theorem win_234141260c008_d02eb04080001 : Winning 20 0x234141260c008 0xd02eb04080001 :=
  nodePacked 16 1 false
    [(0xeef00900a99627f6, .force 47 46 (.fork 60 12 30)),
    (0x1100400040001000, .force 11 7 (.fork 20 23 24))]
    [11, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234141261c008_d02eb04080801,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234141261c008_d82eb04080001,
     True.intro⟩

public theorem win_234141260c008_d02eb04080800 : Winning 20 0x234141260c008 0xd02eb04080800 :=
  nodePacked 56 0 false
    [(0xeef00900e99607f6, .force 47 46 (.fork 12 13 60)),
    (0x1000400000013000, .force 0 63 (.fork 2 1 62))]
    [0, 47] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_9052818604a80_1314124007001101,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_9052818604a80_1b14124007001100,
     True.intro⟩

public theorem win_234141260c008_d82eb04080000 : Winning 20 0x234141260c008 0xd82eb04080000 :=
  nodePacked 43 0 false
    [(0xeef04100e99607f6, .fork 12 13 60),
    (0x1100000000003000, .force 11 7 (.fork 63 0 23)),
    (0x10000, .force 0 63 (.fork 12 13 60))]
    [0, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23c141260c008_d82eb04080001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23c141260c008_d82eb04080800,
     True.intro⟩

public theorem win_234801360c008_d027a04081800 : Winning 20 0x234801360c008 0xd027a04081800 :=
  nodePacked 56 0 false
    [(0xfef0c900e80627f7, .fork 20 16 23),
    (0x910000, .fork 8 40 59)]
    [32, 34] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1416505820a008_b0028074d1080,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1416505820a008_b0028074e1080,
     True.intro⟩

public theorem win_234801360c008_d027b04081000 : Winning 20 0x234801360c008 0xd027b04081000 :=
  nodePacked 34 0 false
    [(0x1, .force 16 20 (.force 29 17 (.fork 30 31 60))),
    (0xfff0c900e8062776, .force 11 7 (.fork 20 16 23)),
    (0x910080, .force 0 63 (.fork 2 1 62))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234841360c008_d027b04081800,
     True.intro⟩

public theorem win_234801360c008_d027e04081000 : Winning 20 0x234801360c008 0xd027e04081000 :=
  nodePacked 32 0 false
    [(0x1, .force 17 29 (.fork 20 16 23)),
    (0xfff0c900e8002772, .force 11 7 (.fork 20 16 23)),
    (0x950080, .force 2 62 (.fork 0 1 63)),
    (0x20000, .force 0 63 (.fork 2 1 62))]
    [2, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234811360c008_d027e04081004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234811360c008_d027e04081800,
     True.intro⟩

public theorem win_234811260c008_d027e04080004 : Winning 20 0x234811260c008 0xd027e04080004 :=
  nodePacked 18 0 false
    [(0x2001, .force 17 29 (.fork 60 12 30)),
    (0xeef0c900e99107f2, .fork 12 13 60),
    (0x20000, .force 0 63 (.fork 12 13 60)),
    (0x1100000000000000, .force 11 7 (.force 23 20 (.fork 63 0 43)))]
    [11, 12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234811264c008_d027e04080804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234811264c008_d027e04081004,
     True.intro⟩

public theorem win_234811260c008_d027e04080800 : Winning 20 0x234811260c008 0xd027e04080800 :=
  nodePacked 56 0 false
    [(0x1, .force 17 29 (.fork 12 13 60)),
    (0xeef0c900e99107f2, .fork 12 13 60),
    (0x1000000000042000, .force 2 62 (.fork 0 1 63)),
    (0x20000, .force 0 63 (.fork 60 12 30))]
    [2, 12] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1416405821a008_b0028074e0082,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1416405821a008_b0028074e1080,
     True.intro⟩

public theorem win_234811260c008_d027e04081000 : Winning 20 0x234811260c008 0xd027e04081000 :=
  nodePacked 24 0 false
    [(0x1, .force 17 29 (.fork 20 16 23)),
    (0xfff0c900e8002772, .force 11 7 (.fork 20 16 23)),
    (0x950080, .force 2 62 (.fork 0 1 63)),
    (0x20000, .force 0 63 (.fork 2 1 62))]
    [2, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234811360c008_d027e04081004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234811360c008_d027e04081800,
     True.intro⟩

public theorem win_234841260c008_d027b04080001 : Winning 20 0x234841260c008 0xd027b04080001 :=
  nodePacked 16 1 false
    [(0xeef0c900e99607f6, .fork 12 13 60),
    (0x1000, .force 24 20 (.force 46 47 (.fork 30 60 62))),
    (0x1100000000002000, .force 11 7 (.fork 20 23 24))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234841261c008_d027b04080801,
     True.intro⟩

public theorem win_234841260c008_d027b04080800 : Winning 20 0x234841260c008 0xd027b04080800 :=
  nodePacked 56 0 false
    [(0xeef0c900e99607f6, .fork 12 13 60),
    (0x1000000000012000, .force 0 63 (.fork 2 1 62))]
    [0, 12] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1416405822a008_b0028074d0081,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1416405822a008_b0028074d1080,
     True.intro⟩

public theorem win_234841260c008_d027b04081000 : Winning 20 0x234841260c008 0xd027b04081000 :=
  nodePacked 24 0 false
    [(0x1, .force 16 20 (.force 29 17 (.fork 30 31 60))),
    (0xfff0c900e8062776, .force 11 7 (.fork 20 16 23)),
    (0x910080, .force 0 63 (.fork 2 1 62))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234841360c008_d027b04081800,
     True.intro⟩

public theorem win_23c101260c008_d82ea04080800 : Winning 20 0x23c101260c008 0xd82ea04080800 :=
  nodePacked 56 0 false
    [(0x7ef04100e90737f7, .fork 23 20 63),
    (0x8000000400900000, .force 32 40 (.fork 12 13 60))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_14164051a0a008_b00288e4d0080,
     True.intro⟩

public theorem win_23c101260c008_d82eb04080000 : Winning 20 0x23c101260c008 0xd82eb04080000 :=
  nodePacked 34 0 false
    [(0xeef04100e99607f6, .fork 12 13 60),
    (0x1100000000003000, .force 11 7 (.fork 63 0 23)),
    (0x10000, .force 0 63 (.fork 12 13 60))]
    [0, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23c141260c008_d82eb04080001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23c141260c008_d82eb04080800,
     True.intro⟩

public theorem win_2862098425001_d004127310010 : Winning 20 0x2862098425001 0xd004127310010 :=
  nodePacked 55 1 false
    [(0x201200000002, .force 52 7 (.fork 60 3 44)),
    (0xff60598c408cafec, .fork 33 1 45)]
    [52] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1416409124a008_8b00284ec80080,
     True.intro⟩

public theorem win_3004c05a19004_80232880e000b : Winning 20 0x3004c05a19004 0x80232880e000b :=
  nodePacked 45 4 false
    [(0xeff0dd8172100ff0, .fork 14 13 50),
    (0x4000000406000, .force 60 30 (.fork 28 20 44))]
    [60] (by decide +kernel)
    ⟨moveForcesPacked 22 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3204c05e19004_10080232881e000b),
     True.intro⟩

public theorem win_30404460812a4_8000208068d1b : Winning 20 0x30404460812a4 0x8000208068d1b :=
  nodePacked 39 6 false
    [(0xb7f4f379a1b16040, .fork 22 28 62),
    (0x4000000010400000, .force 38 46 (.fork 36 24 37))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30484460812a4_8080208068d1b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30484460812a4_808000208068d1b,
     True.intro⟩

public theorem win_30484460801a4_808000208068e0b : Winning 20 0x30484460801a4 0x808000208068e0b :=
  nodePacked 43 4 false
    [(0xb774f379a1316010, .force 55 23 (.fork 22 28 62)),
    (0x4000000010c01000, .force 6 4 (.force 38 46 (.fork 37 13 36)))]
    [6, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30c84460801a4_808000208068e4b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30c84460801a4_888000208068e0b,
     True.intro⟩

public theorem win_304c881604802_800200e88b0c8 : Winning 20 0x304c881604802 0x800200e88b0c8 :=
  nodePacked 9 0 false
    [(0xfff4601770170505, .force 43 47 (.fork 41 40 44)),
    (0x20000000020, .force 4 55 (.force 33 17 (.fork 34 32 46))),
    (0x10000000000, .force 43 47 (.fork 41 44 61)),
    (0x880000000000, .force 63 0 (.fork 41 44 61)),
    (0x100000000000, .force 43 47 (.fork 41 40 61))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304c881604a02_800200e88b0d8,
     True.intro⟩

public theorem win_306002444801b_10000022432221a4 : Winning 20 0x306002444801b 0x10000022432221a4 :=
  nodePacked 53 6 false
    [(0x6adcf9dd98995040, .force 56 11 (.fork 58 10 63)),
    (0x8500000000000e00, .force 40 43 (.force 32 16 (.force 44 36 (.force 38 35 (.fork 50 14 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_3064038608101_9110012007112010 : Winning 20 0x3064038608101 0x9110012007112010 :=
  nodePacked 36 1 false
    [(0x200c008000000222, .force 62 2 (.force 30 31 (.fork 46 14 34))),
    (0x4ee0f80fc08e5ccc, .force 61 1 (.fork 51 39 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_3065028608101_9110012007112010 : Winning 20 0x3065028608101 0x9110012007112010 :=
  nodePacked 28 1 false
    [(0x200c008000000222, .force 62 2 (.force 30 31 (.fork 46 14 34))),
    (0x4ee0f80fc08e5ccc, .force 61 1 (.fork 51 39 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_3164010821091_1010003822702120 : Winning 20 0x3164010821091 0x1010003822702120 :=
  nodePacked 53 1 false
    [(0xcdc0e983cd0dcc4c, .force 61 57 (.fork 51 34 50)),
    (0x200, .force 1 33 (.fork 34 46 51)),
    (0x20c000400000000, .force 63 58 (.fork 43 3 40))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_70440348100a9_380021027e4010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_70440348100a9_b80021027e4000,
     True.intro⟩

public theorem win_3164010821091_1010203822702100 : Winning 20 0x3164010821091 0x1010203822702100 :=
  nodePacked 61 1 false
    [(0xcdc0c9838d0d4e6e, .force 53 57 (.fork 51 34 50)),
    (0x22c000400000000, .force 5 6 (.force 33 1 (.force 16 32 (.fork 18 3 19))))]
    [15, 30] (by decide +kernel)
    ⟨transportedSparse sym145 (by decide +kernel) (by decide +kernel) win_9110047242068_100004021851d405,
     transportedSparse sym145 (by decide +kernel) (by decide +kernel) win_9110047242068_500000021851d405,
     True.intro⟩

public theorem win_3164010821091_3010003822702100 : Winning 20 0x3164010821091 0x3010003822702100 :=
  nodePacked 45 1 false
    [(0xfc48983cd0dce4e, .fork 34 46 51),
    (0x28400400000000, .force 5 6 (.force 15 10 (.force 33 1 (.fork 3 11 18))))]
    [5, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3364010821091_3010003822702120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3364010821091_7010003822702100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3364010821091_b010003822702100,
     True.intro⟩

public theorem win_3164030801091_1010003802722120 : Winning 20 0x3164030801091 0x1010003802722120 :=
  nodePacked 53 1 false
    [(0x6bcca987cd0dcc4c, .fork 63 46 58),
    (0x8400400000000000, .force 39 55 (.force 51 50 (.force 27 15 (.fork 31 19 30))))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_9054050442168_104010120410d415,
     transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_9054050442168_105010020410d415,
     True.intro⟩

public theorem win_3204c05a09004_80232880e000b : Winning 20 0x3204c05a09004 0x80232880e000b :=
  nodePacked 16 4 false
    [(0xeff0dd8172100ff0, .fork 14 13 50),
    (0x4000000406000, .force 60 30 (.fork 28 20 44))]
    [60] (by decide +kernel)
    ⟨moveForcesPacked 22 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3204c05e19004_10080232881e000b),
     True.intro⟩

public theorem win_321410c400309_b040e2602010800 : Winning 20 0x321410c400309 0xb040e2602010800 :=
  nodePacked 58 1 false
    [(0xf0f8d098b1bae4a6, .force 18 30 (.fork 12 4 6)),
    (0x40040010, .force 2 1 (.fork 6 12 54)),
    (0x1040, .force 60 20 (.fork 30 15 18))]
    [] (by decide +kernel)
    True.intro

public theorem win_326c011444001_104810244e00b000 : Winning 20 0x326c011444001 0x104810244e00b000 :=
  nodePacked 57 1 false
    [(0xedb4c91aa0aa0ffe, .fork 16 20 32),
    (0x100110000, .force 53 61 (.fork 63 21 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_3461802e08040_800488e024101208 : Winning 20 0x3461802e08040 0x800488e024101208 :=
  nodePacked 14 0 false
    [(0x3ff83107d90f29b3, .fork 2 10 62),
    (0x4, .force 30 62 (.force 59 8 (.force 60 45 (.force 56 52 (.force 57 58 (.force 54 51 (.fork 61 1 53))))))),
    (0x400, .fork 62 2 30),
    (0x4000000000000000, .force 10 2 (.force 0 5 (.force 16 32 (.force 19 28 (.force 17 18 (.force 34 51 (.fork 1 33 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_398420520000d_104073502040102 : Winning 20 0x398420520000d 0x104073502040102 :=
  nodePacked 59 4 false
    [(0x74f86088785a7cf0, .force 63 23 (.fork 31 15 16)),
    (0x80818000, .force 55 4 (.force 51 63 (.fork 35 19 39))),
    (0x8000000000000000, .force 35 39 (.force 19 51 (.force 27 11 (.fork 31 16 23))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym14 (by decide +kernel) (by decide +kernel) win_b0a409124010c_c0404020eca0802,
     transportedSparse sym14 (by decide +kernel) (by decide +kernel) win_b0a409124010c_80404020eca0c02,
     True.intro⟩

public theorem win_7044034810029_280021027e4080 : Winning 20 0x7044034810029 0x280021027e4080 :=
  nodePacked 52 1 false
    [(0xfbc0fb9ec9003b56, .fork 10 15 58),
    (0x400000000008400, .force 63 43 (.fork 46 12 34))]
    [] (by decide +kernel)
    True.intro

public theorem win_7044034810029_380021027e4000 : Winning 20 0x7044034810029 0x380021027e4000 :=
  nodePacked 7 1 false
    [(0xff40fb0ec9003346, .force 55 39 (.fork 15 10 11)),
    (0x8000008c00, .force 63 43 (.fork 46 12 34)),
    (0x1000000000, .force 4 6 (.fork 10 15 58))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_70440348100a9_380021027e4010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_70440348100a9_b80021027e4000,
     True.intro⟩

public theorem win_7044034810089_180021027e4010 : Winning 20 0x7044034810089 0x180021027e4010 :=
  nodePacked 36 1 false
    [(0xfbc0fb8ec9003346, .force 10 58 (.fork 15 5 11)),
    (0x400000000008c00, .force 12 24 (.fork 46 34 63))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7045034810089_180021027e4030,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7045034810089_380021027e4010,
     True.intro⟩

public theorem win_7044034810089_180021027e4020 : Winning 20 0x7044034810089 0x180021027e4020 :=
  nodePacked 53 1 false
    [(0x7bc0f38ec900bf46, .fork 63 43 58),
    (0x8400080000000000, .force 30 31 (.force 15 11 (.force 45 60 (.fork 61 13 57))))]
    [4, 36] (by decide +kernel)
    ⟨transportedSparse sym87 (by decide +kernel) (by decide +kernel) win_9054050442168_104010120410d415,
     transportedSparse sym87 (by decide +kernel) (by decide +kernel) win_9054050442168_105010020410d415,
     True.intro⟩

public theorem win_7044034810089_180031027e4000 : Winning 20 0x7044034810089 0x180031027e4000 :=
  nodePacked 4 1 false
    [(0xfbe0ea8ec9003b06, .force 5 6 (.fork 10 15 58)),
    (0x400000000008440, .force 12 8 (.fork 46 34 63))]
    [5, 40, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7044034810099_180031027e4020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7044034810099_180131027e4000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7044034810099_181031027e4000,
     True.intro⟩

public theorem win_7044034810089_380021027e4000 : Winning 20 0x7044034810089 0x380021027e4000 :=
  nodePacked 5 1 false
    [(0xff40fb0ec9003346, .force 55 39 (.fork 15 10 11)),
    (0x8000008c00, .force 63 43 (.fork 46 12 34)),
    (0x1000000000, .force 4 6 (.fork 10 15 58))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_70440348100a9_380021027e4010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_70440348100a9_b80021027e4000,
     True.intro⟩

public theorem win_9022020a24861_802008048200b28a : Winning 20 0x9022020a24861 0x802008048200b28a :=
  nodePacked 47 2 false
    [(0x7fd671da5d5c0514, .fork 32 16 42),
    (0x40100010000, .force 26 56 (.fork 50 38 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_9022020a24861_802088040200b28a : Winning 20 0x9022020a24861 0x802088040200b28a :=
  nodePacked 31 2 false
    [(0x5dd07513595c0514, .force 50 49 (.fork 26 16 38)),
    (0x10000, .force 50 49 (.fork 26 38 56)),
    (0x2206000004000000, .force 22 20 (.force 30 28 (.force 2 10 (.fork 62 42 46)))),
    (0x4000000000, .force 50 49 (.fork 26 16 56))]
    [35, 39] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_9022058210507_2e000401074e0008,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_9022058210507_2d000401074e0008,
     True.intro⟩

public theorem win_9022058210407_24000401074e0108 : Winning 20 0x9022058210407 0x24000401074e0108 :=
  nodePacked 59 4 false
    [(0xd2f6f85ea0907ad0, .fork 15 5 39),
    (0x8000008020, .force 29 31 (.force 63 55 (.force 46 12 (.fork 14 6 62))))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_9054050442168_105010020410d415,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_9054050442168_104010120410d415,
     True.intro⟩

public theorem win_9022058210407_2c000401074e0008 : Winning 20 0x9022058210407 0x2c000401074e0008 :=
  nodePacked 8 4 false
    [(0xd0f6d950a0907ad0, .force 45 33 (.fork 15 5 39)),
    (0x20, .force 45 33 (.fork 15 39 60)),
    (0x200e00008000, .force 12 4 (.force 14 6 (.force 29 31 (.fork 46 62 63)))),
    (0x8000000000, .force 45 33 (.fork 15 5 60))]
    [56, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9022058210507_2d000401074e0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9022058210507_2e000401074e0008,
     True.intro⟩

public theorem win_9024181602510_8c8284200e008800 : Winning 20 0x9024181602510 0x8c8284200e008800 :=
  nodePacked 43 0 false
    [(0x10000011081, .force 3 60 (.fork 35 19 44)),
    (0x7274709e709e4266, .force 56 40 (.fork 0 12 16))]
    [3, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_9052818604a80_1314124007001101,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_9052818604a80_1b14124007001100,
     True.intro⟩

public theorem win_9024181602510_8d8284200e008000 : Winning 20 0x9024181602510 0x8d8284200e008000 :=
  nodePacked 57 0 false
    [(0x6034719e709f52af, .fork 54 6 60),
    (0x1040080000000040, .force 11 9 (.fork 0 12 16))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_14164051a0a008_b00288e4d0080,
     True.intro⟩

public theorem win_9024181602910_88828c200e008400 : Winning 20 0x9024181602910 0x88828c200e008400 :=
  nodePacked 58 0 false
    [(0x73747116701e42e6, .fork 0 12 16),
    (0x8, .force 23 20 (.fork 0 12 16)),
    (0x8000011000, .force 35 44 (.fork 3 19 60)),
    (0x800000, .force 3 60 (.fork 12 0 36))]
    [0, 35] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1416405821a008_b0028074e1080,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1416405821a008_b0028074e0082,
     True.intro⟩

public theorem win_9024181602910_88828c280e008000 : Winning 20 0x9024181602910 0x88828c280e008000 :=
  nodePacked 39 0 false
    [(0x400001000001001, .force 10 9 (.force 56 40 (.fork 60 3 52))),
    (0x73747106700f42ee, .force 23 20 (.fork 12 0 36)),
    (0x900000, .force 3 60 (.fork 12 0 36))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_902c181602910_88828c280e008400,
     True.intro⟩

public theorem win_9024188602510_8d82842007008000 : Winning 20 0x9024188602510 0x8d82842007008000 :=
  nodePacked 57 0 false
    [(0x11001, .fork 23 19 20),
    (0x7074799e709e4aee, .fork 0 12 16)]
    [] (by decide +kernel)
    True.intro

public theorem win_9024188602510_8e82842007008000 : Winning 20 0x9024188602510 0x8e82842007008000 :=
  nodePacked 56 0 false
    [(0x5054799e70075aef, .fork 23 19 20),
    (0x20000000980000, .force 61 1 (.fork 60 3 52))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1416409124a008_8b00284ec80080,
     True.intro⟩

public theorem win_9026040388182_2004000504471031 : Winning 20 0x9026040388182 0x2004000504471031 :=
  nodePacked 2 3 false
    [(0x100800000008, .force 33 45 (.fork 39 27 36)),
    (0xdff2ed92bb806e40, .fork 35 3 44)]
    [] (by decide +kernel)
    True.intro

public theorem win_9026810104a21_10101011004091d8 : Winning 20 0x9026810104a21 0x10101011004091d8 :=
  nodePacked 40 1 false
    [(0xefe0cc86abaf2406, .fork 50 26 49),
    (0x6000044000000, .force 45 33 (.force 1 13 (.fork 21 53 61)))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9036810104a21_10103011004091d8,
     True.intro⟩

public theorem win_9026810104a21_10103010004091d8 : Winning 20 0x9026810104a21 0x10103010004091d8 :=
  nodePacked 30 1 false
    [(0xefe00d86abae2406, .force 32 16 (.fork 50 26 49)),
    (0x6800004010000, .force 46 62 (.fork 34 17 42))]
    [32, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9026850104a21_10103011004091d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9026850104a21_10107010004091d8,
     True.intro⟩

public theorem win_9026850104a20_10103010004091d8 : Winning 20 0x9026850104a20 0x10103010004091d8 :=
  nodePacked 0 1 false
    [(0xefe00d86abae2406, .force 32 16 (.fork 50 26 49)),
    (0x6800004010000, .force 46 62 (.fork 34 17 42))]
    [32, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9026850104a21_10103011004091d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9026850104a21_10107010004091d8,
     True.intro⟩

public theorem win_9026850104a20_10103011004090d8 : Winning 20 0x9026850104a20 0x10103011004090d8 :=
  nodePacked 40 0 false
    [(0xefe00c86abaf2007, .force 8 10 (.fork 50 26 49)),
    (0x6800004000400, .force 46 62 (.fork 42 34 43))]
    [8, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9036850104a20_10103011004091d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9036850104a20_10107011004090d8,
     True.intro⟩

public theorem win_9026850104a20_10103110004090d8 : Winning 20 0x9026850104a20 0x10103110004090d8 :=
  nodePacked 32 0 false
    [(0x600030001, .force 8 10 (.fork 26 50 56)),
    (0xefe60c80afac2506, .force 0 16 (.fork 34 17 33)),
    (0x400000000000, .force 47 42 (.fork 16 0 24)),
    (0x800000000000, .force 46 62 (.fork 34 33 42))]
    [] (by decide +kernel)
    True.intro

public theorem win_9026850104a20_10107010004090d8 : Winning 20 0x9026850104a20 0x10107010004090d8 :=
  nodePacked 47 0 false
    [(0x1, .force 8 10 (.fork 50 26 49)),
    (0xeee20c860baf2406, .force 29 31 (.fork 26 50 56)),
    (0x104010084000000, .force 32 42 (.fork 16 0 24))]
    [8, 29, 32] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_91461a0802540_8080e080002098b1,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_91461a0802540_8080e080402090b1,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_91461a0802540_8080e088002090b1,
     True.intro⟩

public theorem win_9026910104a20_10103110004090d8 : Winning 20 0x9026910104a20 0x10103110004090d8 :=
  nodePacked 30 0 false
    [(0x600030001, .force 8 10 (.fork 26 50 56)),
    (0xefe60c80afac2506, .force 0 16 (.fork 34 17 33)),
    (0x400000000000, .force 47 42 (.fork 16 0 24)),
    (0x800000000000, .force 46 62 (.fork 34 33 42))]
    [] (by decide +kernel)
    True.intro

public theorem win_9026c10104a20_10141011004090d8 : Winning 20 0x9026c10104a20 0x10141011004090d8 :=
  nodePacked 40 0 false
    [(0x4c0000020001, .force 8 10 (.fork 24 16 56)),
    (0xefe28082afad2506, .force 0 17 (.fork 42 43 46)),
    (0x40000000, .force 45 33 (.fork 42 43 46))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9036c10104a20_10143011004090d8,
     True.intro⟩

public theorem win_9026c10104a20_10143010004090d8 : Winning 20 0x9026c10104a20 0x10143010004090d8 :=
  nodePacked 30 0 false
    [(0x1, .force 8 10 (.fork 46 42 62)),
    (0xafe28882afaf2406, .fork 46 42 62),
    (0x4000040000000100, .force 0 17 (.fork 16 24 32)),
    (0x10000000000, .force 32 33 (.fork 42 46 47))]
    [32, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9026c50104a20_10143011004090d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9026c50104a20_10147010004090d8,
     True.intro⟩

public theorem win_902e04218800c_400180ce51022 : Winning 20 0x902e04218800c 0x400180ce51022 :=
  nodePacked 31 0 false
    [(0xeff0dd0531004fd1, .force 13 49 (.fork 45 33 60)),
    (0x1002200200022000, .force 9 57 (.force 11 7 (.force 8 10 (.force 42 59 (.fork 47 32 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_902e04218800c_400188ce41022 : Winning 20 0x902e04218800c 0x400188ce41022 :=
  nodePacked 16 0 false
    [(0xeff0dd0531004fd1, .force 13 49 (.fork 45 33 60)),
    (0x1002200200022000, .force 9 57 (.force 11 7 (.force 8 10 (.force 32 0 (.fork 42 47 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_9036810104a20_10101011004091d8 : Winning 20 0x9036810104a20 0x10101011004091d8 :=
  nodePacked 0 1 false
    [(0xefe0cc86abaf2406, .fork 50 26 49),
    (0x6000044000000, .force 45 33 (.force 1 13 (.fork 21 53 61)))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9036810104a21_10103011004091d8,
     True.intro⟩

public theorem win_9036810104a20_10103011004090d8 : Winning 20 0x9036810104a20 0x10103011004090d8 :=
  nodePacked 30 0 false
    [(0xefe00c86abaf2007, .force 8 10 (.fork 50 26 49)),
    (0x6800004000400, .force 46 62 (.fork 42 34 43))]
    [8, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9036850104a20_10103011004091d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9036850104a20_10107011004090d8,
     True.intro⟩

end TicTacToe.Qubic
