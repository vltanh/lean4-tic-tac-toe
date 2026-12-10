module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank11

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_11802401813_2104124005200100 : Winning 23 0x11802401813 0x2104124005200100 :=
  nodePacked 14 2 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 3 2 (.fork 15 7 13))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802405813_2104124005210100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802405813_2104124085200100,
     True.intro⟩

public theorem win_11802405811_104124005200102 : Winning 23 0x11802405811 0x104124005200102 :=
  nodePacked 61 2 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 15 13 (.force 7 3 (.fork 5 6 10)))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_202401880818c_48008c2002482800,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_202401880818c_48000c2102482800,
     True.intro⟩

public theorem win_11802405811_104124005210100 : Winning 23 0x11802405811 0x104124005210100 :=
  nodePacked 31 1 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 28 19 (.force 15 13 (.force 7 3 (.fork 5 6 10))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11882405811_104124005210102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11882405811_2104124005210100,
     True.intro⟩

public theorem win_11802405811_104124085200100 : Winning 23 0x11802405811 0x104124085200100 :=
  nodePacked 16 1 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 15 13 (.force 3 7 (.fork 19 28 51)))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802415811_104124085200102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802415811_2104124085200100,
     True.intro⟩

public theorem win_11802405811_2104124005200100 : Winning 23 0x11802405811 0x2104124005200100 :=
  nodePacked 1 2 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 3 2 (.fork 15 7 13))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802405813_2104124005210100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802405813_2104124085200100,
     True.intro⟩

public theorem win_11802411811_100124005280102 : Winning 23 0x11802411811 0x100124005280102 :=
  nodePacked 61 2 false
    [(0xceebeca7f886a6ec, .fork 20 52 60),
    (0x10000000000000, .force 32 48 (.force 60 20 (.force 62 63 (.force 42 2 (.force 37 47 (.force 13 49 (.force 45 29 (.fork 15 14 30)))))))),
    (0x1000000000000000, .force 52 20 (.force 7 37 (.force 5 6 (.fork 15 3 10))))]
    [14, 20, 50] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_12080823a1400_1208001078008021,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_12080823a1400_1008001078018021,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_12080823a1400_1048001078008021,
     True.intro⟩

