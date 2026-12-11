module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2006400401_9040001200020 : Winning 27 0x2006400401 0x9040001200020 :=
  nodePacked 12 1 false
    [(0x2c0024000000bd2, .force 28 19 (.force 30 18 (.force 60 44 (.force 15 45 (.fork 13 14 49))))),
    (0xed34f99ff89fc004, .force 49 13 (.force 8 4 (.force 9 11 (.force 41 57 (.fork 3 6 60))))),
    (0x2008, .force 4 8 (.force 52 7 (.force 36 20 (.force 38 39 (.force 6 54 (.fork 14 2 50)))))),
    (0x1000000000000000, .force 8 4 (.force 9 11 (.force 6 3 (.force 14 2 (.fork 13 15 49)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400409_1011040000240020,
     True.intro⟩

public theorem win_2006400401_9040010200020 : Winning 27 0x2006400401 0x9040010200020 :=
  nodePacked 38 1 false
    [(0xedb0fb9fe99fbb9a, .force 6 54 (.fork 14 2 50)),
    (0x4004, .force 36 39 (.force 52 7 (.force 4 20 (.force 8 12 (.force 11 9 (.force 56 41 (.fork 24 27 40))))))),
    (0x42000000000040, .force 50 14 (.force 7 52 (.force 18 30 (.force 2 34 (.force 3 1 (.force 11 15 (.fork 41 56 60))))))),
    (0x4000000000000, .force 49 13 (.force 7 52 (.force 6 54 (.force 2 14 (.force 3 1 (.force 9 12 (.force 15 11 (.fork 41 57 60)))))))),
    (0x1200000000000000, .force 14 50 (.force 49 13 (.fork 6 2 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400401_9040080200020 : Winning 27 0x2006400401 0x9040080200020 :=
  nodePacked 38 1 false
    [(0x6206, .force 6 54 (.force 18 30 (.force 28 19 (.force 36 39 (.force 52 7 (.force 20 4 (.fork 24 16 27))))))),
    (0xffb0fb9f799f9998, .force 14 50 (.force 49 13 (.fork 6 2 54))),
    (0x42000000000040, .force 50 14 (.force 7 52 (.force 18 30 (.force 2 34 (.force 3 1 (.force 11 15 (.fork 41 56 60))))))),
    (0x4000000000000, .force 49 13 (.force 6 54 (.force 2 14 (.force 1 3 (.force 19 28 (.force 17 33 (.fork 18 16 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400401_b040000200020 : Winning 27 0x2006400401 0xb040000200020 :=
  nodePacked 50 1 false
    [(0xfff0bb9bb99bbb9a, .force 18 30 (.force 2 34 (.fork 14 6 38))),
    (0x400400040044, .force 7 52 (.force 27 24 (.force 38 14 (.force 19 28 (.force 23 31 (.fork 39 36 55)))))),
    (0x4040004000, .force 24 27 (.force 28 19 (.force 20 16 (.force 52 7 (.force 4 36 (.force 8 12 (.fork 40 56 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400401_80000400002000b0 : Winning 27 0x2006400401 0x80000400002000b0 :=
  nodePacked 6 1 false
    [(0x7fbbfb9ff99fbb0a, .force 38 54 (.fork 14 2 50)),
    (0x44000000004004, .force 18 30 (.force 19 28 (.force 16 17 (.fork 48 15 32))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400441_80000440002000b0,
     True.intro⟩

public theorem win_2006400401_80000400002000e0 : Winning 27 0x2006400401 0x80000400002000e0 :=
  nodePacked 4 1 false
    [(0x7ffcfbdff99f0a0e, .force 12 8 (.force 13 49 (.fork 15 14 48))),
    (0x2000000007100, .force 24 27 (.force 28 19 (.force 16 20 (.fork 48 15 32)))),
    (0x1000000008000, .force 8 12 (.force 24 27 (.force 56 40 (.fork 11 9 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400401_8000040000a00028 : Winning 27 0x2006400401 0x8000040000a00028 :=
  nodePacked 43 1 false
    [(0x7ffef3de09107bd6, .force 19 28 (.force 18 30 (.force 16 17 (.fork 48 15 32)))),
    (0x10001f00f8000, .force 27 24 (.force 11 59 (.force 9 8 (.fork 41 56 57))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400401_8000044000200030 : Winning 27 0x2006400401 0x8000044000200030 :=
  nodePacked 55 1 false
    [(0x7f6fbb0b6007fb4e, .force 7 52 (.force 19 28 (.force 23 39 (.fork 27 24 31)))),
    (0x90080000, .force 7 52 (.force 39 23 (.force 27 24 (.fork 15 48 51)))),
    (0x10009009900000, .force 19 28 (.force 18 30 (.force 16 17 (.fork 48 15 32))))]
    [7, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6214200008_10000200024d0000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6214200008_10000200024c0200,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6214200008_12000200024c0000,
     True.intro⟩

public theorem win_2006400401_8000044400200020 : Winning 27 0x2006400401 0x8000044400200020 :=
  nodePacked 46 1 false
    [(0x7f7ebb9a60067bce, .force 28 19 (.force 24 27 (.force 16 20 (.fork 48 15 32)))),
    (0x1000000008000, .force 30 18 (.force 14 62 (.force 2 6 (.force 49 13 (.force 1 3 (.force 33 17 (.force 41 45 (.force 9 57 (.fork 11 8 56))))))))),
    (0x199990000, .force 13 49 (.force 30 18 (.force 14 62 (.fork 15 12 48))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006200208_10000e0000400044,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006200208_50000e0000400040,
     True.intro⟩

public theorem win_2006400401_80000c0000200028 : Winning 27 0x2006400401 0x80000c0000200028 :=
  nodePacked 23 1 false
    [(0x7ffff0df6017fbd6, .force 19 28 (.fork 27 24 31)),
    (0x99080000, .force 7 52 (.force 39 55 (.force 38 36 (.force 14 50 (.fork 6 2 54)))))]
    [40, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006c00401_80000d0000200028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006c00401_80000e0000200028,
     True.intro⟩

public theorem win_2006400401_80000d0000200020 : Winning 27 0x2006400401 0x80000d0000200020 :=
  nodePacked 41 1 false
    [(0x7cfff0dff91ff0d6, .force 9 57 (.fork 11 8 56)),
    (0x300000000800b00, .force 3 60 (.force 18 30 (.fork 33 45 48)))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6006200208_1000220200408040,
     True.intro⟩

public theorem win_2006400401_80000e0000200020 : Winning 27 0x2006400401 0x80000e0000200020 :=
  nodePacked 40 1 false
    [(0xffff0dfe006fbd4, .force 20 60 (.force 28 19 (.fork 24 16 27))),
    (0x5000000019190000, .force 15 48 (.force 13 49 (.force 12 14 (.force 8 4 (.force 11 9 (.fork 7 3 52))))))]
    [1, 3, 23, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400401_8000444000200030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400401_8000444000201020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400401_8000444020200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400401_8080444000200020,
     True.intro⟩

public theorem win_2006400401_8080044000200020 : Winning 27 0x2006400401 0x8080044000200020 :=
  nodePacked 4 1 false
    [(0x7774bb9bf99f0ace, .force 12 8 (.force 13 49 (.fork 15 14 48))),
    (0x300000000f100, .force 28 19 (.force 52 7 (.force 20 36 (.fork 24 16 27))))]
    [34, 46, 51, 59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400403_a000070000200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400403_a0000e0000200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400403_b000060000200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400403_e000060000200020,
     True.intro⟩

public theorem win_2006400401_8088040000200020 : Winning 27 0x2006400401 0x8088040000200020 :=
  nodePacked 59 1 false
    [(0x7776fb9e09907bce, .force 19 28 (.force 18 30 (.force 16 17 (.fork 48 15 32)))),
    (0x10001f00f8000, .force 27 24 (.force 11 43 (.force 9 8 (.fork 41 56 57))))]
    [4, 38] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_23804201000_8004013080008,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_23804201000_8004003480008,
     True.intro⟩

public theorem win_2006400401_8808040000200020 : Winning 27 0x2006400401 0x8808040000200020 :=
  nodePacked 55 1 false
    [(0x7776fbde09907bde, .force 19 28 (.force 18 30 (.force 16 17 (.fork 48 15 32)))),
    (0x10001f00f8000, .force 7 52 (.force 39 23 (.force 38 36 (.force 6 54 (.fork 14 2 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400401_8880040000200020 : Winning 27 0x2006400401 0x8880040000200020 :=
  nodePacked 51 1 false
    [(0x7776fb1ff09f7bce, .force 27 24 (.fork 15 39 48)),
    (0x1008009008010, .force 38 12 (.force 14 50 (.fork 6 2 54)))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6204201008_1000120012440000,
     True.intro⟩

public theorem win_2006400402_40000202221 : Winning 27 0x2006400402 0x40000202221 :=
  nodePacked 63 2 false
    [(0x7ffe7bdf600659dc, .force 19 28 (.force 27 24 (.force 31 23 (.fork 15 47 48)))),
    (0x1000000008000, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 43 3 (.force 55 39 (.fork 59 11 51))))))),
    (0x800099990000, .force 18 30 (.force 48 15 (.force 3 33 (.force 52 7 (.fork 60 41 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400402_2000060000200021 : Winning 27 0x2006400402 0x2000060000200021 :=
  nodePacked 63 2 false
    [(0x5ffe70de60167bdc, .force 15 48 (.force 19 28 (.force 31 47 (.fork 27 23 24)))),
    (0x1000000008000, .force 18 30 (.force 49 13 (.force 17 33 (.fork 19 16 28)))),
    (0x800199890000, .force 48 15 (.force 18 30 (.force 33 3 (.fork 49 13 17))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24100648000_401842204000000,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24100648000_1842204000400,
     True.intro⟩

public theorem win_2006400402_2000070000200020 : Winning 27 0x2006400402 0x2000070000200020 :=
  nodePacked 43 0 false
    [(0x56eef0dff09f7254, .force 7 52 (.force 27 24 (.force 11 59 (.fork 15 3 48)))),
    (0x911000009008988, .force 19 28 (.force 49 13 (.force 17 33 (.fork 18 16 30))))]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14006200204_40000e0000400048,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14006200204_50000e0000400040,
     True.intro⟩

public theorem win_2006400402_20000e0000200020 : Winning 27 0x2006400402 0x20000e0000200020 :=
  nodePacked 40 0 false
    [(0x5ffdd0dd8990dbdc, .force 19 28 (.force 49 13 (.force 17 33 (.fork 18 16 30)))),
    (0x22002700f2000, .force 24 27 (.force 48 15 (.force 56 8 (.fork 52 7 60))))]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400410_80444000200021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400410_8080444000200020,
     True.intro⟩

public theorem win_2006400402_8000040000202220 : Winning 27 0x2006400402 0x8000040000202220 :=
  nodePacked 0 2 false
    [(0x1000000000088c, .force 18 30 (.force 19 28 (.force 16 17 (.fork 48 15 32)))),
    (0x7feefbdff99f5150, .force 3 2 (.force 7 52 (.fork 15 11 48))),
    (0x1000000008000, .force 2 3 (.force 18 30 (.force 50 34 (.fork 14 6 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400402_a000060000200020 : Winning 27 0x2006400402 0xa000060000200020 :=
  nodePacked 0 2 false
    [(0x1100000000888c, .force 19 28 (.force 49 13 (.force 17 33 (.fork 18 16 30)))),
    (0xfeef0dff99f7350, .force 3 2 (.force 7 52 (.fork 15 11 48)))]
    [40, 43, 60, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400403_a000070000200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400403_a0000e0000200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400403_b000060000200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400403_e000060000200020,
     True.intro⟩

public theorem win_2006400404_4044400040020 : Winning 27 0x2006400404 0x4044400040020 :=
  nodePacked 46 0 false
    [(0xfff0bb9bf9bb0b0b, .force 13 49 (.force 14 6 (.fork 15 12 48))),
    (0x20000000060d0, .force 28 19 (.force 24 27 (.force 48 15 (.force 12 36 (.force 29 63 (.force 21 17 (.fork 16 20 31))))))),
    (0x9000000009000, .force 14 6 (.force 7 52 (.force 28 19 (.force 24 27 (.force 16 20 (.force 30 62 (.fork 31 21 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400404_4440400040020 : Winning 27 0x2006400404 0x4440400040020 :=
  nodePacked 38 0 false
    [(0xffbbbb9bf9bbbb9b, .fork 6 14 54),
    (0x40000000004040, .force 27 24 (.force 15 48 (.fork 51 12 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400440_400002000b1 : Winning 27 0x2006400440 0x400002000b1 :=
  nodePacked 63 1 false
    [(0x7fbbfb9ff99faa0a, .force 38 54 (.fork 14 2 50)),
    (0x44000000004004, .force 15 48 (.force 19 28 (.force 31 47 (.fork 27 23 24))))]
    [8, 12, 38] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24000668000_7002204000002,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24000668000_b002204000002,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_24000668000_3002206000002,
     True.intro⟩

public theorem win_2006400440_440002000b0 : Winning 27 0x2006400440 0x440002000b0 :=
  nodePacked 55 0 false
    [(0x7f7cbb9bf99f0b0a, .force 15 48 (.force 14 2 (.fork 13 12 49))),
    (0x2000000006004, .force 18 30 (.force 48 15 (.force 3 33 (.force 24 27 (.fork 12 9 36))))),
    (0x1000, .force 2 14 (.force 15 48 (.force 13 49 (.force 30 18 (.force 28 19 (.force 29 31 (.fork 45 60 61))))))),
    (0x1000000008000, .force 2 14 (.force 13 49 (.force 30 18 (.force 28 19 (.force 29 31 (.force 45 61 (.force 41 33 (.force 3 60 (.fork 9 12 57)))))))))]
    [0, 34, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6214220000_200024d0008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6214220000_200024d0200,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6214220000_2000200024d0000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6214220000_10000200024d0000,
     True.intro⟩

public theorem win_2006400440_80000400002000b0 : Winning 27 0x2006400440 0x80000400002000b0 :=
  nodePacked 0 1 false
    [(0x7fbbfb9ff99fbb0a, .force 38 54 (.fork 14 2 50)),
    (0x44000000004004, .force 18 30 (.force 19 28 (.force 16 17 (.fork 48 15 32))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400441_80000440002000b0,
     True.intro⟩

public theorem win_2006400480_410000000088808 : Winning 27 0x2006400480 0x410000000088808 :=
  nodePacked 51 0 false
    [(0xbba3ff9ff9b72133, .force 38 12 (.force 14 50 (.fork 6 2 54))),
    (0x4040000000004244, .force 24 27 (.force 49 13 (.force 12 38 (.fork 48 36 50)))),
    (0x4000000000, .force 18 30 (.force 49 13 (.force 50 48 (.force 34 2 (.force 17 0 (.force 1 33 (.force 21 29 (.force 53 5 (.fork 61 41 57))))))))),
    (0x4000000000000, .force 38 12 (.force 39 36 (.force 55 23 (.force 4 21 (.fork 6 5 54)))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6204211000_9200180000011,
     True.intro⟩

public theorem win_2006400840_44400008088 : Winning 27 0x2006400840 0x44400008088 :=
  nodePacked 46 0 false
    [(0x10082000b9ab0001, .force 30 18 (.force 14 62 (.force 41 56 (.force 9 57 (.fork 10 2 8))))),
    (0xeff79b9b00107736, .force 18 30 (.force 27 24 (.force 19 28 (.force 16 17 (.fork 31 21 23))))),
    (0x40040000, .force 13 49 (.force 41 56 (.force 9 57 (.force 1 5 (.force 10 8 (.force 61 21 (.fork 45 29 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400840_204040008088 : Winning 27 0x2006400840 0x204040008088 :=
  nodePacked 60 0 false
    [(0x22ffd29fb03f3233, .force 27 24 (.force 59 43 (.force 42 8 (.force 10 58 (.fork 2 14 62))))),
    (0x40000d0009800504, .force 56 41 (.force 49 13 (.force 48 52 (.force 51 50 (.force 57 54 (.force 58 59 (.fork 53 61 63))))))),
    (0x8d00000000004000, .force 28 19 (.force 24 27 (.force 20 16 (.force 0 40 (.force 12 44 (.force 36 48 (.fork 4 8 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400840_444000008088 : Winning 27 0x2006400840 0x444000008088 :=
  nodePacked 34 0 false
    [(0xafff9b9b00103737, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0x4000000041044000, .force 13 49 (.force 19 28 (.force 41 56 (.force 9 57 (.force 1 5 (.force 61 21 (.fork 45 29 33))))))),
    (0x10002000b8ab0000, .force 41 56 (.force 9 57 (.force 10 8 (.force 2 14 (.fork 18 30 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400840_1000004040008088 : Winning 27 0x2006400840 0x1000004040008088 :=
  nodePacked 45 0 false
    [(0xeeffdd9db9bf7737, .fork 41 33 56),
    (0x100020200000000, .force 13 49 (.force 28 19 (.force 24 27 (.force 20 16 (.force 29 61 (.fork 21 17 23))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400a00_b00080008001000 : Winning 27 0x2006400a00 0xb00080008001000 :=
  nodePacked 58 0 false
    [(0xf0fff3dff1bfe0ff, .fork 10 8 42),
    (0x40000000500, .force 7 52 (.fork 15 3 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400c00_8000e0008000020 : Winning 27 0x2006400c00 0x8000e0008000020 :=
  nodePacked 40 0 false
    [(0xf7eef0dff1bf7357, .force 7 52 (.fork 15 3 48)),
    (0x11000000008088, .force 28 19 (.force 30 18 (.force 31 29 (.force 16 21 (.force 24 20 (.fork 8 9 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006410001_8000840000288000 : Winning 27 0x2006410001 0x8000840000288000 :=
  nodePacked 31 1 false
    [(0x7ff77b5f00827ffe, .force 24 27 (.force 28 20 (.fork 30 18 29))),
    (0x40040000, .force 48 32 (.force 49 13 (.force 24 27 (.force 51 50 (.fork 12 36 38))))),
    (0x8008039100000, .force 18 30 (.force 48 32 (.force 52 7 (.force 60 56 (.fork 3 33 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006410001_8021040000200020 : Winning 27 0x2006410001 0x8021040000200020 :=
  nodePacked 58 1 false
    [(0x8ce88cf89908cce, .force 19 28 (.fork 18 17 30)),
    (0x7310731060067310, .force 28 19 (.fork 24 20 27)),
    (0x80000, .force 52 7 (.force 24 27 (.force 20 28 (.force 40 60 (.force 8 56 (.fork 4 12 36)))))),
    (0x10000000, .force 49 13 (.force 18 30 (.force 17 19 (.force 34 51 (.force 2 50 (.fork 1 3 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420001_8040070200000 : Winning 27 0x2006420001 0x8040070200000 :=
  nodePacked 31 1 false
    [(0xfff6fbde00007ffe, .force 27 24 (.force 19 23 (.force 16 18 (.fork 48 15 32)))),
    (0x8000, .force 27 24 (.force 19 23 (.force 16 18 (.force 48 32 (.force 49 13 (.force 1 33 (.force 3 2 (.force 52 7 (.fork 60 41 56))))))))),
    (0x1099d0000, .force 7 52 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 15 11 48))))),
    (0x1000000000000, .force 7 52 (.force 49 13 (.force 1 33 (.force 3 2 (.force 11 15 (.fork 41 56 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420001_80400d0200000 : Winning 27 0x2006420001 0x80400d0200000 :=
  nodePacked 29 1 false
    [(0x20000000a, .force 7 52 (.force 15 48 (.force 5 10 (.force 4 6 (.force 12 8 (.fork 13 14 49)))))),
    (0x2000000002804, .force 27 24 (.force 48 15 (.force 16 32 (.force 18 19 (.force 3 33 (.force 52 7 (.fork 60 41 56))))))),
    (0xffe4fbdd099d5770, .force 7 52 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 15 11 48))))),
    (0x10000000008080, .force 27 24 (.force 13 49 (.force 45 61 (.force 41 33 (.force 3 60 (.force 1 2 (.fork 9 5 57))))))),
    (0x1000000000000, .force 7 52 (.force 27 24 (.force 49 13 (.force 1 33 (.force 3 2 (.force 11 15 (.fork 41 56 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420001_8088040000240000 : Winning 27 0x2006420001 0x8088040000240000 :=
  nodePacked 59 1 false
    [(0x77767b1660807fe6, .force 48 15 (.force 16 32 (.force 28 19 (.fork 24 20 27)))),
    (0x1808999198008, .force 49 13 (.force 33 1 (.force 41 45 (.force 56 11 (.fork 57 9 58)))))]
    [4, 38] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_22804201200_8004012080028,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_22804201200_8004002480028,
     True.intro⟩

public theorem win_2006420001_8808040000240000 : Winning 27 0x2006420001 0x8808040000240000 :=
  nodePacked 55 1 false
    [(0x7767fb5f6011ff7e, .force 19 28 (.force 7 52 (.force 23 39 (.fork 27 24 31)))),
    (0x10008099880080, .force 49 13 (.force 33 1 (.force 41 45 (.force 9 57 (.force 15 48 (.force 10 5 (.fork 11 8 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420008_b020020040000 : Winning 27 0x2006420008 0xb020020040000 :=
  nodePacked 50 0 false
    [(0xff60fd0fc0203f07, .force 52 7 (.force 38 14 (.force 36 39 (.force 20 4 (.force 28 19 (.fork 24 16 27)))))),
    (0xc000004070, .force 19 28 (.force 7 52 (.force 11 15 (.force 27 24 (.force 43 59 (.fork 23 31 63)))))),
    (0x10000000000080, .force 38 14 (.force 6 54 (.force 24 27 (.force 12 9 (.force 28 19 (.force 20 16 (.force 60 44 (.force 0 40 (.force 1 2 (.force 4 8 (.fork 21 23 55))))))))))),
    (0x19198000, .force 38 14 (.force 6 54 (.force 7 52 (.force 4 5 (.force 55 21 (.fork 39 23 36)))))),
    (0x80001000800000, .force 7 52 (.force 14 38 (.force 15 11 (.force 12 13 (.force 6 9 (.force 10 2 (.fork 5 0 4)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420008_b040020040000 : Winning 27 0x2006420008 0xb040020040000 :=
  nodePacked 50 0 false
    [(0xeee0f95fd1b97777, .force 7 52 (.force 11 15 (.fork 41 56 60))),
    (0x110008008008880, .force 38 14 (.force 6 54 (.force 12 9 (.force 28 19 (.fork 60 41 44))))),
    (0x1000020000000000, .force 52 7 (.force 38 14 (.force 54 6 (.force 36 39 (.force 55 53 (.fork 4 20 21))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420008_1048001000240000 : Winning 27 0x2006420008 0x1048001000240000 :=
  nodePacked 57 0 false
    [(0xec06ffcff9897767, .force 7 52 (.fork 15 11 48)),
    (0x1b1000000108890, .force 49 13 (.force 41 9 (.fork 33 1 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420008_1208001000240000 : Winning 27 0x2006420008 0x1208001000240000 :=
  nodePacked 54 0 false
    [(0xeca6ffcff9897767, .force 7 52 (.fork 15 11 48)),
    (0x100010, .force 15 48 (.fork 7 11 52)),
    (0x111000000008880, .force 19 28 (.force 49 13 (.force 1 33 (.force 2 0 (.force 6 38 (.force 42 62 (.fork 10 14 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420010_81004000240008 : Winning 27 0x2006420010 0x81004000240008 :=
  nodePacked 33 0 false
    [(0xff7cff9df999dfe5, .fork 49 1 13),
    (0x2000000002002, .force 24 27 (.force 52 7 (.force 20 36 (.fork 28 16 19))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420010_888004000240000 : Winning 27 0x2006420010 0x888004000240000 :=
  nodePacked 63 0 false
    [(0x7766f70ff009676f, .force 52 7 (.force 36 20 (.force 24 27 (.fork 48 12 15)))),
    (0x11089009909880, .force 49 13 (.force 33 1 (.force 41 45 (.force 60 3 (.force 61 62 (.fork 57 9 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420010_8088004000240000 : Winning 27 0x2006420010 0x8088004000240000 :=
  nodePacked 59 0 false
    [(0x11009009909081, .force 42 8 (.force 19 28 (.force 49 13 (.force 33 1 (.force 58 10 (.force 41 45 (.fork 57 9 56))))))),
    (0x7766fb0ff0096f6e, .force 24 27 (.force 52 7 (.force 36 20 (.fork 48 12 15))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_22814200200_8004002480028,
     True.intro⟩

public theorem win_2006420080_818000020048000 : Winning 27 0x2006420080 0x818000020048000 :=
  nodePacked 55 0 false
    [(0xf767ff5f40317f7f, .force 23 39 (.force 27 24 (.fork 19 28 31))),
    (0x99080000, .force 39 23 (.force 38 36 (.force 4 21 (.fork 6 5 54))))]
    [23, 39] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_6002c02002_200800010102c,
     moveForcesPacked 27 24 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_6002c02042_4200800010120c),
     True.intro⟩

public theorem win_2006440008_70240000080 : Winning 27 0x2006440008 0x70240000080 :=
  nodePacked 43 0 false
    [(0x80000000b9a80001, .force 15 48 (.force 13 49 (.force 12 14 (.force 6 9 (.fork 38 51 54))))),
    (0x7ffff0dd0013ff76, .force 19 28 (.force 23 63 (.fork 27 24 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006440008_e0240000080 : Winning 27 0x2006440008 0xe0240000080 :=
  nodePacked 40 0 false
    [(0xfffdf0dd0010ff75, .force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23)))),
    (0xa9a30002, .force 48 15 (.force 49 13 (.force 51 50 (.fork 19 28 35)))),
    (0x2000010080000, .force 24 27 (.force 48 15 (.force 12 36 (.force 6 9 (.fork 38 51 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006440040_404001000b : Winning 27 0x2006440040 0x404001000b :=
  nodePacked 2 4 false
    [(0xbbfebb9eb9babbb0, .force 10 14 (.fork 42 58 62)),
    (0x4400, .force 49 13 (.force 50 34 (.fork 48 15 51))),
    (0x4400440100000000, .force 48 15 (.force 49 13 (.fork 50 34 51)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006440044_100404001000b,
     True.intro⟩

public theorem win_2006440040_404001000d : Winning 27 0x2006440040 0x404001000d :=
  nodePacked 1 4 false
    [(0x100000000000b0, .force 49 13 (.force 33 17 (.force 41 45 (.force 57 9 (.fork 61 21 53))))),
    (0xffecff9eb9badd00, .force 7 52 (.force 13 49 (.fork 5 4 9))),
    (0x2000000002200, .force 24 27 (.force 28 19 (.force 48 15 (.force 12 36 (.force 60 44 (.fork 52 7 56)))))),
    (0x100000000, .force 48 15 (.force 7 52 (.force 13 49 (.fork 5 4 9))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006440042_100404001000d,
     True.intro⟩

public theorem win_2006440040_4040010029 : Winning 27 0x2006440040 0x4040010029 :=
  nodePacked 2 1 false
    [(0xbbfebb9eb9babb92, .force 10 14 (.fork 42 58 62)),
    (0x4000, .force 49 13 (.force 50 34 (.fork 48 15 51))),
    (0x100000000, .force 48 15 (.force 10 14 (.fork 42 58 62))),
    (0x4400440000000000, .force 13 49 (.force 14 10 (.fork 15 12 48)))]
    [10, 48] (by decide +kernel)
    ⟨moveForcesPacked 15 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006448044_1004040010429),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006440044_1004040010029,
     True.intro⟩

public theorem win_2006440040_4040010089 : Winning 27 0x2006440040 0x4040010089 :=
  nodePacked 11 1 false
    [(0xe2fee896b0aaf030, .force 24 27 (.force 56 41 (.force 8 40 (.force 42 59 (.fork 10 9 58))))),
    (0xc00010109100100, .force 48 15 (.force 13 49 (.force 41 56 (.force 45 33 (.force 61 29 (.force 1 21 (.fork 9 5 57))))))),
    (0x1000120800000200, .force 27 24 (.force 59 43 (.force 42 8 (.force 2 62 (.fork 10 14 58))))),
    (0x40000000400, .force 13 49 (.force 24 27 (.force 41 56 (.force 9 57 (.force 45 33 (.force 61 29 (.fork 1 5 21))))))),
    (0x100000000000000, .force 13 49 (.force 27 24 (.force 59 43 (.force 8 42 (.force 9 10 (.force 41 57 (.force 45 33 (.force 61 29 (.fork 1 5 21)))))))))]
    [1, 2, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006440840_404001008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006440840_404001008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006440840_1004040010089,
     True.intro⟩

public theorem win_2006440040_24840080200 : Winning 27 0x2006440040 0x24840080200 :=
  nodePacked 44 0 false
    [(0xeee6ed8700b36537, .force 52 7 (.force 48 15 (.force 60 56 (.force 12 28 (.fork 24 27 36))))),
    (0x10000000000080, .force 24 27 (.force 48 15 (.force 36 12 (.force 32 40 (.force 16 0 (.force 20 28 (.fork 21 23 31))))))),
    (0x11000000b8000800, .force 13 49 (.force 15 48 (.force 14 12 (.force 10 2 (.force 5 0 (.fork 7 4 52)))))),
    (0x1001000, .force 7 52 (.force 5 4 (.force 21 53 (.force 17 29 (.force 49 13 (.force 33 1 (.fork 48 3 15))))))),
    (0x8000, .force 7 52 (.force 5 4 (.force 24 27 (.force 21 53 (.force 17 29 (.force 49 13 (.force 33 1 (.force 48 3 (.force 51 50 (.force 0 34 (.fork 16 31 32))))))))))),
    (0x1000000000, .force 13 49 (.force 7 52 (.force 15 48 (.force 14 12 (.force 24 27 (.force 10 2 (.fork 5 0 4)))))))]
    [3, 48, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2807400200_124018001040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2807400200_1124018000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2807400200_1000124018000040,
     True.intro⟩

public theorem win_2006440040_124040080200 : Winning 27 0x2006440040 0x124040080200 :=
  nodePacked 35 0 false
    [(0x11000000881, .force 48 15 (.force 49 13 (.force 50 51 (.force 34 2 (.fork 33 3 32))))),
    (0x6200700002006, .force 7 52 (.force 27 24 (.force 15 48 (.force 11 3 (.force 43 59 (.fork 39 47 51)))))),
    (0x1009000000008008, .force 7 52 (.force 5 4 (.force 21 53 (.force 17 29 (.force 20 23 (.force 49 13 (.force 33 1 (.force 32 34 (.force 42 47 (.force 2 62 (.fork 10 14 58))))))))))),
    (0xeff0cc80b9b35530, .force 48 15 (.force 33 3 (.force 34 32 (.force 50 2 (.fork 49 13 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006440040_1004040010009 : Winning 27 0x2006440040 0x1004040010009 :=
  nodePacked 32 1 false
    [(0xbbfe3b9eb9babbb0, .force 42 47 (.force 2 62 (.fork 10 14 58))),
    (0x4000c40000004400, .force 7 52 (.force 5 4 (.force 13 49 (.force 1 9 (.force 21 53 (.force 29 17 (.fork 61 41 45))))))),
    (0x400000000000000, .force 42 47 (.force 2 62 (.force 8 59 (.force 24 27 (.force 56 40 (.force 11 41 (.fork 10 9 14)))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2106440040_100404001000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2106440040_100404001000d,
     True.intro⟩

public theorem win_2006440040_1004048000028 : Winning 27 0x2006440040 0x1004048000028 :=
  nodePacked 41 0 false
    [(0xcffcdd9d01b05d95, .force 19 28 (.force 33 45 (.force 49 13 (.fork 17 1 16)))),
    (0x20022002b00ba002, .force 9 57 (.force 11 56 (.force 10 8 (.force 2 14 (.fork 42 58 62))))),
    (0x1000000000000200, .force 13 49 (.force 19 28 (.force 45 33 (.force 29 61 (.fork 17 16 21)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006440040_1004048020008 : Winning 27 0x2006440040 0x1004048020008 :=
  nodePacked 42 0 false
    [(0xbbfebb9fb1b9bbb3, .force 2 62 (.fork 10 14 58)),
    (0x4000400000004004, .force 7 52 (.force 10 58 (.force 5 4 (.force 0 15 (.fork 21 53 63))))),
    (0x400, .force 7 52 (.force 2 62 (.force 5 4 (.force 34 50 (.force 32 47 (.force 33 35 (.force 41 45 (.force 9 57 (.fork 13 1 49))))))))),
    (0x400000000000000, .force 7 52 (.force 2 62 (.force 14 10 (.force 13 49 (.force 4 5 (.force 8 59 (.fork 12 0 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006440040_1004048100008 : Winning 27 0x2006440040 0x1004048100008 :=
  nodePacked 21 0 false
    [(0xfffeff9f0180ffb7, .force 16 31 (.fork 19 17 28)),
    (0xb00b0000, .force 5 53 (.fork 7 4 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006440040_1004068000008 : Winning 27 0x2006440040 0x1004068000008 :=
  nodePacked 21 0 false
    [(0x1100000180010001, .force 28 19 (.force 23 20 (.force 5 53 (.fork 7 4 52)))),
    (0xeeceff9e119aff06, .force 31 16 (.force 7 52 (.fork 5 4 53))),
    (0x10000000000090, .force 20 23 (.force 49 13 (.force 53 5 (.force 61 57 (.force 1 41 (.force 17 33 (.fork 16 19 31)))))))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006640040_1004068000028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006640040_21004068000008,
     True.intro⟩

public theorem win_2006440040_1004240200008 : Winning 27 0x2006440040 0x1004240200008 :=
  nodePacked 41 0 false
    [(0xcc40fd9db999dd05, .force 9 57 (.force 13 49 (.force 7 52 (.fork 5 1 4)))),
    (0x303e000000022022, .force 24 27 (.force 56 11 (.force 8 40 (.force 57 9 (.fork 59 42 58))))),
    (0x80, .force 9 57 (.force 11 56 (.force 8 10 (.force 27 24 (.fork 59 42 43))))),
    (0x100000000000000, .force 9 57 (.force 13 49 (.force 24 27 (.force 19 28 (.force 5 1 (.force 17 16 (.fork 7 4 52))))))),
    (0x200000000000000, .force 13 49 (.force 11 56 (.force 28 19 (.force 27 24 (.force 59 43 (.force 8 42 (.force 10 9 (.force 14 2 (.force 12 15 (.force 7 52 (.force 60 44 (.fork 4 0 5))))))))))))]
    [4, 9, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6007400200_1021008201002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6007400200_1021008201040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6007400200_2001021008201000,
     True.intro⟩

public theorem win_2006440040_1024040080200 : Winning 27 0x2006440040 0x1024040080200 :=
  nodePacked 42 0 false
    [(0xbbfea997b9b3b9bb, .force 2 62 (.fork 10 14 58)),
    (0x4000400000004004, .force 7 52 (.force 10 58 (.force 5 4 (.force 0 15 (.fork 21 53 63))))),
    (0x400, .force 7 52 (.force 2 62 (.force 5 4 (.force 21 53 (.force 17 29 (.force 34 50 (.fork 0 51 63))))))),
    (0x400000000000000, .force 7 52 (.force 2 62 (.force 14 10 (.force 13 49 (.force 4 5 (.force 8 59 (.fork 12 0 15)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_24004700020_1000042100810400,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_24004700020_1000842000810400,
     True.intro⟩

public theorem win_2006440040_11004048000008 : Winning 27 0x2006440040 0x11004048000008 :=
  nodePacked 41 0 false
    [(0xccc0dd9d919bdd95, .force 9 57 (.force 13 49 (.force 1 5 (.force 45 33 (.fork 61 21 29))))),
    (0x2, .force 13 49 (.force 19 28 (.force 17 16 (.force 45 33 (.fork 29 21 61))))),
    (0x322c000000200220, .force 56 11 (.force 19 28 (.force 17 16 (.force 49 13 (.fork 33 1 45))))),
    (0x2000, .force 19 28 (.force 17 16 (.force 33 45 (.force 1 49 (.fork 21 29 61))))),
    (0x20000000, .force 57 9 (.force 33 45 (.force 49 13 (.force 61 53 (.fork 1 17 21))))),
    (0x200200000000, .force 9 57 (.force 13 49 (.force 1 5 (.force 19 28 (.force 16 17 (.fork 21 31 61))))))]
    [49, 56] (by decide +kernel)
    ⟨moveForcesPacked 57 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_7246400000_41028010043000),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6007400200_7020048001000,
     True.intro⟩

end TicTacToe.Qubic
