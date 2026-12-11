module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200041_1000080000000400 : Winning 30 0x200041 0x1000080000000400 :=
  nodePacked 38 1 false
    [(0xed27f78fff0ffb0e, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0x250003000d000a0, .force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.fork 9 1 3)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000100000000200 : Winning 30 0x200041 0x1000100000000200 :=
  nodePacked 38 1 false
    [(0x6777ebbbcdddecae, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 2 1 (.force 14 10 (.force 26 50 (.force 16 31 (.force 48 32 (.fork 18 30 33)))))))))),
    (0x8800040422020100, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 53 37 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63)))))))]
    [12, 28] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_10222000000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_10220200000000,
     True.intro⟩

public theorem win_200041_1000100000000400 : Winning 30 0x200041 0x1000100000000400 :=
  nodePacked 12 1 false
    [(0x777ebbbddddeaae, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x8000000000010, .force 3 9 (.force 1 2 (.force 41 61 (.force 63 42 (.force 29 46 (.force 17 25 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.fork 37 15 45))))))))))),
    (0x100, .force 9 3 (.force 63 42 (.force 29 46 (.force 25 17 (.force 41 57 (.force 1 61 (.force 5 13 (.force 4 7 (.fork 38 51 55))))))))),
    (0x6800040422020000, .force 4 8 (.force 9 3 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))),
    (0x80004000000000, .force 4 8 (.force 5 7 (.force 9 3 (.force 1 13 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))))),
    (0x8000000000000000, .force 4 8 (.force 5 7 (.force 9 3 (.force 13 1 (.force 37 53 (.force 25 49 (.fork 38 51 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000200000000200 : Winning 30 0x200041 0x1000200000000200 :=
  nodePacked 38 1 false
    [(0x6777dbbb9ddd6cae, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x80000000000010, .force 63 42 (.force 22 54 (.force 23 20 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0x8800040422021100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))))]
    [15, 30] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_10124000000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_10120800000000,
     True.intro⟩

public theorem win_200041_1000200000000400 : Winning 30 0x200041 0x1000200000000400 :=
  nodePacked 38 1 false
    [(0x6377dbbb99dd6aae, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0x8c00040426021100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.fork 9 1 3)))))))))]
    [15, 30] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_80124000000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_80120800000000,
     True.intro⟩

public theorem win_200041_1000400000000200 : Winning 30 0x200041 0x1000400000000200 :=
  nodePacked 38 1 false
    [(0x6777bbbbddddecae, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0x8800040422021100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 53 37 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000400000000400 : Winning 30 0x200041 0x1000400000000400 :=
  nodePacked 22 1 false
    [(0xed07bf8fff0ffb0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x10, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 12 9 (.force 41 61 (.force 38 54 (.force 51 25 (.fork 35 19 44))))))))),
    (0x300030009000a0, .force 38 54 (.force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29)))))),
    (0x2c8000000000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 9 12 (.force 5 13 (.force 7 4 (.fork 37 52 53))))))))]
    [38] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 62 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_2004a18000_1000088440001)),
     True.intro⟩

public theorem win_200041_1000800000000200 : Winning 30 0x200041 0x1000800000000200 :=
  nodePacked 38 1 false
    [(0xed277f0fff0ffd0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x80000000000010, .force 63 42 (.force 22 54 (.force 23 20 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0x25000b000d000a0, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.fork 12 8 25))))),
    (0x8000000000000, .force 54 22 (.force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000800000000400 : Winning 30 0x200041 0x1000800000000400 :=
  nodePacked 22 1 false
    [(0xed277f0fff0ffb0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9000b0009000b0, .force 42 63 (.force 38 54 (.force 34 46 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0x248004000000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 9 12 (.force 5 13 (.force 37 53 (.fork 7 4 52))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1001000000000200 : Winning 30 0x200041 0x1001000000000200 :=
  nodePacked 5 1 false
    [(0x6420bb3fdd5de00e, .force 4 7 (.force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0x10, .force 10 15 (.force 2 14 (.force 1 3 (.force 37 53 (.force 42 63 (.force 58 26 (.force 41 61 (.force 62 22 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.force 50 54 (.fork 45 33 46)))))))))))))),
    (0x8002001180, .force 10 15 (.force 14 2 (.force 42 63 (.force 26 58 (.force 53 37 (.force 38 50 (.force 55 4 (.fork 54 22 52)))))))),
    (0x40000000000c00, .force 42 63 (.force 53 37 (.force 4 7 (.force 38 55 (.force 34 46 (.force 51 17 (.fork 12 8 25))))))),
    (0xa06440020820000, .force 4 7 (.force 15 10 (.force 37 53 (.force 38 55 (.force 39 36 (.force 51 27 (.fork 12 8 25))))))),
    (0x88004000000000, .force 7 4 (.force 10 15 (.force 2 14 (.force 1 3 (.force 42 63 (.force 22 62 (.force 61 41 (.fork 37 52 53)))))))),
    (0x8000000000000000, .force 4 7 (.force 10 15 (.force 2 14 (.force 12 8 (.force 38 55 (.force 22 54 (.force 51 25 (.force 34 17 (.fork 42 46 62)))))))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_1011000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_1101000000000200,
     True.intro⟩

public theorem win_200041_1001000000000400 : Winning 30 0x200041 0x1001000000000400 :=
  nodePacked 38 1 false
    [(0xec06ff8fff0ffb0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 12 9 (.force 29 46 (.fork 25 17 51))))))),
    (0x260003000d000a0, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 9 3 (.fork 13 1 49)))))))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_80020002000200,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_280020002000000,
     True.intro⟩

