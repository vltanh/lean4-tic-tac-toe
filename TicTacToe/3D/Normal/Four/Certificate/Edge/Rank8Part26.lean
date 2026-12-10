module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1000400204509_444044004020010 : Winning 25 0x1000400204509 0x444044004020010 :=
  nodePacked 62 1 false
    [(0xbbbafbbbfbdda0a2, .force 6 2 (.fork 9 11 12)),
    (0x1a04, .force 32 16 (.fork 33 18 35))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_102a0002024c0_2001000009b18,
     True.intro⟩

public theorem win_1000400204509_4404044004020010 : Winning 25 0x1000400204509 0x4404044004020010 :=
  nodePacked 54 1 false
    [(0x42, .force 11 9 (.fork 15 5 7)),
    (0xbbbafbbbfbddbaa0, .fork 2 1 6)]
    [2] (by decide +kernel)
    ⟨transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_102a0002021c0_2001000009e28,
     True.intro⟩

public theorem win_1000400608148_20000012b3 : Winning 25 0x1000400608148 0x20000012b3 :=
  nodePacked 13 2 false
    [(0xeffcddd9bb994c04, .force 18 33 (.force 30 26 (.fork 60 41 45))),
    (0x1002220044020000, .force 38 54 (.force 42 46 (.force 2 62 (.force 14 10 (.fork 18 33 50))))),
    (0x200040000, .force 60 41 (.force 45 30 (.force 61 29 (.force 63 62 (.fork 23 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000400608148_20000030b3 : Winning 25 0x1000400608148 0x20000030b3 :=
  nodePacked 9 2 false
    [(0x4000200044c04, .force 38 54 (.force 42 46 (.force 25 59 (.fork 41 57 60)))),
    (0xfff8ffd9fd9b0000, .force 10 11 (.force 2 14 (.fork 18 33 50)))]
    [25, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000400608348_20020030b3,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000400608348_20020000030b3,
     True.intro⟩

public theorem win_1000400608148_20020030b1 : Winning 25 0x1000400608148 0x20020030b1 :=
  nodePacked 49 1 false
    [(0x224200040004, .force 51 50 (.force 19 35 (.force 23 20 (.fork 27 31 39)))),
    (0xfff0dd99fd9b4c00, .force 18 33 (.fork 50 2 51)),
    (0xc000000000000, .force 38 54 (.force 33 18 (.force 1 17 (.fork 41 60 61))))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100080062c201_c0040040d000c,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100080062c201_c0044040d0008,
     True.intro⟩

public theorem win_1000400608148_60020010b1 : Winning 25 0x1000400608148 0x60020010b1 :=
  nodePacked 51 1 false
    [(0xfff0ff00f9932e06, .force 49 50 (.force 35 19 (.fork 33 18 32))),
    (0x4000304044000, .force 19 35 (.force 23 20 (.fork 27 31 39))),
    (0x1800080000, .force 39 27 (.force 18 33 (.fork 50 2 49)))]
    [39, 49] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1000800629201_80040070d0008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1000800629201_80040060d4008,
     True.intro⟩

public theorem win_1000400608148_222000010b1 : Winning 25 0x1000400608148 0x222000010b1 :=
  nodePacked 45 1 false
    [(0x6fbe00996f0f6e06, .force 38 54 (.force 46 42 (.force 47 44 (.force 63 31 (.fork 23 20 43))))),
    (0x1000990090900000, .force 38 54 (.force 42 46 (.force 2 62 (.force 14 10 (.fork 50 18 26))))),
    (0x40404000000000, .force 30 60 (.force 26 18 (.force 31 16 (.force 63 47 (.fork 23 20 43))))),
    (0x8000040000000000, .force 30 60 (.force 18 26 (.force 50 2 (.force 51 49 (.force 19 35 (.force 17 16 (.fork 25 28 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000400608148_20020000030b1 : Winning 25 0x1000400608148 0x20020000030b1 :=
  nodePacked 25 1 false
    [(0xf7bcbb9bfd9f4c04, .force 38 54 (.fork 42 46 59)),
    (0x840444000000000, .force 18 33 (.force 30 26 (.fork 60 41 45)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402608148_20020000030b3,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402608148_20020000032b1,
     True.intro⟩

public theorem win_1000400608148_20020020010b1 : Winning 25 0x1000400608148 0x20020020010b1 :=
  nodePacked 13 1 false
    [(0x100822000d020002, .force 38 54 (.force 42 46 (.force 2 62 (.fork 18 33 50)))),
    (0xeff4dd99b0994e04, .force 18 33 (.force 30 26 (.fork 60 41 45))),
    (0x240040000, .force 23 20 (.force 38 54 (.force 42 46 (.force 62 2 (.force 63 43 (.fork 60 41 61))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100040060a148_20060020010b1,
     True.intro⟩

public theorem win_1000400608148_100020001010b1 : Winning 25 0x1000400608148 0x100020001010b1 :=
  nodePacked 36 1 false
    [(0xefeedcc9bb8b6e06, .force 18 33 (.force 30 26 (.fork 60 41 45))),
    (0x40000, .force 38 54 (.force 42 46 (.force 2 62 (.force 25 59 (.force 19 28 (.force 51 35 (.force 39 27 (.force 14 10 (.fork 50 26 49))))))))),
    (0x210044000000, .force 60 41 (.force 33 18 (.force 35 32 (.force 51 19 (.fork 54 38 57))))),
    (0x20200000000, .force 38 54 (.force 42 46 (.force 2 62 (.force 25 59 (.force 19 28 (.force 51 35 (.force 39 27 (.force 14 10 (.fork 50 18 26)))))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1000808628201_80080000848d0008,
     True.intro⟩

public theorem win_1000402109208_1208012000020041 : Winning 25 0x1000402109208 0x1208012000020041 :=
  nodePacked 54 1 false
    [(0x6200200046006, .force 11 7 (.force 24 36 (.force 27 26 (.force 59 43 (.fork 8 10 42))))),
    (0xedb0dc09f0e90db0, .force 14 13 (.force 18 33 (.force 50 2 (.force 26 38 (.fork 24 27 36))))),
    (0x29009000000, .force 14 13 (.force 11 7 (.force 8 10 (.force 42 59 (.force 38 46 (.force 50 26 (.fork 18 2 33))))))),
    (0x4004000000, .force 18 33 (.force 14 13 (.force 50 2 (.force 58 62 (.force 36 24 (.force 52 4 (.fork 53 55 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000402119001_8000105e40000 : Winning 25 0x1000402119001 0x8000105e40000 :=
  nodePacked 30 1 false
    [(0xeff6defab80a6ffe, .fork 60 40 45),
    (0x1000210000000000, .force 8 4 (.force 14 13 (.force 46 62 (.fork 42 38 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000402119001_8000145e00000 : Winning 25 0x1000402119001 0x8000145e00000 :=
  nodePacked 18 1 false
    [(0x400020000000e, .force 4 8 (.force 52 36 (.fork 60 40 56))),
    (0xfff2fff8b80a6ff0, .force 3 33 (.fork 2 1 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000402411408_400444005084000 : Winning 25 0x1000402411408 0x400444005084000 :=
  nodePacked 50 0 false
    [(0xbbfabbb9b8b2abf3, .fork 18 2 33),
    (0x200040004, .force 51 49 (.fork 0 17 32))]
    [30, 62] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002400405418_444445004000080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002400405418_4404445004000080,
     True.intro⟩

public theorem win_1000402411408_400444015004000 : Winning 25 0x1000402411408 0x400444015004000 :=
  nodePacked 50 0 false
    [(0xbbfabbb9a8baabf3, .fork 18 2 33),
    (0x200040004, .force 9 6 (.fork 41 57 60))]
    [30, 62] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002400405418_454445004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002400405418_4414445004000000,
     True.intro⟩

public theorem win_1000402411408_404444005080000 : Winning 25 0x1000402411408 0x404444005080000 :=
  nodePacked 14 0 false
    [(0xbbbabbbbf8b6a9b3, .fork 6 2 9),
    (0x244, .force 33 18 (.fork 32 0 35))]
    [54, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402415408_444444005080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402415408_4404444005080000,
     True.intro⟩

public theorem win_1000402411408_404444015000000 : Winning 25 0x1000402411408 0x404444015000000 :=
  nodePacked 14 0 false
    [(0xbbbabbbbe8bea9b3, .fork 6 2 9),
    (0x244, .force 33 18 (.fork 32 0 35))]
    [54, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402415408_444444015000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402415408_4404444015000000,
     True.intro⟩

public theorem win_1000402415008_4444005080400 : Winning 25 0x1000402415008 0x4444005080400 :=
  nodePacked 58 0 false
    [(0xe9fab9bbf8b6a9b7, .force 9 6 (.fork 41 57 60)),
    (0x1200020000000240, .force 33 18 (.fork 32 0 35))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000402415008_4444015000400 : Winning 25 0x1000402415008 0x4444015000400 :=
  nodePacked 58 0 false
    [(0xe9fab9bbe8bea9b7, .force 9 6 (.fork 41 57 60)),
    (0x1200020000000240, .force 33 18 (.fork 32 0 35))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000402415008_404444005080000 : Winning 25 0x1000402415008 0x404444005080000 :=
  nodePacked 10 0 false
    [(0xbbbabbbbf8b6a9b3, .fork 6 2 9),
    (0x244, .force 33 18 (.fork 32 0 35))]
    [54, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402415408_444444005080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402415408_4404444005080000,
     True.intro⟩

public theorem win_1000402415008_404444015000000 : Winning 25 0x1000402415008 0x404444015000000 :=
  nodePacked 10 0 false
    [(0xbbbabbbbe8bea9b3, .fork 6 2 9),
    (0x244, .force 33 18 (.fork 32 0 35))]
    [54, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402415408_444444015000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402415408_4404444015000000,
     True.intro⟩

public theorem win_1000402819001_8000105700020 : Winning 25 0x1000402819001 0x8000105700020 :=
  nodePacked 63 1 false
    [(0x408220000000e, .force 53 58 (.force 46 29 (.force 8 4 (.fork 42 38 59)))),
    (0x7fd2f7d8b80a6fd0, .force 3 43 (.force 18 33 (.fork 2 1 50)))]
    [18, 30, 53] (by decide +kernel)
    ⟨transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_1044806222000_80800202009000b,
     transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_1044806222000_80800202009000d,
     transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_1044806222000_888002020090009,
     True.intro⟩

public theorem win_1000402819001_8000105700040 : Winning 25 0x1000402819001 0x8000105700040 :=
  nodePacked 38 1 false
    [(0xf7f6bbbab80a6eae, .force 42 46 (.fork 8 4 59)),
    (0x800000000000110, .force 46 42 (.force 63 29 (.force 3 43 (.force 18 33 (.fork 2 1 50))))),
    (0x440000000000, .force 13 14 (.force 10 5 (.force 37 49 (.force 39 36 (.force 7 55 (.force 11 3 (.fork 8 4 9)))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004402819001_8000105740040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004402819001_8000145700040,
     True.intro⟩

public theorem win_1000402819001_8000105700200 : Winning 25 0x1000402819001 0x8000105700200 :=
  nodePacked 18 1 false
    [(0x4000000006466, .force 19 17 (.force 31 27 (.force 63 47 (.fork 3 33 43)))),
    (0xfff2fffaf80a0998, .force 14 13 (.force 2 50 (.fork 10 5 6)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000402819001_8000105700400 : Winning 25 0x1000402819001 0x8000105700400 :=
  nodePacked 63 1 false
    [(0x7366bbaa980a6aee, .force 46 29 (.force 8 4 (.fork 42 38 59))),
    (0x890445020000110, .force 58 53 (.force 3 43 (.force 18 33 (.fork 2 1 50))))]
    [18, 30, 58] (by decide +kernel)
    ⟨transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_1044806222000_800202009010b,
     transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_1044806222000_800202009010d,
     transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_1044806222000_8002020090119,
     True.intro⟩

public theorem win_1000402819001_8000105740000 : Winning 25 0x1000402819001 0x8000105740000 :=
  nodePacked 30 1 false
    [(0xb736bbbab80a0eae, .force 14 13 (.force 46 62 (.force 42 38 (.fork 8 4 59)))),
    (0x8c0044000000150, .force 60 45 (.force 28 44 (.force 29 31 (.force 14 13 (.fork 46 62 63))))),
    (0x4000400000006000, .force 8 4 (.force 10 5 (.force 9 11 (.force 41 57 (.force 42 59 (.force 43 40 (.fork 3 6 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000402819001_8000145700000 : Winning 25 0x1000402819001 0x8000145700000 :=
  nodePacked 18 1 false
    [(0xfff2fffab80a0b9a, .force 14 13 (.force 2 50 (.fork 10 5 6))),
    (0x4000000006464, .force 3 33 (.force 19 17 (.force 31 27 (.fork 63 43 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100040420a00a_a022200024001 : Winning 25 0x100040420a00a 0xa022200024001 :=
  nodePacked 45 2 false
    [(0xcdd4ddd90bd01ff4, .force 31 16 (.force 29 61 (.fork 30 28 60))),
    (0x800d0000, .force 9 5 (.force 29 61 (.force 60 30 (.force 56 52 (.force 12 6 (.force 46 63 (.fork 44 28 47))))))),
    (0x3220000070000000, .force 11 7 (.force 31 16 (.force 47 63 (.force 9 5 (.force 10 8 (.force 42 58 (.fork 46 38 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000404409003_4002000340424 : Winning 25 0x1000404409003 0x4002000340424 :=
  nodePacked 53 3 false
    [(0xffd0ffd0ea882b98, .force 17 51 (.force 32 16 (.fork 33 35 49))),
    (0x8000001000040, .force 14 13 (.force 4 8 (.force 63 58 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62))))))),
    (0x2000b10030000, .force 63 58 (.force 24 36 (.force 46 29 (.force 25 27 (.fork 38 42 51)))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1006014c00801_1000100111808c,
     True.intro⟩

public theorem win_1000404409003_4002000344404 : Winning 25 0x1000404409003 0x4002000344404 :=
  nodePacked 6 3 false
    [(0xbb92ff9bf9892b98, .force 38 54 (.fork 51 17 25)),
    (0x4448004002020000, .force 4 8 (.force 9 3 (.fork 5 7 13)))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000404409043_4002000344424,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000404409043_24002000344404,
     True.intro⟩

public theorem win_1000404409003_24002000340404 : Winning 25 0x1000404409003 0x24002000340404 :=
  nodePacked 5 3 false
    [(0xffdaffdbfb8b0998, .fork 13 9 14),
    (0x40, .force 14 13 (.force 17 51 (.force 32 16 (.fork 33 35 49)))),
    (0x2200, .force 17 51 (.force 32 16 (.fork 33 35 49)))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000404409023_24002000344404,
     True.intro⟩

public theorem win_1000406404802_400400004802d : Winning 25 0x1000406404802 0x400400004802d :=
  nodePacked 10 4 false
    [(0xf3fafbbbf9bb2090, .force 8 9 (.fork 42 58 59)),
    (0xc00040000001340, .force 19 28 (.force 41 56 (.force 21 61 (.force 23 20 (.fork 27 24 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000406404802_400400004840d : Winning 25 0x1000406404802 0x400400004840d :=
  nodePacked 5 4 false
    [(0xfcfafdbbf9bb11d0, .force 9 13 (.fork 41 56 57)),
    (0x200000000002200, .force 19 28 (.force 27 24 (.force 41 56 (.force 21 61 (.fork 23 20 31))))),
    (0x100020000000000, .force 19 28 (.force 27 24 (.force 31 23 (.force 13 9 (.force 37 49 (.fork 21 16 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000406484002_400601004000d : Winning 25 0x1000406484002 0x400601004000d :=
  nodePacked 42 4 false
    [(0xa2baf00be0a3b0f0, .force 10 58 (.force 24 27 (.force 8 59 (.force 56 40 (.fork 11 9 41))))),
    (0x5940020000000b00, .force 58 10 (.force 27 24 (.force 31 23 (.force 63 53 (.force 15 47 (.force 12 13 (.force 29 46 (.fork 21 16 17)))))))),
    (0x400, .force 27 24 (.force 59 8 (.force 11 43 (.force 56 41 (.force 58 57 (.force 31 23 (.force 63 53 (.force 51 55 (.fork 15 39 47))))))))),
    (0x90009100000, .force 58 10 (.force 59 8 (.force 56 57 (.force 60 52 (.force 63 53 (.force 61 62 (.fork 41 11 21)))))))]
    [36, 39, 58] (by decide +kernel)
    ⟨transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_1000441281009_8088001004470000,
     transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_1000441281009_8808001004470000,
     moveForcesPacked 27 24 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_1000441281109_8008001004470012),
     True.intro⟩

public theorem win_1000406c08008_10080020400e0001 : Winning 25 0x1000406c08008 0x10080020400e0001 :=
  nodePacked 16 1 false
    [(0xedb6fedb39007ff6, .fork 21 20 31),
    (0x200000, .force 11 7 (.force 27 24 (.fork 43 59 63))),
    (0x10080000000, .force 20 21 (.fork 24 27 28))]
    [20, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000406c18008_10080020401e0001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000406c18008_10480020400e0001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000406c18008_12080020400e0001,
     True.intro⟩

public theorem win_1000406c08008_10080020401a0001 : Winning 25 0x1000406c08008 0x10080020401a0001 :=
  nodePacked 40 1 false
    [(0xe8862e0200000006, .force 11 7 (.force 24 27 (.force 8 56 (.force 9 10 (.fork 12 6 36))))),
    (0x530d0d9b9217ff0, .force 18 33 (.force 2 50 (.force 43 63 (.fork 42 41 62))))]
    [18, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1010406c08008_10080020401e0001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1010406c08008_10480020401a0001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1010406c08008_12080020401a0001,
     True.intro⟩

public theorem win_1000406c08008_10480020400a0001 : Winning 25 0x1000406c08008 0x10480020400a0001 :=
  nodePacked 57 1 false
    [(0x102020200000a82, .force 63 43 (.force 31 47 (.fork 21 16 20))),
    (0xecb4fcd9b9217574, .force 18 33 (.force 41 9 (.fork 11 7 56))),
    (0x10000000000, .force 20 21 (.force 11 7 (.fork 41 9 56)))]
    [18, 20] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_1016000229040_1008009404100011,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_1016000229040_1048008404100011,
     True.intro⟩

public theorem win_1000406c08008_12080020400a0001 : Winning 25 0x1000406c08008 0x12080020400a0001 :=
  nodePacked 54 1 false
    [(0x6234200004046, .force 20 21 (.force 11 7 (.force 27 24 (.fork 43 59 63)))),
    (0xedb0dc99b9213fb0, .force 18 33 (.force 50 2 (.fork 38 6 14)))]
    [18, 20] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1006020308201_8020400004001078,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1006020308201_8020400004801058,
     True.intro⟩

public theorem win_1000408403009_400000704c004 : Winning 25 0x1000408403009 0x400000704c004 :=
  nodePacked 38 1 false
    [(0xffbaffbbf0bb0db2, .fork 6 9 54),
    (0x40000000000200, .force 41 60 (.force 35 44 (.fork 51 17 19)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004408403009_400000704c044,
     True.intro⟩

public theorem win_1000408403009_4004007048004 : Winning 25 0x1000408403009 0x4004007048004 :=
  nodePacked 14 1 false
    [(0xfff2ffb060800ff2, .force 32 16 (.force 35 33 (.fork 51 17 19))),
    (0x8000b901b0000, .force 4 8 (.force 6 9 (.force 7 5 (.force 52 37 (.fork 60 41 56))))),
    (0x200000, .force 9 6 (.force 1 5 (.force 17 51 (.force 33 49 (.fork 32 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000422400109_8088444000001040 : Winning 25 0x1000422400109 0x8088444000001040 :=
  nodePacked 59 1 false
    [(0x7776bbb0dd9aeea6, .force 32 16 (.fork 33 18 35)),
    (0xb00050010, .force 21 17 (.force 1 2 (.fork 41 60 61)))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym53 (by decide +kernel) (by decide +kernel) win_1000816200248_1148124000401000,
     True.intro⟩

public theorem win_1000422400109_8808444000001040 : Winning 25 0x1000422400109 0x8808444000001040 :=
  nodePacked 55 1 false
    [(0x4000200040006, .force 21 17 (.force 20 23 (.fork 60 40 41))),
    (0x7772bbb9ddbbeeb0, .force 18 33 (.fork 2 1 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000422648000_80a80000c0020001 : Winning 25 0x1000422648000 0x80a80000c0020001 :=
  nodePacked 59 1 false
    [(0x3702fbfb1d997efa, .force 2 50 (.fork 42 8 62)),
    (0x4004040000000104, .force 3 33 (.force 7 11 (.fork 37 26 52)))]
    [52, 54] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_1015000e08002_100400800014008d,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_1015000e08002_100000840014008d,
     True.intro⟩

public theorem win_1000422648000_88280000c0020001 : Winning 25 0x1000422648000 0x88280000c0020001 :=
  nodePacked 55 1 false
    [(0x7746ff5b19097f7e, .force 37 26 (.force 7 52 (.fork 23 20 39))),
    (0x1000a004900080, .force 38 4 (.force 2 50 (.fork 42 46 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000426409000_1008002018120001 : Winning 25 0x1000426409000 0x1008002018120001 :=
  nodePacked 40 1 false
    [(0x426ba0bc0ad6eee, .force 24 36 (.force 8 56 (.force 46 63 (.fork 42 38 59)))),
    (0xe99044d000000110, .force 14 13 (.force 18 30 (.force 2 50 (.force 6 10 (.fork 3 9 33)))))]
    [24, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1010406c08008_10080020401e0001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1010406c08008_12080020401a0001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1010406c08008_10480020401a0001,
     True.intro⟩

public theorem win_1000426409000_1008012018020001 : Winning 25 0x1000426409000 0x1008012018020001 :=
  nodePacked 20 1 false
    [(0xedb2fe9b81a90ffa, .force 14 13 (.force 18 30 (.fork 50 2 38))),
    (0x4004040046004, .force 63 46 (.force 21 23 (.fork 31 16 47)))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000426509000_1048012018020001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000426509000_1208012018020001,
     True.intro⟩

public theorem win_1000426409000_1048002018020001 : Winning 25 0x1000426409000 0x1048002018020001 :=
  nodePacked 57 1 false
    [(0xedb6dcd981a96db6, .force 9 41 (.force 18 30 (.fork 3 6 33))),
    (0x220240040248, .force 14 13 (.force 38 50 (.fork 46 42 63)))]
    [20, 40] (by decide +kernel)
    ⟨transportedSparse sym125 (by decide +kernel) (by decide +kernel) win_1040812205001_8104124005000010,
     transportedSparse sym125 (by decide +kernel) (by decide +kernel) win_1040812205001_8004124005000810,
     True.intro⟩

public theorem win_1000426409000_1208002018020001 : Winning 25 0x1000426409000 0x1208002018020001 :=
  nodePacked 54 1 false
    [(0xedb2fe9bc1ad0fbe, .force 14 13 (.fork 38 6 50)),
    (0x4004000006040, .force 36 24 (.force 63 46 (.force 53 58 (.force 52 55 (.force 20 4 (.force 21 23 (.fork 31 16 47)))))))]
    [20, 40] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1040424c08001_840048200000104c,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1040424c08001_840048200000120c,
     True.intro⟩

public theorem win_1000441201009_8008001004470000 : Winning 25 0x1000441201009 0x8008001004470000 :=
  nodePacked 19 1 false
    [(0x4, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 1 13 (.force 40 56 (.force 41 61 (.force 25 57 (.fork 42 43 59))))))))),
    (0x10000000000990, .force 1 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 15 10 60))))))),
    (0x200220000c660, .force 1 2 (.force 8 4 (.force 40 56 (.force 41 61 (.force 42 43 (.force 38 46 (.force 44 35 (.fork 60 20 28)))))))),
    (0x7764ffc9ba902000, .force 2 1 (.force 4 8 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [1, 55, 59] (by decide +kernel)
    ⟨moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000441281109_8008001004470012),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000441281009_8088001004470000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000441281009_8808001004470000,
     True.intro⟩

public theorem win_1000441201009_80080010044d0000 : Winning 25 0x1000441201009 0x80080010044d0000 :=
  nodePacked 17 1 false
    [(0x2240024000000246, .force 29 25 (.force 28 31 (.force 8 4 (.force 60 44 (.fork 40 20 56))))),
    (0x4536fdab9890edb0, .force 25 29 (.force 9 6 (.force 41 57 (.fork 1 2 61)))),
    (0x1000000020000000, .force 2 1 (.force 4 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [25, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000441221009_80080010064d0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000441221009_80880010044d0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000441221009_88080010044d0000,
     True.intro⟩

public theorem win_1000441201009_8088001004450000 : Winning 25 0x1000441201009 0x8088001004450000 :=
  nodePacked 59 1 false
    [(0x6, .force 8 4 (.force 56 40 (.force 9 6 (.force 57 58 (.fork 25 41 42))))),
    (0x110, .force 1 2 (.force 41 61 (.force 9 6 (.force 25 57 (.force 17 29 (.force 49 33 (.fork 13 5 37))))))),
    (0x400400000e6e0, .force 8 4 (.force 42 25 (.force 40 56 (.force 41 43 (.fork 1 2 61))))),
    (0x7772ffabba900800, .force 6 9 (.force 2 1 (.force 10 14 (.force 4 8 (.fork 5 7 15)))))]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_1026808202004_210020700000b,
     transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_1026808202004_10020702000b,
     True.intro⟩

public theorem win_1000441201009_8808001004450000 : Winning 25 0x1000441201009 0x8808001004450000 :=
  nodePacked 55 1 false
    [(0x7776ffabba90eee6, .fork 4 8 38),
    (0x10, .force 1 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 15 10 60))))))),
    (0x100, .force 6 9 (.force 2 1 (.force 4 38 (.force 5 7 (.fork 10 14 15))))),
    (0x4000000000, .force 6 9 (.force 2 1 (.force 4 8 (.force 5 7 (.fork 10 14 15)))))]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_1026801202004_210020e00000b,
     transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_1026801202004_10020e02000b,
     True.intro⟩

public theorem win_1000800201c09_108070004010020 : Winning 25 0x1000800201c09 0x108070004010020 :=
  nodePacked 43 1 false
    [(0xfef6f0f7fbdee0c6, .fork 8 4 9),
    (0x310, .force 24 36 (.force 23 63 (.force 7 15 (.fork 39 47 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000800201c09_1080e0004010020 : Winning 25 0x1000800201c09 0x1080e0004010020 :=
  nodePacked 40 1 false
    [(0xfef6f0f7fbdee0c6, .fork 8 4 9),
    (0x310, .force 33 18 (.force 32 34 (.fork 36 24 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000802001489_8024104000b00 : Winning 25 0x1000802001489 0x8024104000b00 :=
  nodePacked 56 1 false
    [(0x2000000000602006, .force 36 24 (.force 52 60 (.force 4 20 (.fork 5 6 15)))),
    (0xdeb2fdb6f99f0010, .force 2 1 (.force 14 6 (.fork 15 5 13))),
    (0x40000000008060, .force 1 2 (.force 33 18 (.force 49 17 (.force 37 13 (.fork 52 22 60)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_1000814021089_20020024d8010,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_1000814021089_20024da010,
     True.intro⟩

public theorem win_1000802001489_108024100000b00 : Winning 25 0x1000802001489 0x108024100000b00 :=
  nodePacked 26 1 false
    [(0xfef6fda6f0ffe076, .fork 24 27 36),
    (0x1008000000, .fork 15 5 37)]
    [24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000806001489_108024101000b00,
     True.intro⟩

public theorem win_1000802428201_80000042d1008 : Winning 25 0x1000802428201 0x80000042d1008 :=
  nodePacked 31 1 false
    [(0x2122002200002822, .force 41 57 (.force 47 63 (.force 43 39 (.force 40 42 (.force 60 20 (.force 45 30 (.fork 44 38 46))))))),
    (0x58d459d5799041d4, .force 5 10 (.force 1 13 (.force 49 33 (.force 57 41 (.force 63 47 (.fork 53 58 61)))))),
    (0x400000000000400, .force 47 63 (.force 43 39 (.force 41 57 (.force 42 40 (.force 44 38 (.force 37 32 (.fork 45 33 46))))))),
    (0x40000000000, .force 63 47 (.force 5 10 (.force 58 53 (.force 13 1 (.force 37 49 (.force 52 7 (.force 60 56 (.force 45 30 (.fork 61 29 62))))))))),
    (0x8000a00000000000, .force 41 57 (.force 38 44 (.force 5 10 (.force 13 1 (.force 37 49 (.force 7 52 (.fork 6 4 54))))))),
    (0x200000000000000, .force 63 47 (.force 5 10 (.force 13 1 (.force 37 49 (.force 52 7 (.force 60 56 (.force 45 30 (.fork 61 29 62))))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000882428201_80200042d1008,
     True.intro⟩

public theorem win_1000804501003_80000130d0008 : Winning 25 0x1000804501003 0x80000130d0008 :=
  nodePacked 17 2 false
    [(0xfff6ffd7e8a009d4, .force 15 37 (.force 13 14 (.fork 5 9 10))),
    (0x200000e620, .force 4 8 (.force 52 36 (.fork 60 40 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000806001089_20104d8010 : Winning 25 0x1000806001089 0x20104d8010 :=
  nodePacked 17 1 false
    [(0xfffeffc7e0b06f66, .fork 24 27 36),
    (0x1008000000, .fork 51 34 38)]
    [24] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_1000806001489_108024101000b00,
     True.intro⟩

public theorem win_1000806421001_80200012c000a : Winning 25 0x1000806421001 0x80200012c000a :=
  nodePacked 61 2 false
    [(0x57f6795660806664, .force 32 16 (.force 37 15 (.force 42 47 (.fork 8 4 59)))),
    (0x8800848198110990, .force 15 37 (.force 14 13 (.force 38 50 (.force 6 54 (.fork 10 2 5))))),
    (0x2000008000, .force 8 4 (.force 42 59 (.force 62 2 (.force 63 60 (.fork 58 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000806421001_20080200012c0008 : Winning 25 0x1000806421001 0x20080200012c0008 :=
  nodePacked 1 2 false
    [(0xdff4fdf0e880eff4, .force 32 16 (.fork 33 34 49)),
    (0x2000710110000, .force 8 4 (.force 42 59 (.force 10 58 (.fork 15 5 37))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000808409003_8080080b80008 : Winning 25 0x1000808409003 0x8080080b80008 :=
  nodePacked 63 2 false
    [(0x7ff6f7f6770609d4, .force 16 32 (.force 5 10 (.fork 13 9 14))),
    (0x100016620, .force 26 37 (.force 53 58 (.fork 24 25 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000808409003_8008000080b80008 : Winning 25 0x1000808409003 0x8008000080b80008 :=
  nodePacked 43 2 false
    [(0x7756f7c770076fd4, .force 26 37 (.fork 24 25 36)),
    (0x80000000000020, .force 59 11 (.force 24 36 (.fork 26 25 37))),
    (0x20003007000000, .force 16 32 (.force 5 10 (.fork 13 9 14)))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1028000889005_80888d0800000008,
     True.intro⟩

public theorem win_1000816421000_10480200000d0008 : Winning 25 0x1000816421000 0x10480200000d0008 :=
  nodePacked 57 0 false
    [(0xedb6fde7e0b0eff7, .fork 24 27 36),
    (0x1009000000, .force 29 21 (.force 63 46 (.force 31 30 (.fork 15 37 47))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
