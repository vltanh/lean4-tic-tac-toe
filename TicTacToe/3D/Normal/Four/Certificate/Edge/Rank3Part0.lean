module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_b_80104 : Winning 30 0xb 0x80104 :=
  nodePacked 21 4 false
    [(0xffff1ffff07fef0, .force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))),
    (0x4000000000800000, .force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))]
    [20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_180104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_480104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_20000080104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_40000080104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_80000080104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_1000000000080104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_2000000000080104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_8000000000080104,
     True.intro⟩

public theorem win_b_200084 : Winning 30 0xb 0x200084 :=
  nodePacked 51 4 false
    [(0xfff0fff1ffd0ff70, .force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))),
    (0x4000000000000, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))]
    [16, 17, 18, 19, 33, 34, 35, 48, 49] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_20100000804,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_20100000204,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_20100000404,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_20100000104,
     moveForcesPacked 34 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_104b_20100000224),
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_20100000044,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_20100000014,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_20100008004,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_20100002004,
     True.intro⟩

public theorem win_b_202004 : Winning 30 0xb 0x202004 :=
  nodePacked 48 4 false
    [(0xfff4fff07bd0dff0, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x84080000, .force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))]
    [16, 17, 18, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_2000000200014,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_2000000200024,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_2000000200044,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_2000000200104,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_2000000200204,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_2000000200404,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_2000000200804,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_2000000202004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_2000000208004,
     True.intro⟩

public theorem win_b_2000104 : Winning 30 0xb 0x2000104 :=
  nodePacked 42 4 false
    [(0xffff0fffd8ffef0, .force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22)))),
    (0x4000000000000000, .force 21 63 (.force 41 61 (.force 60 22 (.fork 40 20 43))))]
    [20, 21, 22, 40, 41, 43, 60, 61, 63] (by decide +kernel)
    ⟨moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 40 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 60 22 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401)))),
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_20000d_40004010002,
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 40 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 60 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401)))),
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_20000d_4110002,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_20000d_4410002,
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 60 22 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 40 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401)))),
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_20000d_1000000004010002,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_20000d_4000000004010002,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_20000d_8000000004010002,
     True.intro⟩

public theorem win_b_2001004 : Winning 30 0xb 0x2001004 :=
  nodePacked 51 4 false
    [(0xfff4fff0fdf0eff0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x100000000, .force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))]
    [16, 17, 18, 19, 33, 34, 35, 48, 49] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_8000002000804,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_8000002000204,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_8000002000404,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_8000002000104,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_8000002000024,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_8000002000044,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_8000002000014,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_8000002008004,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_8000002002004,
     True.intro⟩

public theorem win_b_2008004 : Winning 30 0xb 0x2008004 :=
  nodePacked 41 4 false
    [(0x7fff1fffd0f7ef0, .force 21 61 (.force 63 42 (.force 23 43 (.fork 22 20 60)))),
    (0x4800000000800100, .force 21 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))]
    [20, 21, 22, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000b_82000001004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000b_22000001004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000b_42000001004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000b_2000401004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000b_2000101004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000b_8000002000001004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000b_2000002000001004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000b_1000002000001004,
     True.intro⟩

public theorem win_b_2200004 : Winning 30 0xb 0x2200004 :=
  nodePacked 15 4 false
    [(0xfffdffdfdddd0100, .force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12)))),
    (0x2002000004000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))]
    [4, 5, 6, 7, 9, 10, 11, 12, 13, 17, 29] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_22000000804,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_22000000204,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_22000000404,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_22000000104,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_22000000024,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_22000000044,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_22000000014,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_22000008004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_22000002004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_22200000004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_222000000004,
     True.intro⟩

public theorem win_b_20001004 : Winning 30 0xb 0x20001004 :=
  nodePacked 63 4 false
    [(0x4ffff0ffdf0feff0, .force 23 43 (.force 21 42 (.force 22 20 (.fork 41 60 61)))),
    (0x10000000000, .force 21 42 (.force 41 61 (.force 23 43 (.fork 22 20 60))))]
    [20, 21, 22, 23, 41, 42, 43, 60, 61] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200020_20804000004000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200020_2000400000c000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200020_8020004000004000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200020_20004080004000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200020_20004000004001,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200020_21004000004000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200020_20004000014000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200020_20044000004000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200020_20004000004400,
     True.intro⟩