public theorem win_200041_1002000000000200 : Winning 30 0x200041 0x1002000000000200 :=
  nodePacked 38 1 false
    [(0x6775fbbbddddecae, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x80000000000010, .force 63 42 (.force 22 54 (.force 23 20 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0x8800040422021100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x8000000000000, .force 63 42 (.force 4 55 (.force 5 7 (.force 37 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1002000000000400 : Winning 30 0x200041 0x1002000000000400 :=
  nodePacked 38 1 false
    [(0x6375fbbbd9ddeaae, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 12 9 (.force 29 46 (.fork 25 17 51))))))),
    (0x8c00040426021100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 9 3 (.force 13 1 (.force 15 14 (.force 48 26 (.fork 36 24 39)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1004000000000200 : Winning 30 0x200041 0x1004000000000200 :=
  nodePacked 38 1 false
    [(0x6773ebbbcdddedae, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x10, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 55 59 (.force 7 39 (.force 34 17 (.force 33 32 (.fork 37 45 52))))))))))))),
    (0x8800140432021000, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))))),
    (0x80000000000000, .force 63 42 (.force 22 54 (.force 23 20 (.force 3 43 (.force 2 1 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1004000000000400 : Winning 30 0x200041 0x1004000000000400 :=
  nodePacked 38 1 false
    [(0x6773bbbbfddde0ae, .force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0x8800440402021b00, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 9 3 (.fork 13 1 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1008000000000200 : Winning 30 0x200041 0x1008000000000200 :=
  nodePacked 5 1 false
    [(0x69967bdf7bde709e, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x421802084010100, .force 4 7 (.force 10 15 (.force 2 14 (.force 3 1 (.force 38 55 (.force 63 42 (.force 23 43 (.fork 22 20 54)))))))),
    (0x8c00, .force 4 7 (.force 8 12 (.force 37 53 (.force 38 55 (.force 39 36 (.force 42 63 (.force 59 25 (.force 46 34 (.force 47 32 (.force 35 43 (.fork 44 41 45))))))))))),
    (0x40000000000, .force 10 15 (.force 14 2 (.force 4 7 (.force 38 55 (.force 12 8 (.force 26 50 (.force 16 31 (.force 48 32 (.force 36 24 (.fork 37 39 53)))))))))),
    (0x8000000000000000, .force 7 4 (.force 15 10 (.force 37 53 (.force 22 52 (.force 20 23 (.force 48 26 (.force 16 32 (.force 28 24 (.force 25 19 (.force 17 29 (.force 49 13 (.force 1 33 (.fork 3 2 11)))))))))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_1048000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_1208000000000200,
     True.intro⟩

public theorem win_200041_1008000000000400 : Winning 30 0x200041 0x1008000000000400 :=
  nodePacked 12 1 false
    [(0x68044e80200a, .force 4 8 (.force 5 7 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 36 24 (.fork 38 39 55)))))))),
    (0x6137933bb15f4004, .force 4 8 (.force 7 5 (.force 3 9 (.force 11 15 (.force 55 38 (.force 63 42 (.fork 23 39 43))))))),
    (0xb0, .force 3 9 (.force 1 2 (.force 41 61 (.force 63 42 (.force 29 46 (.force 17 25 (.force 33 49 (.force 37 45 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))))))),
    (0x8800, .force 4 8 (.force 9 3 (.force 7 5 (.force 38 55 (.force 63 42 (.force 29 46 (.force 25 17 (.force 22 54 (.force 57 41 (.force 20 23 (.fork 52 36 37))))))))))),
    (0x48000c000000000, .force 4 8 (.force 5 7 (.force 9 3 (.force 13 1 (.force 15 14 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))))))),
    (0x40000000000, .force 4 8 (.force 5 7 (.force 9 3 (.force 13 1 (.force 15 14 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 29 46 (.fork 25 17 49))))))))))),
    (0x8800000000000000, .force 4 8 (.force 5 7 (.force 9 3 (.force 13 1 (.force 15 14 (.force 37 53 (.force 48 26 (.force 36 24 (.fork 38 39 55)))))))))]
    [8, 9, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_1008000000000404,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20020d_1008000000000442),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_1208000000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_1048000000000400,
     True.intro⟩

public theorem win_200041_1010000000000200 : Winning 30 0x200041 0x1010000000000200 :=
  nodePacked 5 1 false
    [(0x6ace7bde7bde709e, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x2000000100, .force 42 63 (.force 10 15 (.force 14 2 (.force 26 58 (.force 38 50 (.fork 4 7 55)))))),
    (0x400800184018c00, .force 4 7 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 8 25)))))),
    (0x40000000000, .force 4 7 (.force 12 8 (.force 37 53 (.force 38 55 (.force 54 22 (.force 25 51 (.force 13 49 (.fork 15 10 14)))))))),
    (0x20000000000000, .force 4 7 (.force 10 15 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55))))))),
    (0x8000000000000000, .force 4 7 (.force 10 15 (.force 2 14 (.force 12 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.fork 22 54 62)))))))))]
    [48, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_1011000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_1110000000000200,
     True.intro⟩

public theorem win_200041_1010000000000400 : Winning 30 0x200041 0x1010000000000400 :=
  nodePacked 38 1 false
    [(0xe66bbbbddddeaae, .force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.fork 4 8 55))))),
    (0x80000000000010, .force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 3 9 (.force 2 1 (.fork 22 54 62))))))),
    (0x1100, .force 4 55 (.force 5 7 (.force 54 22 (.force 37 53 (.force 39 36 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 51 27 (.fork 34 17 46))))))))))),
    (0x6000400422020000, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 12 9 (.fork 4 8 55)))))),
    (0x40000000000, .force 4 55 (.force 5 7 (.force 12 8 (.force 9 3 (.force 1 13 (.force 41 61 (.fork 25 51 57))))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 9 3 (.force 1 13 (.fork 41 57 61))))))))),
    (0x8000000000000000, .force 4 55 (.force 5 7 (.force 12 8 (.force 51 25 (.force 9 3 (.force 13 1 (.force 15 14 (.force 39 27 (.fork 37 36 53)))))))))]
    [48, 56] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_80020002000200,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_280020000000200,
     True.intro⟩

