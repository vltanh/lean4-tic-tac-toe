module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1002408401009_1008048140008004 : Winning 25 0x1002408401009 0x1008048140008004 :=
  nodePacked 45 1 false
    [(0xedb6d958b7bb6ff2, .fork 33 18 41),
    (0x20200040000, .force 6 9 (.force 7 52 (.fork 4 5 8)))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_101a042001009_1208240108008100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_101a042001009_1048240108008100,
     True.intro⟩

public theorem win_1002408401009_1008248100008004 : Winning 25 0x1002408401009 0x1008248100008004 :=
  nodePacked 30 1 false
    [(0xedb6db58b3bb6ff2, .fork 18 26 33),
    (0x204040000, .force 6 9 (.force 7 52 (.fork 4 5 8)))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002448401009_1048248100008004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002448401009_1208248100008004,
     True.intro⟩

public theorem win_1002408401009_1048048100008004 : Winning 25 0x1002408401009 0x1048048100008004 :=
  nodePacked 57 1 false
    [(0x8880ca48a0aa6ff2, .force 18 33 (.force 24 36 (.fork 26 25 30))),
    (0x6536111015110000, .force 33 18 (.force 9 6 (.fork 41 25 45))),
    (0x2040000, .force 36 24 (.force 52 7 (.fork 4 8 20))),
    (0x200000000, .force 6 9 (.force 7 52 (.fork 4 8 5)))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1024048001029_1048208000208012,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_1024048001029_1048208000208012,
     True.intro⟩

public theorem win_1002408401009_1208048100008004 : Winning 25 0x1002408401009 0x1208048100008004 :=
  nodePacked 54 1 false
    [(0xedb6db1ab7bf6db2, .fork 6 9 38),
    (0x4000000240, .force 18 33 (.force 24 36 (.fork 26 25 30)))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1008042401409_1048240008008104,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1008042401409_1208240008008104,
     True.intro⟩

public theorem win_1002408401018_1800d000008021 : Winning 25 0x1002408401018 0x1800d000008021 :=
  nodePacked 10 1 false
    [(0xefe6dd09f7bb6bc6, .force 33 18 (.fork 41 45 60)),
    (0x1000220200040000, .force 6 9 (.force 2 14 (.force 42 62 (.force 26 58 (.force 25 24 (.force 19 28 (.force 23 31 (.force 59 8 (.fork 43 11 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002408401018_1800d000008401 : Winning 25 0x1002408401018 0x1800d000008401 :=
  nodePacked 5 1 false
    [(0xffe6ff0bf7bf6906, .fork 6 7 9),
    (0x2c0, .force 33 18 (.fork 41 45 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002440008409_8040104440024 : Winning 25 0x1002440008409 0x8040104440024 :=
  nodePacked 62 1 false
    [(0xbff6bbdabbbb0002, .force 11 7 (.force 14 46 (.force 12 13 (.fork 9 6 8)))),
    (0x2bd0, .force 46 14 (.force 60 45 (.force 63 61 (.force 29 12 (.fork 31 28 47))))),
    (0x400000005000, .force 11 7 (.force 60 45 (.force 56 52 (.force 8 9 (.fork 40 20 24)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002482280400_8000108038021 : Winning 25 0x1002482280400 0x8000108038021 :=
  nodePacked 39 1 false
    [(0xff66ff5a64047b5e, .force 22 28 (.force 7 52 (.fork 23 20 55))),
    (0x90000011d00080, .force 49 13 (.force 38 36 (.force 42 46 (.force 59 8 (.force 58 26 (.force 53 63 (.fork 57 56 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002482280400_108000008038021 : Winning 25 0x1002482280400 0x108000008038021 :=
  nodePacked 39 1 false
    [(0xfe66ff5b64047b5e, .force 22 28 (.force 7 52 (.fork 23 20 55))),
    (0x90000011d00080, .force 38 36 (.force 42 46 (.force 26 58 (.force 50 14 (.force 18 2 (.force 32 47 (.fork 33 3 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002482404008_4004004238010 : Winning 25 0x1002482404008 0x4004004238010 :=
  nodePacked 55 0 false
    [(0xef7add9939903fe7, .force 41 60 (.fork 33 18 45)),
    (0x1000220240040000, .force 19 28 (.force 7 52 (.fork 23 27 39))),
    (0x80000, .force 18 33 (.force 52 7 (.fork 60 41 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002482404008_84004004238000 : Winning 25 0x1002482404008 0x84004004238000 :=
  nodePacked 4 0 false
    [(0xff72ff9068803fe7, .force 19 28 (.force 33 18 (.fork 35 32 51))),
    (0x200040000, .force 19 28 (.force 52 7 (.fork 60 41 56))),
    (0x8000911180000, .force 18 33 (.force 52 7 (.fork 60 41 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002482404010_840040042b0000 : Winning 25 0x1002482404010 0x840040042b0000 :=
  nodePacked 18 0 false
    [(0xee6afd197910b767, .force 52 7 (.force 60 56 (.fork 3 33 41))),
    (0x200000008, .force 52 7 (.force 36 20 (.force 60 56 (.force 12 24 (.force 28 44 (.fork 13 15 49)))))),
    (0x1110028000800880, .force 13 49 (.force 12 15 (.force 0 8 (.force 3 33 (.force 1 2 (.fork 9 5 6))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002482444000_40040042b0010 : Winning 25 0x1002482444000 0x40040042b0010 :=
  nodePacked 55 0 false
    [(0xec02fd937990b507, .force 52 7 (.force 54 53 (.force 60 56 (.force 57 51 (.fork 41 3 9))))),
    (0x1308020800000a68, .force 13 49 (.force 15 12 (.force 63 47 (.force 53 58 (.fork 52 7 54))))),
    (0x70000000000080, .force 33 3 (.force 13 49 (.force 15 12 (.force 47 63 (.fork 32 35 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002482444000_840040042b0000 : Winning 25 0x1002482444000 0x840040042b0000 :=
  nodePacked 4 0 false
    [(0xee6afd197910b767, .force 52 7 (.force 60 56 (.fork 3 33 41))),
    (0x200000008, .force 52 7 (.force 36 20 (.force 60 56 (.force 12 24 (.force 28 44 (.fork 13 15 49)))))),
    (0x1110028000800880, .force 13 49 (.force 12 15 (.force 0 8 (.force 3 33 (.force 1 2 (.fork 9 5 6))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100280220400a_e124004000800 : Winning 25 0x100280220400a 0xe124004000800 :=
  nodePacked 56 0 false
    [(0xc460040000000425, .force 18 33 (.force 17 29 (.force 19 16 (.force 22 28 (.fork 52 7 60))))),
    (0x3a90e997f9dfb3d0, .force 53 5 (.force 63 58 (.fork 0 2 42)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100280220400a_10e124004000000 : Winning 25 0x100280220400a 0x10e124004000000 :=
  nodePacked 11 0 false
    [(0x700050005, .force 15 7 (.force 13 12 (.fork 5 9 53))),
    (0xfef0ed90f9dab7f0, .force 0 2 (.force 32 16 (.fork 33 18 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002802204088_806000040b004 : Winning 25 0x1002802204088 0x806000040b004 :=
  nodePacked 62 0 false
    [(0x1, .force 5 53 (.force 4 6 (.force 38 55 (.force 30 46 (.force 26 50 (.force 31 16 (.fork 29 17 28))))))),
    (0xaaf2a01001980372, .force 29 17 (.force 30 46 (.force 31 28 (.force 33 18 (.force 16 26 (.fork 32 0 34)))))),
    (0x1400000020000400, .force 5 53 (.force 4 6 (.force 38 55 (.force 26 50 (.force 16 31 (.force 32 0 (.fork 33 18 34))))))),
    (0x100004000000800, .force 53 5 (.force 63 58 (.force 61 60 (.force 17 29 (.force 33 18 (.fork 49 1 57)))))),
    (0x45007d0070000, .force 53 5 (.force 63 58 (.force 60 61 (.force 52 56 (.force 55 54 (.fork 23 39 43)))))),
    (0x4000000, .force 53 5 (.force 29 17 (.force 58 63 (.force 54 50 (.force 55 52 (.force 39 23 (.fork 38 4 36)))))))]
    [27, 39, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_102c060000049_8018402004441000,
     transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_102c060000049_8008402004441080,
     transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_102c060000049_8808402004441000,
     transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_102c060000049_8088402004441000,
     True.intro⟩

public theorem win_1002802204088_806000840b000 : Winning 25 0x1002802204088 0x806000840b000 :=
  nodePacked 39 0 false
    [(0x3f767157751f0f73, .force 43 47 (.fork 23 55 63)),
    (0x8080800080800000, .force 5 53 (.force 6 4 (.force 36 38 (.force 2 10 (.force 0 1 (.force 33 18 (.fork 32 16 34)))))))]
    [2, 43, 62] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1008042405041_9004007004800008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1008042405041_d004007004000008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1008042405041_9004087004000008,
     True.intro⟩

public theorem win_1002802204088_806800040b000 : Winning 25 0x1002802204088 0x806800040b000 :=
  nodePacked 27 0 false
    [(0xbf52f017f09f0f03, .force 5 53 (.force 26 24 (.force 4 6 (.fork 38 50 55)))),
    (0xa4004000000070, .force 18 33 (.force 26 24 (.force 16 31 (.fork 17 19 29)))),
    (0x5000000, .force 17 29 (.force 18 33 (.force 16 19 (.force 0 32 (.force 2 1 (.force 5 53 (.fork 6 4 10)))))))]
    [2, 40, 43, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280a204088_806800040b004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280a204088_807800040b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280a204088_80e800040b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280a204088_400806800040b000,
     True.intro⟩

public theorem win_1002802204088_807000040b000 : Winning 25 0x1002802204088 0x807000040b000 :=
  nodePacked 43 0 false
    [(0x3f7670577d1f0f73, .force 39 47 (.fork 23 55 63)),
    (0x8080800080800000, .force 5 53 (.force 6 4 (.force 2 10 (.force 0 1 (.force 32 16 (.fork 33 18 34))))))]
    [2, 39, 62] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1044004882808_802000070d002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1044004882808_802000870d000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1044004882808_200802000070d000,
     True.intro⟩

public theorem win_1002802204088_80e000040b000 : Winning 25 0x1002802204088 0x80e000040b000 :=
  nodePacked 40 0 false
    [(0x40000003, .force 5 53 (.force 4 6 (.force 18 33 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 17 19 29))))))),
    (0x1ff0901091980f70, .force 17 29 (.force 33 18 (.force 1 49 (.force 32 34 (.fork 0 2 16))))),
    (0x500010000, .force 17 29 (.force 5 53 (.force 6 4 (.force 2 10 (.force 33 18 (.fork 1 0 49)))))),
    (0xa006604020020000, .force 33 18 (.force 5 53 (.force 6 4 (.force 2 10 (.force 0 1 (.fork 32 16 34)))))),
    (0x200040000, .force 5 53 (.force 4 6 (.force 38 55 (.force 26 50 (.force 16 31 (.force 32 0 (.fork 36 39 44))))))),
    (0x4000000, .force 5 53 (.force 6 4 (.force 17 29 (.force 18 33 (.force 16 19 (.force 0 32 (.fork 2 1 10)))))))]
    [2, 27, 39, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1012802204088_80e000040b004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1012802204088_80e000840b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1012802204088_80e800040b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1012802204088_40080e000040b000,
     True.intro⟩

public theorem win_1002802204088_400806000040b000 : Winning 25 0x1002802204088 0x400806000040b000 :=
  nodePacked 2 0 false
    [(0xbfd6f057f59f0b03, .force 5 53 (.fork 6 4 10)),
    (0x20000000000470, .force 33 18 (.force 32 34 (.fork 0 1 16)))]
    [27, 39, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280220408c_400806000840b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280220408c_400806800040b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280220408c_400807000040b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280220408c_40080e000040b000,
     True.intro⟩

public theorem win_1002802224001_4124024000820 : Winning 25 0x1002802224001 0x4124024000820 :=
  nodePacked 56 1 false
    [(0x7efa6996d9dcb7de, .force 32 16 (.fork 42 47 63)),
    (0x8000840100010000, .force 13 49 (.force 12 15 (.force 8 4 (.fork 24 36 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002802224001_104124024000020 : Winning 25 0x1002802224001 0x104124024000020 :=
  nodePacked 11 1 false
    [(0xfef2ed90d9dcb7de, .force 32 16 (.fork 34 33 51)),
    (0x8000700010000, .force 13 49 (.force 12 15 (.force 8 4 (.fork 42 59 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100280a004088_806800040b000 : Winning 25 0x100280a004088 0x806800040b000 :=
  nodePacked 21 0 false
    [(0xbf52f017f09f0f03, .force 5 53 (.force 26 24 (.force 4 6 (.fork 38 50 55)))),
    (0xa4004000000070, .force 18 33 (.force 26 24 (.force 16 31 (.fork 17 19 29)))),
    (0x5000000, .force 17 29 (.force 18 33 (.force 16 19 (.force 0 32 (.force 2 1 (.force 5 53 (.fork 6 4 10)))))))]
    [2, 40, 43, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280a204088_806800040b004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280a204088_807800040b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280a204088_80e800040b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280a204088_400806800040b000,
     True.intro⟩

public theorem win_100280a004088_807000004b000 : Winning 25 0x100280a004088 0x807000004b000 :=
  nodePacked 43 0 false
    [(0x6fe6e0d765330f77, .force 22 52 (.force 19 28 (.fork 23 31 63))),
    (0x9010100090c80000, .force 26 24 (.force 38 50 (.fork 39 36 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100280a004088_807800000b000 : Winning 25 0x100280a004088 0x807800000b000 :=
  nodePacked 43 0 false
    [(0xffe6f055b0bb0f77, .force 18 33 (.force 22 52 (.fork 26 24 30))),
    (0x245040000, .force 22 52 (.force 19 28 (.fork 23 31 63))),
    (0x10000000400000, .force 33 18 (.force 32 34 (.force 26 24 (.force 23 63 (.force 31 19 (.fork 16 0 21))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100280a004088_80e000004b000 : Winning 25 0x100280a004088 0x80e000004b000 :=
  nodePacked 40 0 false
    [(0x400000000000411, .force 52 22 (.force 56 60 (.fork 24 8 26))),
    (0xeae6f0d7b0bb0a66, .force 24 26 (.force 56 8 (.fork 52 22 60))),
    (0x1100000040000100, .force 26 24 (.force 22 52 (.force 38 50 (.force 54 6 (.force 39 36 (.force 23 55 (.fork 19 28 31))))))),
    (0x10000000400000, .force 26 24 (.force 38 50 (.force 36 39 (.force 32 44 (.force 16 0 (.force 21 31 (.force 5 53 (.fork 4 6 55)))))))),
    (0x4000000, .force 22 52 (.force 19 28 (.force 23 31 (.force 55 39 (.force 21 20 (.force 5 53 (.fork 4 6 38)))))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100c004182808_8001200e0d000,
     True.intro⟩

public theorem win_100280a004088_80e800000b000 : Winning 25 0x100280a004088 0x80e800000b000 :=
  nodePacked 40 0 false
    [(0xffe6f055b0bb0f77, .force 18 33 (.force 26 24 (.fork 22 30 52))),
    (0x240040000, .force 24 26 (.force 56 8 (.fork 52 22 60))),
    (0x400000, .force 33 18 (.force 32 34 (.force 0 16 (.force 60 20 (.force 56 52 (.fork 24 8 26)))))),
    (0x1000000, .force 52 22 (.force 33 18 (.force 60 56 (.force 0 20 (.fork 32 16 34))))),
    (0x4000000, .force 33 18 (.force 32 34 (.force 0 16 (.force 60 20 (.fork 52 22 56))))),
    (0x10000000000000, .force 18 33 (.force 26 24 (.force 38 50 (.force 22 30 (.force 19 28 (.force 16 17 (.fork 31 21 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002810600880_1110124004004000 : Winning 25 0x1002810600880 0x1110124004004000 :=
  nodePacked 50 0 false
    [(0xeee0ed97e997977f, .force 25 19 (.fork 49 13 51)),
    (0xa000002082000, .force 53 5 (.force 23 20 (.force 63 58 (.fork 3 15 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002810600880_1114124004000000 : Winning 25 0x1002810600880 0x1114124004000000 :=
  nodePacked 14 0 false
    [(0xece2ed97e0972577, .force 19 25 (.fork 3 15 51)),
    (0x20800000b089208, .force 5 53 (.force 6 4 (.force 2 10 (.force 20 23 (.force 42 62 (.force 32 47 (.fork 0 16 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004000203209_40020002488042 : Winning 25 0x1004000203209 0x40020002488042 :=
  nodePacked 28 2 false
    [(0xff3efdbfed974ca4, .fork 4 8 55),
    (0x80000000000110, .force 16 32 (.fork 24 20 36))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004000203209_40020012408042 : Winning 25 0x1004000203209 0x40020012408042 :=
  nodePacked 19 2 false
    [(0xff3efdbfed974ca4, .fork 4 8 55),
    (0x80000000000110, .force 16 32 (.fork 18 17 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_100400020440d_60404009042 : Winning 25 0x100400020440d 0x60404009042 :=
  nodePacked 35 4 false
    [(0xfef67010f3d023b0, .force 16 32 (.force 19 51 (.fork 18 17 33))),
    (0x80a308070000, .force 51 19 (.force 49 50 (.force 55 4 (.force 63 59 (.force 53 58 (.force 57 61 (.fork 54 52 60)))))))]
    [11, 19, 40, 43, 51, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100480020440d_60404009842,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100480020440d_60404089042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100480020440d_70404009042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100480020440d_e0404009042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100480020440d_8060404009042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100480020440d_100060404009042,
     True.intro⟩

public theorem win_100400020440d_70400009042 : Winning 25 0x100400020440d 0x70400009042 :=
  nodePacked 43 4 false
    [(0xfffaf0ba7bde2bb0, .force 26 50 (.fork 16 31 32)),
    (0x180010000, .force 55 4 (.force 63 23 (.force 51 59 (.fork 50 26 49)))),
    (0x4000004000000, .force 55 4 (.force 63 23 (.force 51 59 (.force 35 19 (.force 39 47 (.force 53 58 (.fork 37 5 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100400020440d_e0400009042 : Winning 25 0x100400020440d 0xe0400009042 :=
  nodePacked 40 4 false
    [(0xfffaf0ba7bde2bb0, .force 26 50 (.fork 16 31 32)),
    (0x100010000, .force 20 60 (.force 22 23 (.force 26 50 (.fork 18 30 33)))),
    (0x4000084000000, .force 4 55 (.force 32 16 (.force 36 44 (.fork 20 52 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100400020440d_4060400009042 : Winning 25 0x100400020440d 0x4060400009042 :=
  nodePacked 23 4 false
    [(0x1190001000000010, .force 16 32 (.force 22 20 (.force 26 31 (.fork 18 30 33)))),
    (0xee6af0abff0f2ba0, .force 4 55 (.force 20 22 (.force 52 36 (.fork 60 40 56)))),
    (0x10000500000, .force 43 63 (.force 16 32 (.force 31 26 (.force 19 27 (.fork 18 17 33)))))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004000a0440d_40e0400009042,
     True.intro⟩

public theorem win_1004001202089_200a00e008010 : Winning 25 0x1004001202089 0x200a00e008010 :=
  nodePacked 51 1 false
    [(0x7ff43b1b70dd5f66, .force 42 63 (.fork 34 17 46)),
    (0x8000c40480020000, .force 1 2 (.force 9 5 (.fork 12 6 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004001202089_a00200e008010 : Winning 25 0x1004001202089 0xa00200e008010 :=
  nodePacked 39 1 false
    [(0x7f74f31ff05f5f66, .force 23 55 (.fork 63 42 43)),
    (0x80800c0000800000, .force 1 2 (.force 9 5 (.fork 12 6 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004002109101_888010001220010 : Winning 25 0x1004002109101 0x888010001220010 :=
  nodePacked 63 1 false
    [(0x77763a9a08cc6eee, .force 46 29 (.force 42 34 (.force 47 31 (.fork 32 16 37)))),
    (0xc425f4010000, .force 14 13 (.force 10 5 (.force 53 58 (.force 6 2 (.fork 9 3 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004002109101_8808010001220010 : Winning 25 0x1004002109101 0x8808010001220010 :=
  nodePacked 55 1 false
    [(0x7774fe9ff8cd0eee, .force 13 14 (.fork 37 26 49)),
    (0x2000000006000, .force 37 26 (.force 39 36 (.force 7 23 (.force 10 5 (.fork 11 3 9))))),
    (0x2004000000, .force 5 10 (.force 13 14 (.force 9 1 (.force 41 57 (.force 44 35 (.force 60 28 (.fork 3 6 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004003209008_104800b008000020 : Winning 25 0x1004003209008 0x104800b008000020 :=
  nodePacked 57 0 false
    [(0xedb6fd0ff4df6d97, .fork 9 6 41),
    (0x20000000240, .force 29 17 (.force 63 46 (.force 0 42 (.fork 4 8 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004003209008_120800b008000020 : Winning 25 0x1004003209008 0x120800b008000020 :=
  nodePacked 54 0 false
    [(0xedb6ff0ff49f6d97, .fork 6 9 22),
    (0x400240, .force 29 17 (.force 4 55 (.force 63 46 (.fork 0 8 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004003409008_104800b008000040 : Winning 25 0x1004003409008 0x104800b008000040 :=
  nodePacked 57 0 false
    [(0xa9b2ff0db0bb0fb7, .force 14 13 (.force 26 50 (.fork 18 30 33))),
    (0x4404000244046000, .force 28 19 (.force 16 20 (.force 0 32 (.force 4 8 (.force 21 55 (.force 29 17 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004003409008_104800b008000200 : Winning 25 0x1004003409008 0x104800b008000200 :=
  nodePacked 57 0 false
    [(0xedb2dd0db0bb0df7, .force 18 33 (.force 26 30 (.fork 14 13 50))),
    (0x4220244046000, .force 28 19 (.force 16 20 (.force 0 32 (.force 4 8 (.force 21 55 (.force 29 17 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004003409008_104800b008000400 : Winning 25 0x1004003409008 0x104800b008000400 :=
  nodePacked 57 0 false
    [(0xedb6fd0ff4bf69b7, .fork 9 6 41),
    (0x20000000240, .force 14 13 (.force 26 50 (.fork 18 30 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004003409008_120800b008000040 : Winning 25 0x1004003409008 0x120800b008000040 :=
  nodePacked 54 0 false
    [(0xedb2ff0db0bb0fb7, .force 14 13 (.force 26 50 (.fork 18 30 33))),
    (0x4000244046000, .force 28 19 (.force 16 20 (.force 0 32 (.force 2 1 (.force 42 62 (.fork 8 4 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004182808_8000008e0d000 : Winning 25 0x1004004182808 0x8000008e0d000 :=
  nodePacked 39 0 false
    [(0xfef6dd0df30307f7, .force 33 18 (.force 37 36 (.fork 41 45 56))),
    (0x200200040000, .force 36 37 (.force 52 4 (.fork 56 41 60))),
    (0x1000000000, .force 56 41 (.force 18 33 (.force 60 52 (.force 0 40 (.fork 16 17 32))))),
    (0x2000000000, .force 18 33 (.force 16 17 (.force 0 32 (.force 60 40 (.fork 56 41 52))))),
    (0x20000000000, .force 18 33 (.force 16 17 (.force 0 32 (.force 60 40 (.force 52 56 (.fork 36 4 37)))))),
    (0x100000000000000, .force 33 18 (.force 37 36 (.force 25 49 (.force 41 45 (.force 35 44 (.force 32 34 (.fork 47 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004182808_8008000e0d000 : Winning 25 0x1004004182808 0x8008000e0d000 :=
  nodePacked 27 0 false
    [(0xff76ff3dc0000777, .force 18 33 (.force 24 25 (.fork 16 17 28))),
    (0x230070000, .force 41 56 (.force 59 43 (.force 25 24 (.force 9 57 (.fork 8 10 42))))),
    (0x3000000, .force 18 33 (.force 56 41 (.force 60 52 (.force 0 40 (.fork 16 17 32)))))]
    [7, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100400c182808_8008000e0d080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100400c182808_88008000e0d000,
     True.intro⟩

public theorem win_1004004182808_8020000e0d000 : Winning 25 0x1004004182808 0x8020000e0d000 :=
  nodePacked 42 0 false
    [(0x200000000005, .force 10 58 (.force 8 9 (.force 33 18 (.force 25 59 (.force 37 49 (.force 32 47 (.fork 34 35 46))))))),
    (0x1ff09918910007f0, .force 34 46 (.force 18 33 (.force 2 50 (.force 16 17 (.fork 0 1 32))))),
    (0x100030000, .force 34 46 (.force 10 58 (.force 9 8 (.force 1 5 (.force 18 33 (.fork 2 0 50)))))),
    (0x200040000, .force 10 58 (.force 8 9 (.force 25 59 (.force 37 49 (.force 32 47 (.force 16 0 (.fork 24 27 28))))))),
    (0xc006400462000000, .force 18 33 (.force 10 58 (.force 9 8 (.force 1 5 (.force 0 2 (.fork 16 17 32)))))),
    (0x2000000000, .force 10 58 (.force 9 8 (.force 34 46 (.force 33 18 (.force 32 35 (.force 0 16 (.fork 1 2 5)))))))]
    [1, 27, 39, 61] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1012802204088_80e000040b004,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1012802204088_80e800040b000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1012802204088_80e000840b000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1012802204088_40080e000040b000,
     True.intro⟩

public theorem win_10040044010a1_2238818 : Winning 25 0x10040044010a1 0x2238818 :=
  nodePacked 29 1 false
    [(0xffeeff0fd8906746, .force 37 52 (.fork 36 24 39)),
    (0x1000b001080000, .force 18 30 (.force 50 14 (.force 34 2 (.fork 46 42 63))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_10040044a1801_222480d8,
     True.intro⟩

public theorem win_10040044010a1_22218818 : Winning 25 0x10040044010a1 0x22218818 :=
  nodePacked 17 1 false
    [(0xfff0ffbbd99c2746, .force 50 14 (.fork 51 34 49)),
    (0xe000400004000, .force 37 52 (.fork 36 24 39))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004401821_2238098 : Winning 25 0x1004004401821 0x2238098 :=
  nodePacked 29 1 false
    [(0x3ffa37bf19102746, .force 14 50 (.force 46 63 (.fork 30 18 62))),
    (0xc004c800c0804000, .force 24 36 (.force 56 41 (.force 40 8 (.fork 60 20 52)))),
    (0x80000, .force 18 30 (.force 50 14 (.force 34 2 (.fork 46 42 63))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004024401821_2278098,
     True.intro⟩

public theorem win_1004004401821_223c018 : Winning 25 0x1004004401821 0x223c018 :=
  nodePacked 29 1 false
    [(0xee66fd0fc0002746, .force 36 24 (.force 37 39 (.force 52 7 (.fork 56 41 60)))),
    (0x119802b019900080, .force 54 6 (.force 63 46 (.force 58 53 (.force 62 50 (.fork 42 2 10))))),
    (0x80000, .force 18 30 (.force 36 24 (.force 37 39 (.force 52 7 (.fork 56 41 60)))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004024401821_227c018,
     True.intro⟩

public theorem win_1004004401821_22218098 : Winning 25 0x1004004401821 0x22218098 :=
  nodePacked 17 1 false
    [(0xfff0ffbbd99c2746, .force 50 14 (.fork 51 34 49)),
    (0xe000400004000, .force 24 36 (.force 56 41 (.force 40 8 (.fork 60 20 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004401821_2221c018 : Winning 25 0x1004004401821 0x2221c018 :=
  nodePacked 17 1 false
    [(0x2b10031001100302, .force 18 30 (.force 34 51 (.force 2 50 (.fork 42 46 62)))),
    (0xc4eef8afd88c24c4, .force 24 36 (.force 56 41 (.force 40 8 (.fork 60 20 52)))),
    (0x1000040000000000, .force 6 54 (.force 36 24 (.force 37 39 (.force 41 56 (.force 51 34 (.force 49 50 (.fork 33 1 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004401821_10000000221c018 : Winning 25 0x1004004401821 0x10000000221c018 :=
  nodePacked 63 1 false
    [(0x3adebbbbd99c23c2, .force 58 53 (.force 42 10 (.force 2 62 (.fork 46 29 34)))),
    (0x4000440400000404, .force 53 58 (.force 36 24 (.force 37 39 (.force 52 7 (.fork 54 6 55))))),
    (0x20000, .force 29 46 (.force 54 6 (.force 58 53 (.force 62 50 (.fork 42 2 10))))),
    (0x20000000000000, .force 30 18 (.force 24 36 (.force 29 46 (.force 28 31 (.force 54 6 (.force 60 44 (.force 62 61 (.force 50 58 (.fork 51 49 57))))))))),
    (0x400000000000000, .force 30 18 (.force 29 46 (.force 28 31 (.force 54 6 (.force 60 44 (.force 62 61 (.force 51 57 (.force 59 55 (.force 43 27 (.force 40 20 (.fork 42 2 41)))))))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_1024016800009_8000164d200,
     True.intro⟩

public theorem win_1004004402284_4200004d048 : Winning 25 0x1004004402284 0x4200004d048 :=
  nodePacked 21 0 false
    [(0xff7e7b1efb0b0d23, .force 23 20 (.fork 55 4 39)),
    (0x80008000000010, .force 16 31 (.force 20 23 (.force 28 24 (.force 1 5 (.force 41 61 (.fork 25 19 57)))))),
    (0x900000, .force 1 5 (.force 4 55 (.force 16 31 (.force 41 61 (.force 25 57 (.force 17 29 (.force 49 33 (.force 51 50 (.fork 0 32 34)))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004602284_4210004d048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004602284_84200004d048,
     True.intro⟩

public theorem win_1004004402284_1004000004d048 : Winning 25 0x1004004402284 0x1004000004d048 :=
  nodePacked 21 0 false
    [(0xff6efb2ffb0b0d23, .force 23 20 (.fork 55 4 39)),
    (0x80009000900010, .force 1 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004882808_800000870d000 : Winning 25 0x1004004882808 0x800000870d000 :=
  nodePacked 39 0 false
    [(0xfef6dd0df30307f7, .force 33 18 (.force 41 56 (.fork 37 36 45))),
    (0x203200040000, .force 41 56 (.force 35 44 (.fork 43 47 63))),
    (0x100020000000000, .force 18 33 (.force 16 17 (.force 37 36 (.force 43 63 (.force 47 35 (.fork 32 0 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100400700d000_c003008002401 : Winning 25 0x100400700d000 0xc003008002401 :=
  nodePacked 18 1 false
    [(0xfce2dd89f0b90136, .force 3 33 (.force 11 7 (.force 41 56 (.fork 9 6 57)))),
    (0x300220200000a48, .force 30 22 (.force 46 62 (.force 29 63 (.force 31 28 (.fork 21 16 17))))),
    (0x10000000000080, .force 3 33 (.force 9 6 (.force 41 57 (.force 56 11 (.force 44 35 (.fork 60 22 28)))))),
    (0x400000, .force 3 33 (.force 9 6 (.force 41 57 (.force 56 11 (.force 44 35 (.fork 60 28 52))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_100400700d010_c003018402080,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_100400700d010_1c003018402000,
     True.intro⟩

public theorem win_100400700d000_c00b808002000 : Winning 25 0x100400700d000 0xc00b808002000 :=
  nodePacked 3 0 false
    [(0x810000000100ff5, .force 18 33 (.force 22 30 (.force 28 19 (.fork 60 41 44)))),
    (0xf7e27707f0ef0002, .force 7 11 (.force 6 9 (.force 5 4 (.fork 10 0 2))))]
    [43, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100400700d008_c08b808002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100400700d008_c80b808002000,
     True.intro⟩

public theorem win_1004008603020_8000200700000b : Winning 25 0x1004008603020 0x8000200700000b :=
  nodePacked 2 4 false
    [(0xff3eff9ff09f0310, .force 14 15 (.fork 6 10 54)),
    (0x40000000000cc0, .force 42 62 (.force 34 46 (.force 50 18 (.force 51 49 (.fork 15 14 39))))),
    (0xc000, .force 54 6 (.force 62 42 (.force 58 50 (.force 63 53 (.force 29 46 (.fork 61 45 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100400c082808_8000000e4d000 : Winning 25 0x100400c082808 0x8000000e4d000 :=
  nodePacked 20 0 false
    [(0xce64fd0ff0030765, .force 25 24 (.force 37 49 (.force 36 39 (.force 56 41 (.fork 52 4 60))))),
    (0x201200a001000092, .force 43 59 (.force 41 56 (.force 44 35 (.force 40 42 (.force 32 36 (.fork 0 16 60)))))),
    (0x2000000, .force 43 59 (.force 41 56 (.force 35 44 (.force 47 39 (.force 42 40 (.force 32 37 (.fork 34 33 46))))))),
    (0x1080021000000000, .force 25 24 (.force 49 37 (.force 59 43 (.force 42 8 (.force 58 10 (.force 53 63 (.fork 57 56 61))))))),
    (0x100000000000000, .force 25 24 (.force 37 49 (.force 39 36 (.force 43 59 (.force 47 35 (.force 42 32 (.force 40 41 (.force 0 60 (.force 1 2 (.force 9 5 (.fork 10 8 58)))))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
