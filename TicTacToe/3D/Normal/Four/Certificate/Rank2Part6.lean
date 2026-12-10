module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank3

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_21_400000000200000 : Winning 31 0x21 0x400000000200000 :=
  nodePacked 3 1 false
    [(0xfbffffffffdf4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000200004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000200040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000201000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_400000000208004),
     True.intro⟩

public theorem win_21_404000000000000 : Winning 31 0x21 0x404000000000000 :=
  nodePacked 21 1 false
    [(0x3b907bdf7bde7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0xa000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 54, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020040000000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000))))),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_5000000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000040000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c000000040000000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000))))),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000040400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000040000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000040004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000400040000000,
     moveForcesPacked 53 37 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200007_4000040040000008),
     True.intro⟩

public theorem win_21_420000000000000 : Winning 31 0x21 0x420000000000000 :=
  nodePacked 3 1 false
    [(0x7bdeffffffff4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 48, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_420000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_420000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_420000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_420000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_420000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_420000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_420000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_420000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_421000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8420000000000000,
     True.intro⟩

public theorem win_21_440000000000000 : Winning 31 0x21 0x440000000000000 :=
  nodePacked 21 1 false
    [(0x3b0a7bdf7bde7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 50, 52, 53, 55, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_5000000000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c000000000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000040004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000004040,
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2084018000_1800900200000)),
     moveForcesPacked 53 37 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200007_4000000000004408),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000400000004000,
     moveForcesPacked 53 37 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200007_4000040000004008),
     True.intro⟩

public theorem win_21_480000000000000 : Winning 31 0x21 0x480000000000000 :=
  nodePacked 3 1 false
    [(0xfb7fffffffff4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_204000000000210),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_480000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_480000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_480000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_480000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_480000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_480000000001000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_480000000008004),
     True.intro⟩