public theorem win_200041_1020000000000200 : Winning 30 0x200041 0x1020000000000200 :=
  nodePacked 38 1 false
    [(0x6757fbbbddddecae, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x10, .force 63 42 (.force 22 54 (.force 23 20 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0x8800040422021100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 54 22 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))),
    (0x80000000000000, .force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 4 8 (.force 5 7 (.force 10 15 (.force 2 14 (.fork 22 54 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1020000000000400 : Winning 30 0x200041 0x1020000000000400 :=
  nodePacked 12 1 false
    [(0x3d6fbbbddddeaae, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x10, .force 3 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 23 43 (.force 22 20 (.fork 38 51 54))))))),
    (0x100, .force 9 3 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 4 55 (.force 5 7 (.force 1 13 (.fork 41 57 61))))))))),
    (0xec01040422020000, .force 4 8 (.force 9 3 (.force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))))),
    (0x4000000000, .force 8 4 (.force 3 9 (.force 2 1 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.force 19 35 (.fork 22 28 62))))))))),
    (0x8000000000000, .force 4 8 (.force 7 5 (.force 3 9 (.force 11 15 (.force 55 38 (.force 63 42 (.fork 23 39 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1040000000000200 : Winning 30 0x200041 0x1040000000000200 :=
  nodePacked 51 1 false
    [(0x7b7fbbbddddecae, .force 17 34 (.force 25 29 (.force 42 63 (.force 12 38 (.fork 8 4 59))))),
    (0x800000002000100, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.force 5 7 (.force 10 15 (.force 26 58 (.fork 14 2 50)))))))),
    (0x6000000020021000, .force 63 42 (.force 55 59 (.force 4 38 (.force 5 7 (.force 37 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))))),
    (0x40000000000, .force 17 34 (.force 25 29 (.force 38 12 (.force 4 55 (.force 5 7 (.force 15 10 (.force 39 27 (.fork 37 36 53)))))))),
    (0x8000000000000000, .force 17 34 (.force 25 29 (.force 12 38 (.force 4 8 (.force 5 7 (.force 37 53 (.force 13 49 (.fork 15 10 14))))))))]
    [4, 34, 38] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_248001_1000000240010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_248001_1000000240000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_248001_1000000244000000,
     True.intro⟩

public theorem win_200041_1040000000000400 : Winning 30 0x200041 0x1040000000000400 :=
  nodePacked 12 1 false
    [(0x5b7fbbbddddeaae, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x10, .force 3 9 (.force 1 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38))))))))),
    (0x6800000422020000, .force 4 8 (.force 7 5 (.force 3 9 (.force 11 15 (.force 55 38 (.force 23 39 (.fork 63 42 43))))))),
    (0x4000000000, .force 4 8 (.force 5 7 (.force 9 3 (.force 13 1 (.force 37 53 (.force 25 49 (.force 63 42 (.fork 29 17 46)))))))),
    (0x8000040000000000, .force 4 8 (.force 5 7 (.force 9 3 (.force 13 1 (.force 37 53 (.force 25 49 (.fork 38 51 55)))))))]
    [8, 51, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_208000000000404,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_1208000000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_248000000000400,
     True.intro⟩

public theorem win_200041_1080000000000200 : Winning 30 0x200041 0x1080000000000200 :=
  nodePacked 26 1 false
    [(0x6b5e7bde7bde7d9e, .force 16 31 (.force 48 32 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x8020, .force 31 16 (.force 42 63 (.force 10 58 (.force 2 14 (.force 1 3 (.force 22 62 (.force 61 41 (.force 23 20 (.force 19 27 (.force 30 18 (.fork 28 25 29))))))))))),
    (0x802180010000, .force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 34 46 (.force 51 17 (.force 15 5 (.fork 12 13 25)))))))),
    (0x40000000000, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 4 7 (.force 12 8 (.force 24 36 (.force 20 28 (.force 25 27 (.force 49 13 (.fork 51 38 50))))))))))),
    (0x1000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 2 (.force 38 50 (.force 22 54 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29))))))))))),
    (0x8420000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 14 2 (.force 50 38 (.force 51 49 (.force 17 34 (.force 19 18 (.force 25 29 (.fork 27 24 39)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1080000000000400 : Winning 30 0x200041 0x1080000000000400 :=
  nodePacked 12 1 false
    [(0x777fbbbddddeaae, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 9 3 (.force 63 42 (.force 29 46 (.force 25 17 (.force 41 57 (.force 1 61 (.force 13 5 (.force 15 14 (.force 31 47 (.force 26 16 (.fork 37 48 49))))))))))),
    (0x6808004422020000, .force 4 8 (.force 5 7 (.force 9 3 (.force 13 1 (.force 15 14 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))))),
    (0x8000040000000000, .force 4 8 (.force 5 7 (.force 9 3 (.force 13 1 (.force 15 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1100000000000200 : Winning 30 0x200041 0x1100000000000200 :=
  nodePacked 5 1 false
    [(0x6ace7bdf7bde709e, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x20802080010100, .force 4 7 (.force 10 15 (.force 14 2 (.force 38 55 (.force 26 50 (.fork 42 58 63)))))),
    (0x400000004008c00, .force 4 7 (.force 38 55 (.force 22 54 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 8 25))))))),
    (0x8000040000000000, .force 4 7 (.force 10 15 (.force 14 2 (.force 38 55 (.force 22 54 (.force 23 20 (.force 26 50 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29)))))))))))]
    [48, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_1101000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_1110000000000200,
     True.intro⟩

public theorem win_200041_1100000000000400 : Winning 30 0x200041 0x1100000000000400 :=
  nodePacked 38 1 false
    [(0xec26ff8fff0ffb0e, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x80000000000010, .force 42 63 (.force 34 46 (.force 22 54 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0x240003000d000a0, .force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.fork 4 8 55))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.fork 9 1 3)))))))))]
    [48, 52] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_280020002000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_280020000000200,
     True.intro⟩