public theorem win_b_10000200004 : Winning 30 0xb 0x10000200004 :=
  nodePacked 12 4 false
    [(0xfffffeffffdf0080, .force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))),
    (0x4000, .force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))]
    [4, 5, 6, 8, 9, 10, 11, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_10000200014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_10000200024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_10000200044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_10000200104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_10000200204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_10000200404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_10000200804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_10000202004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_10000208004,
     True.intro⟩

public theorem win_b_20000200004 : Winning 30 0xb 0x20000200004 :=
  nodePacked 12 4 false
    [(0xfffffdffffdf0080, .force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))),
    (0x4000, .force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))]
    [4, 5, 6, 8, 9, 10, 11, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_20000200014,
     moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104b_20000200224),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_20000200044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_20000200104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_20000200204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_20000200404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_20000200804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_20000202004,
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104d_40000408202),
     True.intro⟩

public theorem win_b_20020000004 : Winning 30 0xb 0x20020000004 :=
  nodePacked 51 4 false
    [(0xfff0fdf1dff0fff0, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x4000000000000, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))]
    [16, 17, 18, 19, 33, 34, 35, 48, 49] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_200000000200804,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_200000000200204,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_200000000200404,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_200000000200104,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_200000000200024,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_200000000200044,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_200000000200014,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_200000000208004,
     moveForcesPacked 35 19 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_101b_40000000200184),
     True.intro⟩

public theorem win_b_2000000000000024 : Winning 30 0xb 0x2000000000000024 :=
  nodePacked 51 4 false
    [(0xdff4fff0fff0ffd0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x100000000, .force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))]
    [16, 17, 18, 19, 33, 34, 35, 48, 49] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_2000000200000804,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_2000000200000204,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_2000000200000404,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_2000000200000104,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_2000000200000024,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_2000000200000044,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_2000000200000014,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_2000000200008004,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_2000000200002004,
     True.intro⟩

public theorem win_b_2000000000000084 : Winning 30 0xb 0x2000000000000084 :=
  nodePacked 51 4 false
    [(0xdff4fff0fff0ff70, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x100000000, .force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))]
    [16, 17, 18, 19, 33, 34, 35, 48, 49] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_2000000100000804,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_2000000100000204,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_2000000100000404,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_2000000100000104,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_2000000100000024,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_2000000100000044,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_2000000100000014,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_2000000100008004,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_2000000100002004,
     True.intro⟩

public theorem win_b_2000000000200004 : Winning 30 0xb 0x2000000000200004 :=
  nodePacked 12 4 false
    [(0x80004000000080, .force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))),
    (0xdf7fffbfffdf4000, .force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))]
    [4, 5, 6, 8, 9, 10, 11, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_2000000000200014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_2000000000200024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_2000000000200044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_2000000000200104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_2000000000200204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_2000000000200404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_2000000000200804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_2000000000202004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_2000000000208004,
     True.intro⟩

public theorem win_b_2000000001000004 : Winning 30 0xb 0x2000000001000004 :=
  nodePacked 15 4 false
    [(0x100, .force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12)))),
    (0xdffffffffeff4000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))]
    [4, 5, 6, 7, 9, 10, 11, 12, 13] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000008000000804,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000008000000204,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000008000000404,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000008000000104,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000008000000024,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000008000000044,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000008000000014,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000008000008004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000008000002004,
     True.intro⟩

public theorem win_b_2000000002000004 : Winning 30 0xb 0x2000000002000004 :=
  nodePacked 15 4 false
    [(0x100, .force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12)))),
    (0xdffffffffdff4000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))]
    [4, 5, 6, 7, 9, 10, 11, 12, 13] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000002000000804,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000002000000204,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000002000000404,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000002000000104,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000002000000024,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000002000000044,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000002000000014,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000002000008004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000002000002004,
     True.intro⟩

public theorem win_b_2000000020000004 : Winning 30 0xb 0x2000000020000004 :=
  nodePacked 15 4 false
    [(0xdfffdfffdfff4000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))]
    [4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 45] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000200000000804,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000200000000204,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000200000000404,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000200000000104,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000200000000084,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000200000000024,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000200000000044,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000200000000014,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000200000008004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000200000002004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_2000200020000004,
     True.intro⟩