public theorem win_21_800000000000002 : Winning 31 0x21 0x800000000000002 :=
  nodePacked 21 2 false
    [(0x73de7bdf7bde7bdc, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000400000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_420000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000400000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000400000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_480000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000400020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_440000000020,
     True.intro⟩

public theorem win_21_800000000000010 : Winning 31 0x21 0x800000000000010 :=
  nodePacked 21 1 false
    [(0x73de7bdf7bde7bce, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000400000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_420000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000120000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000400000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000020008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000400000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_480000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000420000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000020004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_440000020000,
     True.intro⟩

public theorem win_21_800000000020000 : Winning 31 0x21 0x800000000020000 :=
  nodePacked 21 1 false
    [(0x77de7bdf79dc7ade, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x82000100, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000400000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_420000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000100010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000400000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000400000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_480000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000400010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000000014,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_440000000010,
     True.intro⟩

public theorem win_21_800000000040000 : Winning 31 0x21 0x800000000040000 :=
  nodePacked 21 1 false
    [(0x73de7bdf79da7ade, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000082000100, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2010400000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10420000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10400000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1010400000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10400000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8010400000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10480000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10400000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10400000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10440000000000,
     True.intro⟩

public theorem win_21_800000000100000 : Winning 31 0x21 0x800000000100000 :=
  nodePacked 21 1 false
    [(0x77de7bdf79ce7ade, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x82000100, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000400000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_420000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000110000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000400000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000010008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000400000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_480000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000410000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000010004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_440000010000,
     True.intro⟩

public theorem win_21_800000000200000 : Winning 31 0x21 0x800000000200000 :=
  nodePacked 3 1 false
    [(0xf7ffffffffdf4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800000000200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800000000200004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800000000200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800000000200040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800000000200200,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_800000000200404),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800000000201000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_800000000208004),
     True.intro⟩

public theorem win_21_800000001000000 : Winning 31 0x21 0x800000001000000 :=
  nodePacked 21 1 false
    [(0x73567bdefade7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x488000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000400010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_420010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400010100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000400010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400010000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000400010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_480010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400010400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400010000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_440010000000,
     True.intro⟩

public theorem win_21_804000000000000 : Winning 31 0x21 0x804000000000000 :=
  nodePacked 21 1 false
    [(0x73da7b9efbde3bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400004100004000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2040400000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40420000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40400000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1040400000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40400000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8040400000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40480000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40400000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40400000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40440000000000,
     True.intro⟩

public theorem win_21_820000000000000 : Winning 31 0x21 0x820000000000000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xf7dfffffffff4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_42000000000210),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_820000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_820000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_820000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_820000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_820000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_820000000001000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_820000000008004),
     True.intro⟩

public theorem win_21_840000000000000 : Winning 31 0x21 0x840000000000000 :=
  nodePacked 21 1 false
    [(0x77067bdefbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x98000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2004400000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4420000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4400000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1004400000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4400000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8004400000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4480000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4400000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4400000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4440000000000,
     True.intro⟩

public theorem win_21_880000000000000 : Winning 31 0x21 0x880000000000000 :=
  nodePacked 21 1 false
    [(0x770e7bdf79de7ade, .force 63 42 (.force 37 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x82000100, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x50000000000000, .force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000400400000000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_1000009400000),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400400100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000400400000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400400000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000400400000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_480400000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400400400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400400000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_440400000000,
     True.intro⟩

public theorem win_21_900000000000000 : Winning 31 0x21 0x900000000000000 :=
  nodePacked 21 1 false
    [(0x70de7bdf79de7ade, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x82000100, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 57, 58, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000400040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_420040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400040100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000400040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400040000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000400040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_480040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400040400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400040000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400040004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000400040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_440040000000,
     True.intro⟩

public theorem win_21_a00000000000000 : Winning 31 0x21 0xa00000000000000 :=
  nodePacked 21 1 false
    [(0x50dc7bdefbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x2002000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 56, 58, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000400000004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_420000004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000104000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000400000004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000004008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000400000004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_480000004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000404000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000004004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400040004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000400000004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_440000004000,
     True.intro⟩

public theorem win_21_1080000000000000 : Winning 31 0x21 0x1080000000000000 :=
  nodePacked 12 1 false
    [(0x804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x8000804080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0xef7fff7fff7f2000, .force 4 8 (.force 6 7 (.force 3 9 (.force 2 1 (.fork 10 14 15)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2008000000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2008000000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2008000000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2008000000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2008000000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2008000000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2008000000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2008000000008000,
     True.intro⟩

public theorem win_21_2080000000000000 : Winning 31 0x21 0x2080000000000000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xdf7fdfffdfff4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x200020002800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2080000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2080000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2080000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2080000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2080000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2080000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2080000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2080000000008000,
     True.intro⟩

public theorem win_21_2800000000000000 : Winning 31 0x21 0x2800000000000000 :=
  nodePacked 3 1 false
    [(0xd7ffdfffdfff4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x200020002800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2800000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2800000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2800000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2800000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2800000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2800000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2800000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2800000000008000,
     True.intro⟩

public theorem win_21_8000000000000002 : Winning 31 0x21 0x8000000000000002 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40020020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40002020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000020020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000022000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000020200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40020000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000002020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000040000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_240000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40002000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000000220,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_240000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_60000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000000030,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40010020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40001020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000010020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000021000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000020100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40010000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000001020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000040000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_140000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40001000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000000120,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_140000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_50000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000800020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000000a0,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40080020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40008020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000020080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000000028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000028000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000020800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40080000020,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 26 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym179 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000040000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_840000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40008000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000000820,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_840000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_c0000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000400020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000000060,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40040020000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_8008000000000402),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000020040,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_8020000000000402),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000024000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000020400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40040000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000004020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000040000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_440000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40004000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000000420,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_440000020000,
     True.intro⟩

public theorem win_21_8000000000020000 : Winning 31 0x21 0x8000000000020000 :=
  nodePacked 12 1 false
    [(0x7ffffffffffd0004, .force 15 10 (.force 4 8 (.force 13 14 (.force 6 7 (.fork 9 1 3))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8000000000100010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8000000000101000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_8400000000210),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8000000000100200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8000000000100004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8000000000100040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8000000000100400,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2b_8000000000108004),
     True.intro⟩

public theorem win_21_8000000000040000 : Winning 31 0x21 0x8000000000040000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x800080004100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x7fff7fff7ffb2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000040002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000040004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000040010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000040040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000040200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000040400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000041000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000048000,
     True.intro⟩

public theorem win_21_8000000000200000 : Winning 31 0x21 0x8000000000200000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x7fffffffffdf0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000200004,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_8004000004200),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_8004000000600),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000200400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_8004000008200),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000208000,
     True.intro⟩

public theorem win_21_8004000000000000 : Winning 31 0x21 0x8004000000000000 :=
  nodePacked 12 1 false
    [(0x804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x7ffbffffffff2000, .force 4 8 (.force 6 7 (.force 3 9 (.force 2 1 (.fork 10 14 15)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8100000000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8100000000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8100000000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8100000000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8100000000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8100000000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8100000000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8100000000008000,
     True.intro⟩

public theorem win_21_8020000000000000 : Winning 31 0x21 0x8020000000000000 :=
  nodePacked 3 1 false
    [(0x800080004100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x7bde7fff7fff2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 7, 9, 10, 12, 15, 48, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8020000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8020000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8020000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8020000000000040,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_48000000000204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8020000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8020000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8020000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8020000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8021000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8420000000000000,
     True.intro⟩

public theorem win_21_8040000000000000 : Winning 31 0x21 0x8040000000000000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x7fbfffffffff0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8040000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8040000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8040000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8040000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8040000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8040000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8040000000001000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_8040000000008004),
     True.intro⟩

public theorem win_21_8080000000000000 : Winning 31 0x21 0x8080000000000000 :=
  nodePacked 51 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 52, 53, 54, 56, 57, 58, 59, 60, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000080000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000080000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000080000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000080010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000080040000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000080080000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000180000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000280000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000480000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000880000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8001000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8002000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8004000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8008000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000080000010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000080000020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000080000040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000080000080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000080100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000080200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000080400000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2002400080_1000008c000000),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000001080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000002080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000004080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000008080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8010000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8020000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8040000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8080000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000080000100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000080000200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000080000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000080000800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000081000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000082000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000084000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000088000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000010080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000020080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000040080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000080080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8100000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8200000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8400000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8800000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000080001000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000080002000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000080004000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000000090000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_80000000a0000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_80000000c0000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000100080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000200080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000400080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_8000800080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_9000000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_a000000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28001_c000000080000000,
     True.intro⟩

public theorem win_28_4000001 : Winning 31 0x28 0x4000001 :=
  nodePacked 41 1 false
    []
    [1, 2, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000001010,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000001100,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000005000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000001400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000001004,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000003000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000001020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000001200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000001002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000009000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000001080,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000001800,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000001008,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_120000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_21000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_30000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20100001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_420000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_24000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_60000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20400001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_220000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_22000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20200001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_820000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_28000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_a0000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20800001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20010001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000101000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20001001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000011000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20040001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000401000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20004001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000041000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20020001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20002001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000021000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20080001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000801000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20008001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000081000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000020000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_10020000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_100020000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1020000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_4000020000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_40020000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_400020000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_4020000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_2000020000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20020000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_200020000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_2020000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_8000020000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_80020000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_800020000001000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_8020000001000,
     True.intro⟩

public theorem win_28_4000002 : Winning 31 0x28 0x4000002 :=
  nodePacked 15 0 false
    [(0xfefffdfffbff0100, .force 7 11 (.force 6 4 (.force 10 0 (.force 12 9 (.fork 14 2 13)))))]
    [0, 2, 4, 6, 7, 9, 10, 11, 12, 13, 14, 41, 56] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40000008080,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40000000880,
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2d_40000002082),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40000000280,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40000000082,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_400000000c0,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40000000480,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40000000084,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40000001080,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40000000090,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40000000180,
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2d_40000400082),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_4000040000000080,
     True.intro⟩

public theorem win_28_4000004 : Winning 31 0x28 0x4000004 :=
  nodePacked 22 0 false
    []
    [0, 1, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 23, 24, 25, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_200000a,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2000006,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2000082,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2000022,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2000012,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2000802,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2000402,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2000202,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2000102,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2008002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2004002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2002002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2001002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2080002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2040002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2020002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2010002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2800002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2400002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2100002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_a000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_6000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_3000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_82000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_42000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_22000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_12000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_802000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_402000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_202000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_102000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_8002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_4002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_1002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_80002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_40002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_20002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_10002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_800002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_400002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_200002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_100002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_8000002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_4000002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2000002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_1000002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_80000002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_40000002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_20000002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_10000002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_800000002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_400000002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_200000002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_100000002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_8000000002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_4000000002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2000000002000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_1000000002000002,
     True.intro⟩

public theorem win_28_4000010 : Winning 31 0x28 0x4000010 :=
  nodePacked 0 1 false
    []
    [1, 2, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000050,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000090,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000110,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000810,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4001010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4002010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4004010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4008010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4010010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4020010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4040010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4080010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4100010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4400010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4800010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_6000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_c000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_14000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_24000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_44000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_84000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_104000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_204000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_404000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_10004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20004000010,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24b_20002001084)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_10000004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100000004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200000004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800000004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000000004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000000004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000004000010,
     True.intro⟩

public theorem win_28_4000040 : Winning 31 0x28 0x4000040 :=
  nodePacked 22 0 false
    []
    [0, 1, 2, 4, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 23, 24, 25, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2000028,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2000024,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2000022,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_20000a0,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2000030,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2000820,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2000420,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2000220,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2000120,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2008020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2004020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2002020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2080020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2040020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2020020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2010020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2800020,
     moveForcesPacked 41 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2004008040_1000002400400),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2100020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_a000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_6000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_3000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_82000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_42000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_22000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_12000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_802000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_402000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_202000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_102000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_8002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_4002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_1002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_80002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_40002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_20002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_10002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_800002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_400002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_200002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_100002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_8000002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_4000002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2000002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_1000002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_80000002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_40000002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_20000002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_10000002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_800000002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_400000002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_200000002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_100000002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_8000000002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_4000000002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_2000000002000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200041_1000000002000020,
     True.intro⟩

public theorem win_28_4000080 : Winning 31 0x28 0x4000080 :=
  nodePacked 0 1 false
    [(0x4000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffffffffbff0000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [1, 2, 4, 6, 8, 9, 10, 11, 12, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000090,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000c0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000280,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000480,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000880,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4001080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4002080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4008080,
     True.intro⟩

public theorem win_28_4000100 : Winning 31 0x28 0x4000100 :=
  nodePacked 0 1 false
    [(0x4000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xfffffffffbff0000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [1, 2, 4, 6, 7, 9, 10, 11, 12, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000110,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_114b_2000a34))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000300,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000500,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_4000904),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4001100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4002100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4008100,
     True.intro⟩

public theorem win_28_4000200 : Winning 31 0x28 0x4000200 :=
  nodePacked 41 0 false
    []
    [0, 1, 2, 4, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000001020,
     moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2004008040_10000020000a0),
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000000120,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000004020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000000420,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000000024,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000002020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000000220,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000000022,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000008020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_200000000a0,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000000820,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000000028,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_120000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_21000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_30000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20100000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_420000000020,
     moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2004008040_1000002400020),
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_60000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20400000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_220000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_22000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20200000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_820000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_28000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_a0000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20800000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20010000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000100020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20001000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000010020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20040000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000400020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20004000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000040020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20020000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20002000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000020020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20080000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000800020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20008000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000080020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000020000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_10020000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_100020000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1020000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_4000020000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_40020000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_400020000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_4020000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_2000020000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20020000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_200020000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_2020000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_8000020000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_80020000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_800020000000020,
     moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2004008040_9020000000400),
     True.intro⟩

public theorem win_28_4000400 : Winning 31 0x28 0x4000400 :=
  nodePacked 42 0 false
    []
    [0, 1, 2, 4, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2000000021,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2000000024,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2000000022,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2000000120,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2000000220,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2000000820,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2000000030,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2000000060,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_20000000a0,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2000001020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2000004020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2000002020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2000008020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2100000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2400000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2200000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2800000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_12000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_42000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_22000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_82000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_3000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_6000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_a000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_102000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_402000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_202000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_802000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2000010020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2000040020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2000020020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2000080020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2001000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2004000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2002000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2008000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2000100020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2000400020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2000800020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2010000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2040000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2020000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2080000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_1002000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_4002000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2002000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_8002000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_100002000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_400002000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_200002000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_800002000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_10002000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_40002000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_20002000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_80002000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_1000002000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_4000002000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_2000002000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408_8000002000000020,
     True.intro⟩

public theorem win_28_4000800 : Winning 31 0x28 0x4000800 :=
  nodePacked 41 0 false
    []
    [0, 1, 2, 4, 6, 7, 8, 9, 10, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000001002,
     moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2004008040_1000002002080),
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000000102,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000004002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000000402,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000000006,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000002002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000000022,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000000202,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000008002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000000082,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000000802,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_2000000000a,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_120000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_21000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_30000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20100000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_420000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_24000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_60000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20400000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_220000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_22000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20200000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_820000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_28000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_a0000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20800000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20010000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000100002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20001000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000010002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20040000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000400002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20004000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000040002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20020000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20002000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000020002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20080000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000800002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20008000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20000080002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000020000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_10020000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_100020000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1020000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_4000020000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_40020000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_400020000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_4020000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_2000020000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_20020000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_200020000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_2020000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_8000020000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_80020000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_800020000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_8020000000002,
     True.intro⟩

public theorem win_28_4001000 : Winning 31 0x28 0x4001000 :=
  nodePacked 21 0 false
    []
    [0, 1, 2, 4, 6, 7, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4001001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4001004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4001010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4001040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4001080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4001100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4001200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4001400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4001800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4003000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4005000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_208088_1006000000800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4021000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4041000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4081000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4101000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4401000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4801000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_5001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_6001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_c001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_14001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_24001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_44001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_84001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_104001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_204001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_404001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_804001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_1004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_2004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_8004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_10004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_20004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_40004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_80004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_100004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_200004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_400004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_800004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_1000004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_2000004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4000004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_8000004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_10000004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_20000004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_40000004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_80000004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_100000004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_200000004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_400000004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_800000004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_1000000004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_2000000004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_4000000004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200028_8000000004001000,
     True.intro⟩

public theorem win_28_4002000 : Winning 31 0x28 0x4002000 :=
  nodePacked 0 1 false
    [(0xfffaff9ffbff0800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 7, 8, 9, 10, 12, 14, 15, 37, 38, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4002002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4002010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4002040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4002080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4002100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4002200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4002400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_200c200),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4006000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400a000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_4002004200),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4004002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000004002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004002000,
     True.intro⟩

public theorem win_28_4004000 : Winning 31 0x28 0x4004000 :=
  nodePacked 0 1 false
    [(0xfffaff9ffbff0080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x1002000000100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [1, 2, 4, 6, 9, 10, 11, 12, 13, 15, 38, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4004002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4004004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4004010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4004040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4004200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4004400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4004800,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104b_200a204)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4006000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400c000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004004000,
     True.intro⟩

public theorem win_28_4008000 : Winning 31 0x28 0x4008000 :=
  nodePacked 37 0 false
    []
    [0, 1, 2, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40000008001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40000000081,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40000000801,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40000002001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40000000201,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_208088_1002000000820),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40000004001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40000000041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40000000401,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40000000005,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_208088_1006000000800),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40000000011,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40000000101,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_208088_1002000040800),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_48000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_c0000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40800000001,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_208088_1002000000804),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_42000000001,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_208088_1002000000801),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40200000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_440000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_44000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40400000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_140000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_41000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_50000000001,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_208088_1002200000800),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40080000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40000800001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40008000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40000080001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40020000001,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_208088_1002000001800),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40000020001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40040000001,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208088_1000000000400801),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40004000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40000040001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40010000001,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_208088_1802000000800),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40001000001,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_208088_1202000000800),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000040000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_80040000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_800040000000001,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_208088_1002002000800),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_2000040000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_20040000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_200040000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_2040000000001,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_208088_401002000000800),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_40040000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_400040000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_4040000000001,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_208088_1042000000800),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_10040000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_100040000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_1040000000001,
     True.intro⟩

public theorem win_28_4010000 : Winning 31 0x28 0x4010000 :=
  nodePacked 0 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xffffffff7bde0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 21, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4010002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4010010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4010040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4010200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4018000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4210000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_84010000,
     True.intro⟩

public theorem win_28_4020000 : Winning 31 0x28 0x4020000 :=
  nodePacked 0 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffffffffbfd0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4020002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4020004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4020010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4020040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4020200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4020400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4021000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4028000,
     True.intro⟩

public theorem win_28_4040000 : Winning 31 0x28 0x4040000 :=
  nodePacked 15 0 false
    [(0x102, .force 7 11 (.force 6 4 (.force 10 0 (.force 12 9 (.fork 14 2 13))))),
    (0xffffffffbbbb0014, .force 11 7 (.force 10 0 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x4000, .force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.fork 0 2 10)))))]
    [0, 6, 7, 9, 10, 11, 12, 13, 22, 30] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_c0000008000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_c0000000200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_c0000000002,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_c0000000040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_c0000000400,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_c0000000004,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_c0000001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_c0000000010,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_e0000000000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_d0000000000,
     True.intro⟩

public theorem win_28_4080000 : Winning 31 0x28 0x4080000 :=
  nodePacked 15 0 false
    [(0x102, .force 7 11 (.force 6 4 (.force 10 0 (.force 12 9 (.fork 14 2 13))))),
    (0xfffffffffbf70014, .force 11 7 (.force 10 0 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x4000, .force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.fork 0 2 10)))))]
    [0, 6, 7, 9, 10, 11, 12, 13] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40800008000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40800000200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40800000002,
     moveForcesPacked 0 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_104b_20100000224)),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40800000400,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40800000004,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40800001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40800000010,
     True.intro⟩

public theorem win_28_4100000 : Winning 31 0x28 0x4100000 :=
  nodePacked 0 1 false
    [(0xfffeffdffbef4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x1002000000100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4100002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4100004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4100010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4100040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4100200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4100400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4101000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_4108004),
     True.intro⟩

public theorem win_28_4200000 : Winning 31 0x28 0x4200000 :=
  nodePacked 0 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfbfffbff7bde4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x400040000002800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4210000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_84200000,
     True.intro⟩

public theorem win_28_4400000 : Winning 31 0x28 0x4400000 :=
  nodePacked 15 0 false
    [(0xfefffdffbbbb0102, .force 7 11 (.force 6 4 (.force 10 0 (.force 12 9 (.fork 14 2 13))))),
    (0x100020000000014, .force 11 7 (.force 10 0 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x4000, .force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.fork 0 2 10)))))]
    [0, 6, 7, 9, 10, 11, 12, 13, 18, 30] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_60000008000,
     moveForcesPacked 0 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104b_2200224)),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_60000000002,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_60000000040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_60000000400,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_60000000004,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_60000001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_60000000010,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_e0000000000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_70000000000,
     True.intro⟩

public theorem win_28_4800000 : Winning 31 0x28 0x4800000 :=
  nodePacked 0 1 false
    [(0xfffffffffb7f0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4800002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4800004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4800010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4800040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4800200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4800400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4801000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_4808004),
     True.intro⟩

public theorem win_28_5000000 : Winning 31 0x28 0x5000000 :=
  nodePacked 0 1 false
    [(0xfffffffff0ff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 25, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_a008200),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_7000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_d000000,
     True.intro⟩

public theorem win_28_6000000 : Winning 31 0x28 0x6000000 :=
  nodePacked 0 1 false
    [(0xfffcffdff0ff4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8))))),
    (0x3002000000000, .force 15 10 (.force 7 11 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 24, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_6000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_6000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_6000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_6000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_6000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_6000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_6001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_6008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_7000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_e000000,
     True.intro⟩

public theorem win_28_c000000 : Winning 31 0x28 0xc000000 :=
  nodePacked 0 1 false
    [(0xfffffffff0ff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 24, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_c000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_c000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_c000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_c000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_c000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_c000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_c001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_c008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_d000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_e000000,
     True.intro⟩

public theorem win_28_14000000 : Winning 31 0x28 0x14000000 :=
  nodePacked 0 1 false
    [(0xffffffffebff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_14000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_14000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_14000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_14000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_14000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_14000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_14001000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_14008004),
     True.intro⟩

public theorem win_28_24000000 : Winning 31 0x28 0x24000000 :=
  nodePacked 0 1 false
    [(0xdfffdfffdbff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2000200000002800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_24000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_24000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_24000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_24000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_24000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_24000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_24001000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_24008004),
     True.intro⟩

public theorem win_28_44000000 : Winning 31 0x28 0x44000000 :=
  nodePacked 0 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xffffffffbbbb0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 18, 22] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_44000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_44000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_44000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_44000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_44000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_44000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_44001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_44008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_44040000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_44400000,
     True.intro⟩

public theorem win_28_84000000 : Winning 31 0x28 0x84000000 :=
  nodePacked 0 1 false
    [(0xffffffff7bde0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 16, 21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_84000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_84000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_84000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_84000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_84000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_84000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_84001000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_84008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_84010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_84200000,
     True.intro⟩

public theorem win_28_104000000 : Winning 31 0x28 0x104000000 :=
  nodePacked 0 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffffffefbff0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_104000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_104000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_104000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_104000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_104000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_104000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_104001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_104008000,
     True.intro⟩

public theorem win_28_204000000 : Winning 31 0x28 0x204000000 :=
  nodePacked 15 0 false
    [(0x400040000000002, .force 7 11 (.force 6 4 (.force 10 0 (.force 12 9 (.fork 14 2 13))))),
    (0xfbfffbfdfbff0100, .force 0 10 (.force 1 2 (.force 9 13 (.force 6 12 (.fork 7 4 11))))),
    (0x4000, .force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.fork 0 2 10)))))]
    [0, 2, 4, 6, 7, 9, 10, 11, 12, 13] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40000808000,
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 6 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 9 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 1 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 0 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_147d_40200c382))))),
     moveForcesPacked 0 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 9 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 6 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_147d_40200c382))))),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40000800200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40000800002,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40000800040,
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 6 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 9 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 1 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 0 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_147d_40200c382))))),
     moveForcesPacked 0 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 9 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 6 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 7 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_147d_40200c382))))),
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 6 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 0 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 9 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_147d_40200c382))))),
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 6 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 0 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 9 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_147d_40200c382))))),
     True.intro⟩

