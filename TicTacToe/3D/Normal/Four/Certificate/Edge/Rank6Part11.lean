module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_10040c009_42002002084 : Winning 27 0x10040c009 0x42002002084 :=
  nodePacked 49 1 false
    [(0x8000c000a0002, .force 48 16 (.force 18 33 (.force 30 26 (.fork 60 41 45)))),
    (0xf7f4fbd0fdb01e70, .force 48 16 (.force 33 18 (.force 34 35 (.fork 17 1 51)))),
    (0x1000200050000, .force 60 41 (.force 45 30 (.force 40 20 (.force 44 36 (.force 47 46 (.force 63 31 (.force 61 62 (.force 43 23 (.force 39 35 (.force 57 53 (.fork 51 27 54)))))))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_224a200001_1208200000028020,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_224a200001_1048200000028020,
     True.intro⟩

public theorem win_10040c009_842004000480 : Winning 27 0x10040c009 0x842004000480 :=
  nodePacked 58 1 false
    [(0xeafd48cce9af0376, .force 60 41 (.force 40 20 (.force 12 13 (.fork 44 28 36)))),
    (0x1100331012103800, .force 48 16 (.force 33 18 (.force 34 35 (.force 1 2 (.fork 17 49 51))))),
    (0x2000200000000, .force 60 41 (.force 45 30 (.force 40 20 (.force 44 36 (.fork 12 13 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10040c009_400842000000480 : Winning 27 0x10040c009 0x400842000000480 :=
  nodePacked 26 1 false
    [(0xfbfe7bdcbbba3b76, .force 18 30 (.fork 48 16 33)),
    (0x1000240050000, .force 12 13 (.force 38 50 (.fork 6 9 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10040c009_800042002000084 : Winning 27 0x10040c009 0x800042002000084 :=
  nodePacked 8 1 false
    [(0xf7fdfbdefdbf0e62, .fork 12 4 13),
    (0x1010, .force 48 16 (.force 60 41 (.force 40 20 (.fork 56 24 52)))),
    (0x2000000000000, .force 13 12 (.force 48 16 (.force 60 41 (.force 56 52 (.fork 40 20 24)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10040c109_800042002002084,
     True.intro⟩

public theorem win_100421009_404000d0004 : Winning 27 0x100421009 0x404000d0004 :=
  nodePacked 50 1 false
    [(0xeffba8aaeea0eff2, .force 60 41 (.force 40 20 (.fork 44 28 36))),
    (0x1000131011100000, .force 4 8 (.force 6 9 (.force 38 54 (.force 21 55 (.fork 25 29 51)))))]
    [38, 46] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2028610008_80000000808e8000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2028610008_80008000808e0000,
     True.intro⟩

public theorem win_100428009_404000d0004 : Winning 27 0x100428009 0x404000d0004 :=
  nodePacked 50 1 false
    [(0x1010020000000002, .force 7 11 (.force 5 10 (.force 6 4 (.force 38 54 (.force 26 14 (.force 48 37 (.force 51 49 (.fork 12 9 25)))))))),
    (0xeee09998fbb07770, .force 41 60 (.force 7 11 (.force 37 52 (.force 33 45 (.force 49 1 (.fork 48 26 51)))))),
    (0x800, .force 5 10 (.force 60 41 (.force 30 45 (.force 40 20 (.force 44 36 (.force 28 12 (.force 29 31 (.force 21 25 (.force 37 53 (.force 52 7 (.fork 48 26 56))))))))))),
    (0x10b202204000000, .force 10 5 (.force 60 41 (.force 40 20 (.force 44 36 (.force 11 7 (.force 8 9 (.fork 12 4 28)))))))]
    [7, 38, 46] (by decide +kernel)
    ⟨transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_201a240001_80000011b0020,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_201a240001_80000011b0008,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_201a240001_80008011b0000,
     True.intro⟩

public theorem win_100428048_b000400010001 : Winning 27 0x100428048 0xb000400010001 :=
  nodePacked 50 1 false
    [(0xedb0ffbafbbc0db6, .force 38 54 (.force 12 9 (.fork 14 13 26))),
    (0x200000004007200, .force 7 11 (.force 37 52 (.force 42 47 (.force 62 2 (.fork 54 38 58))))),
    (0x1040004000000000, .force 12 9 (.force 14 13 (.force 2 10 (.force 42 62 (.force 37 47 (.fork 7 11 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100428048_d000400010001 : Winning 27 0x100428048 0xd000400010001 :=
  nodePacked 49 1 false
    [(0x200000882, .force 12 9 (.force 13 14 (.force 25 37 (.force 28 19 (.fork 60 41 44))))),
    (0x3330, .force 7 11 (.force 37 52 (.force 33 1 (.fork 41 45 60)))),
    (0xfff0fff8ffb84400, .force 7 11 (.force 5 4 (.force 1 33 (.fork 9 12 13))))]
    [2, 18] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2048280011_17540000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2048280011_17450000,
     True.intro⟩

public theorem win_100441009_4044400010004 : Winning 27 0x100441009 0x4044400010004 :=
  nodePacked 46 1 false
    [(0xeffba0aaeaaaaff2, .force 60 41 (.force 44 28 (.fork 40 20 36))),
    (0x10001b1011104000, .force 26 30 (.force 6 9 (.force 4 8 (.force 48 33 (.force 7 5 (.fork 15 11 37))))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_200062a004_2000122b,
     True.intro⟩

public theorem win_100441009_4440400010004 : Winning 27 0x100441009 0x4440400010004 :=
  nodePacked 38 1 false
    [(0xffbbbbbaffbaedb2, .fork 6 9 54),
    (0x40000000000240, .force 60 41 (.force 40 20 (.fork 44 28 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100441009_1000000e40008000 : Winning 27 0x100441009 0x1000000e40008000 :=
  nodePacked 45 1 false
    [(0x2002012020002, .force 4 8 (.force 6 9 (.force 38 54 (.force 21 55 (.force 23 20 (.fork 63 42 43)))))),
    (0xeca4df90a9b06db4, .force 6 9 (.force 16 48 (.force 19 17 (.force 38 54 (.fork 25 28 51))))),
    (0x359004004090240, .force 2 1 (.force 42 62 (.force 63 21 (.force 46 29 (.fork 47 37 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100484009_1040004000444 : Winning 27 0x100484009 0x1040004000444 :=
  nodePacked 58 1 false
    [(0xeaeee8cee8a723a2, .force 60 41 (.force 40 20 (.force 44 36 (.fork 28 12 25)))),
    (0x110101001001810, .force 51 35 (.force 17 34 (.force 25 28 (.force 21 29 (.force 20 23 (.fork 60 40 41)))))),
    (0x1000000000100000, .force 51 35 (.force 34 17 (.force 25 28 (.force 12 38 (.force 15 13 (.force 27 39 (.force 11 7 (.force 43 59 (.fork 23 31 63))))))))),
    (0x2000000, .force 60 41 (.force 40 20 (.force 44 36 (.force 12 28 (.force 51 35 (.force 57 54 (.force 56 59 (.fork 8 4 24)))))))),
    (0x10000000, .force 60 41 (.force 51 35 (.force 54 57 (.force 62 50 (.force 30 46 (.force 63 61 (.force 15 45 (.force 27 39 (.fork 31 23 47))))))))),
    (0x30000000000, .force 51 35 (.force 25 28 (.force 38 12 (.force 17 34 (.force 21 29 (.force 23 20 (.force 55 4 (.fork 63 43 59))))))))]
    [15, 37] (by decide +kernel)
    ⟨transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_5000c01402_4000020404d,
     transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_5000c01402_800000000020404d,
     True.intro⟩

public theorem win_100484009_401040000000444 : Winning 27 0x100484009 0x401040000000444 :=
  nodePacked 26 1 false
    [(0x7bd6fbf2bbb0bbb2, .force 18 30 (.force 17 16 (.fork 51 34 35))),
    (0x8000c40070000, .force 60 41 (.force 40 20 (.force 44 36 (.fork 28 12 25))))]
    [53, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104484009_421040000000444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104484009_8401040000000444,
     True.intro⟩

public theorem win_100488009_40400070004 : Winning 27 0x100488009 0x40400070004 :=
  nodePacked 50 1 false
    [(0xffe0bb92fbb07772, .force 7 11 (.force 37 52 (.force 51 35 (.fork 48 26 49)))),
    (0x1b002804000880, .force 28 25 (.force 60 41 (.force 40 20 (.fork 44 12 36))))]
    [38, 46] (by decide +kernel)
    ⟨transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_200a340001_80000110b0008,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_200a340001_80008110b0000,
     True.intro⟩

public theorem win_100488009_4040000070004 : Winning 27 0x100488009 0x4040000070004 :=
  nodePacked 34 1 false
    [(0xfff3fbf0ffb07ff2, .fork 35 33 51),
    (0x8000a00000000, .force 60 41 (.force 40 20 (.force 44 36 (.fork 28 12 25))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100498008_8000842080000001 : Winning 27 0x100498008 0x8000842080000001 :=
  nodePacked 21 1 false
    [(0x7fff7bde6c067ff6, .force 20 23 (.fork 28 24 25)),
    (0x13900000, .force 18 17 (.force 33 48 (.fork 35 34 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100600409_60004010804 : Winning 27 0x100600409 0x60004010804 :=
  nodePacked 56 1 false
    [(0xeeefe0eee00ee2e2, .force 20 23 (.force 40 60 (.force 8 24 (.force 4 12 (.fork 36 44 52))))),
    (0x11900010, .force 5 15 (.force 37 53 (.force 52 7 (.force 48 60 (.force 33 18 (.force 34 35 (.force 17 51 (.force 49 1 (.fork 25 13 29))))))))),
    (0x100010100a001100, .force 23 20 (.force 5 15 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0x10000000000000, .force 20 23 (.force 40 60 (.force 8 24 (.force 4 12 (.force 38 55 (.force 5 15 (.fork 6 7 54)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_6020019100_87202010,
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_6020019100_8e202010,
     True.intro⟩

public theorem win_100600409_70004010004 : Winning 27 0x100600409 0x70004010004 :=
  nodePacked 43 1 false
    [(0x7efff0fefb0ef3f2, .fork 23 20 63),
    (0x8000000000900000, .force 15 5 (.force 11 7 (.force 27 59 (.force 8 9 (.force 4 12 (.force 51 39 (.force 55 38 (.force 35 19 (.fork 34 17 33)))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_1402205001_446100002010,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_1402205001_c46000002010,
     True.intro⟩

public theorem win_100600409_e0004010004 : Winning 27 0x100600409 0xe0004010004 :=
  nodePacked 40 1 false
    [(0xeefff0fefb0ef3f2, .fork 20 23 60),
    (0x1000000000900000, .force 5 15 (.force 37 53 (.force 7 52 (.force 6 4 (.force 36 44 (.fork 38 39 54))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_502201401_444004014100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_502201401_4444004010100,
     True.intro⟩

public theorem win_100600409_100060004010004 : Winning 27 0x100600409 0x100060004010004 :=
  nodePacked 11 1 false
    [(0xfefff0fefb9e7352, .fork 15 5 7),
    (0x80a0, .force 8 9 (.force 4 12 (.force 20 23 (.force 36 52 (.fork 40 44 60)))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100600c09_100070004010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100600c09_1000e0004010004,
     True.intro⟩

public theorem win_100601009_40084010404 : Winning 27 0x100601009 0x40084010404 :=
  nodePacked 58 1 false
    [(0xebfff8fe7306abb2, .force 20 23 (.fork 60 40 41)),
    (0x1000030008984000, .force 6 9 (.force 38 54 (.fork 4 8 55)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_102a000204001_100100b022,
     True.intro⟩

public theorem win_100601009_400040084010004 : Winning 27 0x100601009 0x400040084010004 :=
  nodePacked 10 1 false
    [(0xfbfffbfe7b9ee0a2, .force 8 4 (.fork 9 6 11)),
    (0xb50, .force 20 23 (.fork 60 40 41))]
    [] (by decide +kernel)
    True.intro

public theorem win_100601009_8000004004014040 : Winning 27 0x100601009 0x8000004004014040 :=
  nodePacked 50 1 false
    [(0x6ffbfcbefb0eabb2, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900400, .force 2 1 (.force 34 18 (.force 35 33 (.fork 51 17 19))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2028600009_8048000828080,
     True.intro⟩

public theorem win_100601009_8004004004010040 : Winning 27 0x100601009 0x8004004004010040 :=
  nodePacked 14 1 false
    [(0x6ffbfcbefb0eafb6, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 15 13 (.force 5 10 (.force 37 53 (.fork 7 11 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10060800a_8021000002010001 : Winning 27 0x10060800a 0x8021000002010001 :=
  nodePacked 58 2 false
    [(0x4bdefdfefd9e7ff4, .fork 41 60 61),
    (0x3000020000000000, .force 7 11 (.force 20 23 (.force 52 37 (.force 4 36 (.force 6 5 (.fork 38 54 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10060800a_8401000002010001 : Winning 27 0x10060800a 0x8401000002010001 :=
  nodePacked 53 2 false
    [(0x4bdefdfefd9e7ff4, .fork 41 60 61),
    (0x3000020000000000, .force 7 11 (.fork 37 5 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_100618001_1842010100000 : Winning 27 0x100618001 0x1842010100000 :=
  nodePacked 3 1 false
    [(0xeffe59de2b8a7ff6, .force 26 31 (.force 30 18 (.fork 60 41 45))),
    (0x10002200c4040000, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100618001_1842010800000 : Winning 27 0x100618001 0x1842010800000 :=
  nodePacked 3 1 false
    [(0xeffe59de23127ff6, .force 26 31 (.force 30 18 (.fork 60 41 45))),
    (0x10002200cc0c0000, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100c28008_b000400010001 : Winning 27 0x100c28008 0xb000400010001 :=
  nodePacked 50 1 false
    [(0x66e073da773c7776, .force 7 11 (.force 37 52 (.force 63 43 (.fork 47 31 42)))),
    (0x910042000000880, .force 21 20 (.force 63 43 (.force 31 47 (.force 25 29 (.fork 19 27 28))))),
    (0x9000880088000000, .force 7 11 (.force 55 39 (.force 52 37 (.force 54 53 (.force 58 62 (.force 38 6 (.fork 21 4 20)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100c28008_d000400010001 : Winning 27 0x100c28008 0xd000400010001 :=
  nodePacked 49 1 false
    [(0x3000030211100002, .force 7 11 (.force 63 43 (.force 47 31 (.fork 37 42 52)))),
    (0xcff0fcf8ee087ff0, .force 21 20 (.force 1 33 (.fork 41 60 61))),
    (0x200000, .force 33 1 (.force 7 11 (.force 37 52 (.fork 41 45 60))))]
    [2, 18] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2048280003_17540000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2048280003_17450000,
     True.intro⟩

public theorem win_102083001_9000e00000008 : Winning 27 0x102083001 0x9000e00000008 :=
  nodePacked 18 1 false
    [(0x77707bd0fdf3cee6, .force 8 4 (.force 42 59 (.fork 37 47 49))),
    (0x8880842000000110, .force 28 22 (.force 60 44 (.force 20 40 (.fork 16 17 24)))),
    (0x4000000000000, .force 49 37 (.force 8 4 (.force 17 16 (.force 21 29 (.fork 42 59 63)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c3001_b000e00000008,
     True.intro⟩

public theorem win_1022a1000_9001020010001 : Winning 27 0x1022a1000 0x9001020010001 :=
  nodePacked 49 1 false
    [(0x20002020000000a, .force 37 13 (.force 5 53 (.force 22 28 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))))),
    (0xddd4fdccddd0cfd4, .force 1 33 (.force 61 41 (.force 37 13 (.fork 53 5 57)))),
    (0x20002000000020, .force 1 33 (.force 41 61 (.force 9 57 (.force 3 6 (.fork 22 28 60))))),
    (0x2000, .force 1 33 (.force 61 41 (.force 53 57 (.force 37 5 (.force 22 28 (.force 52 7 (.force 54 55 (.force 6 38 (.force 3 9 (.force 42 47 (.force 62 2 (.force 63 60 (.fork 23 20 43))))))))))))),
    (0x2000000000040000, .force 28 22 (.force 44 60 (.force 33 1 (.force 35 34 (.force 41 38 (.fork 37 13 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102600021_842000000444 : Winning 27 0x102600021 0x842000000444 :=
  nodePacked 14 1 false
    [(0xfbfe7bdec9903b9a, .force 16 48 (.force 17 29 (.fork 19 18 28))),
    (0x10000300f8000, .force 20 23 (.force 60 40 (.force 41 3 (.force 9 57 (.fork 1 13 61)))))]
    [26, 58] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102600821_842004000700,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102600821_400842000000700,
     True.intro⟩

public theorem win_102600022_21000000012009 : Winning 27 0x102600022 0x21000000012009 :=
  nodePacked 37 2 false
    [(0x59d0dddcdd98dfd4, .force 17 29 (.force 33 49 (.fork 41 45 61))),
    (0x220e220020020000, .force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))]
    [18, 33, 58, 63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002620102_2000020001059,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002620102_2000020001219,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002620102_2400020001019,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002620102_8002000020001019,
     True.intro⟩

public theorem win_102600022_21000000050009 : Winning 27 0x102600022 0x21000000050009 :=
  nodePacked 33 2 false
    [(0x7bdcfffcdd98ffd4, .fork 17 29 49),
    (0x2000020020000, .force 19 28 (.force 9 13 (.fork 41 57 61)))]
    [58, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_302600022_421000000050009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_302600022_8021000000050009,
     True.intro⟩

public theorem win_102600022_21000200010009 : Winning 27 0x102600022 0x21000200010009 :=
  nodePacked 18 2 false
    [(0x59defdfcfd9addd4, .force 9 13 (.fork 41 57 61)),
    (0x2200020000002200, .force 28 19 (.force 29 17 (.fork 30 26 31)))]
    [58, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102640022_421000200010009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102640022_8021000200010009,
     True.intro⟩

public theorem win_102600022_421000000010009 : Winning 27 0x102600022 0x421000000010009 :=
  nodePacked 63 2 false
    [(0x59defdfcfd9addd4, .force 9 13 (.fork 41 57 61)),
    (0x2200, .force 28 19 (.force 61 41 (.force 60 62 (.force 12 44 (.fork 29 17 46))))),
    (0x2200020000000000, .force 13 9 (.force 17 29 (.fork 49 33 37)))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_10260800000a0_8420880000008008,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_10260800000a0_8420800000808008,
     True.intro⟩

public theorem win_102600022_8021000000010009 : Winning 27 0x102600022 0x8021000000010009 :=
  nodePacked 58 2 false
    [(0x59def5fcfd1addd4, .force 9 13 (.fork 41 57 61)),
    (0x200, .force 23 20 (.force 61 41 (.force 29 17 (.force 13 45 (.force 37 49 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))))),
    (0x2000, .force 41 61 (.force 57 9 (.force 59 56 (.force 42 8 (.force 37 47 (.force 62 2 (.force 54 50 (.force 6 38 (.fork 7 4 52))))))))),
    (0x22000a0000000000, .force 23 20 (.force 17 29 (.force 13 9 (.fork 49 33 37))))]
    [18, 23, 33] (by decide +kernel)
    ⟨transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_14004c00082_100000000010840d,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_14004c00082_100000004010800d,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_14004c00082_100000000010802d,
     True.intro⟩

public theorem win_102600028_1002000018005 : Winning 27 0x102600028 0x1002000018005 :=
  nodePacked 26 1 false
    [(0xe310230040102202, .force 24 27 (.force 19 28 (.force 51 35 (.force 38 12 (.force 14 50 (.force 4 55 (.fork 6 7 54))))))),
    (0xceedcdeb98e5dd0, .force 41 60 (.force 1 61 (.fork 9 13 57))),
    (0x1000000000000000, .force 17 29 (.force 19 28 (.force 51 35 (.force 12 38 (.force 9 6 (.force 1 13 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102600028_1002000058001 : Winning 27 0x102600028 0x1002000058001 :=
  nodePacked 26 1 false
    [(0x20000102202, .force 19 28 (.force 24 27 (.force 51 35 (.force 38 12 (.force 14 50 (.force 4 55 (.fork 6 7 54))))))),
    (0xceedcde99885dd4, .force 17 29 (.force 41 60 (.force 1 61 (.fork 9 13 57)))),
    (0xe110210060020000, .force 19 28 (.force 51 35 (.force 12 38 (.force 9 6 (.force 1 13 (.fork 41 57 60)))))),
    (0x200000000000000, .force 19 28 (.force 51 35 (.force 12 38 (.force 9 6 (.force 1 13 (.fork 41 60 61)))))),
    (0x1000000000000000, .force 19 28 (.force 51 35 (.force 12 38 (.force 9 6 (.force 1 13 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102600028_1002004010005 : Winning 27 0x102600028 0x1002004010005 :=
  nodePacked 15 1 false
    [(0xfeb6fd9ef99e6402, .force 7 11 (.force 6 4 (.force 38 54 (.fork 12 9 51)))),
    (0x148024000001bd0, .force 23 20 (.force 63 43 (.force 31 47 (.fork 19 27 28))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102600028_1002004050001 : Winning 27 0x102600028 0x1002004050001 :=
  nodePacked 15 1 false
    [(0xf310030000022202, .force 19 28 (.force 51 35 (.force 27 39 (.fork 23 20 31)))),
    (0xceefcdef9805dd4, .force 41 60 (.force 1 61 (.fork 9 13 57))),
    (0x180000, .force 17 29 (.force 7 11 (.force 6 4 (.force 38 54 (.fork 12 9 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102600028_421000000010003 : Winning 27 0x102600028 0x421000000010003 :=
  nodePacked 63 2 false
    [(0x7bdef7fefd0effd4, .fork 23 20 43),
    (0x80000900000, .force 28 19 (.force 60 41 (.force 12 44 (.fork 29 17 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102600028_421000000010005 : Winning 27 0x102600028 0x421000000010005 :=
  nodePacked 63 1 false
    [(0x7bdef7fefd0effd2, .fork 23 20 43),
    (0x80000900000, .force 29 17 (.force 12 46 (.force 6 9 (.fork 38 51 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102600028_421000000050001 : Winning 27 0x102600028 0x421000000050001 :=
  nodePacked 63 1 false
    [(0x7bdef7fedd08ffd6, .force 17 29 (.fork 23 20 43)),
    (0x20020000, .force 19 28 (.fork 23 20 43)),
    (0x80000900000, .force 17 29 (.force 28 19 (.force 60 41 (.force 12 44 (.force 6 9 (.fork 38 51 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102600028_421000000810001 : Winning 27 0x102600028 0x421000000810001 :=
  nodePacked 63 1 false
    [(0x3312030000102202, .force 29 17 (.force 12 46 (.force 51 38 (.fork 19 28 35)))),
    (0x48ccfcfefd0eddd4, .force 41 60 (.force 1 61 (.fork 9 13 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_102600028_8021000000010003 : Winning 27 0x102600028 0x8021000000010003 :=
  nodePacked 58 2 false
    [(0x6b06afa6cc86ef04, .force 19 28 (.force 51 35 (.force 38 12 (.force 4 55 (.fork 6 7 54))))),
    (0x40000000d0, .force 17 29 (.force 19 28 (.force 35 51 (.force 33 34 (.force 41 60 (.force 37 45 (.force 57 9 (.force 42 47 (.fork 59 8 56))))))))),
    (0x100810081000, .force 41 60 (.force 57 9 (.force 56 59 (.force 11 26 (.force 7 15 (.force 37 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))))))),
    (0x90401021100000, .force 28 19 (.force 60 41 (.force 12 44 (.force 6 9 (.force 4 7 (.fork 38 51 54)))))),
    (0x8000000000000, .force 28 19 (.force 60 41 (.force 12 44 (.force 6 9 (.force 4 7 (.fork 38 54 55)))))),
    (0x40000000000000, .force 28 19 (.force 60 41 (.force 12 44 (.force 6 9 (.force 4 7 (.fork 38 51 55)))))),
    (0x1000000000000000, .force 17 29 (.force 19 28 (.force 51 35 (.force 12 38 (.force 6 9 (.force 7 4 (.force 15 11 (.force 39 27 (.fork 23 20 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102600028_8021000000010005 : Winning 27 0x102600028 0x8021000000010005 :=
  nodePacked 58 1 false
    [(0x6312010000102002, .force 17 29 (.force 60 41 (.force 28 19 (.force 12 44 (.force 6 9 (.force 4 7 (.fork 38 51 54))))))),
    (0x884fcfefd8eddd0, .force 41 60 (.force 9 57 (.fork 1 13 61))),
    (0x1000020000000200, .force 17 29 (.force 19 28 (.force 35 51 (.force 33 34 (.force 49 1 (.force 20 23 (.force 37 13 (.force 52 7 (.force 36 4 (.force 39 38 (.fork 47 42 43))))))))))),
    (0x8000000000000, .force 17 29 (.force 60 41 (.force 28 19 (.force 12 44 (.force 6 9 (.force 4 7 (.fork 38 54 55))))))),
    (0x40000000000000, .force 17 29 (.force 60 41 (.force 28 19 (.force 12 44 (.force 6 9 (.force 4 7 (.fork 38 51 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102600028_8021000000050001 : Winning 27 0x102600028 0x8021000000050001 :=
  nodePacked 58 1 false
    [(0x6302030000022202, .force 19 28 (.force 51 35 (.force 38 12 (.force 4 55 (.fork 6 7 54))))),
    (0x884fcfefd80ddd4, .force 41 60 (.force 9 57 (.fork 1 13 61))),
    (0x80000, .force 17 29 (.force 41 60 (.force 9 57 (.fork 1 13 61)))),
    (0x10000000100000, .force 17 29 (.force 60 41 (.force 28 19 (.force 12 44 (.force 6 9 (.force 4 7 (.fork 38 51 54))))))),
    (0x8000000000000, .force 17 29 (.force 60 41 (.force 28 19 (.force 12 44 (.force 6 9 (.force 4 7 (.fork 38 54 55))))))),
    (0x40000000000000, .force 17 29 (.force 60 41 (.force 28 19 (.force 12 44 (.force 6 9 (.force 4 7 (.fork 38 51 55))))))),
    (0x1000000000000000, .force 17 29 (.force 19 28 (.force 51 35 (.force 12 38 (.force 9 6 (.force 1 13 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102600028_8021000000810001 : Winning 27 0x102600028 0x8021000000810001 :=
  nodePacked 58 1 false
    [(0x6302030000002202, .force 19 28 (.force 51 35 (.force 38 12 (.force 4 55 (.fork 6 7 54))))),
    (0x884fcfefd0eddd4, .force 41 60 (.force 9 57 (.fork 1 13 61))),
    (0x100000, .force 17 29 (.force 60 41 (.force 28 19 (.force 12 44 (.force 6 9 (.force 4 7 (.fork 38 51 54))))))),
    (0x8000000000000, .force 17 29 (.force 60 41 (.force 28 19 (.force 12 44 (.force 6 9 (.force 4 7 (.fork 38 54 55))))))),
    (0x50000000000000, .force 19 28 (.force 51 35 (.force 12 38 (.force 9 6 (.force 1 13 (.fork 41 57 60)))))),
    (0x1000000000000000, .force 19 28 (.force 51 35 (.force 12 38 (.force 9 6 (.force 1 13 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102610008_842014000400 : Winning 27 0x102610008 0x842014000400 :=
  nodePacked 58 0 false
    [(0x1, .force 23 20 (.force 17 29 (.force 18 19 (.force 63 43 (.fork 48 33 53))))),
    (0x7bde73dee90e7bd6, .force 48 0 (.force 63 53 (.fork 23 20 43))),
    (0x8020080000900020, .force 17 29 (.force 18 19 (.fork 48 0 33)))]
    [15, 48] (by decide +kernel)
    ⟨moveForcesPacked 48 0 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_6000241888_1180020044408000),
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_6000241880_180020044400008,
     True.intro⟩

public theorem win_102610008_1842014000000 : Winning 27 0x102610008 0x1842014000000 :=
  nodePacked 15 0 false
    [(0xfbf6735601007bf7, .force 17 29 (.force 19 18 (.force 23 20 (.force 51 35 (.fork 27 31 39))))),
    (0x80888e89e0000, .force 11 7 (.force 41 60 (.force 1 61 (.force 0 2 (.force 10 5 (.fork 9 8 57))))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102618008_1842014000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102618008_401842014000000,
     True.intro⟩

public theorem win_102610008_400842014000000 : Winning 27 0x102610008 0x400842014000000 :=
  nodePacked 10 0 false
    [(0x2e00e0001, .force 41 60 (.force 1 61 (.force 9 57 (.force 11 8 (.force 12 6 (.force 13 5 (.fork 15 7 14))))))),
    (0xfbfe7bdc0990fbf6, .force 48 0 (.force 17 29 (.fork 18 19 33)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102610408_401842014000000,
     True.intro⟩

public theorem win_102610400_401842004000000 : Winning 27 0x102610400 0x401842004000000 :=
  nodePacked 15 0 false
    [(0x8ce08cea80608ef, .force 20 23 (.fork 28 19 24)),
    (0x7310731041907310, .force 17 29 (.fork 19 28 18)),
    (0x80000, .force 0 5 (.force 29 17 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 28 24 31)))))),
    (0x10000000, .force 0 5 (.force 23 20 (.force 17 29 (.force 51 34 (.force 27 39 (.fork 19 18 31))))))]
    [53, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102618400_421842004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102618400_8401842004000000,
     True.intro⟩

public theorem win_102618000_1842004000400 : Winning 27 0x102618000 0x1842004000400 :=
  nodePacked 58 0 false
    [(0x88ee08cea80608ef, .force 20 23 (.fork 28 19 24)),
    (0x7310731041907310, .force 17 29 (.fork 19 28 18))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_1028002206000_4007004008002,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_1028002206000_4007004008002,
     True.intro⟩

public theorem win_102618000_1842004080000 : Winning 27 0x102618000 0x1842004080000 :=
  nodePacked 12 0 false
    [(0xebfe0bde00046bff, .force 20 23 (.force 28 24 (.force 29 17 (.force 60 44 (.fork 30 31 45))))),
    (0x10007000f9920000, .force 14 13 (.force 38 51 (.force 4 55 (.force 0 8 (.force 10 5 (.fork 6 2 54))))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102618008_1842014000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102618008_401842014000000,
     True.intro⟩

public theorem win_102618000_401842004000000 : Winning 27 0x102618000 0x401842004000000 :=
  nodePacked 10 0 false
    [(0x8ce08cea80608ef, .force 20 23 (.fork 28 19 24)),
    (0x7310731041907310, .force 17 29 (.fork 19 28 18)),
    (0x80000, .force 0 5 (.force 29 17 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 28 24 31)))))),
    (0x10000000, .force 0 5 (.force 23 20 (.force 17 29 (.force 51 34 (.force 27 39 (.fork 19 18 31))))))]
    [53, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102618400_421842004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102618400_8401842004000000,
     True.intro⟩

public theorem win_102621000_e20880000 : Winning 27 0x102621000 0xe20880000 :=
  nodePacked 3 0 false
    [(0xedfffdf05515edb7, .force 9 6 (.fork 41 57 60)),
    (0x1200020000000240, .force 38 51 (.force 4 55 (.force 0 8 (.force 2 1 (.fork 42 62 63)))))]
    [27, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102621008_e28880000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102621008_ea0880000,
     True.intro⟩

public theorem win_102640008_e04020001 : Winning 27 0x102640008 0xe04020001 :=
  nodePacked 51 1 false
    [(0xedb5fdb0f999eea4, .force 38 12 (.force 54 6 (.fork 60 41 57))),
    (0x240024000001150, .force 23 20 (.force 43 63 (.force 19 28 (.force 27 31 (.force 11 59 (.fork 15 7 39)))))),
    (0x1000000000000000, .force 20 23 (.force 38 12 (.force 4 55 (.force 6 54 (.force 52 36 (.fork 7 5 37))))))]
    [1, 49] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000608148_4000000e23,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000608148_4000002e21,
     True.intro⟩

public theorem win_102780000_1000010811001 : Winning 27 0x102780000 0x1000010811001 :=
  nodePacked 37 1 false
    [(0xef0eef8eec066a0e, .force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38)))),
    (0x8020, .force 52 7 (.force 13 49 (.force 29 17 (.force 45 61 (.force 47 42 (.force 44 46 (.fork 36 4 40))))))),
    (0xf00040000004c0, .force 17 29 (.force 49 13 (.force 33 1 (.force 35 34 (.force 3 51 (.fork 41 45 60))))))]
    [4, 8, 24, 36, 44, 60] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2002622004_300002001000b,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2002622004_300012000000b,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2002622004_300022000000b,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2002622004_300002004000b,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2002622004_700002000000b,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2002622004_b00002000000b,
     True.intro⟩

public theorem win_102780000_1000011810001 : Winning 27 0x102780000 0x1000011810001 :=
  nodePacked 37 1 false
    [(0xff0eff8eec066b0e, .force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38)))),
    (0xf00040000084d0, .force 17 29 (.force 49 13 (.force 33 1 (.force 35 34 (.force 3 51 (.fork 41 45 60)))))),
    (0x20, .force 52 7 (.force 13 49 (.force 29 17 (.force 45 61 (.force 47 42 (.force 44 46 (.fork 36 4 40)))))))]
    [12, 36] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2002622004_300022000000b,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2002622004_200022004000b,
     True.intro⟩

public theorem win_102780000_1010010810001 : Winning 27 0x102780000 0x1010010810001 :=
  nodePacked 37 1 false
    [(0xff0efe0eec06ef4e, .force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54)))),
    (0xf000d001001090, .force 17 29 (.force 49 13 (.force 33 1 (.force 35 34 (.force 3 51 (.fork 41 45 60)))))),
    (0x20, .force 42 47 (.force 13 49 (.force 29 17 (.force 61 45 (.force 62 2 (.force 60 63 (.fork 41 1 3)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102780000_9000010810001 : Winning 27 0x102780000 0x9000010810001 :=
  nodePacked 37 1 false
    [(0xff04ff0aec04cf4e, .force 49 13 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))),
    (0xd000d401001090, .force 17 29 (.force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57))))),
    (0x20, .force 17 29 (.force 49 13 (.force 1 33 (.force 52 7 (.force 4 36 (.force 55 38 (.force 53 54 (.fork 61 41 57)))))))),
    (0x20000000002000, .force 52 7 (.force 36 4 (.force 44 40 (.force 47 42 (.force 45 46 (.force 41 33 (.fork 38 35 39)))))))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2002622004_200002000802b,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2002622004_200002000808b,
     True.intro⟩

public theorem win_102780000_101000010810001 : Winning 27 0x102780000 0x101000010810001 :=
  nodePacked 37 1 false
    [(0xfe0eff0eec06ef4e, .force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54)))),
    (0xe000d001001090, .force 17 29 (.force 49 13 (.force 33 1 (.force 35 34 (.force 3 51 (.fork 41 45 60)))))),
    (0x20, .force 52 7 (.force 13 49 (.force 29 17 (.force 45 61 (.force 47 42 (.force 44 46 (.fork 36 4 40)))))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2002622004_200082008000b,
     True.intro⟩

end TicTacToe.Qubic