public theorem win_19_200102 : Winning 30 0x19 0x200102 :=
  nodePacked 41 2 false
    []
    [2, 5, 6, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000000086,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000000282,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000000482,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000000182,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_200000000a2,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_200000000c2,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000000092,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000008082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000002082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000004082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000001082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20800000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20200000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20400000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20100000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_a0000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_60000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_30000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_28000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_22000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_24000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_21000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_820000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_220000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_420000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_120000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000080082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000020082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000040082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000010082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20008000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20002000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20004000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20001000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000800082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000400082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000100082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20080000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20020000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20040000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20010000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_8020000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_2020000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_4020000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_1020000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_800020000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_200020000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_400020000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_100020000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_80020000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20020000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_40020000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_10020000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_8000020000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_2000020000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_4000020000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_1000020000000082,
     True.intro⟩

public theorem win_19_200104 : Winning 30 0x19 0x200104 :=
  nodePacked 48 1 false
    []
    [1, 5, 6, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200006,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100220004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100240004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100280004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_300200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_500200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_900200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2000100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4000100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_8000100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200014,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200024,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200044,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200084,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100220100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100600004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100a00004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_300200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_8100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_2000100200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_20000100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_40000100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80000100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200104,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200140,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200404,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200804,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100240100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100600100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_104200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_108200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_500200100,
     moveForcesPacked 33 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11049_4100200300),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_40100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4000100200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_40000100200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_400000100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_800000100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200180,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200900,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100208004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100280100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100a00100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_108200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_180200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_900200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_8100200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80100200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_800100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_8000100200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80000100200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_800000100200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_8000000100200004,
     True.intro⟩

public theorem win_19_200120 : Winning 30 0x19 0x200120 :=
  nodePacked 48 1 false
    [(0xffd0ffd0ffd8fec0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 37, 51, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100220002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100220004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100220010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100220020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100220040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100220100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100220200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100220400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100700000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100228000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100b00000,
     True.intro⟩

public theorem win_19_200140 : Winning 30 0x19 0x200140 :=
  nodePacked 48 1 false
    [(0xfff2fff0ffd0fea0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x80000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100240002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100240004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100240010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100240020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100240040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100240100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100240200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100240400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100248000,
     True.intro⟩

public theorem win_19_200180 : Winning 30 0x19 0x200180 :=
  nodePacked 48 1 false
    [(0xfff0fff0ffd8fe60, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100280002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100280004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100280010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100280020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100280040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100280100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100280200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100280400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100288000,
     True.intro⟩

public theorem win_19_200300 : Winning 30 0x19 0x200300 :=
  nodePacked 51 1 false
    [(0xfff0fff1ffd0f0e0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x10000, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x2000000000000, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x4000000000000, .force 1 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))]
    [1, 2, 10, 11, 17, 18, 19, 33, 34, 35, 48] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_300200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_300200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_700200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_b00200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_300200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_300200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_300200080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_300200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_300200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_300200800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_300201000,
     True.intro⟩

public theorem win_19_200500 : Winning 30 0x19 0x200500 :=
  nodePacked 51 1 false
    [(0xfff0fff1ffd0b0a0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x4000000004040, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x10000, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x2000000000000, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))]
    [1, 2, 9, 11, 17, 18, 19, 33, 34, 35, 48] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_500200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_500200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_700200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_d00200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_500200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_500200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_500200080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_500200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_500200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_500200800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_500201000,
     True.intro⟩

public theorem win_19_200900 : Winning 30 0x19 0x200900 :=
  nodePacked 48 1 false
    [(0xfff0fff0ffd8f0e0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 9, 10, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_900200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_900200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_b00200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_d00200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_900200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_900200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_900200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_900200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_900200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_900200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_900208000,
     True.intro⟩

public theorem win_19_201002 : Winning 30 0x19 0x201002 :=
  nodePacked 41 2 false
    [(0x4000000004, .force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 34 35 (.force 37 45 (.force 42 47 (.force 26 15 (.force 58 10 (.force 63 53 (.force 62 61 (.force 54 50 (.fork 51 17 57))))))))))))))),
    (0x2e6a40003a006e60, .force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 35 34 (.force 37 45 (.force 38 44 (.force 47 42 (.force 43 39 (.force 63 23 (.fork 15 26 31))))))))))))),
    (0x80088000800080, .force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 35 34 (.force 37 45 (.force 42 47 (.force 26 15 (.force 58 10 (.force 63 53 (.force 62 61 (.force 50 54 (.fork 38 14 44))))))))))))))),
    (0x8000, .force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 35 34 (.force 37 45 (.force 38 44 (.force 47 42 (.force 43 39 (.force 63 23 (.force 53 58 (.force 55 54 (.fork 51 19 59))))))))))))))),
    (0x80000000, .force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 37 45 (.force 32 16 (.force 26 15 (.force 35 34 (.force 47 42 (.force 43 39 (.force 63 23 (.force 53 58 (.force 55 54 (.fork 51 19 59)))))))))))))))]
    [8, 16, 17, 18, 19, 20, 22, 24, 26, 30, 32, 33, 34, 35, 36, 37, 40, 42, 44, 45, 47, 48, 50, 52, 56, 60, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000008082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20800008002,
     moveForcesPacked 60 22 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 20 40 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004238000_1000082000031)),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20400008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20100008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_a0000008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_60000008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_28000008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_24000008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_420000008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000088002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000028002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000048002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000018002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20008008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20002008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000808002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000408002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20080008002,
     moveForcesPacked 60 22 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 20 40 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004238000_1000082000821)),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20010008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_8020000008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_4020000008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_800020000008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_80020000008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_8000020000008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_4000020000008002,
     moveForcesPacked 60 22 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 20 40 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004238000_1040082000021)),
     True.intro⟩

