module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank13

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_11a4ae00028_104822e000108401 : Winning 21 0x11a4ae00028 0x104822e000108401 :=
  nodePacked 57 1 false
    [(0xedb7dc01b0097bd6, .fork 26 18 24),
    (0x20000, .force 34 32 (.fork 18 26 48)),
    (0x401040000, .force 17 29 (.fork 19 28 31)),
    (0x4000000, .force 48 18 (.fork 32 34 44))]
    [] (by decide +kernel)
    True.intro

public theorem win_11a4ae00028_120822e000108401 : Winning 21 0x11a4ae00028 0x120822e000108401 :=
  nodePacked 54 1 false
    [(0xedb7dc01b0097bd6, .fork 26 18 24),
    (0x20000, .force 34 32 (.fork 18 26 48)),
    (0x401040000, .force 17 29 (.fork 19 28 31)),
    (0x4000000, .force 48 18 (.fork 32 34 44))]
    [] (by decide +kernel)
    True.intro

public theorem win_11a4ae00408_104822e000108021 : Winning 21 0x11a4ae00408 0x104822e000108021 :=
  nodePacked 57 1 false
    [(0xedb7dc01b0097bd6, .fork 26 18 24),
    (0x20000, .force 34 32 (.fork 18 26 48)),
    (0x401040000, .force 17 29 (.fork 19 28 31)),
    (0x4000000, .force 48 18 (.fork 32 34 44))]
    [] (by decide +kernel)
    True.intro

public theorem win_11a4ae00408_120822e000108021 : Winning 21 0x11a4ae00408 0x120822e000108021 :=
  nodePacked 54 1 false
    [(0xedb7dc01b0097bd6, .fork 26 18 24),
    (0x20000, .force 34 32 (.fork 18 26 48)),
    (0x401040000, .force 17 29 (.fork 19 28 31)),
    (0x4000000, .force 48 18 (.fork 32 34 44))]
    [] (by decide +kernel)
    True.intro

public theorem win_14384648021_1000b62040090404 : Winning 21 0x14384648021 0x1000b62040090404 :=
  nodePacked 46 1 false
    [(0xef7b089c2b920aca, .force 14 50 (.force 4 55 (.fork 12 8 13))),
    (0x84000000006110, .force 6 54 (.force 3 48 (.force 23 20 (.force 63 43 (.fork 12 9 29)))))]
    [12, 28] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_58a1e401048_1127181080a01,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_58a1e401048_1127181090a00,
     True.intro⟩

