module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1004805a09000_800308808000b : Winning 24 0x1004805a09000 0x800308808000b :=
  nodePacked 2 4 false
    [(0xfff2ff8372550ff0, .fork 14 13 50),
    (0x4000000006000, .force 20 22 (.force 28 16 (.fork 44 41 60)))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004805a09004_80030880a000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004805a09004_800348808000b,
     True.intro⟩

public theorem win_1004805a09000_800308808000d : Winning 24 0x1004805a09000 0x800308808000d :=
  nodePacked 1 4 false
    [(0xfff2ff8372550ff0, .fork 14 13 50),
    (0x4000000006000, .fork 41 44 61)]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004805a09002_80030880a000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004805a09002_800348808000d,
     True.intro⟩

public theorem win_1004805a09000_80030880a0009 : Winning 24 0x1004805a09000 0x80030880a0009 :=
  nodePacked 34 1 false
    [(0xfff2ff8372500ff0, .fork 14 13 50),
    (0x4000000006000, .force 22 20 (.force 44 41 (.force 60 28 (.fork 30 18 45))))]
    [1, 2, 16, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004c05a09000_80030880a000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004c05a09000_80030880a000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004c05a09000_80030880b0009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004c05a09000_80030880e0009,
     True.intro⟩

public theorem win_1004805a09000_8003488080009 : Winning 24 0x1004805a09000 0x8003488080009 :=
  nodePacked 17 1 false
    [(0xfff2ff8372550ff0, .fork 14 13 50),
    (0x4000000006000, .force 20 22 (.force 28 16 (.fork 44 41 60)))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004805a29000_800348808000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004805a29000_800348808000d,
     True.intro⟩

public theorem win_1004982600800_8000842004008488 : Winning 24 0x1004982600800 0x8000842004008488 :=
  nodePacked 58 0 false
    [(0x7bfe7b9661077356, .force 23 20 (.fork 19 27 28)),
    (0x18180020, .force 0 16 (.force 4 55 (.fork 12 8 51)))]
    [0, 23] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_202810260c004_d007004011001,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_202810260c004_d007004030001,
     True.intro⟩

public theorem win_1004982600800_8000842004808088 : Winning 24 0x1004982600800 0x8000842004808088 :=
  nodePacked 43 0 false
    [(0x7b7e739609157307, .force 55 4 (.force 28 19 (.fork 29 17 30))),
    (0x700a0070, .force 12 51 (.force 36 24 (.fork 44 40 41)))]
    [10, 55, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1084982600800_8000842004808488,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1084982600800_8080842004808088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1084982600800_8400842004808088,
     True.intro⟩

public theorem win_1004982600800_8400842004008088 : Winning 24 0x1004982600800 0x8400842004008088 :=
  nodePacked 10 0 false
    [(0x7bfe7b9661077377, .force 23 20 (.fork 19 27 28)),
    (0x18180000, .force 9 8 (.fork 41 44 57))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004982600c00_8400842004808088,
     True.intro⟩

public theorem win_1005004604108_4022000011071 : Winning 24 0x1005004604108 0x4022000011071 :=
  nodePacked 7 1 false
    [(0xfffadd8dbb9a2a06, .fork 18 30 33),
    (0x40040400, .force 15 11 (.force 23 20 (.force 39 55 (.force 27 51 (.force 19 31 (.fork 25 24 28)))))),
    (0x200000000000, .force 33 18 (.force 11 15 (.force 10 9 (.force 58 42 (.force 63 53 (.fork 23 20 43))))))]
    [15, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1005004604188_4022000019071,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1005004604188_4022200011071,
     True.intro⟩

public theorem win_1005004604108_40220000110d1 : Winning 24 0x1005004604108 0x40220000110d1 :=
  nodePacked 5 1 false
    [(0xfffadd8dbb9aae06, .fork 18 30 33),
    (0x40000, .force 23 20 (.force 63 43 (.force 58 53 (.force 42 10 (.force 34 46 (.force 62 2 (.force 60 61 (.force 56 52 (.fork 59 25 57))))))))),
    (0x200040000000, .force 33 18 (.force 23 20 (.force 63 43 (.force 58 53 (.force 42 10 (.force 34 46 (.force 35 32 (.force 19 51 (.fork 25 28 59)))))))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1005004604128_40222000110d1,
     True.intro⟩

public theorem win_1005004604108_4022200011051 : Winning 24 0x1005004604108 0x4022200011051 :=
  nodePacked 45 1 false
    [(0xffa9589bb002a02, .force 30 18 (.force 60 15 (.force 62 46 (.force 63 61 (.fork 23 20 43))))),
    (0x4, .force 23 20 (.force 63 43 (.force 58 53 (.force 42 10 (.force 25 59 (.force 29 17 (.force 61 13 (.force 60 62 (.fork 30 15 18))))))))),
    (0x400, .force 23 20 (.force 30 18 (.force 62 46 (.force 63 43 (.fork 60 15 61))))),
    (0x8000, .force 30 18 (.force 46 62 (.force 44 47 (.force 23 20 (.force 63 43 (.force 58 53 (.fork 42 10 34))))))),
    (0x4000a0000, .force 18 30 (.force 23 20 (.force 63 43 (.force 58 53 (.force 42 10 (.force 59 25 (.force 62 2 (.force 60 61 (.fork 56 52 57))))))))),
    (0x40040000, .force 23 20 (.force 63 43 (.force 58 53 (.force 42 10 (.force 34 46 (.force 59 25 (.force 62 2 (.force 60 61 (.fork 56 52 57))))))))),
    (0x2000080000900000, .force 30 18 (.force 60 15 (.force 56 52 (.force 46 62 (.force 44 47 (.fork 40 24 32)))))),
    (0x4000400000000000, .force 30 18 (.force 60 15 (.force 56 52 (.force 23 20 (.force 63 43 (.force 58 53 (.force 59 57 (.fork 42 10 25)))))))),
    (0x8000000000000000, .force 20 23 (.force 30 18 (.force 60 15 (.force 56 52 (.force 40 24 (.force 44 32 (.fork 46 47 62)))))))]
    [5, 7, 60] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1026808201204_10020702001b,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1026808201204_210020700001b,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1026808201204_10020700801b,
     True.intro⟩

public theorem win_1006000c09402_2400000404404d : Winning 24 0x1006000c09402 0x2400000404404d :=
  nodePacked 34 4 false
    [(0xffdaff0bfa3b2bb0, .fork 36 24 39),
    (0x9001000000, .force 21 20 (.force 25 51 (.force 17 29 (.fork 49 13 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006000c09402_2400040400404d : Winning 24 0x1006000c09402 0x2400040400404d :=
  nodePacked 18 4 false
    [(0xffd2ff0bf03b2bb0, .force 51 25 (.fork 36 24 39)),
    (0x900b000000, .force 21 20 (.force 41 61 (.force 44 35 (.force 52 7 (.fork 60 28 56)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006000c49402_2c00040400404d,
     True.intro⟩

public theorem win_1006002403408_400a060040004044 : Winning 24 0x1006002403408 0x400a060040004044 :=
  nodePacked 46 0 false
    [(0xbff4b00fbcbf8bb3, .fork 36 24 39),
    (0x9001000000, .force 7 52 (.fork 15 11 26))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1024004c01828_11800080022200d0,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1024004c01828_11800080222000d0,
     True.intro⟩

public theorem win_1006002403408_400a070000004044 : Winning 24 0x1006002403408 0x400a070000004044 :=
  nodePacked 43 0 false
    [(0xbff4b00fbcbf8bb3, .fork 36 24 39),
    (0x9001000000, .force 7 52 (.fork 15 11 26))]
    [30, 46] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1024006805028_200c200000702202,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1024006805028_200c000020702202,
     True.intro⟩

public theorem win_1006002403408_400a0e0000004044 : Winning 24 0x1006002403408 0x400a0e0000004044 :=
  nodePacked 40 0 false
    [(0xbff4b00fbcbf8bb3, .fork 36 24 39),
    (0x9001000000, .force 7 52 (.fork 15 11 26))]
    [30, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1016002403408_400a0e0040004044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1016002403408_400a4e0000004044,
     True.intro⟩

public theorem win_1006002403408_400a460000004044 : Winning 24 0x1006002403408 0x400a460000004044 :=
  nodePacked 30 0 false
    [(0xbff4b00fbcbf8bb3, .fork 36 24 39),
    (0x9001000000, .fork 26 15 18)]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006042403408_400a470000004044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006042403408_400a4e0000004044,
     True.intro⟩

public theorem win_1006014c00801_1000100111808c : Winning 24 0x1006014c00801 0x1000100111808c :=
  nodePacked 4 1 false
    [(0xfee6fe8fe8266662, .force 12 8 (.fork 25 19 51)),
    (0x108010002081100, .force 21 55 (.force 53 5 (.fork 63 42 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006020308201_8020400004001078 : Winning 24 0x1006020308201 0x8020400004001078 :=
  nodePacked 7 1 false
    [(0x7fceb79fdb0f6d06, .fork 22 23 52),
    (0x400000, .force 32 16 (.force 36 39 (.fork 40 44 60))),
    (0x10080000000000, .force 23 22 (.fork 39 36 55))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006020308281_8020400004801078,
     True.intro⟩

public theorem win_1006020308201_8020400004801058 : Winning 24 0x1006020308201 0x8020400004801058 :=
  nodePacked 43 1 false
    [(0x6f5ea60edb4e6d06, .force 36 39 (.force 32 16 (.fork 40 44 60))),
    (0x1080119100010080, .force 5 10 (.force 13 1 (.fork 25 17 49)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym145 (by decide +kernel) (by decide +kernel) win_1040812205801_8104124005000110,
     True.intro⟩

public theorem win_100604aa00001_a008004468002 : Winning 24 0x100604aa00001 0xa008004468002 :=
  nodePacked 33 2 false
    [(0x7bd4fb1cb1185ddc, .force 16 32 (.force 53 5 (.fork 63 42 58))),
    (0x8420040000002220, .force 41 45 (.force 35 44 (.fork 32 16 34))),
    (0x100010000, .force 19 31 (.force 53 5 (.fork 63 42 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100604aa00001_a008204468000 : Winning 24 0x100604aa00001 0xa008204468000 :=
  nodePacked 1 2 false
    [(0xc4000c008008040c, .force 16 32 (.force 5 53 (.force 9 13 (.fork 41 57 61)))),
    (0x3bf4f31d31117bf0, .force 19 31 (.force 63 42 (.fork 3 2 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006082400882_7110020004210000 : Winning 24 0x1006082400882 0x7110020004210000 :=
  nodePacked 63 0 false
    [(0xeee7d9f799e7775, .fork 15 3 47),
    (0x800000008008, .force 36 39 (.fork 12 24 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006082400882_b110020004210000 : Winning 24 0x1006082400882 0xb110020004210000 :=
  nodePacked 62 0 false
    [(0xee6f90f789ee779, .force 42 2 (.force 36 39 (.fork 12 24 51))),
    (0x8009001001004, .force 13 49 (.force 5 9 (.fork 6 4 54)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_1042810604880_1114124006001000,
     True.intro⟩

public theorem win_1006404202820_2004100000d288 : Winning 24 0x1006404202820 0x2004100000d288 :=
  nodePacked 6 0 false
    [(0xdeded989dbdf0515, .force 41 56 (.force 45 33 (.fork 61 1 29))),
    (0x2100220220000002, .force 16 31 (.force 0 32 (.force 51 17 (.fork 49 25 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006482400401_84200400042b0000 : Winning 24 0x1006482400401 0x84200400042b0000 :=
  nodePacked 18 1 false
    [(0x7bd6fb0b7890ebfe, .force 36 39 (.fork 12 24 51)),
    (0x8009001001000, .force 3 33 (.fork 2 1 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_1007083400001_1000018014311000 : Winning 24 0x1007083400001 0x1000018014311000 :=
  nodePacked 44 1 false
    [(0x2020a00022002, .force 6 54 (.force 7 52 (.force 5 4 (.force 15 10 (.force 47 63 (.force 42 32 (.fork 46 34 45))))))),
    (0x4a804400c800c, .force 13 49 (.force 6 54 (.force 7 52 (.force 5 4 (.force 9 1 (.fork 41 35 57)))))),
    (0xeff8440128804ff0, .force 41 35 (.force 33 45 (.force 3 18 (.force 1 2 (.fork 49 13 17)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100a002604a00_e004004088088 : Winning 24 0x100a002604a00 0xe004004088088 :=
  nodePacked 35 0 false
    [(0xddd0fd17f9971555, .force 5 53 (.force 1 13 (.fork 41 57 61))),
    (0x2220020000002022, .force 47 43 (.force 42 32 (.fork 8 10 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100c001204809_800200e01b000 : Winning 24 0x100c001204809 0x800200e01b000 :=
  nodePacked 49 1 false
    [(0x200060006, .force 55 4 (.force 23 7 (.fork 63 42 43))),
    (0xfff4ff1df0d807f0, .force 1 2 (.fork 33 17 18))]
    [] (by decide +kernel)
    True.intro

public theorem win_100c001204809_800200e02b000 : Winning 24 0x100c001204809 0x800200e02b000 :=
  nodePacked 49 1 false
    [(0x7f64f31ff01d0706, .force 55 4 (.force 23 7 (.fork 63 42 43))),
    (0x80900c0000c000f0, .force 1 2 (.force 32 16 (.force 41 61 (.force 35 44 (.fork 33 18 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100c001284009_800200e01b000 : Winning 24 0x100c001284009 0x800200e01b000 :=
  nodePacked 49 1 false
    [(0x200060006, .force 55 4 (.force 23 7 (.fork 63 42 43))),
    (0xfff4ff1df0d00ff0, .force 1 2 (.fork 33 17 18))]
    [] (by decide +kernel)
    True.intro

public theorem win_100c001284009_800200e02b000 : Winning 24 0x100c001284009 0x800200e02b000 :=
  nodePacked 49 1 false
    [(0x7f64f31ff0150f06, .force 55 4 (.force 23 7 (.fork 63 42 43))),
    (0x80900c0000c000f0, .force 1 2 (.force 32 16 (.force 41 61 (.force 35 44 (.fork 33 18 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100c001422009_800000e00d044 : Winning 24 0x100c001422009 0x800000e00d044 :=
  nodePacked 10 1 false
    [(0xfff6ff3cf0b00bb2, .force 16 32 (.fork 18 19 33)),
    (0x3000d0000, .force 60 41 (.force 56 52 (.fork 40 8 20)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100c001424009_800200e00b004 : Winning 24 0x100c001424009 0x800200e00b004 :=
  nodePacked 49 1 false
    [(0x200040002, .force 16 32 (.force 20 28 (.fork 60 40 41))),
    (0xfff4ff1df0b90ff0, .fork 33 1 18)]
    [] (by decide +kernel)
    True.intro

public theorem win_100c001482009_800000e00d044 : Winning 24 0x100c001482009 0x800000e00d044 :=
  nodePacked 10 1 false
    [(0xfff6ff3cf0b00bb2, .force 16 32 (.fork 18 17 33)),
    (0x300070000, .force 37 36 (.force 52 7 (.fork 60 41 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100c018700008_9010081020881000 : Winning 24 0x100c018700008 0x9010081020881000 :=
  nodePacked 46 0 false
    [(0xfeeb72d8002eff7, .force 24 16 (.force 18 33 (.fork 26 25 30))),
    (0x247050000, .force 54 6 (.force 42 34 (.force 62 2 (.force 50 58 (.fork 51 15 49)))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_1014110280809_500060c84110000,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_1014110280809_100060c84110400,
     True.intro⟩

public theorem win_100c018700008_9010481000881000 : Winning 24 0x100c018700008 0x9010481000881000 :=
  nodePacked 29 0 false
    [(0xfeeb72d0303eff7, .force 18 33 (.fork 30 26 31)),
    (0x2c4040000, .force 16 24 (.force 0 32 (.force 17 25 (.fork 51 15 34))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100c038700008_b010481000881000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100c038700008_d010481000881000,
     True.intro⟩

public theorem win_100c018700008_b010081000881000 : Winning 24 0x100c018700008 0xb010081000881000 :=
  nodePacked 62 0 false
    [(0xfeeb72d8002eff7, .force 24 16 (.force 18 33 (.fork 26 25 30))),
    (0x247050000, .force 54 6 (.force 50 58 (.fork 51 15 49)))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_1014110280409_500060c84110000,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_1014110280409_400060c84110800,
     True.intro⟩

public theorem win_100c018700008_d010081000881000 : Winning 24 0x100c018700008 0xd010081000881000 :=
  nodePacked 61 0 false
    [(0xfe6b70d83032ff7, .force 18 33 (.force 26 30 (.fork 15 37 51))),
    (0x800224404c000, .force 16 24 (.force 0 32 (.fork 1 2 41)))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_10404c4421080_800040020085c808,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_10404c4421080_800048020005c808,
     True.intro⟩

public theorem win_100e024a00800_8020081082008088 : Winning 24 0x100e024a00800 0x8020081082008088 :=
  nodePacked 47 0 false
    [(0x5ede550d595f5775, .force 41 56 (.force 45 33 (.fork 61 1 13))),
    (0x2100220200002002, .force 22 20 (.force 30 18 (.force 42 32 (.force 14 50 (.fork 62 2 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1010406c08008_10080020401e0001 : Winning 24 0x1010406c08008 0x10080020401e0001 :=
  nodePacked 16 1 false
    [(0x6db676db39007ff6, .force 63 43 (.fork 31 21 47)),
    (0x8000880080200000, .force 11 7 (.force 24 27 (.fork 56 8 41)))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1010406c18008_10480020401e0001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1010406c18008_12080020401e0001,
     True.intro⟩

public theorem win_1010406c08008_10480020401a0001 : Winning 24 0x1010406c08008 0x10480020401a0001 :=
  nodePacked 57 1 false
    [(0xec862e0200000006, .force 11 7 (.force 24 27 (.force 8 56 (.force 12 36 (.fork 9 6 10))))),
    (0x130d0d9b9217ff0, .force 18 33 (.force 2 50 (.force 43 63 (.fork 42 41 62))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1040424c08201_840048200000144c,
     True.intro⟩

public theorem win_1010406c08008_12080020401a0001 : Winning 24 0x1010406c08008 0x12080020401a0001 :=
  nodePacked 54 1 false
    [(0x65b6f6dba0207776, .force 27 24 (.force 11 7 (.fork 43 59 63))),
    (0x8800080019010880, .force 18 33 (.force 50 2 (.fork 38 6 14)))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym189 (by decide +kernel) (by decide +kernel) win_1040812205801_8104124005000110,
     True.intro⟩

public theorem win_1010c00205009_764000108002 : Winning 24 0x1010c00205009 0x764000108002 :=
  nodePacked 47 2 false
    [(0xeffe08b0bfcb2ff4, .fork 33 18 32),
    (0x100040000, .fork 51 17 19)]
    [30, 33, 60] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_1040006c04a20_840000012090d8,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_1040006c04a20_40000012091d8,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_1040006c04a20_40040012090d8,
     True.intro⟩

public theorem win_1010c00205009_d64000108002 : Winning 24 0x1010c00205009 0xd64000108002 :=
  nodePacked 45 2 false
    [(0x7ffe08b07fce2ff4, .fork 32 16 33),
    (0x200010000, .fork 51 17 19)]
    [31, 32, 63] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_1040006c04a10_240000012090e8,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_1040006c04a10_40000012094e8,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_1040006c04a10_40020012090e8,
     True.intro⟩

public theorem win_1014044c00003_b0000e0000240008 : Winning 24 0x1014044c00003 0xb0000e0000240008 :=
  nodePacked 62 2 false
    [(0xffab0bfbb1bbff4, .fork 14 46 50),
    (0x4400000004000, .force 37 15 (.force 7 52 (.fork 39 36 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1015000e08002_100000840014008d : Winning 24 0x1015000e08002 0x100000840014008d :=
  nodePacked 50 4 false
    [(0xeff2fe0bfb093f70, .fork 26 14 37),
    (0x2004024000, .force 51 49 (.fork 12 24 25))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c00080c002_800008110000144d,
     True.intro⟩

public theorem win_1015000e08002_100400800014008d : Winning 24 0x1015000e08002 0x100400800014008d :=
  nodePacked 34 4 false
    [(0xcffaec22ff0b7f70, .force 44 32 (.fork 41 35 61)),
    (0x2000120900000000, .force 12 24 (.force 13 14 (.force 5 9 (.fork 37 26 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1016000229040_1008009404100011 : Winning 24 0x1016000229040 0x1008009404100011 :=
  nodePacked 52 1 false
    [(0xeda4fe0bd9cd0fae, .force 13 14 (.fork 25 29 49)),
    (0x202000022006000, .force 54 22 (.fork 53 5 55))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1040404c0c201_840048200000144c,
     True.intro⟩

public theorem win_1016000229040_1048008404100011 : Winning 24 0x1016000229040 0x1048008404100011 :=
  nodePacked 57 1 false
    [(0x120b1909020e, .force 13 14 (.force 53 5 (.force 61 49 (.force 63 58 (.fork 29 25 45))))),
    (0xedb6ec00e0c46da0, .force 36 24 (.force 44 32 (.force 9 3 (.fork 41 25 35)))),
    (0x2000000, .force 13 14 (.force 53 5 (.force 61 49 (.force 63 58 (.fork 29 45 46)))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1040424c08201_840048200000144c,
     True.intro⟩

public theorem win_1020882040029_200022042b0002 : Winning 24 0x1020882040029 0x200022042b0002 :=
  nodePacked 49 2 false
    [(0xffd0ed9579d0efd4, .force 51 50 (.fork 38 12 44)),
    (0xc104000001000, .force 57 9 (.force 15 10 (.force 11 7 (.force 63 47 (.force 43 23 (.force 59 27 (.fork 42 8 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1020c40221001_10080000064d0008 : Winning 24 0x1020c40221001 0x10080000064d0008 :=
  nodePacked 28 1 false
    [(0x2002000308000002, .force 24 36 (.force 4 8 (.fork 38 44 55))),
    (0xcdb4fdf0a090eff4, .force 33 32 (.fork 1 49 61))]
    [24, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c50221001_10080000074d0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c50221001_10480000064d0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c50221001_12080000064d0008,
     True.intro⟩

public theorem win_1020c40221001_10480000044d0008 : Winning 24 0x1020c40221001 0x10480000044d0008 :=
  nodePacked 57 1 false
    [(0xedb6fdb39990edb6, .fork 25 9 29),
    (0x20000240, .force 38 44 (.fork 4 8 55))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_10408a4411010_880040022e0009,
     transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_10408a4411010_80880040022e0008,
     True.intro⟩

public theorem win_1020c40221001_12080000044d0008 : Winning 24 0x1020c40221001 0x12080000044d0008 :=
  nodePacked 54 1 false
    [(0x6db6a9b3a990eff6, .force 38 44 (.fork 42 46 63)),
    (0x8000544010000000, .force 25 29 (.force 33 32 (.fork 1 49 61)))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_1144a80401800_9100e22004008000,
     True.intro⟩

public theorem win_1022810201240_104a004002480008 : Winning 24 0x1022810201240 0x104a004002480008 :=
  nodePacked 57 0 false
    [(0xd94fd97ed97cd95, .force 1 61 (.fork 5 13 53)),
    (0xe020000000002022, .force 24 36 (.force 16 20 (.fork 26 15 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024006c04040_44000041209208 : Winning 24 0x1024006c04040 0x44000041209208 :=
  nodePacked 37 0 false
    [(0xab0add0fb81f2d37, .force 7 52 (.fork 39 36 55)),
    (0x90009000000080, .force 11 56 (.force 45 33 (.force 2 10 (.force 44 35 (.force 47 46 (.fork 42 32 62)))))),
    (0x1020000000000000, .force 45 33 (.force 39 36 (.fork 7 52 55)))]
    [45, 58, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026006c04040_44200041209208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026006c04040_444000041209208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026006c04040_4044000041209208,
     True.intro⟩

public theorem win_1024006c04080_4200041209808 : Winning 24 0x1024006c04080 0x4200041209808 :=
  nodePacked 60 0 false
    [(0xeceadd9fb81f2577, .force 9 57 (.fork 52 37 56)),
    (0x200000000000200, .force 6 54 (.fork 52 37 56)),
    (0x2000000000, .force 52 56 (.force 55 39 (.fork 54 6 53))),
    (0x10000000000000, .force 28 19 (.force 39 55 (.force 37 36 (.force 13 49 (.force 9 57 (.force 5 1 (.fork 6 4 54))))))),
    (0x100000000000000, .force 52 37 (.force 55 39 (.fork 54 6 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024006c04080_1004000041209808 : Winning 24 0x1024006c04080 0x1004000041209808 :=
  nodePacked 45 0 false
    [(0xefeacd9da81f2537, .fork 37 33 52),
    (0x40, .force 9 57 (.fork 37 33 52)),
    (0x10002200000200, .force 6 54 (.force 10 2 (.force 44 35 (.force 46 47 (.fork 42 34 58))))),
    (0x10000000, .force 44 35 (.fork 37 33 52)),
    (0x100000000000, .force 28 19 (.fork 37 33 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024008623000_200200700001b : Winning 24 0x1024008623000 0x200200700001b :=
  nodePacked 2 5 false
    [(0xffbcfd9ff09d0ba0, .force 6 54 (.fork 14 10 15)),
    (0x4000000000c440, .force 42 62 (.force 44 35 (.force 46 34 (.force 45 47 (.fork 29 61 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024008623000_200200200700000b : Winning 24 0x1024008623000 0x200200200700000b :=
  nodePacked 2 4 false
    [(0xdd9cfd9ff09d0bb0, .force 6 54 (.fork 14 10 15)),
    (0x4000000000c440, .force 4 55 (.force 20 23 (.force 52 36 (.force 60 56 (.fork 44 28 35)))))]
    [53, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024008623004_202200200700000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024008623004_220200200700000b,
     True.intro⟩

public theorem win_1024008623000_200200200700000d : Winning 24 0x1024008623000 0x200200200700000d :=
  nodePacked 1 4 false
    [(0x800000000002b0, .force 15 14 (.force 44 35 (.force 51 39 (.force 60 28 (.fork 54 6 57))))),
    (0x40000000000040, .force 4 55 (.force 44 35 (.force 60 28 (.force 52 56 (.fork 20 23 36))))),
    (0xdd1cfd9ff09dcd00, .force 4 55 (.force 5 9 (.fork 6 7 54)))]
    [53, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024008623002_202200200700000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024008623002_220200200700000d,
     True.intro⟩

public theorem win_1024008623000_2022002007000009 : Winning 24 0x1024008623000 0x2022002007000009 :=
  nodePacked 57 1 false
    [(0xcd94fd1ff09d0fb0, .force 15 14 (.force 51 39 (.fork 54 6 60))),
    (0x1040000000000040, .force 55 4 (.force 15 14 (.force 39 51 (.fork 23 7 20)))),
    (0x800000c000, .force 54 6 (.force 44 35 (.fork 60 28 51))),
    (0x8000000000000, .force 20 23 (.force 4 55 (.force 52 36 (.force 60 56 (.fork 44 28 35)))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_3228004601020_200000702200200b,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_3228004601020_200000702200200d,
     True.intro⟩

public theorem win_1024008623000_2202002007000009 : Winning 24 0x1024008623000 0x2202002007000009 :=
  nodePacked 53 1 false
    [(0xd0000000000050, .force 15 14 (.force 63 58 (.force 31 47 (.fork 23 19 20)))),
    (0xdd0cfd9ff09dcfa0, .force 54 6 (.fork 55 4 52))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_3028024601020_200020700200200b,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_3028024601020_200020700200200d,
     True.intro⟩

public theorem win_1024008632000_1002002017100001 : Winning 24 0x1024008632000 0x1002002017100001 :=
  nodePacked 40 1 false
    [(0xaff8a09be080cffa, .force 18 19 (.force 42 43 (.force 34 46 (.fork 2 50 62)))),
    (0x40044c04000c1004, .force 44 35 (.force 4 55 (.force 6 54 (.force 5 7 (.fork 1 9 61)))))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1024442310080_180028044e0001,
     True.intro⟩

public theorem win_1024008722000_1002002007800011 : Winning 24 0x1024008722000 0x1002002007800011 :=
  nodePacked 12 1 false
    [(0xa200080000000022, .force 15 14 (.force 6 54 (.force 51 39 (.force 3 9 (.fork 35 19 44))))),
    (0x4db4f59ff00dcd84, .force 6 54 (.force 9 3 (.fork 1 5 61))),
    (0x8, .force 15 14 (.force 35 44 (.force 39 51 (.force 47 43 (.force 63 31 (.force 29 46 (.fork 61 1 45))))))),
    (0x48000000000240, .force 14 15 (.force 44 35 (.force 61 1 (.force 45 29 (.force 46 47 (.force 42 34 (.fork 62 2 30)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