public theorem win_19_201004 : Winning 30 0x19 0x201004 :=
  nodePacked 60 1 false
    [(0x80000000882, .force 41 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 37 45 (.force 32 16 (.force 26 15 (.force 42 47 (.force 58 10 (.force 63 53 (.force 62 61 (.force 35 34 (.force 50 54 (.fork 51 19 49))))))))))))))),
    (0x20c000004460, .force 20 40 (.force 52 36 (.force 48 56 (.force 22 41 (.force 37 7 (.force 18 33 (.fork 26 15 30))))))),
    (0xcfeec00cfe8f2300, .force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x8000, .force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 22 41 (.force 37 7 (.force 34 35 (.force 42 47 (.force 38 46 (.force 54 6 (.fork 51 17 57)))))))))))),
    (0x2000000000000000, .force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 1 49 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))))))))]
    [20, 22, 24, 32, 33, 36, 37, 40, 41, 42, 44, 48, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20000002010001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_21000002000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20000012000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20000002800001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20000002000081,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20000002080001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20000002000009,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20000082000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20000002008001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_8020000002000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_2000000a000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20000002400001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20000002040001,
     True.intro⟩

public theorem win_19_201020 : Winning 30 0x19 0x201020 :=
  nodePacked 37 1 false
    []
    [1, 2, 6, 7, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2000002028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2000004028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2000000068,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2000000038,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2000000828,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2000000228,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2000000428,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2000000128,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20a088_2000001830),
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_200000002c,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20a088_2000001821),
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_802000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_202000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_402000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_102000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_a000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_6000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_3000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_82000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_22000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_42000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_12000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2800000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2200000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2400000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2100000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2080000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2020000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2040000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2010000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2000800028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2000400028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2000100028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2008000028,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20a088_2000401820),
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2004000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2001000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2000080028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2000020028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2000040028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2000010028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_8000002000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2000002000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_4000002000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_1000002000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_80002000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_20002000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_40002000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_10002000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_800002000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_200002000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_400002000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_100002000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_8002000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_2002000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_4002000000028,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209080_1002000000028,
     True.intro⟩