public theorem win_11802411811_100124005284100 : Winning 23 0x11802411811 0x100124005284100 :=
  nodePacked 50 1 false
    [(0xceebeca7f886a6ec, .fork 20 52 60),
    (0x1000000000100000, .force 48 32 (.force 49 51 (.force 37 13 (.force 7 52 (.force 15 3 (.fork 5 6 10)))))),
    (0x10000000000000, .force 48 32 (.force 51 49 (.force 34 17 (.force 2 18 (.force 60 20 (.force 54 57 (.fork 62 42 58)))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1004314022085_120420024d4100,
     transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1004314022085_8120420024d4000,
     True.intro⟩

public theorem win_11802411811_100124005300102 : Winning 23 0x11802411811 0x100124005300102 :=
  nodePacked 61 2 false
    [(0xdef2eca0e880a6ec, .force 19 28 (.force 17 18 (.force 34 51 (.fork 32 33 48)))),
    (0x1000700060000, .force 19 28 (.force 3 51 (.force 6 9 (.fork 7 5 15))))]
    [14, 19, 28, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_12080823a1400_1208000078018021,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_12080823a1400_1008001078018021,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_12080823a1400_1008000079018021,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_12080823a1400_1048000078018021,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_12080823a1400_1008004078018021,
     True.intro⟩

public theorem win_11802411811_100124005304100 : Winning 23 0x11802411811 0x100124005304100 :=
  nodePacked 50 1 false
    [(0xdef3eca3e880a6e4, .force 19 28 (.force 17 18 (.fork 51 3 34))),
    (0x8000000000008, .force 19 28 (.force 18 17 (.force 34 2 (.fork 32 33 48)))),
    (0x4100e0000, .force 48 32 (.force 49 51 (.force 37 13 (.force 7 52 (.force 6 5 (.fork 3 9 15))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1004314022085_120424024d0100,
     transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1004314022085_8120424024d0000,
     True.intro⟩

public theorem win_11802411811_100124005380100 : Winning 23 0x11802411811 0x100124005380100 :=
  nodePacked 15 1 false
    [(0xdefbeca7f8862204, .force 7 3 (.fork 5 6 10)),
    (0x8, .force 5 10 (.force 7 6 (.force 37 52 (.fork 13 14 49)))),
    (0x460, .force 7 3 (.force 37 52 (.fork 13 14 49))),
    (0x4000000000080, .force 14 13 (.force 10 5 (.force 2 6 (.force 32 48 (.force 34 33 (.force 42 62 (.force 51 17 (.force 39 27 (.fork 47 37 43)))))))))]
    [1, 14, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802419811_100124005380102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802419811_100124005384100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802419811_2100124005380100,
     True.intro⟩

public theorem win_11802411811_100124015200102 : Winning 23 0x11802411811 0x100124015200102 :=
  nodePacked 61 2 false
    [(0xceebeca7e88ea6ec, .fork 20 52 60),
    (0x10000000000000, .force 32 48 (.force 60 20 (.force 34 33 (.force 17 51 (.force 18 19 (.force 62 63 (.fork 2 42 50))))))),
    (0x1000000000000000, .force 52 20 (.force 7 37 (.force 5 6 (.fork 15 3 10))))]
    [14, 20, 50] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_12080823a1400_1208000079008021,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_12080823a1400_1008000079018021,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_12080823a1400_1048000079008021,
     True.intro⟩

public theorem win_11802411811_100124015204100 : Winning 23 0x11802411811 0x100124015204100 :=
  nodePacked 50 1 false
    [(0xceebeca7e88ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 48 32 (.force 51 49 (.force 19 3 (.fork 17 18 34))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1004314022085_160420024d0100,
     transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1004314022085_8160420024d0000,
     True.intro⟩

public theorem win_11802411811_100124085200102 : Winning 23 0x11802411811 0x100124085200102 :=
  nodePacked 61 2 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 19 28 (.force 17 18 (.fork 51 3 34)))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_12080823a1400_1208010078008021,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_12080823a1400_1048010078008021,
     True.intro⟩

public theorem win_11802411811_100124085204100 : Winning 23 0x11802411811 0x100124085204100 :=
  nodePacked 50 1 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 48 32 (.force 51 49 (.fork 19 3 28)))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1004314022085_40120420024d0100,
     transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1004314022085_48120420024d0000,
     True.intro⟩

public theorem win_11802411811_104124005280100 : Winning 23 0x11802411811 0x104124005280100 :=
  nodePacked 14 1 false
    [(0xceebeca7f886a6ec, .fork 20 52 60),
    (0x1010000000100000, .force 15 13 (.force 7 3 (.fork 5 6 10)))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802415811_104124005280102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802415811_2104124005280100,
     True.intro⟩

public theorem win_11802411811_104124005300100 : Winning 23 0x11802411811 0x104124005300100 :=
  nodePacked 14 1 false
    [(0xdefbeca7f88e0204, .force 15 13 (.force 7 3 (.fork 5 6 10))),
    (0xa4e8, .force 19 28 (.force 17 18 (.force 34 51 (.fork 32 33 48))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802415811_104124005300102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802415811_2104124005300100,
     True.intro⟩

public theorem win_11802411811_104124015200100 : Winning 23 0x11802411811 0x104124015200100 :=
  nodePacked 14 1 false
    [(0xceebeca7e88ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 15 13 (.force 7 3 (.fork 5 6 10)))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802415811_104124015200102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802415811_2104124015200100,
     True.intro⟩

public theorem win_11802411811_104124085200100 : Winning 23 0x11802411811 0x104124085200100 :=
  nodePacked 14 1 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 15 13 (.force 3 7 (.fork 19 28 51)))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802415811_104124085200102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802415811_2104124085200100,
     True.intro⟩

public theorem win_11802411811_110124005280100 : Winning 23 0x11802411811 0x110124005280100 :=
  nodePacked 15 1 false
    [(0xceebeca7f8862204, .force 60 20 (.force 7 3 (.fork 5 6 10))),
    (0x4000000000088, .force 14 13 (.force 60 20 (.force 10 5 (.force 2 6 (.force 62 42 (.fork 30 45 46)))))),
    (0x1000000000100460, .force 48 32 (.force 3 7 (.force 1 2 (.force 33 18 (.force 49 17 (.fork 13 14 37))))))]
    [1, 14, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802419811_110124005280102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802419811_110124005284100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802419811_2110124005280100,
     True.intro⟩

public theorem win_11802411811_2100124005280100 : Winning 23 0x11802411811 0x2100124005280100 :=
  nodePacked 1 2 false
    [(0xceebeca7f886a6ec, .fork 20 52 60),
    (0x1010000000100000, .force 3 2 (.force 6 9 (.fork 7 5 15)))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802411813_2100124005284100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802411813_2104124005280100,
     True.intro⟩

public theorem win_11802411811_2100124005300100 : Winning 23 0x11802411811 0x2100124005300100 :=
  nodePacked 1 2 false
    [(0x82ec, .force 19 28 (.force 17 18 (.force 34 51 (.fork 32 33 48)))),
    (0xdefbeca7f88e2400, .force 3 2 (.force 6 9 (.fork 7 5 15)))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802411813_2100124005304100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802411813_2104124005300100,
     True.intro⟩

public theorem win_11802411811_2100124015200100 : Winning 23 0x11802411811 0x2100124015200100 :=
  nodePacked 1 2 false
    [(0xceebeca7e88ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 3 2 (.force 6 9 (.fork 7 5 15)))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802411813_2100124015204100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802411813_2104124015200100,
     True.intro⟩

public theorem win_11802411811_2100124085200100 : Winning 23 0x11802411811 0x2100124085200100 :=
  nodePacked 1 2 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 3 2 (.fork 19 28 51))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802411813_2100124085204100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802411813_2104124085200100,
     True.intro⟩

public theorem win_11882401811_100124005210102 : Winning 23 0x11882401811 0x100124005210102 :=
  nodePacked 61 2 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 28 19 (.force 29 30 (.force 45 13 (.force 63 46 (.force 15 47 (.force 7 3 (.fork 5 6 10)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_1208490700408_10480000488a8021,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_1208490700408_12080000488a8021,
     True.intro⟩

public theorem win_11882401811_100124005214100 : Winning 23 0x11882401811 0x100124005214100 :=
  nodePacked 50 1 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x10000000000000, .force 60 20 (.force 28 19 (.force 30 29 (.force 15 45 (.force 7 3 (.fork 5 6 10)))))),
    (0x1000000000000000, .force 28 19 (.force 52 20 (.force 7 37 (.force 15 3 (.fork 5 6 10)))))]
    [1, 20, 61] (by decide +kernel)
    ⟨transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_10184c4481020_1048000008178401,
     moveForcesPacked 28 19 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 29 30 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20881d4208188_80084202ac92800)),
     transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_10184c4481020_1208000008178401,
     True.intro⟩

public theorem win_11882401811_104124005210100 : Winning 23 0x11882401811 0x104124005210100 :=
  nodePacked 14 1 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 28 19 (.force 15 13 (.force 7 3 (.fork 5 6 10))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11882405811_104124005210102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11882405811_2104124005210100,
     True.intro⟩

public theorem win_11882401811_2100124005210100 : Winning 23 0x11882401811 0x2100124005210100 :=
  nodePacked 1 2 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 28 19 (.force 3 2 (.force 6 9 (.fork 7 5 15))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11882401813_2100124005214100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11882401813_2104124005210100,
     True.intro⟩

public theorem win_12402c010c1_80104e4820000008 : Winning 23 0x12402c010c1 0x80104e4820000008 :=
  nodePacked 44 1 false
    [(0x7fe72013dd3dee06, .force 51 17 (.fork 4 5 8)),
    (0x8000000020130, .force 19 28 (.fork 20 21 60)),
    (0x800000000000, .force 39 55 (.fork 4 5 8))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12c22402209_80027e4000801000,
     True.intro⟩

public theorem win_12402c010c1_80105e4020000008 : Winning 23 0x12402c010c1 0x80105e4020000008 :=
  nodePacked 35 1 false
    [(0x7fef0093dd3fee06, .fork 4 5 8),
    (0x130, .fork 20 21 60)]
    [45, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12c02c010c1_80107e4020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12c02c010c1_8010de4020000008,
     True.intro⟩

public theorem win_12422c000c1_80104e4800001008 : Winning 23 0x12422c000c1 0x80104e4800001008 :=
  nodePacked 44 1 false
    [(0x6fef2013cd07ef36, .force 19 28 (.fork 20 21 60)),
    (0x380000, .force 51 17 (.force 49 13 (.force 48 50 (.fork 32 16 36)))),
    (0x1000800010000000, .force 39 55 (.fork 21 17 20))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12c22c02201_80027e4000001008,
     True.intro⟩

public theorem win_12422c000c1_80105e4000001008 : Winning 23 0x12422c000c1 0x80105e4000001008 :=
  nodePacked 35 1 false
    [(0x6fef0093cd0fef36, .fork 20 21 60),
    (0x1000000000100000, .force 28 19 (.fork 17 21 51)),
    (0x200000, .force 60 20 (.force 33 32 (.force 49 13 (.fork 17 1 51)))),
    (0x10000000, .force 60 20 (.force 33 32 (.force 49 13 (.fork 17 1 21))))]
    [45, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12c22c000c1_80107e4000001008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12c22c000c1_8010de4000001008,
     True.intro⟩

public theorem win_12506608002_b0e0000030021 : Winning 23 0x12506608002 0xb0e0000030021 :=
  nodePacked 50 2 false
    [(0x40040004, .force 19 28 (.force 38 14 (.fork 36 39 44))),
    (0xfff0f0dab9987fd8, .fork 18 2 30)]
    [] (by decide +kernel)
    True.intro

public theorem win_12803209018_1001124010110021 : Winning 23 0x12803209018 0x1001124010110021 :=
  nodePacked 32 1 false
    [(0xeeecec96ecce0fc6, .fork 13 14 49),
    (0x12000000006000, .force 56 8 (.force 51 19 (.fork 27 26 39)))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12903209018_1101124010110021,
     True.intro⟩

public theorem win_12822701100_564011820010 : Winning 23 0x12822701100 0x564011820010 :=
  nodePacked 34 0 false
    [(0x1020000000000001, .force 7 52 (.force 33 32 (.force 13 49 (.force 15 14 (.force 3 11 (.fork 48 18 26)))))),
    (0xebdd0893c80d0ace, .force 0 60 (.force 5 53 (.force 15 10 (.fork 13 14 49)))),
    (0x400000004000420, .force 60 0 (.force 13 49 (.force 45 61 (.fork 15 14 30)))),
    (0x2000000006000, .force 0 60 (.force 5 53 (.force 7 52 (.force 33 32 (.force 15 10 (.force 3 11 (.fork 48 18 26))))))),
    (0x8000, .force 33 32 (.force 49 13 (.force 52 7 (.force 60 0 (.force 48 56 (.force 3 18 (.fork 51 19 50)))))))]
    [45, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12c22701100_764011820010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12c22701100_d64011820010,
     True.intro⟩

public theorem win_12c22402201_80025e4000001008 : Winning 23 0x12c22402201 0x80025e4000001008 :=
  nodePacked 23 1 false
    [(0x7ff50093cd15cdf6, .force 28 19 (.fork 17 21 51)),
    (0x10220000, .force 60 20 (.force 52 7 (.force 48 56 (.fork 32 16 33)))),
    (0x8800000080000, .force 45 61 (.fork 21 17 20))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12c22c02201_80027e4000001008,
     True.intro⟩

public theorem win_12c22402201_80025e4000801000 : Winning 23 0x12c22402201 0x80025e4000801000 :=
  nodePacked 3 1 false
    [(0x1000000000100026, .force 28 19 (.fork 17 21 51)),
    (0x6ffd0093dd2fcdd0, .force 60 20 (.fork 1 2 5)),
    (0x800000000000, .force 45 61 (.fork 1 2 5))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12c22402209_80027e4000801000,
     True.intro⟩

public theorem win_12c22402201_80027e4000001000 : Winning 23 0x12c22402201 0x80027e4000001000 :=
  nodePacked 47 1 false
    [(0x7ff50093cd15cdf6, .force 28 19 (.fork 17 21 51)),
    (0x80000102a0000, .force 60 20 (.force 52 7 (.force 48 56 (.fork 32 16 33))))]
    [3, 23] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_24258218202_20010000074e1008,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_24258218202_20010010074e0008,
     True.intro⟩

public theorem win_14004e30108_18000c008a180001 : Winning 23 0x14004e30108 0x18000c008a180001 :=
  nodePacked 11 1 false
    [(0xe6fff0bf7004f6f6, .fork 56 24 41),
    (0x100020001000000, .force 6 54 (.fork 9 10 12))]
    [] (by decide +kernel)
    True.intro

public theorem win_1400c600303_b000e0002000824 : Winning 23 0x1400c600303 0xb000e0002000824 :=
  nodePacked 58 3 false
    [(0xf07ff0bff19fe4c8, .fork 4 12 55),
    (0x80000000001010, .fork 20 23 60)]
    [] (by decide +kernel)
    True.intro

public theorem win_1400c600303_d000e0002000824 : Winning 23 0x1400c600303 0xd000e0002000824 :=
  nodePacked 57 3 false
    [(0xe0fff0bff10ff4d8, .fork 20 23 60),
    (0x1000000000900000, .fork 4 12 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_1400c600341_b400e0002000820 : Winning 23 0x1400c600341 0xb400e0002000820 :=
  nodePacked 58 1 false
    [(0xe037f0bff19fe48e, .fork 4 12 55),
    (0x88000000001010, .force 60 20 (.force 16 31 (.force 48 32 (.force 30 18 (.fork 15 37 45)))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_2e0283c0008_10810d7410000,
     True.intro⟩

public theorem win_1400c600341_d400e0002000820 : Winning 23 0x1400c600341 0xd400e0002000820 :=
  nodePacked 57 1 false
    [(0xb03bf0bff19fe48e, .fork 4 12 55),
    (0x4080000000001010, .force 50 14 (.fork 20 23 60))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_2e0292c0008_810d6510010,
     True.intro⟩

public theorem win_14344204408_1004ae2080008000 : Winning 23 0x14344204408 0x1004ae2080008000 :=
  nodePacked 63 0 false
    [(0x6ffa40043b9b3bf7, .force 44 36 (.fork 18 22 48)),
    (0x100000040000, .force 46 62 (.force 12 29 (.fork 6 2 9))),
    (0x1009000400000, .force 35 34 (.force 55 4 (.fork 51 19 59)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_10424a8401404_4008000117230001,
     True.intro⟩

public theorem win_14344204408_1004ae2800008000 : Winning 23 0x14344204408 0x1004ae2800008000 :=
  nodePacked 39 0 false
    [(0x6ffa40043b9b3bf7, .force 44 36 (.fork 18 22 48)),
    (0x100000440000, .force 46 62 (.force 2 6 (.force 0 1 (.fork 16 31 48)))),
    (0x8001001000000000, .force 31 16 (.force 6 2 (.fork 22 18 54)))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c344204408_1004ae2880008000,
     True.intro⟩

public theorem win_14a06601004_90e00008c0048 : Winning 23 0x14a06601004 0x90e00008c0048 :=
  nodePacked 63 0 false
    [(0x7ff0b0b5d010efb3, .force 27 24 (.fork 29 17 46)),
    (0x400000010000, .force 17 29 (.force 14 50 (.force 49 1 (.fork 13 15 37)))),
    (0x20020000, .force 16 31 (.force 27 24 (.force 4 55 (.force 0 8 (.force 32 34 (.force 44 36 (.fork 60 20 28))))))),
    (0x2000001000000, .force 50 14 (.fork 29 17 46)),
    (0x8000000, .force 31 16 (.force 17 29 (.force 15 47 (.fork 14 13 50))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1066038404008_d000501007001040,
     True.intro⟩

public theorem win_14a06601004_d0e00000c0048 : Winning 23 0x14a06601004 0xd0e00000c0048 :=
  nodePacked 49 0 false
    [(0x7ff0f0b5d911efb1, .fork 17 1 29),
    (0x20020002, .force 16 31 (.force 4 55 (.force 0 8 (.fork 20 23 60)))),
    (0x8000000000000000, .force 23 20 (.fork 17 1 29))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1016004602a04_e000084d0c8,
     True.intro⟩

public theorem win_15006400382_111000000010105d : Winning 23 0x15006400382 0x111000000010105d :=
  nodePacked 48 5 false
    [(0xeeeeee0fe9af6020, .force 10 11 (.fork 37 15 39)),
    (0x400, .force 14 50 (.fork 37 15 39)),
    (0xa010008800, .force 44 32 (.fork 41 35 57)),
    (0x100000000000, .force 28 19 (.fork 37 15 39))]
    [] (by decide +kernel)
    True.intro

public theorem win_16105481002_100110001015000d : Winning 23 0x16105481002 0x100110001015000d :=
  nodePacked 33 4 false
    [(0xeee6ee90e0a2eff0, .force 34 35 (.fork 25 27 51)),
    (0x1800080a000000, .force 56 8 (.fork 41 11 45)),
    (0x400000000, .force 50 14 (.fork 25 27 51)),
    (0x100000000000000, .force 52 7 (.fork 25 27 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_16105488002_100100001015008d : Winning 23 0x16105488002 0x100100001015008d :=
  nodePacked 33 4 false
    [(0x4009000000110, .force 34 35 (.fork 42 46 47)),
    (0xeefaee08eaa26e60, .force 56 8 (.fork 36 39 44)),
    (0x1000, .force 44 36 (.fork 35 34 41)),
    (0x400000000, .force 50 14 (.fork 36 39 44))]
    [44, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16305488002_100110001015008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16305488002_110100001015008d,
     True.intro⟩

public theorem win_16105488002_100110001011008d : Winning 23 0x16105488002 0x100110001011008d :=
  nodePacked 12 4 false
    [(0xeefaee9ceaa20e70, .force 56 8 (.fork 14 13 50)),
    (0x4000200006100, .force 18 30 (.fork 25 27 51))]
    [18, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16105489002_100110001015008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16105489002_110110001011008d,
     True.intro⟩

public theorem win_16105488002_110100001011008d : Winning 23 0x16105488002 0x110100001011008d :=
  nodePacked 52 4 false
    [(0xeeeeee0ceaa26f70, .fork 36 39 44),
    (0x8000001000, .force 44 36 (.force 42 47 (.fork 41 35 43))),
    (0x1200000000, .force 18 30 (.force 27 25 (.force 31 23 (.fork 47 42 63))))]
    [18, 44] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_108a086200814_80808000008180ab,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_108a086200814_888080000081808b,
     True.intro⟩

public theorem win_18002629018_1008007020180041 : Winning 23 0x18002629018 0x1008007020180041 :=
  nodePacked 41 1 false
    [(0x6537f00fdd056726, .force 7 11 (.force 23 55 (.fork 43 42 63))),
    (0x8800c0000800880, .force 13 14 (.force 1 61 (.fork 9 5 57))),
    (0x8040000000000000, .force 57 9 (.force 11 7 (.force 26 56 (.force 27 24 (.fork 43 42 59)))))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_1c046401809_10480e0018048200,
     True.intro⟩

public theorem win_18002629018_1008007020180201 : Winning 23 0x18002629018 0x1008007020180201 :=
  nodePacked 26 1 false
    [(0xecb7cc05d0856466, .force 11 7 (.force 56 41 (.fork 24 8 27))),
    (0x8000980, .force 14 13 (.force 30 18 (.force 62 46 (.force 42 2 (.force 43 41 (.force 63 23 (.fork 31 16 47))))))),
    (0x100320a01000000, .force 7 11 (.force 23 55 (.force 63 43 (.fork 31 16 47))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18006629018_1048007020180201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18006629018_1208007020180201,
     True.intro⟩

public theorem win_18002629018_1048007020180001 : Winning 23 0x18002629018 0x1048007020180001 :=
  nodePacked 57 1 false
    [(0xedb7fe0fdd856506, .force 7 11 (.fork 6 5 9)),
    (0x8e0, .force 41 9 (.force 43 42 (.force 63 23 (.fork 47 31 35))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_1022882025011_c005004292108,
     True.intro⟩

public theorem win_18002629018_1208007020180001 : Winning 23 0x18002629018 0x1208007020180001 :=
  nodePacked 54 1 false
    [(0xedb7fe0fdd856506, .force 7 11 (.fork 6 5 9)),
    (0x260, .force 7 11 (.force 23 55 (.force 63 43 (.force 31 47 (.force 26 16 (.force 30 18 (.force 14 13 (.force 62 46 (.force 58 50 (.fork 42 2 10)))))))))),
    (0x880, .force 13 14 (.force 9 6 (.force 1 5 (.force 41 61 (.force 43 42 (.force 47 35 (.fork 63 23 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18304218208_8e2888000840 : Winning 23 0x18304218208 0x8e2888000840 :=
  nodePacked 59 0 false
    [(0x4000006427, .force 44 36 (.force 18 48 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25)))))),
    (0xf7fe601473561190, .force 0 48 (.force 5 10 (.fork 1 2 13)))]
    [19, 23, 44, 48] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004224186021_6012002270006,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004224186021_6012402270002,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004224186021_2006012002270002,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004224186021_6012002278002,
     True.intro⟩

public theorem win_18304218208_9e2880000840 : Winning 23 0x18304218208 0x9e2880000840 :=
  nodePacked 38 0 false
    [(0x1000000040001, .force 14 50 (.force 12 13 (.fork 51 25 27))),
    (0xf7fe001473da75b6, .fork 48 0 18),
    (0x800000000000000, .force 27 51 (.fork 48 0 18))]
    [27, 45, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c304218208_9e2888000840,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c304218208_be2880000840,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c304218208_de2880000840,
     True.intro⟩

public theorem win_18304641001_19e2840020000 : Winning 23 0x18304641001 0x19e2840020000 :=
  nodePacked 38 1 false
    [(0xff7e0014bb99eeee, .fork 4 8 55),
    (0x80000000000110, .fork 20 23 60)]
    [45, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c304641001_1be2840020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c304641001_1de2840020000,
     True.intro⟩

public theorem win_20986260004_d00022009000b : Winning 23 0x20986260004 0xd00022009000b :=
  nodePacked 49 4 false
    [(0xddd0ddd459d0cd90, .force 57 9 (.force 53 61 (.fork 37 5 13))),
    (0x2220202000003260, .force 22 30 (.force 44 38 (.force 42 62 (.fork 40 36 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20c1420a202_20080000024b0029 : Winning 23 0x20c1420a202 0x20080000024b0029 :=
  nodePacked 18 2 false
    [(0xcfe6ed93e9900d54, .force 48 37 (.force 12 14 (.fork 44 38 60))),
    (0x1011102000000080, .force 32 33 (.force 50 2 (.fork 14 12 38))),
    (0x5000, .force 38 44 (.force 32 33 (.force 42 46 (.fork 37 47 48)))),
    (0x4000000000, .force 12 14 (.force 56 11 (.force 60 44 (.fork 48 37 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20c16240050_80000000b1b09 : Winning 23 0x20c16240050 0x80000000b1b09 :=
  nodePacked 10 1 false
    [(0xfff2fdf2e9d02022, .fork 2 14 50),
    (0x4000000004004, .force 1 61 (.fork 38 44 55)),
    (0x8000, .force 7 5 (.fork 2 14 50)),
    (0x1000000000000, .force 32 33 (.fork 2 14 50))]
    [7, 32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c16240450_80000000b1b89,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c16240450_80001000b1b09,
     True.intro⟩

public theorem win_20c16240050_80001000b1309 : Winning 23 0x20c16240050 0x80001000b1309 :=
  nodePacked 48 1 false
    [(0xff72edb2e9d0e0a2, .force 2 50 (.fork 38 44 55)),
    (0x80104000000004, .force 1 61 (.force 5 7 (.fork 37 15 53))),
    (0x4000000000400, .force 11 56 (.fork 38 44 55))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c16240050_80001000b1b09,
     True.intro⟩

public theorem win_20c16240140_80001000b1219 : Winning 23 0x20c16240140 0x80001000b1219 :=
  nodePacked 48 1 false
    [(0x2040104040400002, .force 2 50 (.force 10 14 (.fork 42 58 59))),
    (0xdfb6edb2a990eca4, .force 1 61 (.force 22 30 (.fork 38 44 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2190c201c00_1088ce080008000 : Winning 23 0x2190c201c00 0x1088ce080008000 :=
  nodePacked 63 0 false
    [(0x7ef6710070df63ff, .force 34 33 (.fork 24 25 48)),
    (0x1000003000000, .force 61 1 (.force 60 62 (.fork 44 28 40))),
    (0x600000000, .force 46 29 (.fork 24 25 48))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
