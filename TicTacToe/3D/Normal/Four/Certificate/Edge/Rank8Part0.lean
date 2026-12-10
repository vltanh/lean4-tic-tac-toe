module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20984b_1048000000000784 : Winning 25 0x20984b 0x1048000000000784 :=
  nodePacked 57 4 false
    [(0xca678ff7ade6030, .force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))),
    (0xc111850085010000, .force 13 14 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 49 37 53))))),
    (0x2000020000000000, .force 13 14 (.force 63 42 (.force 29 46 (.force 25 17 (.force 37 49 (.force 53 5 (.fork 48 26 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20984b_1208000000000784 : Winning 25 0x20984b 0x1208000000000784 :=
  nodePacked 54 4 false
    [(0x6db7f1bffd0f6030, .force 22 38 (.force 23 20 (.fork 63 42 43))),
    (0xc4002d00000, .force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))),
    (0x8000000000000000, .force 14 13 (.force 38 22 (.force 26 50 (.fork 41 56 61))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_126e10008_80008420d0120000,
     True.intro⟩

public theorem win_22b08c_2006002004822 : Winning 25 0x22b08c 0x2006002004822 :=
  nodePacked 26 0 false
    [(0x7775730e71540751, .force 31 16 (.force 63 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))),
    (0x888080008880000, .force 31 16 (.force 63 47 (.force 29 46 (.force 45 61 (.fork 30 28 60))))),
    (0x8000840100000000, .force 16 31 (.force 18 19 (.force 22 30 (.force 23 20 (.force 34 50 (.force 39 55 (.fork 51 0 27)))))))]
    [16, 31, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_244d013_4006004082144,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_244d013_4006014002144,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_244d013_400e004002144,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_244d013_4007004002144,
     True.intro⟩

public theorem win_249941_40444040b0 : Winning 25 0x249941 0x40444040b0 :=
  nodePacked 50 1 false
    [(0xbfebbf9fbb9b2006, .fork 9 3 10),
    (0x608, .force 34 2 (.force 17 51 (.force 42 63 (.fork 25 29 59))))]
    [37, 46, 52, 62] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_20ec11002_100100001114000d,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_20ec11002_500001114000d,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_20ec11002_101001114000d,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_20ec11002_100041114000d,
     True.intro⟩

public theorem win_249941_60444000b0 : Winning 25 0x249941 0x60444000b0 :=
  nodePacked 52 1 false
    [(0xffebff0fbb9b2006, .fork 9 3 10),
    (0x4000000000008, .force 14 13 (.fork 10 2 9)),
    (0x600, .force 42 63 (.force 25 59 (.force 17 29 (.force 16 19 (.force 48 32 (.force 56 60 (.fork 24 36 40)))))))]
    [14, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_266280081_9000008078808,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_266280081_b000000078808,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_266280081_d000000078808,
     True.intro⟩

public theorem win_249941_100040444000b0 : Winning 25 0x249941 0x100040444000b0 :=
  nodePacked 37 1 false
    [(0xffefff8fbb8b0006, .force 14 13 (.fork 9 3 10)),
    (0x2608, .force 42 63 (.force 25 59 (.force 17 29 (.force 16 19 (.fork 32 47 48)))))]
    [14, 20, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000249941_100040444040b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000249941_100040445000b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000249941_100050444000b0,
     True.intro⟩

public theorem win_5050d1_4006004008128 : Winning 25 0x5050d1 0x4006004008128 :=
  nodePacked 48 1 false
    [(0xffcaff8ffa8f2e06, .fork 36 24 52),
    (0x30000001000000, .force 21 23 (.force 2 10 (.fork 42 62 63)))]
    [21, 36] (by decide +kernel)
    ⟨transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_2062a002a_b022020008401,
     transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_2062a002a_3022020018401,
     True.intro⟩

public theorem win_6020bc_d741 : Winning 25 0x6020bc 0xd741 :=
  nodePacked 11 1 false
    [(0xffcfffdfff9f0002, .fork 37 52 53),
    (0x30002000000000, .force 23 20 (.fork 55 38 39))]
    [] (by decide +kernel)
    True.intro

public theorem win_60921c_60020020e2 : Winning 25 0x60921c 0x60020020e2 :=
  nodePacked 49 0 false
    [(0xc000040000000101, .force 20 23 (.force 60 41 (.force 36 52 (.force 24 48 (.fork 28 16 44))))),
    (0x3ffdfb0ffd9f4c00, .force 0 8 (.fork 42 62 63))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_226581001_1011000011070008,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_226581001_1101000011070008,
     True.intro⟩

public theorem win_60921c_70000020e2 : Winning 25 0x60921c 0x70000020e2 :=
  nodePacked 39 0 false
    [(0xc000040000000101, .force 41 60 (.force 25 57 (.force 51 27 (.fork 19 28 35)))),
    (0x3ffdfb0ffd9f4c00, .force 0 8 (.fork 42 62 63))]
    [25, 49] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20220a419_222004000b22,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20220a419_100222000000b22,
     True.intro⟩

public theorem win_60921c_e0000020e2 : Winning 25 0x60921c 0xe0000020e2 :=
  nodePacked 36 0 false
    [(0xc000040000100101, .force 48 24 (.force 18 33 (.force 30 26 (.fork 60 41 45)))),
    (0x3ffdfb0ffd0f4c00, .force 23 20 (.force 0 8 (.fork 42 62 63)))]
    [23, 25, 49] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20220914a_2220200022b0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20220914a_2220004022b0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20220914a_102220000022b0,
     True.intro⟩

public theorem win_60921c_20060000020e2 : Winning 25 0x60921c 0x20060000020e2 :=
  nodePacked 25 0 false
    [(0xedfdfd0dfd9d4d01, .fork 41 57 60),
    (0x1200020200000000, .force 17 29 (.force 8 0 (.fork 42 59 62)))]
    [17, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_260914a_100220001022b0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_260914a_100222000022b0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_260914a_102220000022b0,
     True.intro⟩

public theorem win_609388_1000004002100870 : Winning 25 0x609388 0x1000004002100870 :=
  nodePacked 63 0 false
    [(0x6767762f75076406, .force 23 43 (.force 31 47 (.force 39 55 (.fork 27 19 51)))),
    (0x888898088880000, .force 0 42 (.force 14 13 (.force 2 1 (.force 46 29 (.force 30 62 (.force 26 18 (.fork 37 48 52)))))))]
    [0, 36, 52] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2013e08008_802008c181800,
     moveForcesPacked 52 37 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_1408c701001_1101040011818100),
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2013e08008_80a0088181800,
     True.intro⟩

public theorem win_609388_1010004002000870 : Winning 25 0x609388 0x1010004002000870 :=
  nodePacked 48 0 false
    [(0xefeeff9db90b6407, .force 20 23 (.force 18 33 (.fork 26 30 37))),
    (0x204040000, .force 20 23 (.force 24 36 (.force 16 28 (.force 0 32 (.force 2 1 (.fork 42 62 63)))))),
    (0x900000, .force 36 24 (.force 18 33 (.fork 26 30 37))),
    (0x40000000, .force 20 23 (.force 18 33 (.force 26 37 (.force 16 31 (.fork 24 28 36))))),
    (0x2000000000, .force 20 23 (.force 18 33 (.force 26 30 (.force 16 31 (.fork 24 28 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60b188_2022004854 : Winning 25 0x60b188 0x2022004854 :=
  nodePacked 10 0 false
    [(0x3000020000000223, .force 23 20 (.force 39 55 (.force 27 51 (.force 63 43 (.fork 31 19 47))))),
    (0xcffffddfdd9f0000, .force 5 0 (.force 1 9 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_60b188_2022004c50 : Winning 25 0x60b188 0x2022004c50 :=
  nodePacked 2 0 false
    [(0x3000020000000003, .force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 43 47))))),
    (0xcffffddfdd9f0220, .force 1 0 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_70a148_10000020008010b1 : Winning 25 0x70a148 0x10000020008010b1 :=
  nodePacked 28 1 false
    [(0xef7eff4f08044e06, .force 16 24 (.force 25 19 (.force 31 26 (.fork 29 17 30)))),
    (0x1001005010000, .force 38 54 (.force 25 19 (.force 42 59 (.force 46 34 (.force 62 2 (.force 30 14 (.fork 29 17 31))))))),
    (0x22020000, .force 16 24 (.force 26 31 (.force 30 18 (.force 38 54 (.force 14 50 (.force 2 10 (.fork 62 42 46))))))),
    (0x80000, .force 16 24 (.force 31 26 (.force 29 30 (.force 25 17 (.force 45 61 (.force 38 54 (.force 42 59 (.force 47 63 (.force 62 2 (.fork 46 34 44)))))))))),
    (0xc0000000, .force 24 16 (.force 25 19 (.force 27 26 (.force 40 56 (.force 42 59 (.force 41 43 (.force 61 1 (.fork 29 17 45))))))))]
    [39, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22a9284_820202000202b,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22a9284_200800202000202b,
     True.intro⟩

public theorem win_1460509_80004020e000802 : Winning 25 0x1460509 0x80004020e000802 :=
  nodePacked 43 2 false
    [(0xf6f7f2f17090f2f4, .force 56 40 (.force 19 16 (.fork 51 34 35))),
    (0x108010c80290000, .force 41 60 (.force 12 4 (.force 6 9 (.force 14 2 (.fork 15 5 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2289083_8042100002228 : Winning 25 0x2289083 0x8042100002228 :=
  nodePacked 47 2 false
    [(0x7ff73bde5dd54d54, .force 29 17 (.fork 63 31 46)),
    (0x80004000a0020000, .force 22 28 (.force 23 20 (.force 55 39 (.fork 4 8 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2289083_8842000002228 : Winning 25 0x2289083 0x8842000002228 :=
  nodePacked 32 2 false
    [(0xdff65bdeddd04d54, .force 17 29 (.fork 16 18 48)),
    (0x2001200020070000, .force 4 8 (.force 22 28 (.force 55 38 (.fork 23 20 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2289281_804210000202a : Winning 25 0x2289281 0x804210000202a :=
  nodePacked 47 2 false
    [(0x7ff73bde5dd54d54, .force 63 31 (.fork 29 17 46)),
    (0x80004000a0020000, .force 4 8 (.force 22 28 (.force 23 20 (.fork 55 38 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2289281_884200000202a : Winning 25 0x2289281 0x884200000202a :=
  nodePacked 32 2 false
    [(0xdff65bdeddd04d54, .force 17 29 (.fork 16 18 48)),
    (0x2001200020070000, .force 4 8 (.force 22 28 (.force 55 38 (.fork 23 20 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2299005_8042110004108 : Winning 25 0x2299005 0x8042110004108 :=
  nodePacked 47 1 false
    [(0xfff77bdecdd02ef2, .fork 17 18 29),
    (0x20060000, .fork 31 26 63)]
    [] (by decide +kernel)
    True.intro

public theorem win_24081c9_8004000201e10 : Winning 25 0x24081c9 0x8004000201e10 :=
  nodePacked 55 1 false
    [(0x48000c0008000006, .force 37 52 (.force 26 48 (.force 30 18 (.fork 60 41 45)))),
    (0xb777f3bff59f6020, .force 42 59 (.fork 2 1 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_240824d_8004004007022 : Winning 25 0x240824d 0x8004004007022 :=
  nodePacked 50 4 false
    [(0xedf3fdbff9bf0d90, .fork 41 57 60),
    (0x1200020000000000, .force 11 7 (.force 8 10 (.fork 42 59 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2429441_1400044004004028 : Winning 25 0x2429441 0x1400044004004028 :=
  nodePacked 50 1 false
    [(0xe9b3fbbbe9b02b92, .force 34 51 (.force 19 28 (.fork 18 2 16))),
    (0x2400000100d0004, .force 21 29 (.force 20 23 (.force 4 8 (.force 36 52 (.force 48 24 (.fork 51 34 49)))))),
    (0x8000000000000, .force 19 28 (.force 16 18 (.force 48 32 (.force 36 24 (.force 21 29 (.force 4 8 (.fork 20 23 52)))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_20649a001_b040810240008,
     True.intro⟩

public theorem win_2429441_1400044404000028 : Winning 25 0x2429441 0x1400044404000028 :=
  nodePacked 46 1 false
    [(0xebffbbbbf9bd0b92, .fork 14 2 13),
    (0x2004, .fork 29 21 63)]
    [14] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_242408229_28222000201402,
     True.intro⟩

public theorem win_244d003_6007000002044 : Winning 25 0x244d003 0x6007000002044 :=
  nodePacked 39 3 false
    [(0xfff1ff0be5b00fb8, .force 51 27 (.force 19 28 (.fork 17 16 34))),
    (0x4180b0000, .force 10 5 (.force 26 30 (.force 42 58 (.fork 8 4 59))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_204309188_111222000000830,
     True.intro⟩

public theorem win_244d003_600e000002044 : Winning 25 0x244d003 0x600e000002044 :=
  nodePacked 36 3 false
    [(0xfff8ff0eecb00fb8, .force 48 24 (.force 19 28 (.fork 16 17 32))),
    (0x1110b0000, .force 4 8 (.force 20 52 (.force 30 26 (.fork 60 40 45))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_203408819_111222000000380,
     True.intro⟩

public theorem win_244d003_7006000002044 : Winning 25 0x244d003 0x7006000002044 :=
  nodePacked 51 3 false
    [(0xfff0ff1be5b00fb8, .force 39 27 (.force 19 28 (.fork 17 16 34))),
    (0x4180b0000, .force 30 26 (.force 60 45 (.force 57 54 (.fork 41 3 9))))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2007c08011_b00d008110000,
     True.intro⟩

public theorem win_244d003_e006000002044 : Winning 25 0x244d003 0xe006000002044 :=
  nodePacked 48 3 false
    [(0xfff0ff8eecb00fb8, .force 36 24 (.force 19 28 (.fork 16 17 32))),
    (0x1110b0000, .force 30 26 (.force 3 33 (.fork 60 41 45)))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_200e301088_b00d001880000,
     True.intro⟩

public theorem win_260814a_1000000000102e21 : Winning 25 0x260814a 0x1000000000102e21 :=
  nodePacked 40 2 false
    [(0xc7fff0fff58f5094, .force 42 59 (.fork 41 43 61)),
    (0x28000e0008000000, .force 38 54 (.force 51 12 (.fork 19 28 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2609148_100220000022b0 : Winning 25 0x2609148 0x100220000022b0 :=
  nodePacked 1 0 false
    [(0xffa7dd8dfd8f4c05, .fork 38 51 54),
    (0x48005000000000, .force 20 23 (.force 2 0 (.fork 42 59 62)))]
    [20, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260914a_100220001022b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260914a_100222000022b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260914a_102220000022b0,
     True.intro⟩

public theorem win_2609148_100220001002b0 : Winning 25 0x2609148 0x100220001002b0 :=
  nodePacked 36 0 false
    [(0xffa7dd8dfd8f4c05, .fork 38 51 54),
    (0x48004000000002, .force 13 14 (.force 29 17 (.force 42 59 (.fork 63 0 46))))]
    [13, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20260920c_20060000220e2,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20260920c_2007000022062,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20260920c_200e000022062,
     True.intro⟩

public theorem win_2609148_100222000002b0 : Winning 25 0x2609148 0x100222000002b0 :=
  nodePacked 45 0 false
    [(0xdfefddcddd8d0c07, .force 13 14 (.fork 29 17 61)),
    (0x2000001020024000, .force 20 23 (.fork 38 51 54))]
    [13, 20] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206208419_100222000000b22,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206208419_100222001000b20,
     True.intro⟩

public theorem win_2609148_102220000002b0 : Winning 25 0x2609148 0x102220000002b0 :=
  nodePacked 33 0 false
    [(0xff27dd1dfd0f4c05, .force 20 23 (.fork 38 51 54)),
    (0xc800c000800002, .force 13 14 (.force 17 29 (.force 19 28 (.fork 18 16 48))))]
    [13, 20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202609148_102220000022b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202609148_102220001002b0,
     True.intro⟩

public theorem win_2609284_8000000024471 : Winning 25 0x2609284 0x8000000024471 :=
  nodePacked 34 1 false
    [(0xedf7fdfbfd9d2102, .force 3 11 (.fork 41 57 60)),
    (0x1200020000000808, .force 37 52 (.force 18 50 (.fork 26 30 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a01483_8000000080028b08 : Winning 25 0x2a01483 0x8000000080028b08 :=
  nodePacked 47 2 false
    [(0x7f777f3f755d6064, .force 55 39 (.fork 38 4 51)),
    (0x10, .force 41 61 (.force 39 55 (.force 35 43 (.fork 38 44 51)))),
    (0x8800c008000000, .force 22 20 (.force 37 52 (.force 61 41 (.force 53 5 (.fork 49 13 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a01483_8000800000028b08 : Winning 25 0x2a01483 0x8000800000028b08 :=
  nodePacked 31 2 false
    [(0x7fff7fff70506074, .force 26 16 (.fork 27 19 24)),
    (0xd0d0000, .force 22 20 (.force 39 55 (.force 37 52 (.fork 38 36 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a09083_8008002000082228 : Winning 25 0x2a09083 0x8008002000082228 :=
  nodePacked 35 2 false
    [(0x7f77ff07fd574c44, .force 55 39 (.fork 4 8 38)),
    (0xd000000110, .force 20 22 (.force 29 17 (.force 60 40 (.force 30 45 (.fork 28 31 44)))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10450901c_1011004000014441,
     True.intro⟩

public theorem win_2a09083_8008002800002228 : Winning 25 0x2a09083 0x8008002800002228 :=
  nodePacked 19 2 false
    [(0x7777ffd7ed074d54, .fork 22 20 28),
    (0x800000010500000, .force 55 39 (.fork 4 8 38))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a89083_8088002800002228,
     True.intro⟩

public theorem win_2a09083_8088002000002228 : Winning 25 0x2a09083 0x8088002000002228 :=
  nodePacked 59 2 false
    [(0x7777fbd7fd574c44, .fork 8 4 42),
    (0x40000000110, .force 22 20 (.force 19 28 (.force 31 27 (.force 16 26 (.fork 17 18 29)))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_22c60a008_8000222082880200,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_22c60a008_8200222082880000,
     True.intro⟩

public theorem win_2a09281_800800200008202a : Winning 25 0x2a09281 0x800800200008202a :=
  nodePacked 35 2 false
    [(0x7f77ff07fd574c44, .force 55 39 (.fork 4 8 38)),
    (0xd000000110, .force 20 22 (.force 29 17 (.force 60 40 (.force 30 45 (.fork 28 31 44)))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104509418_1011004000014045,
     True.intro⟩

public theorem win_2a09281_800800280000202a : Winning 25 0x2a09281 0x800800280000202a :=
  nodePacked 19 2 false
    [(0x7777ffd7ed074d54, .fork 22 20 28),
    (0x800000010500000, .force 55 39 (.fork 4 8 38))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a89281_808800280000202a,
     True.intro⟩

public theorem win_2a09281_808800200000202a : Winning 25 0x2a09281 0x808800200000202a :=
  nodePacked 59 2 false
    [(0x7777fbd7fd574c44, .fork 8 4 42),
    (0x40000000110, .force 22 20 (.force 19 28 (.force 31 27 (.force 16 26 (.fork 17 18 29)))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_22468a008_800022208a800200,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_22468a008_820022208a800000,
     True.intro⟩

public theorem win_2a89081_800800280000202a : Winning 25 0x2a89081 0x800800280000202a :=
  nodePacked 9 2 false
    [(0x7777ffd7ed074d54, .fork 22 20 28),
    (0x800000010500000, .force 55 39 (.fork 4 8 38))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a89281_808800280000202a,
     True.intro⟩

public theorem win_2a89081_8008002800002228 : Winning 25 0x2a89081 0x8008002800002228 :=
  nodePacked 1 2 false
    [(0x7777ffd7ed074d54, .fork 22 20 28),
    (0x800000010500000, .force 55 39 (.fork 4 8 38))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a89083_8088002800002228,
     True.intro⟩

public theorem win_2a89081_8088002800002028 : Winning 25 0x2a89081 0x8088002800002028 :=
  nodePacked 59 1 false
    [(0x7777fbd7fd574c44, .fork 8 4 42),
    (0x40000000110, .fork 22 20 28)]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_22460a208_820022208a800000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_22460a208_8200222082880000,
     True.intro⟩

public theorem win_10040901b_240002101c4 : Winning 25 0x10040901b 0x240002101c4 :=
  nodePacked 26 5 false
    [(0x401842000000420, .force 14 13 (.force 30 18 (.force 46 62 (.force 29 63 (.force 28 31 (.fork 60 44 45)))))),
    (0xfbfe6996fb9e6a00, .force 10 5 (.force 37 48 (.fork 42 47 58)))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440901b_248002101c4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440901b_1240002101c4,
     True.intro⟩

public theorem win_10040901b_10240002001c4 : Winning 25 0x10040901b 0x10240002001c4 :=
  nodePacked 60 5 false
    [(0xeffeecaeef8f2a20, .force 44 28 (.fork 40 20 36)),
    (0x11000100400, .force 14 13 (.force 30 45 (.force 46 62 (.force 29 63 (.fork 28 31 44))))),
    (0x4000, .force 10 5 (.force 44 28 (.fork 40 20 36))),
    (0x10000000, .force 45 30 (.force 13 14 (.force 10 5 (.force 29 61 (.force 46 63 (.force 44 47 (.fork 40 20 36)))))))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_7404608040_410480000410a8,
     True.intro⟩

public theorem win_100608c09_600041100a4 : Winning 25 0x100608c09 0x600041100a4 :=
  nodePacked 27 1 false
    [(0xff77f070e2007302, .force 51 39 (.force 34 17 (.fork 35 19 33))),
    (0x800106000e0000, .force 43 59 (.force 39 51 (.force 63 23 (.fork 47 31 35)))),
    (0x800000, .force 8 9 (.force 4 12 (.force 51 39 (.force 55 38 (.fork 59 43 63))))),
    (0x800000000, .force 43 59 (.force 23 63 (.force 19 31 (.force 51 39 (.force 17 34 (.fork 25 28 29)))))),
    (0x8000000000, .force 43 59 (.force 23 63 (.force 19 31 (.force 51 35 (.force 17 34 (.fork 25 28 29))))))]
    [4, 6, 24, 28, 43, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108608c09_600041100b4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108608c09_600041100e4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108608c09_600051100a4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108608c09_600141100a4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108608c09_e00041100a4,
     moveForcesPacked 43 59 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 47 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_100a0be202001_8002001141439020))),
     True.intro⟩

public theorem win_102289081_884200000202a : Winning 25 0x102289081 0x884200000202a :=
  nodePacked 9 2 false
    [(0xdff65bdeddd04d54, .force 17 29 (.fork 16 18 48)),
    (0x2001200020070000, .force 4 8 (.force 22 28 (.force 55 38 (.fork 23 20 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102289081_8842000002228 : Winning 25 0x102289081 0x8842000002228 :=
  nodePacked 1 2 false
    [(0xdff65bdeddd04d54, .force 17 29 (.fork 16 18 48)),
    (0x2001200020070000, .force 4 8 (.force 22 28 (.force 55 38 (.fork 23 20 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102618408_421842014000000 : Winning 25 0x102618408 0x421842014000000 :=
  nodePacked 63 0 false
    [(0x7bde73dee90e7bf7, .fork 23 20 43),
    (0x80000900000, .force 11 7 (.force 9 8 (.fork 41 57 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_102618408_8401842014000000 : Winning 25 0x102618408 0x8401842014000000 :=
  nodePacked 53 0 false
    [(0x69de79dee99e7077, .force 11 7 (.force 9 8 (.fork 41 57 60))),
    (0x1200020000000b80, .force 0 5 (.force 17 29 (.force 19 18 (.fork 51 34 35))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104509018_1001004000014045 : Winning 25 0x104509018 0x1001004000014045 :=
  nodePacked 10 1 false
    [(0xefeeff0efbae2322, .force 52 36 (.fork 7 11 37)),
    (0xb000000880, .force 23 21 (.force 30 18 (.force 63 43 (.force 29 46 (.fork 31 28 47)))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104509418_1011004000014045,
     True.intro⟩

public theorem win_104509018_1001004000014441 : Winning 25 0x104509018 0x1001004000014441 :=
  nodePacked 2 1 false
    [(0xefeeff0efbae2322, .force 52 36 (.fork 7 11 37)),
    (0xb000000880, .force 23 21 (.force 30 18 (.force 63 43 (.force 29 46 (.fork 31 28 47)))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10450901c_1011004000014441,
     True.intro⟩

public theorem win_104509018_1011004000014041 : Winning 25 0x104509018 0x1011004000014041 :=
  nodePacked 56 1 false
    [(0xeeeefdbefbae2322, .fork 11 7 41),
    (0x20000000880, .force 30 18 (.force 23 21 (.force 63 43 (.force 31 47 (.fork 29 28 46)))))]
    [2, 10] (by decide +kernel)
    ⟨transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_6018349000_47400071,
     transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_6018349000_474000b1,
     True.intro⟩

public theorem win_105602101_7842002010000 : Winning 25 0x105602101 0x7842002010000 :=
  nodePacked 51 1 false
    [(0xeef07adef80edefe, .force 20 23 (.fork 40 56 60)),
    (0x1100010000900000, .force 12 4 (.force 15 14 (.force 5 10 (.force 1 9 (.force 34 17 (.force 35 33 (.fork 3 2 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_105602101_b842002010000 : Winning 25 0x105602101 0xb842002010000 :=
  nodePacked 50 1 false
    [(0xfff07b9ef89e0eee, .force 12 4 (.fork 14 15 38)),
    (0x9010, .force 38 14 (.force 20 23 (.fork 40 56 60))),
    (0x4000004000, .force 12 4 (.force 20 23 (.fork 40 56 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_106089005_8842000000708 : Winning 25 0x106089005 0x8842000000708 :=
  nodePacked 11 1 false
    [(0xfff67bcef0f660f2, .force 24 27 (.fork 48 16 36)),
    (0x1001009010000, .force 22 28 (.force 18 30 (.force 50 34 (.fork 14 13 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_106089005_8842000000d08 : Winning 25 0x106089005 0x8842000000d08 :=
  nodePacked 9 1 false
    [(0xfff67bcef0f660f2, .force 48 16 (.fork 24 27 36)),
    (0x1001009010000, .force 14 13 (.force 22 28 (.force 18 30 (.fork 50 34 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_106285008_9020080430001 : Winning 25 0x106285008 0x9020080430001 :=
  nodePacked 34 1 false
    [(0xfff2edb27990a9b2, .force 50 38 (.force 6 9 (.fork 2 10 18))),
    (0x644, .force 15 13 (.force 11 7 (.force 27 24 (.force 59 43 (.force 42 8 (.fork 38 46 50)))))),
    (0x104800040000, .force 6 9 (.force 10 2 (.force 42 58 (.force 37 47 (.fork 13 15 49)))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_506285008_d020080430001,
     True.intro⟩

public theorem win_106285008_d020080410001 : Winning 25 0x106285008 0xd020080410001 :=
  nodePacked 49 1 false
    [(0xfff0fdda79940ff6, .fork 13 15 37),
    (0x200000a000, .force 27 24 (.force 6 9 (.force 10 2 (.force 42 58 (.force 59 8 (.force 43 11 (.force 63 23 (.fork 29 17 46)))))))),
    (0x400000000, .force 17 29 (.fork 13 15 37))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_1038420201001_1000447101000008,
     True.intro⟩

end TicTacToe.Qubic