public theorem win_19_201040 : Winning 30 0x19 0x201040 :=
  nodePacked 48 1 false
    [(0xfff2ffb0fdd0efa0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x80000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x4802000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000240002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000240004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000240010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000240020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000240040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000240100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000240200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000240400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000248000,
     True.intro⟩

public theorem win_19_201080 : Winning 30 0x19 0x201080 :=
  nodePacked 48 1 false
    [(0xdff0fdf8ffd0ef60, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000020000080000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000280002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000280004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000280010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000280020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000280040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000280100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000280200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000280400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000288000,
     True.intro⟩

public theorem win_19_201100 : Winning 30 0x19 0x201100 :=
  nodePacked 48 1 false
    [(0x8880ccc8eec0eee0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x7774333011100000, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2000000000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [1, 16, 2, 32, 17, 18, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000100200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000100200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000100200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000100200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000100200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000100200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000100208000,
     True.intro⟩

public theorem win_19_201200 : Winning 30 0x19 0x201200 :=
  nodePacked 48 1 false
    [(0xfff4fff07bd0ede0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2000084000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000200200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000200200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000200200010,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1100b_1000200200024),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000200200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000200200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000200200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000200200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000200208000,
     True.intro⟩

public theorem win_19_201400 : Winning 30 0x19 0x201400 :=
  nodePacked 60 1 false
    [(0x2, .force 41 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 37 45 (.force 32 16 (.force 35 34 (.force 19 51 (.force 47 42 (.force 43 39 (.force 63 23 (.fork 15 26 31))))))))))))),
    (0xceeec0ccba8b6a64, .force 20 40 (.force 52 36 (.force 48 56 (.force 18 33 (.force 22 41 (.force 26 30 (.fork 37 7 15))))))),
    (0x20002e2044408080, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))),
    (0x200040000, .force 20 40 (.force 52 36 (.force 48 56 (.force 32 16 (.force 22 41 (.force 37 7 (.force 42 47 (.fork 2 1 62))))))))]
    [8, 20, 24, 32, 36, 40, 44, 48, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_2000000022000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_2000000002010001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_2000000012000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_2000000002800001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_2000000002080001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_2000000082000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_200000000a000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_2000000002400001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_2000000002040001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_2000000042000001,
     True.intro⟩

public theorem win_19_201800 : Winning 30 0x19 0x201800 :=
  nodePacked 48 1 false
    [(0xfff4fff07bd0e7e0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2000084000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000800200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000800200004,
     moveForcesPacked 18 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11049_1000800200210),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000800200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000800200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000800200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000800200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000800200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000800208000,
     True.intro⟩

public theorem win_19_202100 : Winning 30 0x19 0x202100 :=
  nodePacked 48 1 false
    [(0xfff2fff0ffd0dee0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x80000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2000100200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2000100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2000100200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2000100200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2000100200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2000100200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2000100200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2000100200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2000100208000,
     True.intro⟩

public theorem win_19_203000 : Winning 30 0x19 0x203000 :=
  nodePacked 15 1 false
    [(0xffffffffffdf4306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_108d_40c042),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_40c020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_40c010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_40c200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_40c100,
     True.intro⟩

public theorem win_19_204100 : Winning 30 0x19 0x204100 :=
  nodePacked 48 1 false
    [(0xfff2fff0ffd0bee0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x80000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4000100200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4000100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4000100200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4000100200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4000100200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4000100200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4000100200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4000100200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4000100208000,
     True.intro⟩

public theorem win_19_205000 : Winning 30 0x19 0x205000 :=
  nodePacked 15 1 false
    [(0xffffffffffdf2306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_40a040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_40a020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_40a010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_40a200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_40a100,
     True.intro⟩

public theorem win_19_208100 : Winning 30 0x19 0x208100 :=
  nodePacked 51 1 false
    [(0xfff0fff1ffd07ee0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x10000, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x2000000000000, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x4000000000000, .force 1 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))]
    [1, 2, 17, 18, 19, 33, 34, 35, 48] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8000100200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8000100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8000100200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8000100200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8000100200080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8000100200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8000100200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8000100200800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8000100201000,
     True.intro⟩

public theorem win_19_209000 : Winning 30 0x19 0x209000 :=
  nodePacked 60 1 false
    [(0x2, .force 41 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 37 45 (.force 32 16 (.force 35 34 (.force 47 42 (.force 43 39 (.force 63 23 (.force 53 58 (.force 55 54 (.fork 51 19 59)))))))))))))),
    (0x4, .force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 22 41 (.force 37 7 (.force 34 35 (.force 42 47 (.force 38 46 (.force 54 6 (.fork 51 17 57)))))))))))),
    (0xeee0ee20f4c80ee0, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))),
    (0xe00ce0a060000, .force 20 40 (.force 52 36 (.force 48 56 (.force 32 16 (.force 22 41 (.force 37 7 (.force 42 47 (.fork 2 1 62))))))))]
    [8, 13, 14, 16, 20, 24, 32, 36, 40, 44, 48, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20022000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20002000201,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_200020002000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20002100001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20002010001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20012000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20002800001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20002080001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20082000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_2000a000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20002400001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20002040001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20042000001,
     True.intro⟩

public theorem win_19_210100 : Winning 30 0x19 0x210100 :=
  nodePacked 15 1 false
    [(0xffffffff7bde7006, .force 7 11 (.fork 5 6 10)),
    (0x800, .force 1 2 (.force 5 10 (.force 9 13 (.fork 6 7 12))))]
    [5, 6, 7, 9, 10, 26, 31] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_480840,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_480820,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_480810,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_480c00,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_480a00,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2480800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_10480800,
     True.intro⟩

public theorem win_19_211000 : Winning 30 0x19 0x211000 :=
  nodePacked 15 1 false
    [(0xffffffff7bde6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 26, 31] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_488040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_488020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_488010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_488200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_488100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2488000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_10488000,
     True.intro⟩

public theorem win_19_220100 : Winning 30 0x19 0x220100 :=
  nodePacked 15 1 false
    [(0xffffffffdddd7006, .force 7 11 (.fork 5 6 10)),
    (0x800, .force 1 2 (.force 5 10 (.force 9 13 (.fork 6 7 12))))]
    [5, 6, 7, 9, 10, 25, 29] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_440840,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_440820,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_440810,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_440c00,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_440a00,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4440800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_40440800,
     True.intro⟩

public theorem win_19_221000 : Winning 30 0x19 0x221000 :=
  nodePacked 15 1 false
    [(0xffffffffdddd6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 25, 29] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_448040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_448020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_448010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_448200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_448100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4448000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_40448000,
     True.intro⟩

public theorem win_19_240002 : Winning 30 0x19 0x240002 :=
  nodePacked 41 2 false
    [(0xedf7fdb7ed93eca4, .force 12 8 (.force 9 6 (.force 25 57 (.force 22 60 (.force 51 38 (.fork 19 28 35)))))),
    (0x208004802080240, .force 12 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))),
    (0x400000, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 13 49 (.force 15 14 (.fork 45 30 33)))))))))))),
    (0x10000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 22 (.force 20 40 (.force 36 52 (.force 37 39 (.force 13 49 (.force 15 14 (.fork 45 30 33))))))))))))]
    [8, 12, 60] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20400000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20400008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_8000020400000002,
     True.intro⟩