public theorem win_28_404000000 : Winning 31 0x28 0x404000000 :=
  nodePacked 15 0 false
    [(0x2, .force 7 11 (.force 6 4 (.force 12 9 (.force 14 13 (.fork 10 0 2))))),
    (0xfff7fffbfbfd0014, .force 11 7 (.force 10 0 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x8000000024100, .force 7 11 (.force 6 4 (.force 9 12 (.force 0 10 (.fork 1 2 13)))))]
    [0, 6, 7, 9, 10, 11, 12, 13] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40008008000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40008000200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40008000002,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40008000040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40008000400,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40008000004,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40008001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40008000010,
     True.intro⟩

public theorem win_28_804000000 : Winning 31 0x28 0x804000000 :=
  nodePacked 0 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffffff7fbff0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804008000,
     True.intro⟩

public theorem win_28_1004000000 : Winning 31 0x28 0x1004000000 :=
  nodePacked 0 1 false
    [(0xfffeffcffbff4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x1002000000100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004008000,
     True.intro⟩

public theorem win_28_2004000000 : Winning 31 0x28 0x2004000000 :=
  nodePacked 15 0 false
    [(0xfefffddffbff0102, .force 7 11 (.force 6 4 (.force 10 0 (.force 12 9 (.fork 14 2 13))))),
    (0x100020000000014, .force 11 7 (.force 10 0 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x4000, .force 7 11 (.force 6 4 (.force 9 12 (.force 0 10 (.fork 1 2 13)))))]
    [0, 6, 7, 9, 10, 11, 12, 13] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40000208000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40000200200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40000200002,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40000200040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40000200400,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40000200004,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_40000201000,
     moveForcesPacked 0 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_4002004200),
     True.intro⟩

end TicTacToe.Qubic
