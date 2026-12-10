module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_601085_4748 : Winning 27 0x601085 0x4748 :=
  nodePacked 11 1 false
    [(0x3ffffbffff9fa032, .fork 42 62 63),
    (0xc000040000000000, .force 23 20 (.force 37 52 (.force 39 55 (.force 36 38 (.force 48 24 (.force 16 32 (.fork 26 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601089_8044402020000 : Winning 27 0x601089 0x8044402020000 :=
  nodePacked 46 1 false
    [(0xe7f7b8bbfd0dee76, .force 20 23 (.fork 60 40 41)),
    (0x1800030000900000, .force 8 4 (.force 9 6 (.fork 11 10 15)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206009108_1000222040400080,
     True.intro⟩

public theorem win_60108a_e221 : Winning 27 0x60108a 0xe221 :=
  nodePacked 10 2 false
    [(0xcffffdffff9f0954, .fork 41 60 61),
    (0x2000020000000000, .force 23 20 (.force 55 39 (.force 38 4 (.force 54 6 (.fork 52 37 53))))),
    (0x1000000000000000, .force 20 23 (.force 41 61 (.force 52 37 (.force 4 36 (.force 38 55 (.force 35 44 (.fork 51 19 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601091_10004000100148 : Winning 27 0x601091 0x10004000100148 :=
  nodePacked 26 1 false
    [(0x7bce7b9e7b8e6e06, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x421802100008020, .force 16 31 (.force 18 30 (.force 17 19 (.force 29 25 (.fork 63 42 46))))),
    (0x80010000, .force 42 63 (.force 10 58 (.force 15 5 (.force 14 13 (.force 62 2 (.fork 30 18 46)))))),
    (0x8000040000000000, .force 16 31 (.force 48 32 (.force 24 36 (.force 25 27 (.force 17 29 (.fork 19 18 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601141_44402008010 : Winning 27 0x601141 0x44402008010 :=
  nodePacked 46 1 false
    [(0x3000200040000006, .force 63 29 (.force 3 9 (.fork 23 20 43))),
    (0x20000000208, .force 20 23 (.force 40 60 (.force 24 56 (.force 16 28 (.fork 48 32 36))))),
    (0xcfff99bbbd9f6ca0, .force 3 9 (.force 41 60 (.fork 1 2 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_601141_444002008010 : Winning 27 0x601141 0x444002008010 :=
  nodePacked 34 1 false
    [(0x220002000000020e, .force 20 23 (.force 40 60 (.force 24 56 (.force 16 28 (.fork 48 32 36))))),
    (0xcdffb9bbfd9f6ca0, .force 3 9 (.force 1 2 (.fork 41 60 61))),
    (0x1000000000000000, .force 51 17 (.force 3 9 (.force 2 1 (.force 18 50 (.force 35 19 (.fork 33 32 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601141_1000044002008010 : Winning 27 0x601141 0x1000044002008010 :=
  nodePacked 30 1 false
    [(0x6ffe3baa20026eae, .force 26 18 (.force 16 31 (.force 20 23 (.force 24 28 (.fork 48 32 36))))),
    (0x180019d0d0000, .force 23 20 (.force 3 9 (.force 63 43 (.force 46 29 (.force 14 62 (.fork 2 1 10)))))),
    (0x8000001000900000, .force 18 26 (.force 3 9 (.force 48 33 (.force 16 32 (.force 2 1 (.force 17 19 (.fork 34 50 51)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2a0d020_8000007004002008,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2a0d020_800000e004002008,
     True.intro⟩

public theorem win_601188_800044402008000 : Winning 27 0x601188 0x800044402008000 :=
  nodePacked 46 0 false
    [(0x77ffb3bbdd0f6e77, .force 23 20 (.fork 63 29 43)),
    (0x8000080020900000, .force 6 9 (.fork 4 0 5))]
    [] (by decide +kernel)
    True.intro

public theorem win_601188_800444002008000 : Winning 27 0x601188 0x800444002008000 :=
  nodePacked 34 0 false
    [(0x11, .force 9 6 (.force 37 52 (.force 5 53 (.force 1 13 (.fork 41 60 61))))),
    (0xf7ffbbbbfd9f6806, .force 4 0 (.fork 6 5 9)),
    (0x660, .force 0 4 (.force 1 2 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_601188_808044402000000 : Winning 27 0x601188 0x808044402000000 :=
  nodePacked 46 0 false
    [(0x77f7b3bbdd0dee76, .force 63 29 (.fork 23 20 43)),
    (0x80020920000, .force 0 4 (.force 9 6 (.fork 11 10 15)))]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206001188_1010222000408000,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206001188_1011222000400000,
     True.intro⟩

public theorem win_601188_808444002000000 : Winning 27 0x601188 0x808444002000000 :=
  nodePacked 34 0 false
    [(0x7777bbbbfd9f6037, .force 9 6 (.fork 11 10 15)),
    (0x8e40, .force 0 4 (.force 1 2 (.fork 41 60 61)))]
    [55, 63] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200608811_111222004000000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200608811_1101222004000000,
     True.intro⟩

public theorem win_601188_888044002000000 : Winning 27 0x601188 0x888044002000000 :=
  nodePacked 63 0 false
    [(0x7777b3bbfd0fee77, .fork 23 20 43),
    (0x80400900000, .force 46 29 (.force 9 6 (.fork 11 10 15)))]
    [46] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2003c08008_b00d000001000,
     True.intro⟩

public theorem win_601188_8808044002000000 : Winning 27 0x601188 0x8808044002000000 :=
  nodePacked 55 0 false
    [(0x7777bb3bfd0fee77, .fork 23 20 39),
    (0x8000900000, .force 9 6 (.fork 11 10 15))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_244220009_1011222000008000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_244220009_1101222000008000,
     True.intro⟩

public theorem win_601211_200004000100160 : Winning 27 0x601211 0x200004000100160 :=
  nodePacked 3 1 false
    [(0x6, .force 63 42 (.force 46 29 (.force 60 41 (.force 44 28 (.force 45 47 (.force 30 15 (.fork 62 14 61))))))),
    (0x3dfffbbfff8fec80, .force 2 1 (.fork 42 62 63)),
    (0xc000040000000000, .force 41 60 (.fork 1 2 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_601221_444000000d0 : Winning 27 0x601221 0x444000000d0 :=
  nodePacked 46 1 false
    [(0xe402, .force 29 63 (.force 25 17 (.force 28 19 (.force 20 23 (.fork 60 40 44))))),
    (0xffffbbbbff9f090c, .force 13 1 (.fork 15 10 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_601221_40005000100018 : Winning 27 0x601221 0x40005000100018 :=
  nodePacked 52 1 false
    [(0xff8fff8fff8fed46, .fork 37 7 53),
    (0x20000000000080, .force 13 1 (.fork 15 10 14))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_212210009_b000800420002,
     True.intro⟩

public theorem win_601221_50004000100018 : Winning 27 0x601221 0x50004000100018 :=
  nodePacked 36 1 false
    [(0x8000000000e402, .force 53 37 (.force 48 24 (.fork 63 42 58))),
    (0xff0fffafff8f09c4, .force 13 1 (.fork 15 10 14))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202200069_222020000021002,
     True.intro⟩

public theorem win_601221_1208020002000008 : Winning 27 0x601221 0x1208020002000008 :=
  nodePacked 54 1 false
    [(0xed37fdb7fd97ec86, .force 38 6 (.fork 4 8 55)),
    (0x80004000000150, .force 15 10 (.fork 13 1 14))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_184480009_8000842000208020,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_184480009_8020842000208000,
     True.intro⟩

public theorem win_601221_1240020002000008 : Winning 27 0x601221 0x1240020002000008 :=
  nodePacked 51 1 false
    [(0xe402, .force 4 8 (.force 55 38 (.fork 63 42 59))),
    (0xedb7fdfffd9f09d4, .force 15 10 (.fork 13 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_601221_4000005000100050 : Winning 27 0x601221 0x4000005000100050 :=
  nodePacked 52 1 false
    [(0xbfcfff8fff8fed0e, .fork 37 7 53),
    (0x20000000000080, .force 13 1 (.fork 15 10 14))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_212210009_b0800000a0002,
     True.intro⟩

public theorem win_601221_4000024800000050 : Winning 27 0x601221 0x4000024800000050 :=
  nodePacked 44 1 false
    [(0xe402, .force 20 23 (.fork 60 28 40)),
    (0xbfffedb7ff9f098c, .force 13 1 (.fork 15 10 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_601221_4000124000000050 : Winning 27 0x601221 0x4000124000000050 :=
  nodePacked 35 1 false
    [(0xe402, .force 37 53 (.force 7 52 (.force 42 63 (.force 47 32 (.force 39 43 (.fork 23 20 55)))))),
    (0xbfffedb7ff9f098c, .force 13 1 (.fork 15 10 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_601221_4010004000100050 : Winning 27 0x601221 0x4010004000100050 :=
  nodePacked 36 1 false
    [(0xe402, .force 48 24 (.force 53 37 (.fork 63 42 58))),
    (0xbfefffafff8f098c, .force 13 1 (.fork 15 10 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_601281_44400000070 : Winning 27 0x601281 0x44400000070 :=
  nodePacked 46 1 false
    [(0xe24800002202000e, .force 52 37 (.force 20 23 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 48 36 56)))))),
    (0xdb7b9bbdd9ded00, .force 29 63 (.force 25 17 (.force 41 57 (.force 3 60 (.fork 1 2 61))))),
    (0x1000020000000000, .force 29 63 (.force 25 17 (.force 28 19 (.force 31 30 (.force 20 23 (.fork 16 24 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601281_4000004000100070 : Winning 27 0x601281 0x4000004000100070 :=
  nodePacked 36 1 false
    [(0xbfeeff8e7a8e6d0e, .force 37 52 (.force 48 24 (.force 16 32 (.fork 26 15 31)))),
    (0x184008000, .force 48 24 (.force 52 37 (.force 60 56 (.force 28 44 (.force 41 3 (.fork 25 19 57)))))),
    (0x1000001010000, .force 37 52 (.force 42 63 (.force 32 47 (.force 40 44 (.force 41 43 (.force 25 57 (.force 8 59 (.force 11 10 (.fork 3 15 60))))))))),
    (0x10002000000000, .force 48 24 (.force 16 32 (.force 26 31 (.force 18 30 (.force 3 33 (.force 1 2 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601405_100421000000a0 : Winning 27 0x601405 0x100421000000a0 :=
  nodePacked 47 1 false
    [(0x424a, .force 4 8 (.force 23 20 (.force 38 55 (.force 25 51 (.force 19 28 (.force 31 27 (.force 29 17 (.fork 63 15 46)))))))),
    (0xffef7bdeff9fa910, .force 6 14 (.fork 3 1 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_601405_108420000000a0 : Winning 27 0x601405 0x108420000000a0 :=
  nodePacked 32 1 false
    [(0x424a, .force 4 8 (.force 16 48 (.force 20 23 (.force 28 24 (.fork 60 40 44))))),
    (0xffef7bdeff9fa910, .force 6 14 (.fork 3 1 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_601409_100421000000a0 : Winning 27 0x601409 0x100421000000a0 :=
  nodePacked 47 1 false
    [(0x6246, .force 4 8 (.force 20 23 (.fork 60 40 41))),
    (0xffef7bdeff9f8910, .force 6 9 (.fork 2 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_601409_108420000000a0 : Winning 27 0x601409 0x108420000000a0 :=
  nodePacked 32 1 false
    [(0x6246, .force 4 8 (.force 20 23 (.fork 60 40 41))),
    (0xffef7bdeff9f8910, .force 6 9 (.fork 2 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_601409_20042100000024 : Winning 27 0x601409 0x20042100000024 :=
  nodePacked 47 1 false
    [(0xefdf78deff0febd2, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 9 6 (.fork 8 4 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_601409_20842000000024 : Winning 27 0x601409 0x20842000000024 :=
  nodePacked 32 1 false
    [(0xefdf78deff0febd2, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 8 4 (.fork 9 6 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_601441_100020001000b0 : Winning 27 0x601441 0x100020001000b0 :=
  nodePacked 36 1 false
    [(0x420e, .force 48 24 (.force 16 32 (.force 42 63 (.fork 26 31 58)))),
    (0xffefffcfff8fa900, .force 2 14 (.fork 3 1 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_601482_1000000000404d : Winning 27 0x601482 0x1000000000404d :=
  nodePacked 25 4 false
    [(0x108801d000900010, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0xef67fe2ffd0fab20, .force 23 20 (.force 55 39 (.fork 38 4 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_601803_10002004008088 : Winning 27 0x601803 0x10002004008088 :=
  nodePacked 48 2 false
    [(0xffee6a0eea0e6774, .force 16 32 (.force 24 36 (.fork 20 23 28))),
    (0x944110010000, .force 8 4 (.force 20 23 (.force 40 60 (.fork 24 36 56)))),
    (0x19001900000, .force 4 8 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601803_11002000008088 : Winning 27 0x601803 0x11002000008088 :=
  nodePacked 26 2 false
    [(0xceeefdddfb9b6774, .fork 41 56 61),
    (0x2000020200000000, .force 18 30 (.force 8 4 (.force 10 9 (.fork 42 58 63)))),
    (0x1000000000000000, .force 56 41 (.force 8 4 (.force 10 9 (.fork 42 58 63))))]
    [18, 56] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_1649008_800c00e004000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_1649008_800d00e000000,
     True.intro⟩

public theorem win_601811_74c : Winning 27 0x601811 0x74c :=
  nodePacked 14 1 false
    [(0x7577b9bbfd9da0a2, .force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63)))),
    (0xa88464402020000, .force 20 23 (.force 36 52 (.force 40 60 (.force 48 24 (.fork 32 16 44))))),
    (0x8000000000000000, .force 15 13 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601811_4748 : Winning 27 0x601811 0x4748 :=
  nodePacked 2 1 false
    [(0xb577b9bbfd9da0a2, .force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 62)))),
    (0xa88064402020000, .force 20 23 (.force 36 52 (.force 40 60 (.force 48 24 (.fork 32 16 44))))),
    (0x400000000000, .force 38 55 (.force 51 25 (.force 34 17 (.fork 42 62 63)))),
    (0x4000000000000000, .force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601881_74c : Winning 27 0x601881 0x74c :=
  nodePacked 14 1 false
    [(0xffe5ff9bdd9d0032, .force 13 15 (.force 37 52 (.force 25 49 (.force 17 29 (.fork 51 34 38))))),
    (0xa00442202a000, .force 20 23 (.force 52 37 (.force 36 4 (.force 48 24 (.fork 60 40 56))))),
    (0x10002000000000, .force 20 23 (.force 63 42 (.force 46 29 (.force 62 30 (.fork 60 40 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601881_4748 : Winning 27 0x601881 0x4748 :=
  nodePacked 2 1 false
    [(0x3ffffbffff9fa032, .fork 42 62 63),
    (0xc000040000000000, .force 23 20 (.force 37 52 (.force 39 55 (.force 36 38 (.force 48 24 (.force 16 32 (.fork 26 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602015_d448 : Winning 27 0x602015 0xd448 :=
  nodePacked 9 1 false
    [(0x3ffffbffff9f0122, .fork 42 62 63),
    (0xc000040000000000, .force 5 1 (.force 23 20 (.force 37 53 (.force 7 52 (.fork 55 38 39)))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602215_d4c8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602215_dc48,
     True.intro⟩

public theorem win_602043_2022202020000 : Winning 27 0x602043 0x2022202020000 :=
  nodePacked 45 2 false
    [(0x102c, .force 20 23 (.force 60 40 (.force 61 29 (.fork 63 42 62)))),
    (0xfffdddddfd9dcd90, .force 9 5 (.fork 3 2 12))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206003402_2000222020200020,
     True.intro⟩

public theorem win_602058_4000000000d021 : Winning 27 0x602058 0x4000000000d021 :=
  nodePacked 10 1 false
    [(0x2210203200000082, .force 23 20 (.force 55 38 (.force 63 43 (.force 51 59 (.force 19 35 (.force 25 28 (.force 17 29 (.force 16 18 (.fork 31 26 27))))))))),
    (0xcd26cd4dce0f0b04, .force 20 23 (.force 52 36 (.force 37 7 (.force 41 60 (.force 45 33 (.fork 61 1 29)))))),
    (0x81008001000000, .force 41 60 (.force 20 23 (.force 61 1 (.force 45 29 (.force 37 33 (.fork 52 7 36)))))),
    (0x100010000000, .force 20 23 (.force 52 36 (.force 37 7 (.force 25 49 (.force 29 17 (.force 45 61 (.fork 41 33 60))))))),
    (0x20000000, .force 20 23 (.force 41 60 (.force 1 61 (.force 52 36 (.force 37 7 (.force 49 25 (.fork 33 17 45))))))),
    (0x1000020000000000, .force 20 23 (.force 52 36 (.force 37 7 (.force 25 49 (.force 28 19 (.force 29 17 (.force 31 30 (.force 45 61 (.fork 16 24 26))))))))),
    (0x8000000000000, .force 20 23 (.force 52 36 (.force 37 7 (.force 25 49 (.force 17 29 (.force 19 28 (.force 18 16 (.force 48 33 (.fork 60 41 56)))))))))]
    [20, 23] (by decide +kernel)
    ⟨moveForcesPacked 60 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2094828008_1800022680080),
     moveForcesPacked 60 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2094828008_1800022680800),
     True.intro⟩

public theorem win_6020c8_2002002120002 : Winning 27 0x6020c8 0x2002002120002 :=
  nodePacked 33 0 false
    [(0xff3dff9dfd8ddf05, .force 4 5 (.fork 38 54 55)),
    (0xc0004000000030, .force 15 11 (.fork 12 9 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_6020c8_2002002820002 : Winning 27 0x6020c8 0x2002002820002 :=
  nodePacked 33 0 false
    [(0xff3dff9dfd1ddf05, .force 4 5 (.fork 38 54 55)),
    (0xc0004000000030, .force 15 11 (.fork 12 9 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_6020c8_2002202100002 : Winning 27 0x6020c8 0x2002202100002 :=
  nodePacked 17 0 false
    [(0xfffdddddfd8d0535, .force 15 11 (.fork 12 9 14)),
    (0x20000000da00, .force 41 60 (.force 4 5 (.fork 38 54 55)))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6220c8_2022202100002,
     True.intro⟩

public theorem win_6020c8_2002202800002 : Winning 27 0x6020c8 0x2002202800002 :=
  nodePacked 17 0 false
    [(0xff3ddd9dfd1ddf05, .force 4 5 (.fork 38 54 55)),
    (0xc0204000000030, .force 41 60 (.force 12 9 (.fork 15 11 14)))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6220c8_2022202800002,
     True.intro⟩

public theorem win_602188_e23 : Winning 27 0x602188 0xe23 :=
  nodePacked 15 2 false
    [(0xeaeed9ddfb9b5054, .force 37 52 (.force 48 26 (.force 33 18 (.fork 41 45 60)))),
    (0x511262204040000, .force 23 20 (.force 39 55 (.force 43 63 (.force 51 27 (.fork 35 19 47))))),
    (0x1000000000000000, .force 12 14 (.force 37 52 (.force 25 49 (.force 19 28 (.fork 51 35 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602188_8e22 : Winning 27 0x602188 0x8e22 :=
  nodePacked 0 2 false
    [(0xeffffcffff0f5054, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 37 52 (.force 42 63 (.fork 25 49 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_602241_202022202000000 : Winning 27 0x602241 0x202022202000000 :=
  nodePacked 45 1 false
    [(0x2000000000102c, .force 61 29 (.force 20 23 (.force 60 40 (.fork 63 42 62)))),
    (0xddddddddfd9fcd90, .force 1 5 (.fork 3 2 12))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206001422_2020222000202000,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206001422_2022222000200000,
     True.intro⟩

public theorem win_602241_202222002000000 : Winning 27 0x602241 0x202222002000000 :=
  nodePacked 33 1 false
    [(0xc00040000000b2, .force 23 20 (.force 63 42 (.fork 3 12 43))),
    (0xdd1ddd9dfd9fdd0c, .force 5 1 (.force 4 7 (.fork 38 54 55)))]
    [53, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200602241_222222002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200602241_2202222002000000,
     True.intro⟩

public theorem win_602241_222022002000000 : Winning 27 0x602241 0x222022002000000 :=
  nodePacked 61 1 false
    [(0x20000102e, .force 45 29 (.force 20 23 (.force 60 40 (.fork 63 42 62)))),
    (0xddddddddfd9fcd90, .force 1 5 (.fork 3 2 12))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_280438008_b000d00000001,
     True.intro⟩

public theorem win_602241_2202022002000000 : Winning 27 0x602241 0x2202022002000000 :=
  nodePacked 53 1 false
    [(0xc00040000200b2, .force 23 20 (.force 63 42 (.fork 3 12 43))),
    (0xdd1ddd9dfd9ddd0c, .force 5 1 (.force 4 7 (.fork 38 54 55)))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1102c1001_b000e00000008,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1102c1001_d000e00000008,
     True.intro⟩

public theorem win_603011_2042002800100 : Winning 27 0x603011 0x2042002800100 :=
  nodePacked 59 1 false
    [(0x2ea, .force 14 15 (.force 55 38 (.force 63 51 (.force 46 29 (.force 62 30 (.force 60 61 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))))))),
    (0x770d731efd1fcc04, .force 38 55 (.force 6 54 (.force 9 3 (.fork 5 1 7)))),
    (0x80f008c000000000, .force 15 14 (.force 5 10 (.force 9 1 (.fork 6 3 7))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_244c09000_8401080000042008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_244c09000_8021080000042008,
     True.intro⟩

public theorem win_605003_e000040040000004 : Winning 27 0x605003 0xe000040040000004 :=
  nodePacked 60 3 false
    [(0xffffaffbf0faff8, .fork 20 23 40),
    (0x10000900000, .force 13 15 (.force 9 5 (.fork 3 6 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_605081_74c : Winning 27 0x605081 0x74c :=
  nodePacked 11 1 false
    [(0xffe5ff9bdd9d0032, .force 13 15 (.force 37 52 (.force 25 49 (.force 17 29 (.fork 51 34 38))))),
    (0xa00442202a000, .force 20 23 (.force 52 37 (.force 36 4 (.force 48 24 (.fork 60 40 56))))),
    (0x10002000000000, .force 20 23 (.force 63 42 (.force 46 29 (.force 62 30 (.fork 60 40 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_605201_44000000470 : Winning 27 0x605201 0x44000000470 :=
  nodePacked 7 1 false
    [(0x200000000000a806, .force 20 23 (.force 60 40 (.force 41 3 (.force 25 57 (.fork 28 19 44))))),
    (0x1000020000000008, .force 13 15 (.force 37 52 (.force 25 49 (.force 29 17 (.force 46 63 (.force 28 19 (.fork 30 31 62))))))),
    (0xcbffb9bbfb9f0100, .force 15 13 (.force 3 11 (.force 1 2 (.fork 41 60 61))))]
    [26, 34, 46, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605281_44004000470,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605281_44400000470,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605281_444000000470,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605281_400044000000470,
     True.intro⟩

public theorem win_605201_440000004d0 : Winning 27 0x605201 0x440000004d0 :=
  nodePacked 5 1 false
    [(0xa002, .force 20 23 (.force 60 40 (.force 28 44 (.force 25 19 (.fork 41 3 57))))),
    (0xfbffbbbbfb9f090c, .fork 13 1 15)]
    [26, 34, 46, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605221_440040004d0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605221_444000004d0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605221_4440000004d0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605221_4000440000004d0,
     True.intro⟩

public theorem win_605201_44004000450 : Winning 27 0x605201 0x44004000450 :=
  nodePacked 58 1 false
    [(0xa00000000000a002, .force 20 23 (.force 60 40 (.force 28 44 (.force 25 19 (.fork 41 3 57))))),
    (0x4bffb0bbfb0f0904, .force 20 23 (.force 60 40 (.force 41 3 (.force 1 61 (.fork 13 5 15))))),
    (0x20000000008, .force 20 23 (.force 13 15 (.force 5 1 (.force 37 53 (.force 25 49 (.force 28 19 (.fork 60 40 44))))))),
    (0x90000900000, .force 13 15 (.force 5 1 (.force 37 53 (.force 25 49 (.force 28 19 (.force 60 44 (.fork 41 3 57)))))))]
    [5, 7, 34, 46, 60] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_104589000_10010000d0010001,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_104589000_1001000070010001,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_104589000_1101000050010001,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_104589000_1011000050010001,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_104589000_1001004050010001,
     True.intro⟩

public theorem win_605201_44400000450 : Winning 27 0x605201 0x44400000450 :=
  nodePacked 46 1 false
    [(0xabff9abbbb0f090e, .force 15 13 (.force 30 62 (.force 20 23 (.fork 60 40 45)))),
    (0x100021000090a000, .force 29 63 (.force 25 17 (.force 28 19 (.fork 30 31 62)))),
    (0x4000000040000000, .force 29 63 (.force 25 17 (.force 28 19 (.force 41 57 (.fork 60 3 44)))))]
    [5, 7, 26, 58] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20600804a_222000000e20,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20600804a_222000000b20,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20600804a_222000200a20,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20600804a_20222000000a20,
     True.intro⟩

public theorem win_605201_444000000450 : Winning 27 0x605201 0x444000000450 :=
  nodePacked 34 1 false
    [(0xe9f7b8bbd90da906, .force 20 23 (.force 17 51 (.force 25 29 (.force 41 57 (.fork 60 3 40))))),
    (0x1200030000900008, .force 13 15 (.force 5 1 (.force 17 51 (.force 25 29 (.fork 37 49 53))))),
    (0x8000022020000, .force 20 23 (.force 60 40 (.force 41 3 (.force 1 61 (.fork 13 5 15)))))]
    [5, 7, 26, 58] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20060a408_2220000002e0,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20060a408_2220000002b0,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20060a408_2220020002a0,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20060a408_2002220000002a0,
     True.intro⟩

public theorem win_605201_400044000000450 : Winning 27 0x605201 0x400044000000450 :=
  nodePacked 26 1 false
    [(0xfbfebb9a7b9e090e, .force 15 13 (.force 16 31 (.fork 48 32 37))),
    (0x100218001a000, .force 20 23 (.force 60 40 (.force 41 3 (.force 25 57 (.fork 28 19 44)))))]
    [5, 7, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2609480_40006000002260,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2609480_40006000002062,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2609480_40007000002060,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2609480_4000e000002060,
     True.intro⟩

public theorem win_609011_1048004000100100 : Winning 27 0x609011 0x1048004000100100 :=
  nodePacked 57 1 false
    [(0xed07ff9fff8f600e, .force 5 10 (.force 37 53 (.fork 7 6 52))),
    (0xb0002000000ee0, .force 14 13 (.force 63 42 (.force 46 29 (.force 30 62 (.force 26 18 (.fork 31 16 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609011_1208004000100100 : Winning 27 0x609011 0x1208004000100100 :=
  nodePacked 54 1 false
    [(0xcd85ff9fff8f600e, .force 5 10 (.force 37 53 (.fork 7 6 52))),
    (0x420, .force 63 42 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 29 28 46))))),
    (0x2032002000000ac0, .force 10 5 (.force 42 63 (.force 62 2 (.fork 58 26 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609018_8000044400000021 : Winning 27 0x609018 0x8000044400000021 :=
  nodePacked 46 1 false
    [(0x7fe7bb8bff0d6746, .force 7 11 (.force 20 23 (.fork 52 36 37))),
    (0x10003000900880, .force 14 13 (.force 30 62 (.fork 60 41 45)))]
    [17, 51] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206001809_1222040008400,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206001809_1001222000008400,
     True.intro⟩

end TicTacToe.Qubic