public theorem win_19_240004 : Winning 30 0x19 0x240004 :=
  nodePacked 60 1 false
    [(0xefeaeeebeecaeee2, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x10001100, .force 22 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x11011001110000, .force 22 41 (.force 12 8 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44)))))),
    (0x100000000000, .force 20 40 (.force 12 8 (.force 22 41 (.force 6 9 (.force 7 5 (.fork 52 36 37))))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_b0000000000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_70000000000001,
     True.intro⟩

public theorem win_19_240020 : Winning 30 0x19 0x240020 :=
  nodePacked 60 1 false
    [(0xefceeecfeecaeec6, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x10001000, .force 22 41 (.force 20 40 (.force 52 36 (.force 37 7 (.force 48 56 (.force 26 15 (.force 32 16 (.force 42 47 (.fork 2 1 62))))))))),
    (0x11011001110000, .force 22 41 (.force 12 8 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44)))))),
    (0x100000000000, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.force 28 16 (.force 22 41 (.force 6 9 (.force 38 54 (.fork 25 19 51)))))))))]
    [8, 37, 53] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_10000020000003,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_1000000000000b,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_10000000000007,
     True.intro⟩

public theorem win_19_240040 : Winning 30 0x19 0x240040 :=
  nodePacked 60 1 false
    [(0xefeeeeefeecaeea6, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x10001000, .force 20 40 (.force 52 36 (.force 48 56 (.force 32 16 (.force 22 41 (.force 37 7 (.force 26 15 (.force 42 47 (.fork 2 1 62))))))))),
    (0x10011001010000, .force 1 2 (.force 41 22 (.force 12 8 (.force 44 28 (.force 38 35 (.force 25 51 (.force 9 57 (.force 13 5 (.force 37 49 (.force 45 33 (.fork 15 14 30))))))))))),
    (0x1000000000000, .force 1 2 (.force 41 22 (.force 20 40 (.force 36 52 (.force 12 8 (.force 44 28 (.force 38 35 (.force 37 39 (.force 33 45 (.force 17 49 (.fork 51 25 34)))))))))))]
    [8, 20, 44] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_12000020000001,
     moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004700000_12000000810001),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_12000008000001,
     True.intro⟩

public theorem win_19_240100 : Winning 30 0x19 0x240100 :=
  nodePacked 15 1 false
    [(0xffffffffffdb7006, .force 7 11 (.fork 5 6 10)),
    (0x800, .force 1 2 (.force 5 10 (.force 9 13 (.fork 6 7 12))))]
    [5, 6, 7, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_420840,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_420820,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_420810,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_420c00,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_420a00,
     True.intro⟩

public theorem win_19_240200 : Winning 30 0x19 0x240200 :=
  nodePacked 60 1 false
    [(0xefeeeeefeecae0e6, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x1000011011100, .force 1 2 (.force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))),
    (0xc00, .force 20 40 (.force 52 36 (.force 22 41 (.force 37 7 (.force 48 56 (.force 26 15 (.force 32 16 (.force 42 47 (.fork 2 1 62))))))))),
    (0x10011000100000, .force 12 8 (.force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.force 6 54 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))))))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_10000008002001,
     True.intro⟩