public theorem win_200041_1200000000000200 : Winning 30 0x200041 0x1200000000000200 :=
  nodePacked 25 1 false
    [(0x6537ebbbcdddedae, .force 17 29 (.force 51 34 (.force 63 42 (.force 38 12 (.fork 55 4 59))))),
    (0x10, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.force 38 12 (.force 22 54 (.force 23 20 (.force 3 43 (.fork 19 28 35))))))))),
    (0x1000, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.force 22 54 (.force 23 20 (.force 3 43 (.fork 19 28 35))))))))),
    (0x4400020000, .force 42 63 (.force 8 59 (.force 4 12 (.force 5 7 (.force 15 10 (.force 37 53 (.force 48 26 (.fork 32 16 47)))))))),
    (0x8080100010000000, .force 17 29 (.force 51 34 (.force 12 38 (.force 4 8 (.force 5 7 (.force 37 53 (.force 49 13 (.force 48 50 (.fork 15 10 26))))))))),
    (0x800040000000000, .force 17 29 (.force 51 34 (.force 38 12 (.force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))))))]
    [29, 51, 54] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_281001_120010000100,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_281001_124010000000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_281001_120810000000,
     True.intro⟩

public theorem win_200041_1200000000000400 : Winning 30 0x200041 0x1200000000000400 :=
  nodePacked 12 1 false
    [(0xb7fbbbddddeaae, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x2000000000000010, .force 3 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 23 43 (.force 22 20 (.fork 38 51 54))))))),
    (0x100, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 54 22 (.force 4 55 (.force 5 7 (.force 37 53 (.force 13 49 (.force 61 45 (.fork 1 9 41))))))))))),
    (0xcd00040420020000, .force 4 8 (.force 5 7 (.force 9 3 (.force 13 1 (.force 37 53 (.force 38 55 (.fork 25 49 51))))))),
    (0x4002000000, .force 4 8 (.force 5 7 (.force 9 3 (.force 13 1 (.force 15 14 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))))]
    [51, 54] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_1048000000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_248000000000400,
     True.intro⟩

