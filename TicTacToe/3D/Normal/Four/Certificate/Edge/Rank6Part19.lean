module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_206200401_1040000070008 : Winning 27 0x206200401 0x1040000070008 :=
  nodePacked 19 1 false
    [(0xfffefbed6000ebf6, .force 27 24 (.force 23 31 (.fork 22 20 28))),
    (0x1099d01000, .force 5 15 (.force 37 53 (.force 41 45 (.force 11 56 (.fork 9 8 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206200401_401000000070008 : Winning 27 0x206200401 0x401000000070008 :=
  nodePacked 19 1 false
    [(0x7bdeffed6000ebf6, .force 27 24 (.force 23 31 (.fork 22 20 28))),
    (0x20001010501000, .force 63 42 (.force 15 5 (.force 31 47 (.fork 27 23 24)))),
    (0x89800000, .force 5 15 (.force 37 53 (.force 63 42 (.force 13 49 (.force 9 1 (.fork 41 45 57))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206280401_8401000000070008,
     True.intro⟩

public theorem win_206200401_8401000000050008 : Winning 27 0x206200401 0x8401000000050008 :=
  nodePacked 53 1 false
    [(0x7bdef7ddf9507bd6, .fork 5 15 37),
    (0x2000088020, .force 17 29 (.force 1 49 (.force 41 61 (.force 11 56 (.fork 9 8 57)))))]
    [17, 23, 43] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2240608200_10000000410e8,
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2240608200_10010000410c8,
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2240608200_10000010410c8,
     True.intro⟩

public theorem win_206200401_8401000000060008 : Winning 27 0x206200401 0x8401000000060008 :=
  nodePacked 53 1 false
    [(0x7bde77dd79587bd6, .force 16 31 (.fork 5 15 37)),
    (0x2000000020, .force 24 27 (.force 16 31 (.force 20 28 (.force 40 60 (.force 56 8 (.force 41 11 (.force 61 1 (.fork 57 9 49)))))))),
    (0x800080008000, .force 37 5 (.force 49 13 (.force 57 61 (.fork 41 9 45))))]
    [16, 23, 43] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2240608200_10000000410e8,
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2240608200_1001000041068,
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2240608200_1000001041068,
     True.intro⟩

public theorem win_206200480_1000000048809 : Winning 27 0x206200480 0x1000000048809 :=
  nodePacked 2 1 false
    [(0x2002120027172, .force 16 31 (.force 42 58 (.force 22 62 (.force 20 23 (.fork 24 27 28))))),
    (0xffdcffdcd9d80200, .force 6 14 (.force 5 4 (.force 17 29 (.force 49 1 (.fork 37 13 53))))),
    (0x20000000000000, .force 17 29 (.force 49 1 (.force 37 13 (.force 22 52 (.fork 42 58 62)))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206200484_1000000058809,
     True.intro⟩

public theorem win_206201200_222040018000 : Winning 27 0x206201200 0x222040018000 :=
  nodePacked 60 0 false
    [(0xeffeddcdb0d06db7, .force 3 6 (.force 48 18 (.fork 24 27 36))),
    (0x80048, .force 24 27 (.force 48 36 (.force 17 29 (.force 49 1 (.fork 51 38 50))))),
    (0x1001009060000, .force 28 44 (.force 19 22 (.force 3 6 (.fork 51 35 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206201200_222041008000 : Winning 27 0x206201200 0x222041008000 :=
  nodePacked 60 0 false
    [(0x6ffe5ddd08d06db7, .force 16 31 (.force 3 6 (.force 18 48 (.fork 17 19 29)))),
    (0x10080048, .force 38 51 (.force 4 55 (.force 0 8 (.force 29 17 (.fork 63 42 46))))),
    (0x80018000a0070000, .force 6 3 (.force 38 51 (.force 22 54 (.fork 28 19 44))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206201200_222050008000 : Winning 27 0x206201200 0x222050008000 :=
  nodePacked 60 0 false
    [(0xeffeddcd00db6db7, .force 3 6 (.force 48 18 (.fork 24 27 36))),
    (0x1001089040048, .force 29 17 (.force 63 46 (.force 42 0 (.force 10 58 (.fork 8 11 59)))))]
    [29] (by decide +kernel)
    ⟨moveForcesPacked 31 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 27 24 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1000302204019_200200007b002)),
     True.intro⟩

public theorem win_206201200_1000222000018000 : Winning 27 0x206201200 0x1000222000018000 :=
  nodePacked 30 0 false
    [(0xeffeddddb99a6db7, .force 3 6 (.fork 18 22 48)),
    (0x48, .force 22 18 (.force 38 51 (.force 14 50 (.force 46 62 (.fork 29 17 63))))),
    (0x1000000440000, .force 3 6 (.force 17 29 (.force 1 49 (.force 0 2 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206201200_1000222001008000 : Winning 27 0x206201200 0x1000222001008000 :=
  nodePacked 30 0 false
    [(0xefffdddd08906dff, .force 22 18 (.force 28 19 (.fork 29 17 31))),
    (0xb04f0000, .force 3 6 (.force 38 51 (.force 4 55 (.force 0 8 (.force 14 50 (.force 46 62 (.fork 42 34 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206201200_1000222010008000 : Winning 27 0x206201200 0x1000222010008000 :=
  nodePacked 30 0 false
    [(0xeffedddda99b6db7, .force 3 6 (.fork 18 22 48)),
    (0x48, .force 22 18 (.force 38 51 (.force 14 50 (.force 46 62 (.fork 29 17 63))))),
    (0x1000000440000, .force 3 6 (.force 17 29 (.force 1 49 (.force 0 2 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206201400_421000001040008 : Winning 27 0x206201400 0x421000001040008 :=
  nodePacked 63 0 false
    [(0x7bdebffdd8d9ebf7, .fork 29 17 46),
    (0x400020020000, .force 0 42 (.force 15 5 (.fork 31 16 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206201400_8401000001040008 : Winning 27 0x206201400 0x8401000001040008 :=
  nodePacked 53 0 false
    [(0x7bdcf7ddd859cbd5, .force 17 29 (.force 37 5 (.fork 49 1 13))),
    (0x2000020022002, .force 5 37 (.force 0 15 (.force 4 8 (.fork 38 51 55)))),
    (0x2000000020, .force 17 29 (.force 1 49 (.force 41 61 (.force 9 57 (.fork 11 8 56)))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2248600001_1048208000008020,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2248600001_1208208000008020,
     True.intro⟩

public theorem win_206210400_1040080060008 : Winning 27 0x206210400 0x1040080060008 :=
  nodePacked 41 0 false
    [(0xfcfef9fd79d8f0f7, .force 9 57 (.fork 11 8 56)),
    (0x300000000000b00, .force 27 24 (.force 37 45 (.force 5 53 (.force 15 0 (.force 51 39 (.force 12 38 (.fork 13 14 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206300001_8001000000070008 : Winning 27 0x206300001 0x8001000000070008 :=
  nodePacked 19 1 false
    [(0x7bdef7fde900fff6, .fork 22 23 28),
    (0x80010000000, .force 23 22 (.fork 27 24 31))]
    [22, 23, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206380001_8001000000470008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206380001_8001000000870008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206380001_8021000000070008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206380001_8401000000070008,
     True.intro⟩

public theorem win_206300001_8001000000850008 : Winning 27 0x206300001 0x8001000000850008 :=
  nodePacked 43 1 false
    [(0xacef0fd7040f6f6, .force 24 27 (.force 40 60 (.force 41 42 (.fork 56 8 11)))),
    (0x40009000900, .force 17 29 (.force 49 1 (.force 51 34 (.force 60 40 (.force 57 54 (.force 41 9 (.fork 37 13 45))))))),
    (0x7110030080080000, .force 17 29 (.force 27 24 (.force 59 11 (.force 8 42 (.force 51 34 (.fork 12 4 38))))))]
    [17, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_5008601400_8008000008071,
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_5008601400_8008400008031,
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_5008601400_8008000028031,
     True.intro⟩

public theorem win_206300001_8021000000050008 : Winning 27 0x206300001 0x8021000000050008 :=
  nodePacked 58 1 false
    [(0x2cef0fdf000faf6, .force 24 27 (.force 40 60 (.force 42 10 (.fork 8 56 59)))),
    (0x7910030000480100, .force 17 29 (.force 27 24 (.force 10 42 (.force 15 5 (.fork 51 34 39))))),
    (0xc0009000400, .force 23 22 (.force 60 40 (.force 17 29 (.force 1 49 (.force 41 61 (.force 57 9 (.fork 51 34 54)))))))]
    [17, 23] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_5000621400_8000400008071,
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_5000621400_8008400008031,
     True.intro⟩

public theorem win_206300001_8401000000050008 : Winning 27 0x206300001 0x8401000000050008 :=
  nodePacked 53 1 false
    [(0x2400020003002, .force 24 27 (.force 40 60 (.force 56 8 (.force 37 5 (.fork 41 11 45))))),
    (0x7bdcb7ddd948cfd4, .force 17 29 (.force 37 5 (.fork 49 1 13))),
    (0x82000000020, .force 23 22 (.force 60 40 (.force 17 29 (.force 49 1 (.force 51 34 (.fork 57 54 61))))))]
    [17, 23] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2048600048_1008208000808080,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2048600048_1048208000008080,
     True.intro⟩

public theorem win_206300002_1000080050009 : Winning 27 0x206300002 0x1000080050009 :=
  nodePacked 32 2 false
    [(0xfffcfffc59c8fff4, .fork 17 29 49),
    (0x20000000, .force 41 61 (.force 9 57 (.force 37 45 (.fork 13 5 49)))),
    (0x2000000000000, .force 41 61 (.force 24 27 (.force 56 11 (.force 8 40 (.force 37 45 (.fork 42 47 59))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_306300002_1000080070009,
     True.intro⟩

public theorem win_206300002_1000180040009 : Winning 27 0x206300002 0x1000180040009 :=
  nodePacked 16 2 false
    [(0xfffefffc60cafff4, .fork 24 27 28),
    (0x19000000, .fork 17 29 49)]
    [] (by decide +kernel)
    True.intro

public theorem win_206301000_1020001440008 : Winning 27 0x206301000 0x1020001440008 :=
  nodePacked 60 0 false
    [(0x88000d0000000111, .force 28 44 (.force 29 17 (.fork 31 16 30))),
    (0x67fef0fdf88beee6, .force 0 40 (.force 8 4 (.fork 42 59 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206301000_1001000001440008 : Winning 27 0x206301000 0x1001000001440008 :=
  nodePacked 41 0 false
    [(0xceecfdfdd889eff5, .force 17 29 (.fork 1 49 61)),
    (0x2000000020020002, .force 37 45 (.force 38 51 (.force 36 39 (.fork 4 52 55)))),
    (0x12000000000000, .force 56 11 (.force 29 17 (.force 61 1 (.fork 45 13 37))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_200a600041_800c00000b020,
     True.intro⟩

public theorem win_206400048_1026000010800 : Winning 27 0x206400048 0x1026000010800 :=
  nodePacked 0 1 false
    [(0x6, .force 12 9 (.force 8 4 (.force 24 27 (.force 40 56 (.force 60 20 (.fork 28 19 44)))))),
    (0x9bfee905f99eb3b0, .force 2 1 (.force 10 14 (.fork 42 58 62))),
    (0x6400040000204400, .force 1 2 (.force 19 28 (.force 17 49 (.fork 51 34 35))))]
    [35, 36, 39, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206400049_1026800010800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206400049_1027000010800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206400049_102e000010800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206400049_1126000010800,
     True.intro⟩

public theorem win_206400048_1026000080800 : Winning 27 0x206400048 0x1026000080800 :=
  nodePacked 42 0 false
    [(0xbbfee905f9b7b3b3, .force 2 62 (.fork 10 14 58)),
    (0x4, .force 8 59 (.force 12 9 (.force 0 4 (.force 21 63 (.force 20 23 (.force 40 60 (.fork 24 27 56))))))),
    (0x400000000004400, .force 8 59 (.force 12 9 (.force 0 4 (.fork 2 1 62)))),
    (0x4000000000000000, .force 8 59 (.force 10 58 (.force 12 9 (.force 0 4 (.fork 2 1 14)))))]
    [35, 36, 39, 44] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_5004601200_22012006008,
     transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_5004601200_22212004008,
     transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_5004601200_222012004008,
     transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_5004601200_2022012004008,
     True.intro⟩

public theorem win_206400048_1026800000800 : Winning 27 0x206400048 0x1026800000800 :=
  nodePacked 44 0 false
    [(0xeffeed05e9b7e5b7, .force 28 19 (.fork 12 9 60)),
    (0x1000000000001200, .force 24 27 (.force 30 18 (.force 28 19 (.force 31 29 (.fork 16 20 21))))),
    (0x80000, .force 24 27 (.force 30 18 (.force 12 9 (.force 28 60 (.force 31 29 (.fork 16 20 21))))))]
    [28, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1806401200_1126000084000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1806401200_1126200004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1806401200_1326000004000,
     True.intro⟩

public theorem win_206400048_1027000000800 : Winning 27 0x206400048 0x1027000000800 :=
  nodePacked 39 0 false
    [(0xf7fee5050080f7b7, .force 24 27 (.force 30 18 (.force 28 19 (.force 31 29 (.fork 16 20 21))))),
    (0xf01f0000, .force 12 9 (.force 27 24 (.force 15 51 (.force 14 13 (.force 10 2 (.force 42 58 (.force 8 59 (.fork 0 4 5)))))))),
    (0x800080008200000, .force 19 28 (.force 18 30 (.force 17 16 (.force 1 49 (.force 0 2 (.fork 51 34 35)))))),
    (0x1000000, .force 12 9 (.force 30 18 (.force 28 19 (.force 29 31 (.force 63 46 (.force 23 43 (.fork 21 17 20)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1406200021_804e100000100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1406200021_884e000000100,
     True.intro⟩

public theorem win_206400048_102e000000800 : Winning 27 0x206400048 0x102e000000800 :=
  nodePacked 36 0 false
    [(0xfffeed050010f7b7, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0x89a30000, .force 12 9 (.force 18 30 (.force 28 19 (.force 44 60 (.force 32 40 (.force 34 35 (.force 2 50 (.force 10 14 (.fork 42 58 62))))))))),
    (0x40000, .force 12 9 (.force 19 28 (.force 27 24 (.force 23 31 (.force 63 43 (.force 29 46 (.fork 21 17 20))))))),
    (0x60000000, .force 19 28 (.force 27 24 (.force 31 23 (.force 16 21 (.force 17 18 (.force 1 49 (.force 0 2 (.fork 51 34 35))))))))]
    [19, 28, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1206400048_102e000080800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1206400048_102e010000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1206400048_102e800000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1206400048_112e000000800,
     True.intro⟩

public theorem win_206400048_1126000000800 : Winning 27 0x206400048 0x1126000000800 :=
  nodePacked 35 0 false
    [(0xfff6ed05e9b7f7b7, .fork 19 28 51),
    (0x10080000, .force 18 30 (.force 34 32 (.force 2 50 (.force 10 14 (.fork 42 58 62))))),
    (0x8000000000000, .force 24 27 (.force 28 19 (.force 16 20 (.force 31 21 (.fork 30 18 29)))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_506200021_884e000000100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_506200021_8847000000100,
     True.intro⟩

public theorem win_206400401_1011020000040008 : Winning 27 0x206400401 0x1011020000040008 :=
  nodePacked 56 1 false
    [(0xe2eef8fdf0bbfaf6, .force 24 27 (.force 8 40 (.fork 42 58 59))),
    (0xc00040000000100, .force 19 28 (.force 27 24 (.force 23 31 (.force 15 5 (.force 51 39 (.force 17 34 (.fork 21 20 29))))))),
    (0x10009000000, .force 42 58 (.force 2 62 (.force 8 59 (.force 6 14 (.force 12 4 (.fork 38 51 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206400401_1101020000040008 : Winning 27 0x206400401 0x1101020000040008 :=
  nodePacked 52 1 false
    [(0xeeaadd99b9bb3b02, .force 5 15 (.force 7 37 (.force 6 4 (.force 14 2 (.fork 38 50 54))))),
    (0x4420644000c0f4, .force 24 27 (.force 42 58 (.force 28 19 (.force 16 20 (.fork 21 31 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206400c00_421000000048008 : Winning 27 0x206400c00 0x421000000048008 :=
  nodePacked 63 0 false
    [(0x78defdfdf9bb70f7, .force 9 8 (.fork 41 56 57)),
    (0x300020000000300, .force 19 28 (.force 27 24 (.force 23 31 (.force 59 43 (.force 51 55 (.force 12 38 (.force 29 46 (.fork 21 17 20))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206400c00_8401000000048008 : Winning 27 0x206400c00 0x8401000000048008 :=
  nodePacked 53 0 false
    [(0x78de75fd793b70f7, .force 9 8 (.fork 41 56 57)),
    (0x300, .force 41 56 (.force 37 45 (.force 21 5 (.force 1 61 (.fork 49 13 17))))),
    (0x300020000000000, .force 27 24 (.force 8 9 (.fork 59 42 43)))]
    [23, 31, 43, 47] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_24a0600400_8008008000028021,
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_24a0600400_8088000000028021,
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_24a0600400_8008000008028021,
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_24a0600400_8808000000028021,
     True.intro⟩

public theorem win_206401100_1011020000040008 : Winning 27 0x206401100 0x1011020000040008 :=
  nodePacked 56 0 false
    [(0xeeeefcfdf0bbeef7, .fork 24 27 40),
    (0x10009000000, .force 0 4 (.force 51 38 (.force 17 34 (.force 42 59 (.fork 21 29 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206401100_1101020000040008 : Winning 27 0x206401100 0x1101020000040008 :=
  nodePacked 52 0 false
    [(0x1119110013, .force 42 59 (.force 58 10 (.force 38 51 (.force 54 6 (.fork 50 14 62))))),
    (0x80004, .force 0 4 (.force 42 59 (.force 21 63 (.force 17 29 (.fork 51 34 38))))),
    (0xeeeefdece0a2eee0, .force 24 27 (.force 4 0 (.force 20 36 (.fork 28 16 19))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206408800_10222008000008 : Winning 27 0x206408800 0x10222008000008 :=
  nodePacked 42 0 false
    [(0xf3efd9ddf1bf70f7, .force 10 58 (.fork 8 9 59)),
    (0xc00000000000700, .force 30 18 (.force 28 19 (.force 31 29 (.force 63 47 (.fork 21 0 16)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206420100_1000000248088 : Winning 27 0x206420100 0x1000000248088 :=
  nodePacked 11 0 false
    [(0xf3fefbfdf9997077, .force 42 59 (.fork 10 9 58)),
    (0xc00040000000600, .force 56 41 (.fork 24 27 40))]
    [] (by decide +kernel)
    True.intro

public theorem win_206420100_1000000248808 : Winning 27 0x206420100 0x1000000248808 :=
  nodePacked 7 0 false
    [(0x2002000000002007, .force 19 28 (.force 24 27 (.force 37 52 (.force 41 45 (.force 56 40 (.force 57 9 (.fork 59 42 58))))))),
    (0xdfecfdddf9995670, .force 49 1 (.fork 37 13 52)),
    (0x10020000000000, .force 42 59 (.force 2 62 (.force 10 58 (.force 6 14 (.force 4 5 (.force 12 0 (.fork 38 51 54)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206420180_1002000248808,
     True.intro⟩

public theorem win_206500040_1000001041208 : Winning 27 0x206500040 0x1000001041208 :=
  nodePacked 36 0 false
    [(0xffaeff0df8abed27, .force 38 54 (.force 37 39 (.fork 52 4 7))),
    (0x10000000000010, .force 21 23 (.force 17 29 (.force 38 54 (.force 37 39 (.fork 49 1 13))))),
    (0xa000000080, .force 21 23 (.force 38 54 (.fork 4 52 55))),
    (0x40004000000000, .force 21 23 (.force 17 29 (.force 49 1 (.force 52 4 (.fork 37 7 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206500200_1000001041048 : Winning 27 0x206500200 0x1000001041048 :=
  nodePacked 36 0 false
    [(0xfdeeddcdf8abed27, .force 41 57 (.force 37 45 (.fork 52 4 7))),
    (0x10202000000090, .force 21 23 (.force 17 29 (.force 41 57 (.fork 1 49 61)))),
    (0x200020000000000, .force 21 23 (.force 17 29 (.force 52 4 (.force 49 1 (.fork 37 7 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206500200_1000009041008 : Winning 27 0x206500200 0x1000009041008 :=
  nodePacked 36 0 false
    [(0xfdeeddcdf0abed67, .force 41 57 (.force 37 45 (.fork 52 4 7))),
    (0x10202000000090, .force 21 23 (.force 41 57 (.force 1 61 (.fork 17 29 49)))),
    (0x200020000000000, .force 52 4 (.force 37 7 (.force 49 13 (.force 17 1 (.fork 21 23 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206500200_1001008041008 : Winning 27 0x206500200 0x1001008041008 :=
  nodePacked 24 0 false
    [(0xfffeffede0a2edf7, .fork 28 16 19),
    (0x10090000, .force 41 57 (.force 37 45 (.force 13 49 (.force 1 5 (.fork 21 23 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206600040_1002000048088 : Winning 27 0x206600040 0x1002000048088 :=
  nodePacked 11 0 false
    [(0xfffeffdd60027737, .force 19 28 (.force 23 20 (.fork 27 24 31))),
    (0x99990000, .force 17 29 (.force 1 49 (.fork 41 56 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206600040_1002000048808 : Winning 27 0x206600040 0x1002000048808 :=
  nodePacked 7 0 false
    [(0xff3eff9df99b7707, .force 38 54 (.fork 4 5 55)),
    (0xc0004000000030, .force 19 28 (.force 23 20 (.fork 27 24 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206600040_4100000014000a : Winning 27 0x206600040 0x4100000014000a :=
  nodePacked 42 0 false
    [(0xbbbafbfdf98bbbb1, .force 2 62 (.fork 10 14 58)),
    (0x4004000000004404, .force 0 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x400000000000000, .force 8 59 (.force 24 27 (.force 56 40 (.force 11 41 (.force 10 9 (.fork 2 14 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206600040_41000000160008 : Winning 27 0x206600040 0x41000000160008 :=
  nodePacked 41 0 false
    [(0x7b0edddde081ff07, .force 19 28 (.force 24 27 (.force 37 45 (.force 5 53 (.fork 7 4 52))))),
    (0x8490000019080090, .force 16 31 (.force 1 61 (.force 9 57 (.force 5 13 (.fork 37 45 53))))),
    (0x20202000000020, .force 9 57 (.force 11 56 (.force 8 10 (.force 27 24 (.fork 59 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206600040_41000020140008 : Winning 27 0x206600040 0x41000020140008 :=
  nodePacked 37 0 false
    [(0x7b0effddd98bff07, .force 5 53 (.fork 7 4 52)),
    (0x84b00000000000b0, .force 49 13 (.force 1 17 (.fork 41 45 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206600040_41200000140008 : Winning 27 0x206600040 0x41200000140008 :=
  nodePacked 37 0 false
    [(0xdfbcdfddd989dfb5, .force 17 29 (.fork 49 1 13)),
    (0x2002000020022002, .force 5 53 (.fork 7 4 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_206600040_43000000140008 : Winning 27 0x206600040 0x43000000140008 :=
  nodePacked 51 0 false
    [(0x8000000400000001, .force 38 12 (.force 14 50 (.force 2 10 (.force 29 17 (.force 62 42 (.force 30 46 (.fork 31 16 28))))))),
    (0x7724fba9d889eea6, .force 38 12 (.force 55 4 (.force 63 59 (.force 0 42 (.fork 17 29 34))))),
    (0x890005001000110, .force 17 29 (.force 0 34 (.force 42 63 (.force 2 62 (.fork 10 14 58))))),
    (0x1000, .force 17 29 (.force 0 34 (.force 31 16 (.force 28 19 (.force 63 42 (.force 15 47 (.fork 27 24 39))))))),
    (0x20020000, .force 19 28 (.force 38 12 (.force 55 4 (.force 14 50 (.force 2 10 (.force 63 59 (.fork 42 0 62))))))),
    (0x40000000000, .force 17 29 (.force 0 34 (.force 27 24 (.force 15 39 (.force 5 10 (.force 7 4 (.fork 37 52 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a600040_1000001041208 : Winning 27 0x20a600040 0x1000001041208 :=
  nodePacked 36 0 false
    [(0xfffeffed6402edb7, .force 23 20 (.fork 19 28 31)),
    (0x90990000, .force 17 29 (.force 38 54 (.force 37 39 (.fork 49 1 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a600200_1000001041048 : Winning 27 0x20a600200 0x1000001041048 :=
  nodePacked 36 0 false
    [(0xfffeffed6402edb7, .force 23 20 (.fork 19 28 31)),
    (0x90990000, .force 41 57 (.force 1 61 (.fork 17 29 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20aa00001_b000001020002 : Winning 27 0x20aa00001 0xb000001020002 :=
  nodePacked 50 2 false
    [(0xfff0ffed6405effc, .force 19 31 (.fork 22 20 28)),
    (0x90080000, .force 42 63 (.force 59 8 (.force 43 11 (.force 20 22 (.fork 40 41 60))))),
    (0x500000, .force 63 42 (.force 3 43 (.force 31 19 (.force 15 47 (.force 7 11 (.force 5 10 (.force 4 6 (.fork 55 38 39))))))))]
    [12, 36] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2200228140_80000000200010b1,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2200228140_4000200010b1,
     True.intro⟩

public theorem win_20aa00001_e000001020002 : Winning 27 0x20aa00001 0xe000001020002 :=
  nodePacked 48 2 false
    [(0x7ff0f3fdf459fff4, .force 63 42 (.fork 3 18 43)),
    (0x80000c0000040008, .force 16 32 (.fork 31 19 26))]
    [] (by decide +kernel)
    True.intro

public theorem win_20c008009_b000400020002 : Winning 27 0x20c008009 0xb000400020002 :=
  nodePacked 50 2 false
    [(0xeee0ddd9b3bd7774, .force 11 7 (.force 41 56 (.force 60 22 (.fork 45 30 37)))),
    (0x1110222040400880, .force 10 5 (.force 14 38 (.force 6 2 (.fork 12 9 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20c008022_2000222000202000 : Winning 27 0x20c008022 0x2000222000202000 :=
  nodePacked 29 0 false
    [(0xdff0dd0dd0dd0fdd, .force 25 24 (.force 49 17 (.force 51 39 (.force 38 12 (.fork 50 14 48))))),
    (0x3005000, .force 49 17 (.force 51 39 (.force 48 50 (.force 3 18 (.fork 0 2 10))))),
    (0xc00d000020000, .force 0 10 (.force 3 2 (.force 18 48 (.force 30 22 (.force 31 28 (.force 63 47 (.fork 23 19 43))))))),
    (0x3000000000000, .force 25 24 (.force 0 10 (.force 3 2 (.force 7 11 (.force 6 4 (.force 51 39 (.fork 12 9 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20c600040_1000001041208 : Winning 27 0x20c600040 0x1000001041208 :=
  nodePacked 36 0 false
    [(0xfffeffed6202edb7, .force 23 20 (.fork 31 16 19)),
    (0x90990000, .force 38 54 (.force 4 55 (.force 37 39 (.fork 7 5 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20c600200_1000000841048 : Winning 27 0x20c600200 0x1000000841048 :=
  nodePacked 37 0 false
    [(0x7dfed5cdf01bedb7, .force 41 45 (.fork 25 24 57)),
    (0x2000000, .force 5 53 (.force 41 45 (.fork 1 13 61))),
    (0x1000000000, .force 24 25 (.force 41 45 (.force 1 61 (.fork 5 13 53)))),
    (0x200220000000000, .force 5 53 (.force 13 1 (.fork 25 24 49)))]
    [24, 43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220c600200_1000001841048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220c600200_1080000841048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220c600200_8001000000841048,
     True.intro⟩

public theorem win_20c600200_1000001041048 : Winning 27 0x20c600200 0x1000001041048 :=
  nodePacked 36 0 false
    [(0xfffeffed6202edb7, .force 23 20 (.fork 31 16 19)),
    (0x90090000, .force 20 23 (.force 52 4 (.force 37 7 (.force 5 53 (.force 41 45 (.fork 1 13 61))))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120c600200_1000001141048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120c600200_1000001841048,
     True.intro⟩

public theorem win_20c600200_1000080041048 : Winning 27 0x20c600200 0x1000080041048 :=
  nodePacked 41 0 false
    [(0xfdfefded709bedb7, .fork 25 24 57),
    (0x200000002000000, .force 1 61 (.force 37 45 (.fork 5 13 53))),
    (0x1000000000, .force 24 25 (.force 1 61 (.force 37 45 (.fork 5 13 53))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_5046200040_1000081041208,
     True.intro⟩

public theorem win_20c608000_1000040041048 : Winning 27 0x20c608000 0x1000040041048 :=
  nodePacked 9 0 false
    [(0xfffeffed32026db7, .force 23 20 (.fork 31 16 19)),
    (0x80010000, .force 23 20 (.force 39 51 (.force 7 55 (.force 37 52 (.force 41 45 (.fork 25 24 57)))))),
    (0x1000080000, .force 24 25 (.force 16 31 (.fork 20 23 28))),
    (0x900000, .force 51 39 (.force 31 16 (.force 63 47 (.force 0 42 (.force 17 34 (.fork 25 24 29))))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c608200_1000041041048,
     True.intro⟩

public theorem win_20c608000_1000040041208 : Winning 27 0x20c608000 0x1000040041208 :=
  nodePacked 6 0 false
    [(0xfffeffed32026db7, .force 23 20 (.fork 31 16 19)),
    (0x80910000, .force 38 54 (.force 4 55 (.force 5 7 (.force 39 51 (.fork 37 36 53))))),
    (0x1000080000, .force 24 25 (.force 16 31 (.fork 20 23 28)))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c608040_1000041041208,
     True.intro⟩

public theorem win_20c608000_1000041041008 : Winning 27 0x20c608000 0x1000041041008 :=
  nodePacked 36 0 false
    [(0xfffeffed22026db7, .force 23 20 (.fork 31 16 19)),
    (0x90090000, .force 20 23 (.force 52 4 (.force 37 7 (.fork 39 38 51)))),
    (0x900000, .force 39 51 (.force 38 37 (.force 4 55 (.force 6 54 (.force 5 7 (.force 10 0 (.fork 14 2 50)))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120c608000_1000041041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120c608000_1000041041208,
     True.intro⟩

public theorem win_20e208000_222021002000 : Winning 27 0x20e208000 0x222021002000 :=
  nodePacked 61 0 false
    [(0x5777010440ce4fef, .force 51 39 (.force 31 16 (.force 63 47 (.force 55 59 (.fork 38 4 12))))),
    (0x88808d800001010, .force 31 16 (.force 19 23 (.force 63 47 (.force 42 0 (.force 62 60 (.fork 22 2 28)))))),
    (0x900190110000, .force 51 39 (.force 38 12 (.force 55 4 (.force 50 14 (.force 48 49 (.force 3 18 (.force 11 7 (.fork 59 43 63)))))))),
    (0x8000440000000000, .force 51 39 (.force 31 16 (.force 19 23 (.force 3 35 (.force 18 48 (.fork 22 28 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20e208000_2000222021000000 : Winning 27 0x20e208000 0x2000222021000000 :=
  nodePacked 13 0 false
    [(0xdff7dd1dd0df0fff, .force 12 14 (.fork 51 38 39)),
    (0x5000, .force 31 16 (.force 51 39 (.force 63 47 (.force 42 0 (.fork 59 8 55))))),
    (0x800c000000000, .force 31 16 (.force 23 19 (.force 63 47 (.force 42 0 (.force 59 8 (.fork 43 3 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210029008_1000002022200020 : Winning 27 0x210029008 0x1000002022200020 :=
  nodePacked 53 0 false
    [(0x2000000000007, .force 13 14 (.force 7 11 (.force 48 18 (.force 63 58 (.force 23 43 (.force 39 55 (.force 31 47 (.fork 27 19 51)))))))),
    (0x1095d001d12010, .force 49 1 (.force 9 6 (.force 7 11 (.force 48 18 (.force 51 50 (.force 35 19 (.fork 34 0 32))))))),
    (0xefcc6a0ccc084fc0, .force 48 18 (.force 24 36 (.force 16 20 (.force 0 32 (.fork 1 2 49))))),
    (0x40000, .force 7 11 (.force 13 14 (.force 1 49 (.force 0 2 (.force 4 8 (.force 34 51 (.force 32 35 (.force 48 16 (.force 36 24 (.force 52 20 (.force 63 58 (.force 23 43 (.fork 55 39 54))))))))))))),
    (0x1000100000000, .force 7 11 (.force 13 14 (.force 1 49 (.force 0 2 (.force 51 34 (.force 39 27 (.force 23 55 (.force 35 19 (.fork 43 47 63)))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