public theorem win_19_240400 : Winning 30 0x19 0x240400 :=
  nodePacked 60 1 false
    [(0xefeeeeefeecae0e6, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x10001200, .force 20 40 (.force 52 36 (.force 48 56 (.force 32 16 (.force 22 41 (.force 37 7 (.force 26 15 (.force 42 47 (.fork 2 1 62))))))))),
    (0x100000010800, .force 41 22 (.force 20 40 (.force 36 52 (.force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 37 39 (.force 49 13 (.force 33 45 (.fork 1 2 17))))))))))),
    (0x11011001100000, .force 1 2 (.force 12 8 (.force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.fork 6 9 54)))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_2010000020000001,
     True.intro⟩

public theorem win_19_241000 : Winning 30 0x19 0x241000 :=
  nodePacked 15 1 false
    [(0xffffffffffdb6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_428040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_428020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_428010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_428200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_428100,
     True.intro⟩

public theorem win_19_244000 : Winning 30 0x19 0x244000 :=
  nodePacked 60 1 false
    [(0xefeeeeefeecaaee6, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x10001100, .force 1 2 (.force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 15 11 (.fork 5 6 10))))))),
    (0x11011001110000, .force 22 41 (.force 12 8 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44)))))),
    (0x100000000000, .force 1 2 (.force 20 40 (.force 12 8 (.force 22 41 (.force 6 9 (.force 7 5 (.fork 52 36 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_248000 : Winning 30 0x19 0x248000 :=
  nodePacked 60 1 false
    [(0xeeeeeeefeeca6ee6, .force 20 40 (.force 36 52 (.force 12 8 (.force 28 44 (.fork 24 16 48))))),
    (0x1000, .force 20 40 (.force 52 36 (.force 48 56 (.force 32 16 (.force 22 41 (.force 37 7 (.force 42 47 (.fork 2 1 62)))))))),
    (0x111011001110000, .force 22 41 (.force 12 8 (.force 6 9 (.force 38 54 (.force 28 44 (.fork 25 19 51)))))),
    (0x100010000000, .force 1 2 (.force 20 40 (.force 12 8 (.force 22 41 (.force 6 9 (.force 7 5 (.fork 52 36 37)))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_10020020000001,
     True.intro⟩

public theorem win_19_280002 : Winning 30 0x19 0x280002 :=
  nodePacked 41 2 false
    [(0xedb7edb7ed97eca4, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28)))))),
    (0x248004802000240, .force 12 8 (.force 60 22 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48)))))),
    (0x400000, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 33 45 (.fork 48 18 24))))))))))),
    (0x100010000000, .force 22 60 (.force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 42 62 (.force 38 54 (.force 51 25 (.fork 34 17 46))))))))))]
    [8, 12, 60] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20100000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20100008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_8000020100000002,
     True.intro⟩