public theorem win_200041_1400000000000200 : Winning 30 0x200041 0x1400000000000200 :=
  nodePacked 38 1 false
    [(0x6377bbbfd9dde0ae, .force 4 55 (.force 12 8 (.force 63 42 (.force 29 46 (.fork 25 17 51))))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))),
    (0x8800440026021d00, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1400000000000400 : Winning 30 0x200041 0x1400000000000400 :=
  nodePacked 38 1 false
    [(0x6377bbbbf9dde0ae, .force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x80000004000010, .force 42 63 (.force 22 54 (.force 34 46 (.force 51 17 (.force 12 25 (.force 3 9 (.fork 2 1 62))))))),
    (0x8800400402021b00, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 39 36 (.force 12 8 (.force 9 3 (.force 1 13 (.force 41 61 (.force 35 44 (.force 47 43 (.fork 42 32 63)))))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_8880020000000000,
     True.intro⟩

public theorem win_200041_1800000000000200 : Winning 30 0x200041 0x1800000000000200 :=
  nodePacked 26 1 false
    [(0x80218001a022, .force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 34 46 (.force 4 55 (.force 51 17 (.fork 12 8 25)))))))),
    (0x63fe7bde7bde599c, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x40000000400, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 4 7 (.force 38 55 (.force 50 14 (.force 51 49 (.fork 12 8 25))))))))),
    (0x401000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.force 4 7 (.force 38 55 (.force 14 50 (.fork 12 8 13)))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 14 2 (.force 50 38 (.force 51 49 (.force 17 34 (.force 19 18 (.force 25 29 (.fork 27 24 39)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1800000000000400 : Winning 30 0x200041 0x1800000000000400 :=
  nodePacked 4 1 false
    [(0x6527ff8fff0ffb0e, .force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x250003000d000a0, .force 12 8 (.force 42 63 (.force 38 55 (.force 51 25 (.fork 34 17 46))))),
    (0x88004000000000, .force 5 7 (.force 12 8 (.force 9 3 (.force 13 1 (.force 37 53 (.force 25 49 (.force 63 42 (.fork 29 17 46)))))))),
    (0x8000000000000000, .force 5 7 (.force 12 8 (.force 9 3 (.force 13 1 (.force 37 53 (.force 25 49 (.fork 38 51 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_3000000000000200 : Winning 30 0x200041 0x3000000000000200 :=
  nodePacked 22 1 false
    [(0xd27ff0fff0ffd0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x10, .force 23 20 (.force 54 38 (.force 42 63 (.force 62 2 (.force 58 50 (.force 26 10 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29)))))))))),
    (0x401000b0009000a0, .force 63 42 (.force 38 54 (.force 55 4 (.force 51 59 (.force 17 34 (.fork 25 12 29)))))),
    (0x2c8004000000000, .force 63 42 (.force 23 20 (.force 3 43 (.force 2 1 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_10070000000000,
     True.intro⟩

public theorem win_200041_3000000000000400 : Winning 30 0x200041 0x3000000000000400 :=
  nodePacked 4 1 false
    [(0x777bbbbfddde0ae, .force 12 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x800440402021b00, .force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x4088004000000000, .force 63 42 (.force 5 7 (.force 12 8 (.force 9 3 (.force 13 1 (.force 15 14 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200051_b000000000000400,
     True.intro⟩

public theorem win_200041_5000000000000200 : Winning 30 0x200041 0x5000000000000200 :=
  nodePacked 5 1 false
    [(0x2bde7bdf7b9e709a, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x400040004400004, .force 4 7 (.force 37 53 (.force 38 55 (.force 39 36 (.force 15 10 (.force 51 27 (.fork 12 8 25))))))),
    (0x21802080010100, .force 4 7 (.force 10 15 (.force 14 2 (.force 38 55 (.force 26 50 (.fork 42 58 63)))))),
    (0x8c00, .force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 12 8 25)))))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_d000000000000200,
     True.intro⟩

public theorem win_200041_5000000000000400 : Winning 30 0x200041 0x5000000000000400 :=
  nodePacked 38 1 false
    [(0x777bbbbfddde0ae, .force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x2080000000000010, .force 63 42 (.force 22 54 (.force 23 20 (.force 3 43 (.force 12 9 (.force 29 46 (.fork 25 17 51))))))),
    (0x800440402021b00, .force 4 55 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x8000000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.fork 9 1 3)))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_800e0000000000,
     True.intro⟩

public theorem win_200041_9000000000000200 : Winning 30 0x200041 0x9000000000000200 :=
  nodePacked 5 1 false
    [(0x306ff0ff5df600e, .force 4 7 (.force 15 10 (.force 37 53 (.force 38 55 (.force 39 36 (.force 51 27 (.fork 12 8 25))))))),
    (0x1100, .force 10 15 (.force 4 7 (.force 14 2 (.force 38 55 (.force 22 54 (.force 23 20 (.force 26 50 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29))))))))))),
    (0x800, .force 4 7 (.force 8 12 (.force 15 10 (.force 37 53 (.force 38 55 (.force 39 36 (.force 48 26 (.force 32 16 (.force 42 47 (.force 51 27 (.fork 34 17 46))))))))))),
    (0x8000, .force 4 7 (.force 38 55 (.force 37 53 (.force 39 36 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 46 (.force 47 32 (.force 35 43 (.force 3 19 (.force 1 2 (.fork 41 44 61))))))))))))),
    (0x2000000, .force 15 10 (.force 37 53 (.force 48 26 (.force 4 7 (.force 32 16 (.force 38 55 (.force 42 47 (.force 34 46 (.force 51 17 (.fork 39 27 36)))))))))),
    (0x431003008000000, .force 4 7 (.force 10 15 (.force 2 14 (.force 12 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.fork 22 54 62))))))))),
    (0x80800c000000000, .force 15 10 (.force 37 53 (.force 7 4 (.force 22 52 (.force 20 23 (.force 48 26 (.force 16 32 (.force 28 24 (.force 25 19 (.force 17 29 (.force 49 13 (.force 1 33 (.fork 3 2 11))))))))))))),
    (0x40000000000000, .force 4 7 (.force 10 15 (.force 12 8 (.force 14 2 (.force 38 55 (.force 26 50 (.force 51 25 (.force 34 17 (.fork 42 46 58))))))))),
    (0x80000000000000, .force 7 4 (.force 15 10 (.force 37 53 (.force 22 52 (.force 54 38 (.force 20 23 (.force 48 26 (.force 16 32 (.force 28 24 (.force 25 19 (.force 17 29 (.force 49 13 (.fork 51 34 50)))))))))))))]
    [4, 7, 10, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_9000000000000210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_9000000000000280,
     moveForcesPacked 4 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200071_9000000000000680),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_b000000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_d000000000000200,
     True.intro⟩

public theorem win_200041_9000000000000400 : Winning 30 0x200041 0x9000000000000400 :=
  nodePacked 4 1 false
    [(0x527ff8fff0ffb0e, .force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x20, .force 12 8 (.force 38 55 (.force 22 54 (.force 20 23 (.force 51 25 (.force 17 34 (.force 52 36 (.force 7 37 (.force 3 9 (.force 11 15 (.force 1 2 (.force 35 19 (.fork 41 44 61))))))))))))),
    (0x8d0001000100000, .force 5 7 (.force 12 8 (.force 9 3 (.force 13 1 (.force 15 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38))))))))),
    (0x200000000c00000, .force 5 7 (.force 12 8 (.force 37 53 (.force 38 55 (.force 39 36 (.force 51 25 (.force 15 27 (.force 13 14 (.fork 9 1 3))))))))),
    (0x2000000000, .force 12 8 (.force 38 55 (.force 22 54 (.force 20 23 (.force 51 25 (.force 17 34 (.force 52 36 (.force 7 5 (.force 3 9 (.force 11 15 (.force 1 2 (.force 35 19 (.fork 41 44 61))))))))))))),
    (0x4000000000, .force 5 7 (.force 12 8 (.force 9 3 (.force 13 1 (.force 15 14 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 27 39 (.fork 26 24 48))))))))))),
    (0x8000000000000, .force 5 7 (.force 12 8 (.force 9 3 (.force 13 1 (.force 15 14 (.force 37 53 (.force 48 26 (.force 36 24 (.fork 38 39 55)))))))))]
    [7, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200051_9000000000000480,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200051_b000000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200051_d000000000000400,
     True.intro⟩

public theorem win_200208_c00001 : Winning 30 0x200208 0xc00001 :=
  nodePacked 41 1 false
    [(0x2000000000000022, .force 25 57 (.force 29 17 (.force 12 6 (.force 46 63 (.force 38 51 (.force 34 42 (.force 35 44 (.force 33 32 (.force 37 45 (.force 48 18 (.fork 36 24 39))))))))))),
    (0xddfddddddd1dddd4, .force 25 57 (.force 17 29 (.force 1 61 (.force 49 33 (.fork 13 5 37))))),
    (0x2002200002000, .force 25 57 (.force 61 1 (.force 12 6 (.force 38 51 (.force 55 4 (.force 44 35 (.force 60 28 (.force 63 62 (.fork 29 17 46))))))))),
    (0x2020000, .force 1 61 (.force 5 13 (.force 37 53 (.force 6 12 (.force 4 7 (.force 38 55 (.force 39 36 (.force 35 44 (.force 47 43 (.force 32 42 (.fork 33 34 45))))))))))),
    (0x200020000000, .force 25 57 (.force 1 61 (.force 13 5 (.force 49 37 (.force 33 17 (.force 48 18 (.force 51 50 (.fork 12 6 38))))))))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_8000002080000004,
     True.intro⟩

public theorem win_200208_c00002 : Winning 30 0x200208 0xc00002 :=
  nodePacked 10 0 false
    [(0x1, .force 11 8 (.force 7 15 (.force 6 12 (.force 4 5 (.force 14 2 (.force 38 55 (.force 26 50 (.force 16 31 (.force 41 56 (.force 25 57 (.force 17 29 (.force 35 44 (.fork 19 18 51))))))))))))),
    (0x7737f3bbd51de004, .force 8 11 (.force 12 6 (.force 0 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))),
    (0x8000000008000010, .force 11 8 (.force 12 6 (.force 15 7 (.force 5 0 (.force 13 14 (.force 37 53 (.force 25 49 (.force 17 29 (.force 26 48 (.force 58 42 (.fork 41 56 57))))))))))),
    (0x40000000040, .force 11 8 (.force 15 7 (.force 5 0 (.force 37 53 (.force 26 48 (.force 16 31 (.force 41 56 (.force 25 57 (.force 17 29 (.force 19 18 (.force 33 45 (.force 51 35 (.fork 27 24 39))))))))))))),
    (0x80, .force 8 11 (.force 12 6 (.force 0 4 (.force 5 15 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))))),
    (0x848084422021000, .force 11 8 (.force 15 7 (.force 0 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))))),
    (0x80000000000000, .force 8 11 (.force 12 6 (.force 0 4 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37))))))))]
    [5, 8, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200608_c00022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200608_c00102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200608_c00802,
     True.intro⟩

public theorem win_200208_c00004 : Winning 30 0x200208 0xc00004 :=
  nodePacked 41 0 false
    [(0x9dfdd9dddd1dddd1, .force 25 57 (.force 17 29 (.force 1 61 (.force 49 33 (.fork 13 5 37))))),
    (0x2002202200002022, .force 25 57 (.force 29 17 (.force 12 6 (.force 63 46 (.force 42 0 (.force 59 8 (.fork 51 38 55))))))),
    (0x200000002020000, .force 1 61 (.force 5 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 0 10 (.force 42 63 (.force 40 43 (.force 60 20 (.force 45 30 (.fork 37 33 53))))))))))),
    (0x20000000, .force 25 57 (.force 1 61 (.force 13 5 (.force 49 37 (.force 33 17 (.force 48 18 (.force 12 6 (.fork 51 38 50))))))))]
    [42, 62] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_8021000080000000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_8420000080000000,
     True.intro⟩