public theorem win_15601e88004_104a00801012008b : Winning 21 0x15601e88004 0x104a00801012008b :=
  nodePacked 57 4 false
    [(0xadb1aa29ee016f70, .force 50 18 (.fork 42 46 62)),
    (0x41000, .force 44 32 (.fork 42 46 62)),
    (0x4000540000000000, .force 12 48 (.force 50 18 (.fork 14 13 26))),
    (0x4000000000000, .force 48 12 (.force 44 32 (.fork 42 46 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1c30240c00b_be2800022204 : Winning 21 0x1c30240c00b 0xbe2800022204 :=
  nodePacked 46 4 false
    [(0xdffe0014ddb81df0, .fork 48 16 18),
    (0x1000000050000, .fork 51 12 27)]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2402a15a00d_4004d4e84042,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2402a15a00d_40000004d4e84042,
     True.intro⟩

public theorem win_1c30240c00b_de2800022204 : Winning 21 0x1c30240c00b 0xde2800022204 :=
  nodePacked 45 4 false
    [(0xfffe0014fdb81df0, .fork 48 16 18),
    (0x1000000050000, .fork 60 20 30)]
    [] (by decide +kernel)
    True.intro

public theorem win_1c30240c00b_2be2800002204 : Winning 21 0x1c30240c00b 0x2be2800002204 :=
  nodePacked 46 4 false
    [(0xdffc0014ddba1df0, .fork 48 16 18),
    (0x1000000050000, .fork 51 12 27)]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2402a15a00d_44000d4e84042,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2402a15a00d_40040000d4e84042,
     True.intro⟩

public theorem win_1c30240c00b_2de2800002204 : Winning 21 0x1c30240c00b 0x2de2800002204 :=
  nodePacked 45 4 false
    [(0xeffd0014bdaf1df0, .fork 60 20 30),
    (0x1000000040100000, .fork 48 16 18)]
    [] (by decide +kernel)
    True.intro

public theorem win_1c30240c00b_4000ae2820002204 : Winning 21 0x1c30240c00b 0x4000ae2820002204 :=
  nodePacked 61 4 false
    [(0x9ffe0014ddba1df0, .fork 48 16 18),
    (0x1400000050000, .force 44 36 (.fork 51 12 27))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_20240a850b005_40002172b4202,
     True.intro⟩

public theorem win_1c30240c00b_4000be2800002204 : Winning 21 0x1c30240c00b 0x4000be2800002204 :=
  nodePacked 46 4 false
    [(0x9ffe0014ddba1df0, .fork 48 16 18),
    (0x1000000050000, .fork 51 12 27)]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2402a15a00d_20004000d4e84042,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2402a15a00d_60000000d4e84042,
     True.intro⟩

public theorem win_1c30240c00b_4000de2800002204 : Winning 21 0x1c30240c00b 0x4000de2800002204 :=
  nodePacked 45 4 false
    [(0xbffe0014fdba1df0, .fork 48 16 18),
    (0x1000000050000, .fork 51 12 27)]
    [] (by decide +kernel)
    True.intro

public theorem win_1c30240c00b_6000ae2800002204 : Winning 21 0x1c30240c00b 0x6000ae2800002204 :=
  nodePacked 29 4 false
    [(0x8ffd0014dd8d1df0, .force 60 20 (.fork 17 21 49)),
    (0x2400000320000, .force 44 36 (.fork 51 12 27))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c32240c00b_6000be2800002204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c32240c00b_7000ae2800002204,
     True.intro⟩

public theorem win_2083c149003_8008000082eb0208 : Winning 21 0x2083c149003 0x8008000082eb0208 :=
  nodePacked 43 2 false
    [(0x67f7f0f7410060f4, .force 59 11 (.fork 40 42 60)),
    (0x1000050000000d00, .force 14 13 (.fork 38 44 50))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20a51a29801_b00008e4d0208,
     True.intro⟩

public theorem win_20c26408452_80000400b1b89 : Winning 21 0x20c26408452 0x80000400b1b89 :=
  nodePacked 18 2 false
    [(0x5002000004004, .force 32 33 (.fork 38 44 54)),
    (0xfff2fdd399b02020, .force 48 37 (.fork 2 14 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_20c26408452_80000400e1b89 : Winning 21 0x20c26408452 0x80000400e1b89 :=
  nodePacked 16 2 false
    [(0xffb7edb099b06024, .force 33 32 (.fork 38 44 54)),
    (0x40104300000000, .force 48 37 (.fork 21 31 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_20c26410452_80000400e1b89 : Winning 21 0x20c26410452 0x80000400e1b89 :=
  nodePacked 15 2 false
    [(0xffb7edb099b06024, .force 33 32 (.fork 38 44 54)),
    (0x40104300000000, .force 48 37 (.fork 21 31 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_20c26410452_80002400e1b09 : Winning 21 0x20c26410452 0x80002400e1b09 :=
  nodePacked 48 2 false
    [(0xdff6fdd1199060a4, .force 15 37 (.fork 21 31 61)),
    (0x2000002080208000, .force 7 5 (.fork 38 44 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_20c26440452_80000400b1b89 : Winning 21 0x20c26440452 0x80000400b1b89 :=
  nodePacked 15 2 false
    [(0x5002000004004, .force 32 33 (.fork 38 44 54)),
    (0xfff2fdd399b02020, .force 48 37 (.fork 2 14 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_20c26440452_80001400b1b09 : Winning 21 0x20c26440452 0x80001400b1b09 :=
  nodePacked 48 2 false
    [(0xffb6edb299b0e004, .force 7 5 (.fork 38 44 54)),
    (0x401040000000a0, .force 15 37 (.fork 2 14 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_21906a48024_80008ce48000000b : Winning 21 0x21906a48024 0x80008ce48000000b :=
  nodePacked 46 4 false
    [(0x7fff310209097fd0, .force 17 29 (.fork 22 20 30)),
    (0x70500000, .force 40 44 (.force 24 27 (.fork 56 8 11)))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_36448291204_100010021754000b,
     True.intro⟩

public theorem win_2400838b405_40017414322 : Winning 21 0x2400838b405 0x40017414322 :=
  nodePacked 59 3 false
    [(0x100800000008, .force 51 39 (.fork 55 4 63)),
    (0xf6f7e837a08208d0, .force 35 44 (.fork 51 3 39)),
    (0x108008000000000, .force 40 60 (.force 4 55 (.force 44 35 (.fork 36 32 52))))]
    [18, 30, 40] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20240440a91a1_20b2e02e10,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20240440a91a1_20b2702e10,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20240440a91a1_2020b2602e10,
     True.intro⟩

public theorem win_2400838b405_40017454222 : Winning 21 0x2400838b405 0x40017454222 :=
  nodePacked 30 3 false
    [(0x808108800000008, .force 8 4 (.fork 60 40 45)),
    (0xf7f7e937a08208d0, .force 35 44 (.fork 51 3 39))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2401c12a02d_20a2e844c2,
     True.intro⟩

public theorem win_2400838b405_40057414222 : Winning 21 0x2400838b405 0x40057414222 :=
  nodePacked 18 3 false
    [(0xb77fb9bf008208c8, .fork 4 8 55),
    (0x80000020000010, .force 31 23 (.force 34 50 (.fork 51 17 39))),
    (0x800000000000000, .force 8 4 (.force 34 50 (.fork 51 17 39)))]
    [8, 31, 46, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240083cb405_40057414322,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240083cb405_400d7414222,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240083cb405_440057414222,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240083cb405_4000040057414222,
     True.intro⟩

public theorem win_24021c39003_10004000de284008 : Winning 21 0x24021c39003 0x10004000de284008 :=
  nodePacked 62 2 false
    [(0xaff6bdaa00142ff4, .force 51 34 (.fork 48 32 36)),
    (0x9001500000000, .force 35 44 (.force 8 4 (.force 42 2 (.fork 40 43 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24218439801_10110000e6240018 : Winning 21 0x24218439801 0x10110000e6240018 :=
  nodePacked 56 1 false
    [(0xeee6fd29018867e6, .fork 51 34 39),
    (0x8009400000000, .force 20 24 (.force 13 14 (.force 5 10 (.fork 1 9 49))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_204a024893009_d00001b748004,
     True.intro⟩

public theorem win_24218439801_11010000e6240018 : Winning 21 0x24218439801 0x11010000e6240018 :=
  nodePacked 52 1 false
    [(0xeeeedd9d01986766, .fork 37 7 45),
    (0x202000000080, .fork 51 34 39)]
    [] (by decide +kernel)
    True.intro

public theorem win_26100661824_20000e0208809b : Winning 21 0x26100661824 0x20000e0208809b :=
  nodePacked 51 6 false
    [(0xbfd77990fd916740, .fork 42 47 62),
    (0x4000840000000000, .fork 26 30 56)]
    [] (by decide +kernel)
    True.intro

public theorem win_2640a304128_2800820042b013 : Winning 21 0x2640a304128 0x2800820042b013 :=
  nodePacked 49 2 false
    [(0xffd1fd19f08d0ec4, .fork 26 24 50),
    (0x4000005000000, .fork 42 46 59)]
    [] (by decide +kernel)
    True.intro

public theorem win_28106ac8024_80888c288000000b : Winning 21 0x28106ac8024 0x80888c288000000b :=
  nodePacked 59 4 false
    [(0x7777715659507fd0, .fork 17 16 29),
    (0x20030000, .force 34 50 (.fork 22 20 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_28603202168_b00000802d407 : Winning 21 0x28603202168 0xb00000802d407 :=
  nodePacked 50 4 false
    [(0xffd0dd58f4dc0a90, .fork 37 45 53),
    (0x20000000010000, .force 32 35 (.force 42 59 (.fork 37 45 47))),
    (0x200000000000, .force 32 35 (.force 42 59 (.fork 37 47 53)))]
    [32, 37] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_202160a284061_d00000104b28e,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_202160a284061_d00200104b20e,
     True.intro⟩

public theorem win_2a0841a1218_88004072e000c0 : Winning 21 0x2a0841a1218 0x88004072e000c0 :=
  nodePacked 54 0 false
    [(0x7736fd1d09006d27, .force 18 16 (.fork 48 15 33)),
    (0x1000200058000, .force 11 56 (.fork 8 0 10))]
    [59, 63] (by decide +kernel)
    ⟨transportedSparse sym152 (by decide +kernel) (by decide +kernel) win_18030114069804_1103000201d1000b,
     transportedSparse sym152 (by decide +kernel) (by decide +kernel) win_18030114069804_110300020171000b,
     True.intro⟩

public theorem win_2a106322408_b000028418223 : Winning 21 0x2a106322408 0xb000028418223 :=
  nodePacked 50 2 false
    [(0xfff0fd0ed18c19d4, .fork 38 14 36),
    (0x5000004000, .fork 42 47 58)]
    [] (by decide +kernel)
    True.intro

public theorem win_2a186320408_b000028898221 : Winning 21 0x2a186320408 0xb000028898221 :=
  nodePacked 50 1 false
    [(0xfbf0795e514459d4, .fork 42 47 58),
    (0x400840000002000, .force 1 61 (.force 45 33 (.fork 38 14 36)))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2045816c40201_d00004119144c,
     True.intro⟩

public theorem win_2a524240c08_21080008088b8021 : Winning 21 0x2a524240c08 0x21080008088b8021 :=
  nodePacked 31 1 false
    [(0xcef7fd52131073d6, .fork 22 30 60),
    (0x1000000040400000, .fork 33 45 48)]
    [] (by decide +kernel)
    True.intro

public theorem win_2a524240c08_21080008880b8021 : Winning 21 0x2a524240c08 0x21080008880b8021 :=
  nodePacked 23 1 false
    [(0xdef77952130073d6, .force 47 42 (.fork 22 20 30)),
    (0x100000, .force 47 42 (.fork 22 30 60)),
    (0x840000400000, .force 63 43 (.fork 33 45 48)),
    (0x40000000, .force 47 42 (.fork 22 20 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a524a40808_21080008880b8021 : Winning 21 0x2a524a40808 0x21080008880b8021 :=
  nodePacked 10 1 false
    [(0xdef77952130073d6, .force 47 42 (.fork 22 20 30)),
    (0x100000, .force 47 42 (.fork 22 30 60)),
    (0x840000400000, .force 63 43 (.fork 33 45 48)),
    (0x40000000, .force 47 42 (.fork 22 20 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a524a40c00_21080008880b8021 : Winning 21 0x2a524a40c00 0x21080008880b8021 :=
  nodePacked 3 1 false
    [(0xdef77952130073d6, .force 47 42 (.fork 22 20 30)),
    (0x100000, .force 47 42 (.fork 22 30 60)),
    (0x840000400000, .force 63 43 (.fork 33 45 48)),
    (0x40000000, .force 47 42 (.fork 22 20 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a524a40c00_21088000880b8021 : Winning 21 0x2a524a40c00 0x21088000880b8021 :=
  nodePacked 63 1 false
    [(0x5ef7755a130073d6, .force 3 43 (.fork 22 20 30)),
    (0x80000400008, .force 35 33 (.fork 38 36 44)),
    (0x100000, .force 3 43 (.fork 22 30 60)),
    (0x40000000, .force 3 43 (.fork 22 20 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a5a4240808_21080008088b8021 : Winning 21 0x2a5a4240808 0x21080008088b8021 :=
  nodePacked 10 1 false
    [(0xcef7fd52131073d6, .fork 22 30 60),
    (0x1000000040400000, .fork 33 45 48)]
    [] (by decide +kernel)
    True.intro

public theorem win_2a5a4240c00_21080008088b8021 : Winning 21 0x2a5a4240c00 0x21080008088b8021 :=
  nodePacked 3 1 false
    [(0xcef7fd52131073d6, .fork 22 30 60),
    (0x1000000040400000, .fork 33 45 48)]
    [] (by decide +kernel)
    True.intro

public theorem win_50a1e421001_9080081bd0008 : Winning 21 0x50a1e421001 0x9080081bd0008 :=
  nodePacked 63 1 false
    [(0x77f0f2f56000eee6, .fork 8 4 59),
    (0x804000000000110, .force 49 1 (.force 60 44 (.fork 62 2 61)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym53 (by decide +kernel) (by decide +kernel) win_10242c208300d_e000404e74002,
     True.intro⟩

public theorem win_50a1e421001_b000081bd0008 : Winning 21 0x50a1e421001 0xb000081bd0008 :=
  nodePacked 50 1 false
    [(0x77f0f2f56000eee6, .fork 8 4 59),
    (0x8800000000000110, .force 43 41 (.force 58 10 (.fork 62 2 54)))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_1005098421189_1110010027310810,
     True.intro⟩

public theorem win_6282a158008_80008880d4e00080 : Winning 21 0x6282a158008 0x80008880d4e00080 :=
  nodePacked 55 0 false
    [(0x7f7e5155010a7f77, .fork 33 45 48),
    (0x1200200000000, .fork 19 17 51)]
    [] (by decide +kernel)
    True.intro

public theorem win_63893020009_1011110704211000 : Winning 21 0x63893020009 0x1011110704211000 :=
  nodePacked 56 1 false
    [(0xeee6e8c06894eff6, .fork 19 22 51),
    (0x8000000480000, .force 57 9 (.fork 59 8 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_63893020009_1101110704211000 : Winning 21 0x63893020009 0x1101110704211000 :=
  nodePacked 52 1 false
    [(0xeeeee8c06894ef76, .fork 22 7 19),
    (0x480080, .force 13 49 (.force 1 2 (.fork 9 5 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10004046251a2_4020002048e4d : Winning 21 0x10004046251a2 0x4020002048e4d :=
  nodePacked 57 4 false
    [(0xfdcafddbf9992010, .fork 37 52 53),
    (0x30002000000000, .force 16 31 (.force 24 36 (.fork 20 23 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000442628382_400002005147d : Winning 21 0x1000442628382 0x400002005147d :=
  nodePacked 14 11 false
    [(0x7feabfdb99982800, .fork 37 26 52),
    (0x8010002004000000, .force 46 62 (.fork 41 57 61))]
    [46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100044262c382_440002005147d,
     True.intro⟩

public theorem win_1000442628382_440002005107d : Winning 21 0x1000442628382 0x440002005107d :=
  nodePacked 63 10 false
    [(0x5dfabdfb9d982800, .fork 41 57 61),
    (0x2200020000004000, .force 10 11 (.fork 37 26 52))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_20240a850b005_40002172b4202,
     True.intro⟩

public theorem win_1000442628382_800400002005107d : Winning 21 0x1000442628382 0x800400002005107d :=
  nodePacked 46 10 false
    [(0x400, .force 14 62 (.fork 41 57 61)),
    (0x22000a0000000800, .force 23 20 (.fork 37 26 52)),
    (0x5dfab5fb9d186000, .force 10 11 (.fork 41 57 61))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_107c00090c302_801048110000145d,
     True.intro⟩

public theorem win_10020022e3809_10a02022c418020 : Winning 21 0x10020022e3809 0x10a02022c418020 :=
  nodePacked 39 1 false
    [(0xfef4fd0dd09047d6, .fork 36 24 38),
    (0x5001000000, .force 8 4 (.fork 9 6 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_10020022e3809_10a028224418020 : Winning 21 0x10020022e3809 0x10a028224418020 :=
  nodePacked 27 1 false
    [(0xfef4fd5dd1904006, .force 8 4 (.fork 9 6 10)),
    (0x7d0, .force 23 31 (.fork 63 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002002642a0b_10a02020c019024 : Winning 21 0x1002002642a0b 0x10a02020c019024 :=
  nodePacked 39 4 false
    [(0xfe64fd5df10a4550, .force 7 52 (.fork 23 20 55)),
    (0x90000000900080, .force 8 10 (.fork 42 59 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002002642a0b_10a028204019024 : Winning 21 0x1002002642a0b 0x10a028204019024 :=
  nodePacked 27 4 false
    [(0xfef4fd5d600245d0, .force 23 20 (.fork 19 28 31)),
    (0x91980000, .force 8 10 (.fork 42 59 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002213610809_11480201041c1002 : Winning 21 0x1002213610809 0x11480201041c1002 :=
  nodePacked 57 2 false
    [(0xeca6fddce8826774, .fork 7 15 52),
    (0x10000000008080, .force 53 5 (.fork 49 13 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002213610809_13080201041c1002 : Winning 21 0x1002213610809 0x13080201041c1002 :=
  nodePacked 54 2 false
    [(0xe0a6fddce8826774, .fork 7 15 52),
    (0x10000000008080, .force 53 5 (.fork 63 42 58))]
    [58, 59] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_206308202840b_9000205313824,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_206308202840b_9000215213824,
     True.intro⟩

public theorem win_1002411705009_1004005006870024 : Winning 21 0x1002411705009 0x1004005006870024 :=
  nodePacked 19 1 false
    [(0xefeaff8be8000752, .force 7 52 (.fork 15 11 13)),
    (0x1000000000a880, .force 35 51 (.force 32 33 (.fork 42 47 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10024426010d1_1010744000018128 : Winning 21 0x10024426010d1 0x1010744000018128 :=
  nodePacked 47 1 false
    [(0xefe609939d9c6e06, .fork 17 29 51),
    (0x8000020020000, .force 24 36 (.fork 26 18 27))]
    [35, 41] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_106c08410404d_c000118e89402,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_106c08410404d_c00010ae89402,
     True.intro⟩

public theorem win_10024426010d1_1010e44000018128 : Winning 21 0x10024426010d1 0x1010e44000018128 :=
  nodePacked 44 1 false
    [(0x6fe60b9b1d9c6e06, .fork 17 29 51),
    (0x8000020020000, .force 24 36 (.fork 26 18 27))]
    [31, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_101280a60220b_a8e8080019024,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_101280a60220b_800a8e8000019024,
     True.intro⟩

public theorem win_1002880603229_8020b24002108042 : Winning 21 0x1002880603229 0x8020b24002108042 :=
  nodePacked 46 2 false
    [(0x6fdc0d9539884d94, .force 18 33 (.fork 26 16 30)),
    (0x2000204070000, .force 8 4 (.force 24 36 (.force 52 7 (.fork 56 40 60))))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11820822010e9_802082c808428210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11820822010e9_802882c800428210,
     True.intro⟩

public theorem win_1002880603229_8020d24002108042 : Winning 21 0x1002880603229 0x8020d24002108042 :=
  nodePacked 45 2 false
    [(0x7fde0992798e4d94, .fork 16 26 32),
    (0x104010000, .force 52 7 (.force 8 4 (.force 56 60 (.fork 24 36 40))))]
    [34, 42] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_101a002602a0b_88a0e0008019024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_101a002602a0b_880a0e0008019024,
     True.intro⟩

public theorem win_1004006708324_1000002010817451 : Winning 21 0x1004006708324 0x1000002010817451 :=
  nodePacked 44 1 false
    [(0xa7feeb9fe90e088a, .fork 42 59 62),
    (0x4800040000000000, .fork 41 35 57)]
    [] (by decide +kernel)
    True.intro

public theorem win_1004026402a85_8000200024d478 : Winning 21 0x1004026402a85 0x8000200024d478 :=
  nodePacked 53 1 false
    [(0xfc5efd9fd99b0102, .fork 41 56 57),
    (0x300020000000000, .force 62 42 (.force 63 58 (.fork 61 45 60)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