public theorem win_19_280004 : Winning 30 0x19 0x280004 :=
  nodePacked 60 1 false
    [(0xefeeeeefeec6eee2, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x10001100, .force 22 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x11011001010000, .force 12 8 (.force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51)))))),
    (0x100000100000, .force 12 8 (.force 22 41 (.force 6 9 (.force 7 5 (.force 37 52 (.force 38 54 (.force 25 51 (.force 13 49 (.fork 15 11 14)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_280020 : Winning 30 0x19 0x280020 :=
  nodePacked 20 1 false
    [(0xefceeecfeec6eec6, .force 12 8 (.force 36 52 (.force 24 48 (.force 60 40 (.fork 28 16 44))))),
    (0x1000100, .force 1 2 (.force 36 52 (.force 40 60 (.force 32 44 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x10001000, .force 52 36 (.force 60 40 (.force 22 41 (.force 37 7 (.force 48 56 (.force 18 33 (.fork 26 15 30))))))),
    (0x11001000010000, .force 12 8 (.force 9 6 (.force 60 40 (.force 44 28 (.force 41 22 (.force 25 57 (.fork 38 35 51))))))),
    (0x10000000000, .force 12 8 (.force 1 2 (.force 9 6 (.force 36 52 (.force 24 48 (.force 28 16 (.force 60 44 (.force 41 22 (.force 25 57 (.force 38 51 (.force 37 39 (.force 33 45 (.fork 49 13 17))))))))))))),
    (0x1000100000000000, .force 12 8 (.force 1 2 (.force 9 6 (.force 36 52 (.force 48 24 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21003_2010200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21003_20000010200020,
     True.intro⟩

public theorem win_19_280040 : Winning 30 0x19 0x280040 :=
  nodePacked 48 1 false
    [(0xeeeeeeeefec6eea6, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110111001101100, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44)))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_240180,
     True.intro⟩

public theorem win_19_280080 : Winning 30 0x19 0x280080 :=
  nodePacked 20 1 false
    [(0xefeeeecefe86ee66, .force 12 8 (.force 36 52 (.force 40 60 (.force 48 24 (.fork 32 16 44))))),
    (0x1000100, .force 1 2 (.force 36 52 (.force 40 60 (.force 32 44 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x2000401000, .force 52 36 (.force 60 40 (.force 48 56 (.force 33 18 (.force 1 2 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))),
    (0x1001100010000, .force 12 8 (.force 9 6 (.force 60 40 (.force 44 28 (.force 41 22 (.force 25 57 (.fork 38 35 51))))))),
    (0x10000000000, .force 12 8 (.force 6 9 (.force 36 52 (.force 24 48 (.force 28 16 (.force 60 44 (.force 22 41 (.force 38 54 (.force 25 51 (.force 26 27 (.force 18 30 (.force 50 14 (.fork 2 1 34))))))))))))),
    (0x1000100000000000, .force 12 8 (.force 1 2 (.force 9 6 (.force 36 52 (.force 48 24 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))),
    (0x10000000000000, .force 12 8 (.force 6 9 (.force 60 40 (.force 28 44 (.force 24 16 (.force 22 41 (.force 38 54 (.force 25 51 (.force 26 27 (.force 14 50 (.fork 2 1 10)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_280100 : Winning 30 0x19 0x280100 :=
  nodePacked 48 1 false
    [(0xfff0fff0ffd0fee0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 35, 49, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200082,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200084,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200090,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1002000a0,
     moveForcesPacked 16 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1100b_100202204),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200180,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200280,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200480,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200880,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100202080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100202800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100208080,
     True.intro⟩

public theorem win_19_280200 : Winning 30 0x19 0x280200 :=
  nodePacked 48 1 false
    [(0xe000e00060006, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0xfff0fff0ffd0fde0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44)))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_200200180,
     True.intro⟩

public theorem win_19_280400 : Winning 30 0x19 0x280400 :=
  nodePacked 20 1 false
    [(0xefeeeeeefec6e0e6, .force 12 8 (.force 36 52 (.force 40 60 (.force 48 24 (.fork 32 16 44))))),
    (0x1000100, .force 1 2 (.force 36 52 (.force 40 60 (.force 32 44 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x1200, .force 60 40 (.force 22 41 (.force 52 36 (.force 37 7 (.force 48 56 (.force 26 15 (.fork 18 30 33))))))),
    (0x11001100010800, .force 12 8 (.force 9 6 (.force 60 40 (.force 44 28 (.force 41 22 (.force 25 57 (.fork 38 35 51))))))),
    (0x10000000000, .force 12 8 (.force 9 6 (.force 36 52 (.force 24 48 (.force 28 16 (.force 60 44 (.force 41 22 (.force 25 57 (.force 38 51 (.force 37 39 (.force 33 45 (.force 49 13 (.fork 1 2 17))))))))))))),
    (0x1000100000000000, .force 36 52 (.force 12 8 (.force 48 24 (.force 33 18 (.force 1 2 (.force 17 49 (.force 34 51 (.fork 32 16 35))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_281000 : Winning 30 0x19 0x281000 :=
  nodePacked 48 1 false
    [(0xfff0ffb0fdd0efe0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x4002000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 35, 49, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000200082,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000200084,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000200090,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_10000002000a0,
     moveForcesPacked 16 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1100b_1000000202204),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000200180,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000200280,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000200480,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000200880,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000202080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000202800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000208080,
     True.intro⟩

public theorem win_19_284000 : Winning 30 0x19 0x284000 :=
  nodePacked 48 1 false
    [(0xeeeeeeeefec6aee6, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110111001101100, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x100000000, .force 1 2 (.force 18 33 (.force 12 8 (.force 6 9 (.force 7 5 (.force 36 24 (.force 52 20 (.force 11 15 (.force 56 60 (.force 26 41 (.fork 22 30 37)))))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