public theorem win_200208_c00010 : Winning 30 0x200208 0xc00010 :=
  nodePacked 25 0 false
    [(0xddfddddddd1dddc5, .force 17 29 (.force 41 57 (.force 1 61 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002002, .force 29 17 (.force 12 6 (.force 63 46 (.force 42 0 (.force 59 8 (.fork 51 38 55)))))),
    (0x20020020, .force 41 57 (.force 1 61 (.force 0 2 (.force 42 63 (.force 40 43 (.force 8 59 (.force 11 10 (.fork 56 24 26))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_c00020 : Winning 30 0x200208 0xc00020 :=
  nodePacked 0 1 false
    [(0x7737bb3fdd1dec06, .force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0x88c000c0000011d0, .force 1 2 (.force 41 61 (.force 25 57 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))),
    (0x440020020000, .force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 41 57 (.fork 1 2 61)))))),
    (0x8000002000000, .force 2 1 (.force 42 63 (.force 6 12 (.force 10 14 (.force 26 58 (.force 16 31 (.force 48 32 (.force 15 37 (.fork 11 7 8)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_c00040 : Winning 30 0x200208 0xc00040 :=
  nodePacked 41 0 false
    [(0xdd9ddd9ddd1ddd95, .force 25 57 (.force 1 61 (.force 17 29 (.force 49 33 (.fork 13 5 37))))),
    (0x200020002020, .force 25 57 (.force 1 61 (.force 0 2 (.force 42 63 (.force 40 43 (.force 8 59 (.force 56 24 (.fork 11 10 26)))))))),
    (0x222002202020000, .force 1 61 (.force 5 13 (.force 0 2 (.force 42 63 (.force 10 15 (.force 11 8 (.fork 26 56 58)))))))]
    [1, 38, 54, 61] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_a000000080000020,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_b000000080000000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_e000000080000000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_a000000080000400,
     True.intro⟩

public theorem win_200208_c00080 : Winning 30 0x200208 0xc00080 :=
  nodePacked 25 0 false
    [(0xdd6ddd5ddd1ddd55, .force 17 29 (.force 41 57 (.force 1 61 (.force 49 33 (.fork 13 5 37))))),
    (0x2202220200002002, .force 12 6 (.force 29 17 (.force 63 46 (.force 0 42 (.force 38 51 (.fork 4 8 55)))))),
    (0x20020020, .force 41 57 (.force 1 61 (.force 0 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [37, 39, 52, 55] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_20800a_80000000a0001000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_20800a_80000000b0000000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_20800a_80004000a0000000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_20800a_80000000e0000000,
     True.intro⟩

public theorem win_200208_c00100 : Winning 30 0x200208 0xc00100 :=
  nodePacked 41 0 false
    [(0xddddfddddd1ddcd5, .force 25 57 (.force 1 61 (.force 17 29 (.force 13 5 (.fork 49 33 37))))),
    (0x2000000000000022, .force 25 57 (.force 29 17 (.force 12 6 (.force 46 63 (.force 38 51 (.force 35 44 (.force 34 42 (.force 33 32 (.force 37 45 (.force 48 18 (.fork 36 24 39))))))))))),
    (0x20002000, .force 57 25 (.force 61 1 (.force 53 49 (.force 37 5 (.force 33 45 (.force 48 18 (.force 58 63 (.force 26 15 (.fork 56 11 59))))))))),
    (0x222002202020000, .force 6 12 (.force 1 61 (.force 0 2 (.force 5 13 (.force 15 10 (.fork 7 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_c00800 : Winning 30 0x200208 0xc00800 :=
  nodePacked 25 0 false
    [(0xddfddddddd1dd5d5, .force 17 29 (.force 41 57 (.force 1 61 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002022, .force 29 17 (.force 12 6 (.force 63 46 (.force 42 0 (.force 59 8 (.fork 51 38 55)))))),
    (0x20020000, .force 12 6 (.force 38 51 (.force 4 55 (.force 0 8 (.force 41 57 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_c01000 : Winning 30 0x200208 0xc01000 :=
  nodePacked 1 0 false
    [(0xddedfddddd1dcd55, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x2000002020, .force 0 2 (.force 42 63 (.force 41 61 (.force 40 43 (.force 25 57 (.force 8 59 (.force 56 24 (.fork 11 10 26)))))))),
    (0x2212020222020080, .force 0 2 (.force 5 13 (.force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_c02000 : Winning 30 0x200208 0xc02000 :=
  nodePacked 0 1 false
    [(0xcc26, .force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0xffffffffff1f0010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0x1040, .force 1 2 (.force 41 61 (.force 25 57 (.force 42 63 (.force 40 43 (.force 8 59 (.force 56 24 (.fork 11 10 26)))))))),
    (0x180, .force 63 42 (.force 12 6 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_c04000 : Winning 30 0x200208 0xc04000 :=
  nodePacked 25 0 false
    [(0xddfddddddd1d9dd5, .force 17 29 (.force 41 57 (.force 1 61 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002022, .force 12 6 (.force 38 51 (.force 4 55 (.force 0 8 (.force 29 17 (.fork 63 42 46)))))),
    (0x20020000, .force 12 6 (.force 38 51 (.force 4 55 (.force 0 8 (.force 41 57 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_c08000 : Winning 30 0x200208 0xc08000 :=
  nodePacked 25 0 false
    [(0xddfddddddd1d5dd5, .force 17 29 (.force 41 57 (.force 1 61 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002022, .force 29 17 (.force 12 6 (.force 63 46 (.force 0 42 (.force 4 8 (.fork 38 51 55)))))),
    (0x20020000, .force 41 57 (.force 1 61 (.force 0 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_c10000 : Winning 30 0x200208 0xc10000 :=
  nodePacked 1 0 false
    [(0xddddfddddd1cddd5, .force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))),
    (0x2020, .force 0 2 (.force 12 6 (.force 4 8 (.force 41 61 (.force 25 57 (.fork 38 51 55)))))),
    (0x2222022222020000, .force 5 13 (.force 6 12 (.force 7 4 (.force 15 11 (.fork 0 2 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_c20000 : Winning 30 0x200208 0xc20000 :=
  nodePacked 0 1 false
    [(0x8426, .force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 41 57 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))))),
    (0xfffdfffdff1d2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0x20002000059c0, .force 42 63 (.force 1 2 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_c40000 : Winning 30 0x200208 0xc40000 :=
  nodePacked 41 0 false
    [(0xddfddddd9919ddd5, .force 25 57 (.force 17 29 (.force 1 61 (.force 49 33 (.fork 13 5 37))))),
    (0x2000000000002022, .force 12 6 (.force 25 57 (.force 29 17 (.force 63 46 (.force 0 42 (.force 4 8 (.fork 38 51 55))))))),
    (0x202202222020000, .force 12 6 (.force 1 61 (.force 0 2 (.force 8 4 (.force 10 11 (.fork 5 13 15))))))]
    [26, 30] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_8088000080000000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_8880000080000000,
     True.intro⟩

public theorem win_200208_c80000 : Winning 30 0x200208 0xc80000 :=
  nodePacked 25 0 false
    [(0xddfddddd5515ddd5, .force 17 29 (.force 41 57 (.force 1 61 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002022, .force 29 17 (.force 12 6 (.force 63 46 (.force 42 0 (.force 59 8 (.fork 51 38 55)))))),
    (0x20020000, .force 12 6 (.force 38 51 (.force 4 55 (.force 0 8 (.force 41 57 (.fork 1 2 61))))))]
    [27, 31] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_20800a_8000000080880000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_20800a_8000000088800000,
     True.intro⟩

public theorem win_200208_d00000 : Winning 30 0x200208 0xd00000 :=
  nodePacked 0 1 false
    [(0x26, .force 42 63 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))),
    (0xffffffffff0f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0xddc0, .force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_1c00000 : Winning 30 0x200208 0x1c00000 :=
  nodePacked 0 1 false
    [(0x26, .force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0xfffeffeffe1f2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0x100100000ddc0, .force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_2c00000 : Winning 30 0x200208 0x2c00000 :=
  nodePacked 0 1 false
    [(0x8000000004006, .force 12 6 (.force 8 4 (.force 10 11 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37)))))))),
    (0xfff7ffbfed172010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0x8020, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.force 60 20 (.force 12 6 (.force 4 8 (.force 38 55 (.fork 44 28 35))))))))),
    (0x4000001dc0, .force 1 2 (.force 5 13 (.force 37 53 (.force 41 61 (.force 42 63 (.force 32 47 (.force 40 43 (.force 48 16 (.fork 33 18 45)))))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209_2c80000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209_12c00000,
     True.intro⟩

public theorem win_200208_4c00000 : Winning 30 0x200208 0x4c00000 :=
  nodePacked 41 0 false
    [(0xddddfddd9919ddd5, .force 25 57 (.force 1 61 (.force 17 29 (.force 13 5 (.fork 49 33 37))))),
    (0x2000000000002022, .force 12 6 (.force 25 57 (.force 29 17 (.force 63 46 (.force 38 51 (.force 4 55 (.fork 0 8 42))))))),
    (0x222002222020000, .force 12 6 (.force 1 61 (.force 0 2 (.force 8 4 (.force 10 11 (.fork 5 13 15))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_8088000080000000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_8808000080000000,
     True.intro⟩

public theorem win_200208_8c00000 : Winning 30 0x200208 0x8c00000 :=
  nodePacked 41 0 false
    [(0xddfddddd5515ddd5, .force 25 57 (.force 17 29 (.force 1 61 (.force 49 33 (.fork 13 5 37))))),
    (0x2000000000002022, .force 25 57 (.force 29 17 (.force 12 6 (.force 63 46 (.force 42 0 (.force 59 8 (.fork 51 38 55))))))),
    (0x202202222020000, .force 12 6 (.force 1 61 (.force 0 2 (.force 8 4 (.force 10 11 (.fork 5 13 15))))))]
    [19, 31] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_8000000080880000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_8000000088080000,
     True.intro⟩

public theorem win_200208_10c00000 : Winning 30 0x200208 0x10c00000 :=
  nodePacked 25 0 false
    [(0xddfddddd0d1dddd5, .force 17 29 (.force 41 57 (.force 1 61 (.force 49 33 (.fork 13 5 37))))),
    (0x22022222c0002022, .force 29 17 (.force 12 6 (.force 63 46 (.force 42 0 (.force 59 8 (.fork 51 38 55)))))),
    (0x20020000, .force 12 6 (.force 38 51 (.force 4 55 (.force 0 8 (.force 41 57 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_20c00000 : Winning 30 0x200208 0x20c00000 :=
  nodePacked 0 1 false
    [(0xac26, .force 12 6 (.force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25)))))),
    (0x400040000001d0, .force 42 63 (.force 1 2 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))),
    (0x1000, .force 1 2 (.force 5 13 (.force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))),
    (0xffbfffbfdf1f4000, .force 12 6 (.force 8 4 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208_40c00000 : Winning 30 0x200208 0x40c00000 :=
  nodePacked 41 0 false
    [(0xddedfddd9919dd55, .force 1 61 (.force 13 5 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x20000000000020a2, .force 25 57 (.force 29 17 (.force 12 6 (.force 63 46 (.force 0 42 (.force 4 8 (.fork 38 51 55))))))),
    (0x212002222020000, .force 12 6 (.force 1 61 (.force 0 2 (.force 8 4 (.force 10 11 (.fork 5 13 15))))))]
    [18, 26] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_8880000080000000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208003_8808000080000000,
     True.intro⟩

end TicTacToe.Qubic
