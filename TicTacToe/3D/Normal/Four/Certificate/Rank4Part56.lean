module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_228001_8000002000005000 : Winning 29 0x228001 0x8000002000005000 :=
  nodePacked 3 1 false
    [(0x7f77370053502f76, .force 51 34 (.force 19 35 (.force 27 39 (.force 31 23 (.fork 16 18 26))))),
    (0x80400000000080, .force 29 25 (.force 51 34 (.force 19 35 (.force 27 39 (.force 16 18 (.fork 31 23 26)))))),
    (0x888df8c8d0000, .force 1 2 (.force 7 11 (.force 5 10 (.force 6 4 (.force 9 13 (.force 41 61 (.fork 25 29 57)))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228009_8000002020005000,
     True.intro⟩

public theorem win_228001_8000080080000008 : Winning 29 0x228001 0x8000080080000008 :=
  nodePacked 23 1 false
    [(0x7777b73b055d6766, .force 25 29 (.force 51 34 (.force 39 27 (.force 55 7 (.fork 38 4 12))))),
    (0x8000c000000090, .force 25 29 (.force 5 10 (.force 37 53 (.force 49 13 (.force 51 34 (.fork 48 26 50)))))),
    (0x80840047a001800, .force 5 10 (.force 22 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8000700000000000 : Winning 29 0x228001 0x8000700000000000 :=
  nodePacked 47 1 false
    [(0x7bde0bdedbdc6bde, .force 5 10 (.force 37 53 (.force 48 26 (.fork 32 16 42)))),
    (0x421002104010420, .force 51 34 (.force 39 27 (.force 35 43 (.force 3 19 (.force 1 2 (.force 41 61 (.force 60 22 (.force 57 54 (.fork 25 9 29))))))))),
    (0x1000, .force 29 25 (.force 5 10 (.force 37 53 (.force 48 26 (.fork 32 16 42)))))]
    [29, 42] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_10c008001_1111001000000,
     moveForcesPacked 51 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_200244a000_7000404000004),
     True.intro⟩

public theorem win_228001_8000b00000000000 : Winning 29 0x228001 0x8000b00000000000 :=
  nodePacked 46 1 false
    [(0x5ff6075200dc5ffe, .force 25 29 (.force 51 34 (.force 27 39 (.force 26 24 (.force 16 31 (.fork 48 32 37)))))),
    (0x20000888fb002000, .force 5 10 (.force 37 53 (.force 34 51 (.force 48 26 (.force 16 32 (.force 18 19 (.force 3 33 (.fork 2 1 50)))))))),
    (0x1002104010000, .force 10 5 (.force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.force 9 11 (.force 6 3 (.fork 14 2 13)))))))),
    (0x8000400000000, .force 5 10 (.force 25 29 (.force 37 53 (.force 13 49 (.force 12 14 (.force 9 1 (.force 6 3 (.fork 4 7 8))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8008000080000020 : Winning 29 0x228001 0x8008000080000020 :=
  nodePacked 48 1 false
    [(0x7770bf0f08dd0ece, .force 37 26 (.force 25 29 (.force 13 49 (.force 12 14 (.force 36 24 (.force 38 39 (.fork 4 8 55))))))),
    (0x640d073007110, .force 16 32 (.force 18 19 (.force 3 33 (.force 1 2 (.force 41 61 (.force 26 37 (.fork 11 7 56))))))),
    (0x2004000000, .force 25 29 (.force 16 32 (.force 18 19 (.force 3 33 (.force 1 2 (.force 11 7 (.force 41 61 (.force 9 57 (.force 8 10 (.fork 12 4 6))))))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004200003_70000010400,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004200003_e0000010400,
     True.intro⟩

public theorem win_228001_8008000080000400 : Winning 29 0x228001 0x8008000080000400 :=
  nodePacked 37 1 false
    [(0x2220220200000022, .force 48 26 (.force 32 16 (.force 42 47 (.force 25 29 (.force 13 49 (.force 12 14 (.fork 8 4 59))))))),
    (0x55559ddd0ddd4bdc, .force 25 29 (.force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57))))),
    (0x2400072003000, .force 48 26 (.force 16 32 (.force 18 19 (.force 3 33 (.force 7 11 (.force 22 52 (.force 23 20 (.force 1 2 (.fork 41 60 61)))))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000228001_8088000080000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000228001_8808000080000400,
     True.intro⟩

public theorem win_228001_8008002080000000 : Winning 29 0x228001 0x8008002080000000 :=
  nodePacked 3 1 false
    [(0x6, .force 10 5 (.force 11 7 (.force 9 8 (.force 25 29 (.force 41 57 (.force 56 26 (.force 60 22 (.force 52 48 (.force 20 40 (.force 4 36 (.force 12 6 (.force 13 14 (.force 30 45 (.force 44 28 (.fork 38 35 55))))))))))))))),
    (0x10000000401990, .force 1 2 (.force 41 61 (.force 5 10 (.force 9 13 (.fork 25 29 57))))),
    (0x4660, .force 1 2 (.force 11 7 (.force 33 49 (.force 41 61 (.force 48 18 (.force 56 26 (.fork 60 22 52))))))),
    (0x7767ffdf7f9d2000, .force 2 1 (.force 11 7 (.force 10 5 (.force 9 8 (.fork 6 12 14)))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228009_8088002080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228009_8808002080000000,
     True.intro⟩

public theorem win_228001_8028000080000000 : Winning 29 0x228001 0x8028000080000000 :=
  nodePacked 48 1 false
    [(0x5450be0f08dd0eee, .force 25 29 (.force 37 26 (.force 13 49 (.force 12 14 (.force 4 8 (.force 36 24 (.fork 38 39 55))))))),
    (0x441d073007110, .force 16 32 (.force 18 19 (.force 3 33 (.force 1 2 (.force 11 7 (.force 41 61 (.fork 26 37 56))))))),
    (0x2302002004000000, .force 5 10 (.force 16 32 (.force 18 19 (.force 3 33 (.force 1 2 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004200003_70100000400,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004200003_e0100000400,
     True.intro⟩

public theorem win_228001_8088000080000000 : Winning 29 0x228001 0x8088000080000000 :=
  nodePacked 59 1 false
    [(0x73067bde59dc7ade, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 42 47 (.fork 25 8 29)))))),
    (0x20, .force 25 29 (.force 8 42 (.force 12 4 (.force 13 14 (.force 49 37 (.force 1 33 (.force 3 2 (.force 41 61 (.fork 9 6 57))))))))),
    (0x22000100, .force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 19 (.force 3 33 (.force 1 2 (.force 9 13 (.force 7 11 (.fork 6 4 12)))))))))),
    (0x400, .force 25 29 (.force 8 42 (.force 12 4 (.force 13 14 (.force 49 37 (.force 1 33 (.force 41 61 (.fork 9 5 57)))))))),
    (0x471802104010000, .force 25 29 (.force 10 5 (.force 8 42 (.force 9 11 (.force 12 4 (.force 14 13 (.fork 6 2 3))))))),
    (0x40000000000, .force 25 29 (.force 5 10 (.force 37 53 (.force 13 49 (.force 9 1 (.force 12 14 (.force 6 3 (.fork 4 7 8))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8408000080000000 : Winning 29 0x228001 0x8408000080000000 :=
  nodePacked 48 1 false
    [(0x7356fbdf7bdd7bde, .force 5 10 (.fork 37 26 53)),
    (0x20040000000420, .force 25 29 (.force 16 32 (.force 19 18 (.force 28 22 (.force 24 20 (.fork 26 27 37)))))),
    (0x2004000000, .force 25 29 (.force 16 32 (.force 18 19 (.force 3 33 (.force 1 2 (.force 41 61 (.force 9 57 (.fork 5 10 13))))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004200003_870000000400,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004200003_8e0000000400,
     True.intro⟩

public theorem win_228001_8808000080000000 : Winning 29 0x228001 0x8808000080000000 :=
  nodePacked 55 1 false
    [(0x4040004002b0a, .force 5 10 (.force 4 38 (.force 7 6 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))),
    (0x7773fbbf79dd0004, .force 5 10 (.force 4 38 (.force 6 7 (.force 12 8 (.force 13 14 (.fork 9 1 3)))))),
    (0x4002005010, .force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 19 (.force 3 33 (.force 7 11 (.force 22 52 (.fork 23 20 39))))))))),
    (0x20, .force 4 38 (.force 25 29 (.force 12 8 (.force 13 14 (.force 49 37 (.force 1 33 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))))),
    (0x4c0, .force 4 38 (.force 25 29 (.force 12 8 (.force 13 14 (.force 49 37 (.force 1 33 (.force 41 61 (.fork 9 5 57))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_b000000080000000 : Winning 29 0x228001 0xb000000080000000 :=
  nodePacked 62 1 false
    [(0xdd09f0b00dd0ffe, .force 25 29 (.force 51 34 (.force 27 39 (.force 26 24 (.force 48 37 (.force 50 49 (.fork 38 12 14))))))),
    (0x460d451005000, .force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 19 (.force 33 3 (.force 49 1 (.fork 25 13 29)))))))),
    (0x22002000, .force 5 10 (.force 51 34 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 19 (.force 49 50 (.fork 33 1 3)))))))),
    (0x22300200c000000, .force 25 29 (.force 10 5 (.force 51 34 (.force 12 38 (.force 8 4 (.force 9 11 (.force 6 3 (.fork 14 2 13)))))))),
    (0x8000000000000, .force 25 29 (.force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 19 (.force 3 33 (.force 1 2 (.fork 13 9 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_c000000040004000 : Winning 29 0x228001 0xc000000040004000 :=
  nodePacked 46 1 false
    [(0xff6bf0a00dc3ffe, .force 51 34 (.force 27 39 (.force 25 29 (.force 26 24 (.force 48 37 (.fork 16 31 32)))))),
    (0x1000104010000, .force 5 10 (.force 25 29 (.force 51 34 (.force 39 27 (.force 38 12 (.fork 37 36 53)))))),
    (0x90bb000000, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 42 47 (.fork 34 38 51)))))),
    (0x8000400000000, .force 5 10 (.force 25 29 (.force 37 53 (.force 49 13 (.force 33 1 (.force 48 26 (.force 18 3 (.fork 16 19 32)))))))),
    (0x6000000000, .force 10 5 (.force 25 29 (.force 51 34 (.force 27 39 (.force 26 24 (.force 31 16 (.force 19 23 (.force 3 35 (.force 42 58 (.force 8 59 (.fork 11 7 9)))))))))))]
    [60, 61] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_244008001_b000000020002,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_244008001_7000000020002,
     True.intro⟩

public theorem win_228001_c000400040000000 : Winning 29 0x228001 0xc000400040000000 :=
  nodePacked 14 1 false
    [(0xff7bbbb9ddd0ffe, .force 12 13 (.force 51 34 (.fork 25 29 38))),
    (0x3000, .force 29 25 (.force 5 10 (.force 37 53 (.force 51 34 (.force 39 27 (.force 38 36 (.fork 26 48 50))))))),
    (0x8044422000000, .force 12 13 (.force 8 4 (.force 10 5 (.force 9 11 (.fork 6 2 3)))))]
    [60, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22c001_d000400040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22c001_e000400040000000,
     True.intro⟩

public theorem win_228001_d000000040000000 : Winning 29 0x228001 0xd000000040000000 :=
  nodePacked 61 1 false
    [(0x20000000422, .force 25 29 (.force 51 34 (.force 27 39 (.force 26 24 (.force 48 37 (.fork 16 31 32)))))),
    (0xfff9dff9ddd19dc, .force 29 25 (.force 13 45 (.force 5 10 (.fork 1 9 41)))),
    (0x200022002200, .force 5 10 (.force 53 37 (.force 49 57 (.fork 1 33 41))))]
    [14, 46] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_20240000c_222020002000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_20240000c_2000222000002000,
     True.intro⟩

public theorem win_228001_d000000080000000 : Winning 29 0x228001 0xd000000080000000 :=
  nodePacked 61 1 false
    [(0x20000000422, .force 25 29 (.force 51 34 (.force 27 39 (.force 26 24 (.force 12 38 (.force 13 14 (.fork 37 48 49))))))),
    (0xfffddff5ddd59dc, .force 29 25 (.force 13 45 (.force 5 10 (.fork 1 9 41)))),
    (0x200022002200, .force 5 10 (.force 53 37 (.force 49 57 (.fork 1 33 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_e000000040000000 : Winning 29 0x228001 0xe000000040000000 :=
  nodePacked 60 1 false
    [(0xecfb0dfbb0d3356, .force 20 40 (.force 22 23 (.force 3 41 (.force 7 11 (.force 37 52 (.fork 5 10 53)))))),
    (0x1300f0000d00ca8, .force 51 34 (.force 25 29 (.force 27 39 (.force 26 24 (.force 48 37 (.fork 16 31 32)))))),
    (0x2004000000, .force 25 29 (.force 20 40 (.force 22 23 (.force 28 19 (.force 51 34 (.fork 12 38 44))))))]
    [14, 46] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_200240000c_220220002000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_200240000c_2000220200002000,
     True.intro⟩

public theorem win_228001_e000000080000000 : Winning 29 0x228001 0xe000000080000000 :=
  nodePacked 60 1 false
    [(0x9d49b9b0ddd0bde, .force 25 29 (.force 5 10 (.force 51 34 (.force 12 38 (.force 37 53 (.fork 13 14 49)))))),
    (0x20042000000420, .force 25 29 (.force 20 40 (.force 22 23 (.force 51 34 (.force 57 54 (.fork 41 3 9)))))),
    (0x60b604472007000, .force 20 40 (.force 22 23 (.force 5 10 (.force 3 41 (.force 7 11 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_248001_1000020000020008 : Winning 29 0x248001 0x1000020000020008 :=
  nodePacked 22 1 false
    [(0x6fff79ff3b987ff6, .force 26 30 (.force 31 16 (.fork 63 42 47))),
    (0x80008400c4010000, .force 5 10 (.force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_248001_1000020000420000 : Winning 29 0x248001 0x1000020000420000 :=
  nodePacked 3 1 false
    [(0xefdefdddfb997bd6, .force 5 10 (.force 37 53 (.fork 48 26 33))),
    (0x21002204000420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000000010000108 : Winning 29 0x281001 0x1000000010000108 :=
  nodePacked 22 1 false
    [(0xeff6ffb94000eef6, .force 23 20 (.force 31 27 (.force 16 26 (.force 17 18 (.force 25 29 (.fork 51 34 38)))))),
    (0x100008d010000, .force 20 23 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 4 55 (.force 52 36 (.force 7 37 (.fork 6 5 54))))))))),
    (0x8004620060000, .force 23 20 (.force 31 27 (.force 63 42 (.force 15 47 (.force 5 10 (.force 37 53 (.fork 26 16 48))))))),
    (0x800000, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 55 4 (.force 54 6 (.force 53 52 (.force 48 58 (.force 36 24 (.fork 37 5 39))))))))))]
    [20, 25] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_601201_4002800050,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_601201_4002800048,
     True.intro⟩

public theorem win_281001_1000000010000140 : Winning 29 0x281001 0x1000000010000140 :=
  nodePacked 51 1 false
    [(0x6777fbbfedd7ee0e, .force 38 25 (.force 55 4 (.fork 63 42 59))),
    (0x88800440020000b0, .force 3 35 (.force 1 2 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000000010002100 : Winning 29 0x281001 0x1000000010002100 :=
  nodePacked 25 1 false
    [(0x6fffbbffcdd5cefe, .force 29 17 (.fork 63 42 46)),
    (0x8000440020020000, .force 51 38 (.force 3 35 (.force 9 6 (.force 41 57 (.fork 1 2 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000000010020008 : Winning 29 0x281001 0x1000000010020008 :=
  nodePacked 22 1 false
    [(0x6f2ff78fef05ee06, .force 20 23 (.force 4 8 (.force 52 36 (.force 7 37 (.force 38 55 (.fork 6 5 54)))))),
    (0xd00850000001d0, .force 23 20 (.force 31 27 (.force 63 42 (.force 15 47 (.force 5 10 (.force 37 53 (.fork 26 16 48))))))),
    (0x2000100020, .force 4 8 (.force 38 55 (.force 54 6 (.force 42 63 (.force 62 2 (.force 50 58 (.force 14 26 (.fork 46 30 34)))))))),
    (0x8000000000800000, .force 4 8 (.force 38 55 (.force 51 25 (.force 6 54 (.force 7 5 (.force 52 37 (.force 36 20 (.force 48 24 (.force 16 32 (.force 26 31 (.fork 50 14 49)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000000010100100 : Winning 29 0x281001 0x1000000010100100 :=
  nodePacked 16 1 false
    [(0xeff3ffbbcdc0eefa, .force 17 18 (.force 51 34 (.fork 25 29 38))),
    (0xc004402060004, .force 48 32 (.force 26 31 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x20000000, .force 48 32 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000000010110000 : Winning 29 0x281001 0x1000000010110000 :=
  nodePacked 24 1 false
    [(0x6bf7b0b34044ebf6, .force 63 42 (.force 29 46 (.force 25 17 (.force 27 26 (.force 23 31 (.force 3 43 (.fork 51 35 38))))))),
    (0xb4c80800008, .force 48 36 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 25 27 (.fork 29 17 46))))))),
    (0x840040002c000400, .force 4 8 (.force 48 36 (.force 38 55 (.force 51 25 (.force 17 34 (.force 3 35 (.force 1 2 (.fork 49 33 50)))))))),
    (0x8040002020000, .force 36 48 (.force 4 8 (.force 38 55 (.force 37 39 (.force 5 53 (.force 15 10 (.force 13 14 (.force 9 1 (.fork 6 3 7)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000000010400008 : Winning 29 0x281001 0x1000000010400008 :=
  nodePacked 41 1 false
    [(0x37f0ffa813e0e6, .force 8 4 (.force 42 63 (.force 25 59 (.force 9 57 (.force 11 10 (.force 56 26 (.fork 40 24 43))))))),
    (0xdc8090005840d10, .force 61 1 (.force 63 42 (.force 29 46 (.force 13 45 (.force 25 17 (.force 49 37 (.fork 57 9 53))))))),
    (0xe200000000000200, .force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 16 18 (.force 48 32 (.force 26 31 (.fork 50 14 49)))))))),
    (0x42000000, .force 61 1 (.force 42 63 (.force 43 40 (.force 4 8 (.force 38 55 (.force 35 44 (.force 47 39 (.force 32 37 (.fork 34 33 46))))))))),
    (0x40000000000, .force 1 61 (.force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.fork 9 5 57))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000000010400100 : Winning 29 0x281001 0x1000000010400100 :=
  nodePacked 3 1 false
    [(0xefb7edb3cd95eeb6, .force 51 35 (.force 25 38 (.fork 17 29 34))),
    (0x40124022000040, .force 1 2 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))),
    (0x8000c00020000, .force 1 2 (.force 9 6 (.force 13 5 (.force 61 41 (.force 29 45 (.fork 63 42 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000000011100000 : Winning 29 0x281001 0x1000000011100000 :=
  nodePacked 16 1 false
    [(0xeff3ffbbccc0effa, .force 17 18 (.force 51 34 (.fork 25 29 38))),
    (0xc004422060004, .force 48 32 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000000012000008 : Winning 29 0x281001 0x1000000012000008 :=
  nodePacked 22 1 false
    [(0xf4ffb0fec06ee06, .force 23 20 (.force 4 8 (.force 42 63 (.force 55 38 (.force 7 39 (.force 5 6 (.fork 37 52 53))))))),
    (0x609000d0000000d0, .force 23 20 (.force 31 27 (.force 63 42 (.force 15 47 (.force 5 10 (.force 37 53 (.fork 26 16 48))))))),
    (0x20002001110020, .force 42 63 (.force 62 2 (.force 4 8 (.force 38 55 (.force 46 34 (.force 14 30 (.force 54 6 (.fork 50 26 58)))))))),
    (0x8000000000800000, .force 4 8 (.force 38 55 (.force 6 54 (.force 7 5 (.force 52 37 (.force 36 20 (.force 48 24 (.force 16 32 (.force 18 17 (.fork 26 30 31))))))))))]
    [8, 42] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_601201_4002800048,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_601201_8000004002000048,
     True.intro⟩

public theorem win_281001_1000000012000010 : Winning 29 0x281001 0x1000000012000010 :=
  nodePacked 3 1 false
    [(0x7002600072006, .force 63 42 (.force 23 43 (.force 27 31 (.force 51 35 (.force 39 15 (.fork 55 7 59)))))),
    (0xeff0ffd1edd0cfe0, .force 1 2 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))),
    (0x8000800000000, .force 1 2 (.force 9 6 (.force 61 41 (.force 63 42 (.force 29 46 (.fork 13 5 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000000012000100 : Winning 29 0x281001 0x1000000012000100 :=
  nodePacked 3 1 false
    [(0x800002200002006, .force 42 63 (.force 6 9 (.force 51 35 (.force 34 17 (.force 38 46 (.force 4 55 (.force 5 7 (.force 22 54 (.force 23 20 (.force 27 31 (.fork 15 10 39))))))))))),
    (0xe7f0fbd1edd0cef0, .force 1 2 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))),
    (0xf000c00070000, .force 1 2 (.force 9 6 (.force 13 5 (.force 61 41 (.force 29 45 (.fork 63 42 46))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281009_1000040012000100,
     True.intro⟩

public theorem win_281001_1000000012020000 : Winning 29 0x281001 0x1000000012020000 :=
  nodePacked 15 1 false
    [(0xeffffdffed950002, .force 8 4 (.force 10 5 (.force 9 11 (.force 6 3 (.fork 14 2 13))))),
    (0x20000406bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000000018000100 : Winning 29 0x281001 0x1000000018000100 :=
  nodePacked 51 1 false
    [(0x6777fbbfe0d7eeee, .force 38 25 (.force 55 4 (.fork 63 42 59))),
    (0x8880044007000010, .force 3 35 (.force 1 2 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000000412000000 : Winning 29 0x281001 0x1000000412000000 :=
  nodePacked 15 1 false
    [(0xbde7bdae9d66bde, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 31 16 (.fork 63 42 47)))))),
    (0xe421842104010000, .force 8 4 (.force 10 5 (.force 9 11 (.force 6 3 (.fork 14 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000000810000100 : Winning 29 0x281001 0x1000000810000100 :=
  nodePacked 51 1 false
    [(0xeff7edb3cdd5eefe, .force 25 38 (.fork 17 29 34)),
    (0x120420020000, .force 38 25 (.force 55 4 (.fork 63 42 59))),
    (0x4002000000, .force 17 34 (.force 16 18 (.force 31 26 (.force 27 23 (.force 15 39 (.fork 63 42 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000000810020000 : Winning 29 0x281001 0x1000000810020000 :=
  nodePacked 26 1 false
    [(0xef77ff376044ee6e, .force 31 16 (.force 27 23 (.force 4 8 (.force 38 55 (.fork 25 24 51))))),
    (0x8800c00b900190, .force 42 63 (.force 10 58 (.force 15 5 (.force 48 37 (.fork 16 31 32))))),
    (0x80010000, .force 4 8 (.force 38 55 (.force 14 50 (.force 15 13 (.force 5 10 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000000812000000 : Winning 29 0x281001 0x1000000812000000 :=
  nodePacked 15 1 false
    [(0x200004063de, .force 42 63 (.force 5 10 (.force 37 53 (.force 48 26 (.fork 32 16 47))))),
    (0x420, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))),
    (0xeffffdf7ed970800, .force 13 14 (.force 5 10 (.force 9 1 (.force 6 3 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000004012000000 : Winning 29 0x281001 0x1000004012000000 :=
  nodePacked 3 1 false
    [(0x6, .force 6 9 (.force 51 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59))))))),
    (0x4000000040aff0, .force 1 2 (.force 51 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0xefbfffbfed974000, .force 1 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000020010000008 : Winning 29 0x281001 0x1000020010000008 :=
  nodePacked 22 1 false
    [(0x6537b9bfcd95eee6, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x80004000000110, .force 23 20 (.force 31 27 (.force 16 26 (.force 17 18 (.force 63 42 (.fork 29 25 46)))))),
    (0x8a48440022020000, .force 23 20 (.force 4 8 (.force 55 38 (.force 7 39 (.force 5 6 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000020010000100 : Winning 29 0x281001 0x1000020010000100 :=
  nodePacked 3 1 false
    [(0xeff7edb0cdd5eef6, .force 51 35 (.force 17 34 (.fork 25 29 38))),
    (0x100720020000, .force 51 35 (.force 38 25 (.force 55 4 (.fork 63 42 59)))),
    (0x8004802000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000020010400000 : Winning 29 0x281001 0x1000020010400000 :=
  nodePacked 3 1 false
    [(0xeff7edb0cd95eff6, .force 51 35 (.force 17 34 (.fork 25 29 38))),
    (0x8104f20020000, .force 2 1 (.force 4 8 (.force 6 9 (.force 10 14 (.fork 5 7 15))))),
    (0x2000000, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000040012000000 : Winning 29 0x281001 0x1000040012000000 :=
  nodePacked 3 1 false
    [(0x2, .force 8 4 (.force 9 6 (.force 10 11 (.force 51 35 (.force 17 34 (.force 16 18 (.force 31 26 (.force 27 23 (.fork 15 5 39))))))))),
    (0x4, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 51 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 13 49))))))))),
    (0x400000000040aef0, .force 51 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0xaffffbffed974000, .force 8 4 (.force 1 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281009_1000040012000100,
     True.intro⟩

public theorem win_281001_1000080010000100 : Winning 29 0x281001 0x1000080010000100 :=
  nodePacked 51 1 false
    [(0x6777f3bfedd7eeee, .force 38 25 (.force 55 4 (.fork 63 42 59))),
    (0x8880044002000010, .force 3 35 (.force 1 2 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1000400012000000 : Winning 29 0x281001 0x1000400012000000 :=
  nodePacked 3 1 false
    [(0x6777a9b3edd7eee6, .force 4 8 (.force 51 35 (.force 55 38 (.fork 63 42 59)))),
    (0x110, .force 1 2 (.force 51 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x8888164c00000000, .force 8 4 (.force 1 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1002000010000100 : Winning 29 0x281001 0x1002000010000100 :=
  nodePacked 51 1 false
    [(0xeff5ffbbcdd5eefe, .force 17 34 (.fork 25 29 38)),
    (0x420020000, .force 38 25 (.force 55 4 (.fork 63 42 59))),
    (0x4002000000, .force 17 34 (.force 16 18 (.force 31 26 (.force 27 23 (.force 15 39 (.fork 63 42 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1008000012000000 : Winning 29 0x281001 0x1008000012000000 :=
  nodePacked 9 1 false
    [(0x204e, .force 8 4 (.force 10 11 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37))))))),
    (0x8890, .force 3 6 (.force 1 2 (.force 61 41 (.force 63 42 (.force 29 46 (.fork 13 5 45)))))),
    (0x20, .force 3 6 (.force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.force 31 27 (.force 15 47 (.force 26 16 (.fork 11 7 56))))))))),
    (0x100, .force 3 6 (.force 1 2 (.force 13 5 (.force 61 41 (.force 29 45 (.fork 63 42 46)))))),
    (0x400, .force 3 6 (.force 63 42 (.force 23 43 (.force 31 27 (.force 15 47 (.force 11 7 (.force 26 16 (.force 41 56 (.fork 1 2 61))))))))),
    (0xedb7ffffedd74000, .force 8 4 (.force 3 6 (.force 1 2 (.force 10 11 (.fork 5 13 15)))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281201_1048000012000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281201_1208000012000000,
     True.intro⟩

public theorem win_281001_1020000010000100 : Winning 29 0x281001 0x1020000010000100 :=
  nodePacked 51 1 false
    [(0x6757fbbfedd7eeee, .force 38 25 (.force 55 4 (.fork 63 42 59))),
    (0x8880044002000010, .force 17 34 (.force 18 16 (.force 3 35 (.force 1 2 (.fork 33 48 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1080000012000000 : Winning 29 0x281001 0x1080000012000000 :=
  nodePacked 3 1 false
    [(0x6, .force 6 9 (.force 63 42 (.force 23 43 (.force 31 27 (.force 15 47 (.force 5 10 (.fork 4 7 8))))))),
    (0xaff0, .force 1 2 (.force 51 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0xef7fffffedd74000, .force 1 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_1800000012000000 : Winning 29 0x281001 0x1800000012000000 :=
  nodePacked 3 1 false
    [(0x777bbb3edd5eee6, .force 4 8 (.force 42 63 (.force 38 55 (.force 51 35 (.fork 34 17 46))))),
    (0x110, .force 42 63 (.force 51 35 (.force 1 2 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))),
    (0xe088444c00020000, .force 8 4 (.force 1 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_3000000012000000 : Winning 29 0x281001 0x3000000012000000 :=
  nodePacked 3 1 false
    [(0x777e9b7edd7eee6, .force 4 8 (.force 51 35 (.force 55 38 (.fork 63 42 59)))),
    (0x880164000000110, .force 1 2 (.force 51 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x4008000800000000, .force 63 42 (.force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.fork 4 7 8))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281009_b000000012000000,
     True.intro⟩

public theorem win_281001_5000000012000000 : Winning 29 0x281001 0x5000000012000000 :=
  nodePacked 3 1 false
    [(0x777e9b7edd7eee6, .force 4 8 (.force 51 35 (.force 55 38 (.fork 63 42 59)))),
    (0x880164000000110, .force 51 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x2008000800000000, .force 63 42 (.force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.fork 4 7 8))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281009_d000000012000000,
     True.intro⟩

public theorem win_281001_9000000012000000 : Winning 29 0x281001 0x9000000012000000 :=
  nodePacked 3 1 false
    [(0x6, .force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.force 52 36 (.fork 7 5 37))))))),
    (0xaff0, .force 1 2 (.force 51 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0xfffffffedd74000, .force 1 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281009_b000000012000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281009_d000000012000000,
     True.intro⟩

public theorem win_281008_1000000012008000 : Winning 29 0x281008 0x1000000012008000 :=
  nodePacked 63 0 false
    [(0x1, .force 23 43 (.force 27 31 (.force 6 9 (.force 51 35 (.force 55 59 (.force 4 38 (.fork 7 5 39))))))),
    (0x6777c9b7add76ee6, .force 51 35 (.force 55 59 (.force 4 38 (.fork 0 8 42)))),
    (0x80004000000010, .force 23 43 (.force 31 27 (.force 0 42 (.force 51 35 (.force 17 34 (.force 46 29 (.fork 16 18 26))))))),
    (0x120000000100, .force 51 35 (.force 55 59 (.force 42 0 (.force 46 29 (.fork 38 4 34))))),
    (0x800000800000000, .force 23 43 (.force 22 20 (.force 27 31 (.force 6 9 (.force 38 54 (.force 4 55 (.fork 0 8 42))))))),
    (0x40000000000, .force 23 43 (.force 27 31 (.force 6 9 (.force 22 20 (.force 38 54 (.force 55 4 (.fork 51 35 59))))))),
    (0x8000000000000, .force 23 43 (.force 29 46 (.force 0 42 (.force 9 6 (.force 1 2 (.force 13 5 (.fork 61 41 45)))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002408040_20000201202,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002408040_2000020000201200,
     True.intro⟩

public theorem win_281008_1000000050008000 : Winning 29 0x281008 0x1000000050008000 :=
  nodePacked 45 0 false
    [(0xcdb7ddb70d954db5, .force 9 6 (.force 51 35 (.force 25 38 (.force 41 57 (.force 29 17 (.fork 61 1 13)))))),
    (0x2240020000422242, .force 51 35 (.force 38 25 (.force 55 4 (.force 63 59 (.force 42 0 (.fork 46 29 34))))))]
    [25, 29, 31, 35, 38, 51] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_282008001_1000000250008,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_282008001_1000000070008,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_282008001_10000000d0008,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_282008001_1800000050008,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_282008001_1040000050008,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_282008001_8001000000050008,
     True.intro⟩

public theorem win_281008_1000000810008000 : Winning 29 0x281008 0x1000000810008000 :=
  nodePacked 31 0 false
    [(0x6ffe97d700106ff7, .force 16 26 (.force 17 18 (.force 29 25 (.force 63 46 (.fork 23 27 43))))),
    (0x1402025470000, .force 6 9 (.force 23 27 (.force 63 43 (.force 0 42 (.force 4 8 (.force 7 5 (.fork 55 38 39))))))),
    (0x8000080008800000, .force 9 6 (.force 16 26 (.force 17 18 (.force 25 29 (.force 41 57 (.force 51 38 (.force 0 34 (.fork 1 2 61)))))))),
    (0x2000000, .force 6 9 (.force 23 27 (.force 22 20 (.force 38 54 (.force 4 55 (.force 0 8 (.fork 63 42 43)))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2098001_8000000180800008,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2098001_8000080180000008,
     True.intro⟩

public theorem win_281008_1000004010008000 : Winning 29 0x281008 0x1000004010008000 :=
  nodePacked 31 0 false
    [(0x67f2971f001027f7, .force 23 27 (.force 16 26 (.force 17 18 (.force 63 43 (.fork 29 25 46))))),
    (0x808008022000800, .force 6 9 (.force 16 26 (.force 18 17 (.force 48 33 (.force 0 32 (.force 63 42 (.fork 23 27 43))))))),
    (0x5002005454000, .force 23 27 (.force 51 35 (.force 63 43 (.force 29 46 (.force 25 17 (.force 42 0 (.fork 59 8 55))))))),
    (0x20000, .force 6 9 (.force 23 27 (.force 22 20 (.force 51 35 (.force 63 43 (.force 0 42 (.force 4 8 (.force 7 5 (.fork 55 39 59))))))))),
    (0x80008800000, .force 16 26 (.force 17 18 (.force 25 29 (.force 51 35 (.force 0 34 (.force 8 4 (.fork 42 59 63))))))),
    (0x8000400000000000, .force 6 9 (.force 23 27 (.force 16 26 (.force 18 17 (.force 20 22 (.force 48 33 (.force 0 32 (.force 4 8 (.fork 36 24 52)))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2098001_8000002080800008,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2098001_8000082080000008,
     True.intro⟩

public theorem win_281008_1000200010008000 : Winning 29 0x281008 0x1000200010008000 :=
  nodePacked 30 0 false
    [(0x8880440400020111, .force 6 9 (.force 51 35 (.force 38 25 (.force 22 54 (.force 26 18 (.force 31 16 (.fork 23 20 27))))))),
    (0x67779bb3add56ee6, .force 51 35 (.force 38 25 (.force 4 55 (.force 0 8 (.force 34 17 (.fork 42 46 63))))))]
    [25, 35, 38, 51] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2400841_100020004001200,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2400841_140020004000200,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2400841_108020004000200,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2400841_100024004000200,
     True.intro⟩

public theorem win_281008_1008000010008000 : Winning 29 0x281008 0x1008000010008000 :=
  nodePacked 63 0 false
    [(0x6db7977f01506ff7, .force 23 43 (.force 29 46 (.force 17 25 (.force 16 18 (.fork 31 26 27))))),
    (0x80086870000, .force 0 42 (.force 29 46 (.force 9 6 (.force 1 2 (.force 13 5 (.fork 61 41 45)))))),
    (0x400020000000, .force 23 43 (.force 22 20 (.force 0 42 (.force 4 8 (.force 38 55 (.fork 6 9 54))))))]
    [27, 30, 39, 45, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002408040_24000200210,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002408040_24000200202,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002408040_80024000200200,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002408040_2000024000200200,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002408040_24800200200,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002408040_124000200200,
     True.intro⟩

public theorem win_282008_2002002000001 : Winning 29 0x282008 0x2002002000001 :=
  nodePacked 23 1 false
    [(0x77f5f70775575776, .force 43 63 (.force 51 35 (.force 27 31 (.force 15 39 (.fork 11 7 59))))),
    (0x80800d800000880, .force 63 43 (.force 22 20 (.force 60 41 (.force 61 62 (.force 45 29 (.force 15 30 (.fork 31 27 47))))))),
    (0x80008000, .force 63 43 (.force 22 20 (.force 51 35 (.force 55 59 (.force 38 4 (.force 54 6 (.fork 60 41 57))))))),
    (0x8000000, .force 43 63 (.force 35 51 (.force 39 47 (.force 55 7 (.force 22 20 (.force 38 4 (.fork 41 44 60))))))),
    (0x8000080000000000, .force 22 20 (.force 60 41 (.force 31 27 (.force 26 16 (.force 30 18 (.force 45 15 (.fork 29 28 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_282008_2002002000002 : Winning 29 0x282008 0x2002002000002 :=
  nodePacked 22 0 false
    [(0x7000070000000005, .force 51 35 (.force 23 20 (.force 27 31 (.force 15 39 (.force 43 63 (.fork 11 7 59)))))),
    (0xffdf0ddfd05dff0, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.fork 60 41 61))))),
    (0x8000080000000000, .force 23 20 (.force 31 27 (.force 26 16 (.force 30 18 (.force 60 41 (.force 45 15 (.fork 29 28 61)))))))]
    [17, 20, 23, 33] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_614001_4004004040004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_614001_4004004800004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_614001_4004004100004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_614001_4004404000004,
     True.intro⟩

public theorem win_282008_2002002000004 : Winning 29 0x282008 0x2002002000004 :=
  nodePacked 15 0 false
    [(0x77f5770775575773, .force 51 35 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59))))),
    (0x800000000000880, .force 51 35 (.force 27 39 (.force 23 31 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 5 (.fork 12 6 14)))))))),
    (0x800888d888800000, .force 11 7 (.force 12 14 (.force 9 6 (.force 10 8 (.fork 5 0 1)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_282008_2002002000010 : Winning 29 0x282008 0x2002002000010 :=
  nodePacked 15 0 false
    [(0x77f5770775575767, .force 51 35 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59))))),
    (0x880, .force 51 35 (.force 27 39 (.force 23 31 (.force 22 20 (.force 41 60 (.force 1 61 (.force 0 2 (.fork 5 9 10)))))))),
    (0x880888d888800000, .force 12 14 (.force 9 6 (.force 5 1 (.force 10 0 (.fork 11 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_282008_2002002000020 : Winning 29 0x282008 0x2002002000020 :=
  nodePacked 0 1 false
    [(0x7220000000500006, .force 51 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))),
    (0xdddf0dffd87dfd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x30000000000, .force 51 35 (.force 17 34 (.force 16 18 (.force 31 26 (.force 63 42 (.fork 23 27 43)))))),
    (0xc0000000000, .force 51 35 (.force 17 34 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 31 27 (.fork 16 18 26)))))))),
    (0x8000000000000000, .force 1 2 (.force 35 51 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 44 38 (.force 12 28 (.force 8 4 (.force 24 56 (.fork 36 32 48)))))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
