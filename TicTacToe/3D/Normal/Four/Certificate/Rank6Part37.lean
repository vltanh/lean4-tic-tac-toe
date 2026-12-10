module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2006600002_2022020008000001 : Winning 27 0x2006600002 0x2022020008000001 :=
  nodePacked 57 2 false
    [(0xddddfddf0190fffc, .force 19 28 (.force 18 30 (.fork 17 16 29))),
    (0xf00f0000, .force 48 15 (.force 52 7 (.force 60 56 (.force 51 54 (.force 38 12 (.force 36 39 (.fork 20 4 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006600080_10004000102018 : Winning 27 0x2006600080 0x10004000102018 :=
  nodePacked 36 0 false
    [(0xffeeff8ff08f4f67, .force 24 27 (.fork 48 12 15)),
    (0x1000009009000, .force 16 31 (.force 18 30 (.fork 17 19 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006600080_10005000102008 : Winning 27 0x2006600080 0x10005000102008 :=
  nodePacked 4 0 false
    [(0xffcfff8ff98fdf07, .fork 5 6 53),
    (0x20000000000060, .force 16 31 (.force 18 30 (.fork 17 19 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006600080_12004000100018 : Winning 27 0x2006600080 0x12004000100018 :=
  nodePacked 36 0 false
    [(0xffecff8ff08f6f67, .force 24 27 (.fork 48 12 15)),
    (0x1000009009000, .force 16 31 (.force 17 29 (.fork 18 19 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006600080_12005000100008 : Winning 27 0x2006600080 0x12005000100008 :=
  nodePacked 4 0 false
    [(0xffcdff8ff98fff07, .fork 5 6 53),
    (0x20000000000060, .force 16 31 (.force 17 29 (.fork 18 19 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006610000_790000020 : Winning 27 0x2006610000 0x790000020 :=
  nodePacked 35 0 false
    [(0xeeeaddd0299a7753, .force 30 18 (.force 7 52 (.force 15 48 (.force 3 11 (.fork 60 41 45))))),
    (0x1114220000000884, .force 13 49 (.force 27 24 (.force 15 48 (.force 51 39 (.fork 12 14 38))))),
    (0x1000000040008, .force 7 52 (.force 13 49 (.force 23 20 (.force 27 24 (.force 39 55 (.force 51 15 (.fork 38 12 36))))))),
    (0x40008000, .force 29 17 (.force 7 52 (.force 23 20 (.force 24 27 (.force 39 55 (.force 36 38 (.force 12 48 (.force 43 47 (.fork 63 3 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006610000_b90000020 : Winning 27 0x2006610000 0xb90000020 :=
  nodePacked 34 0 false
    [(0x8889029021001, .force 30 18 (.force 7 52 (.force 15 48 (.force 3 11 (.fork 60 41 45))))),
    (0xfff6774000986fd6, .force 15 48 (.force 27 24 (.force 51 39 (.fork 17 0 29)))),
    (0x1000000008008, .force 7 52 (.force 18 30 (.force 29 17 (.force 2 50 (.force 42 62 (.force 46 38 (.fork 63 0 12))))))),
    (0x40040000, .force 29 17 (.force 7 52 (.force 23 20 (.force 24 27 (.force 39 55 (.force 36 38 (.fork 48 12 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006a00010_80008000000087 : Winning 27 0x2006a00010 0x80008000000087 :=
  nodePacked 3 5 false
    [(0xff7fff5f7056ff60, .force 27 24 (.fork 31 16 19)),
    (0x89090000, .force 22 20 (.force 18 30 (.fork 48 15 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006a00010_8000800000008b : Winning 27 0x2006a00010 0x8000800000008b :=
  nodePacked 2 5 false
    [(0xff7fff5f70567760, .force 27 24 (.fork 31 16 19)),
    (0x800, .force 15 48 (.force 27 24 (.fork 31 16 19))),
    (0x89090000, .force 22 20 (.force 18 30 (.force 49 13 (.force 50 34 (.fork 48 15 51)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006a00014_8000800000808b,
     True.intro⟩

public theorem win_2006a00010_b0008000000081 : Winning 27 0x2006a00010 0xb0008000000081 :=
  nodePacked 54 1 false
    [(0xff0fff5f7056ff6e, .force 27 24 (.fork 31 16 19)),
    (0x89090000, .force 13 49 (.force 22 20 (.force 38 6 (.force 14 50 (.fork 12 15 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006a00010_b0008000000180 : Winning 27 0x2006a00010 0xb0008000000180 :=
  nodePacked 54 0 false
    [(0xff0fff5f7056fe6f, .force 31 16 (.fork 27 19 24)),
    (0x89090000, .force 13 49 (.force 22 20 (.force 38 6 (.force 14 50 (.fork 12 15 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006a00010_e0008000000081 : Winning 27 0x2006a00010 0xe0008000000081 :=
  nodePacked 52 1 false
    [(0xff0fff4ff90fff6e, .fork 20 22 36),
    (0x1000500000, .force 27 24 (.fork 31 16 19))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006a00010_e0008000000180 : Winning 27 0x2006a00010 0xe0008000000180 :=
  nodePacked 52 0 false
    [(0xff0fff4ff90ffe6f, .fork 20 22 36),
    (0x1000500000, .force 31 16 (.fork 27 19 24))]
    [] (by decide +kernel)
    True.intro

public theorem win_2008201088_8004007004000 : Winning 27 0x2008201088 0x8004007004000 :=
  nodePacked 50 0 false
    [(0xffd3ff9ff0dfad07, .force 5 53 (.fork 6 4 9)),
    (0x20000000000270, .force 22 52 (.force 11 15 (.force 43 59 (.fork 23 20 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2008201088_c004007000000 : Winning 27 0x2008201088 0xc004007000000 :=
  nodePacked 14 0 false
    [(0xfff0ff9ff0df0777, .fork 15 11 13),
    (0xa800, .force 5 53 (.fork 6 4 9))]
    [48, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008205088_d004007000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008205088_e004007000000,
     True.intro⟩

public theorem win_2008204003_4004007001000 : Winning 27 0x2008204003 0x4004007001000 :=
  nodePacked 51 2 false
    [(0xffd2ff0ff0df2bdc, .force 15 39 (.fork 5 10 53)),
    (0x20008000008420, .force 41 61 (.force 33 45 (.fork 17 34 49)))]
    [36, 48] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_1000804411200_248124002000000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_1000804411200_1208124002000000,
     True.intro⟩

public theorem win_2008204003_c004007000000 : Winning 27 0x2008204003 0xc004007000000 :=
  nodePacked 12 2 false
    [(0xffd0ff9ff0df0ddc, .force 5 53 (.fork 13 9 15)),
    (0x2000000000a220, .force 63 42 (.force 46 29 (.force 62 30 (.fork 61 41 60))))]
    [48, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008205003_d004007000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008205003_e004007000000,
     True.intro⟩

public theorem win_2008401041_b008004008000 : Winning 27 0x2008401041 0xb008004008000 :=
  nodePacked 50 1 false
    [(0xffe0ff5ff3bf6e0e, .force 4 8 (.fork 7 5 52)),
    (0x100000000001b0, .force 3 9 (.force 54 38 (.force 62 58 (.fork 2 1 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2008401041_d008004008000 : Winning 27 0x2008401041 0xd008004008000 :=
  nodePacked 49 1 false
    [(0xffe0ff1ff3bf2e0e, .force 4 8 (.fork 7 5 52)),
    (0x100000000041b0, .force 38 54 (.force 25 13 (.force 28 19 (.force 60 44 (.fork 3 9 41)))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000210601800_1100222004008000,
     True.intro⟩

public theorem win_2008404011_4004007001000 : Winning 27 0x2008404011 0x4004007001000 :=
  nodePacked 51 1 false
    [(0xffe2ff0ff0bf2b0e, .force 7 52 (.force 15 39 (.fork 5 6 10))),
    (0x20, .force 7 52 (.force 15 39 (.force 3 11 (.force 35 19 (.force 41 60 (.force 33 45 (.fork 34 17 32))))))),
    (0x100000000000c0, .force 15 39 (.force 5 10 (.force 21 53 (.force 23 20 (.force 31 19 (.fork 63 42 47)))))),
    (0x8000008400, .force 7 52 (.force 5 6 (.force 21 53 (.force 23 20 (.force 19 31 (.force 3 35 (.fork 63 42 43)))))))]
    [36, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1004001202088_200a00e008000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1004001202088_a00200e008000,
     True.intro⟩

public theorem win_2008408408_7210020 : Winning 27 0x2008408408 0x7210020 :=
  nodePacked 31 0 false
    [(0xffefffdf408c7357, .fork 7 11 52),
    (0x10000000000880, .force 51 39 (.fork 19 23 35))]
    [17, 20, 28, 29] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_200840c408_40404c404000000,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_200840c408_44404c004000000,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_200840c408_440404c004000000,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_200840c408_40444c004000000,
     True.intro⟩

public theorem win_2008408408_7220020 : Winning 27 0x2008408408 0x7220020 :=
  nodePacked 29 0 false
    [(0xffefffdf509c7357, .fork 7 11 52),
    (0x10000000000880, .force 39 51 (.force 38 36 (.force 6 54 (.force 14 2 (.fork 12 9 13)))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2028408408_7230020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2028408408_87220020,
     True.intro⟩

public theorem win_2008408408_27200020 : Winning 27 0x2008408408 0x27200020 :=
  nodePacked 17 0 false
    [(0xffefffdf509c7357, .fork 7 11 52),
    (0x10000000000880, .force 41 60 (.force 33 45 (.force 1 49 (.force 0 2 (.fork 51 34 39)))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008428408_27210020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008428408_a7200020,
     True.intro⟩

public theorem win_2008408408_87200020 : Winning 27 0x2008408408 0x87200020 :=
  nodePacked 16 0 false
    [(0xffefffdf509c7357, .fork 7 11 52),
    (0x10000000000880, .force 41 60 (.force 33 45 (.force 51 39 (.force 19 35 (.fork 18 17 48)))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008418408_87220020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008418408_a7200020,
     True.intro⟩

public theorem win_200840c008_404c004000400 : Winning 27 0x200840c008 0x404c004000400 :=
  nodePacked 58 0 false
    [(0xfbebbb1bf3bf3377, .fork 7 11 52),
    (0x10000000000880, .force 41 60 (.force 33 45 (.force 48 18 (.force 63 53 (.force 23 43 (.fork 31 19 47))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2081408408_e230020,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2081408408_2e210020,
     True.intro⟩

public theorem win_200840c008_404c404000000 : Winning 27 0x200840c008 0x404c404000000 :=
  nodePacked 46 0 false
    [(0xfbebbb1bf3bb3373, .fork 7 11 52),
    (0x10000000000880, .force 30 62 (.fork 60 41 45))]
    [2, 10, 18, 58] (by decide +kernel)
    ⟨transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_2082809400_14710020,
     transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_2082809400_44710020,
     transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_2082809400_5710020,
     transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_2082809400_4750020,
     True.intro⟩

public theorem win_200840c008_444c004000000 : Winning 27 0x200840c008 0x444c004000000 :=
  nodePacked 34 0 false
    [(0xfbebbb1bf3bf3377, .fork 7 11 52),
    (0x10000000000880, .force 41 60 (.force 33 45 (.force 35 32 (.force 13 12 (.force 25 49 (.fork 19 28 51))))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2080428408_2e210020,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2080428408_27210020,
     True.intro⟩

public theorem win_200840c008_40404c004000000 : Winning 27 0x200840c008 0x40404c004000000 :=
  nodePacked 10 0 false
    [(0xbbabbb1bf3bf3377, .fork 7 11 52),
    (0x10000000000880, .force 0 5 (.fork 2 1 6))]
    [34, 46, 54, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200840c408_40404c404000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200840c408_40444c004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200840c408_44404c004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200840c408_440404c004000000,
     True.intro⟩

public theorem win_200840c008_44400c004000000 : Winning 27 0x200840c008 0x44400c004000000 :=
  nodePacked 62 0 false
    [(0xbbabfb1ff3bf3377, .fork 7 11 52),
    (0x10000000000c80, .force 42 2 (.force 30 46 (.fork 60 41 45)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_2082089400_4670020,
     True.intro⟩

public theorem win_200840c008_404400c004000000 : Winning 27 0x200840c008 0x404400c004000000 :=
  nodePacked 58 0 false
    [(0xbbabff1ff3bf3777, .fork 7 11 52),
    (0x10000000000880, .force 41 60 (.force 45 33 (.force 13 12 (.force 25 49 (.force 61 29 (.force 1 21 (.fork 9 5 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2008611000_4007000009 : Winning 27 0x2008611000 0x4007000009 :=
  nodePacked 42 1 false
    [(0x9800890180000002, .force 2 62 (.force 7 52 (.force 5 53 (.force 6 4 (.force 14 10 (.force 15 13 (.force 39 51 (.fork 23 20 55)))))))),
    (0x6763721270042f70, .force 23 20 (.force 31 19 (.force 47 32 (.force 15 63 (.force 39 51 (.force 35 43 (.fork 7 52 55))))))),
    (0x90008400020000, .force 5 53 (.force 23 20 (.force 31 19 (.force 47 32 (.force 63 15 (.force 29 46 (.force 28 30 (.force 60 44 (.fork 62 2 61))))))))),
    (0x80000, .force 2 62 (.force 7 52 (.force 5 53 (.force 6 4 (.force 14 10 (.force 15 13 (.force 47 32 (.force 39 51 (.force 35 43 (.fork 23 20 55)))))))))),
    (0x800000, .force 2 62 (.force 7 52 (.force 5 53 (.force 6 4 (.force 14 10 (.force 15 13 (.force 39 51 (.force 47 32 (.force 63 31 (.force 46 29 (.force 45 44 (.force 41 33 (.fork 43 35 40))))))))))))),
    (0x8000800000000, .force 2 62 (.force 7 52 (.force 5 53 (.force 6 4 (.force 14 10 (.force 15 13 (.force 47 32 (.force 31 63 (.fork 23 19 20)))))))))]
    [2, 7, 14, 15, 20, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24001688000_200e00000b,
     moveForcesPacked 2 62 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24001688002_200000200e000019),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24001688000_200e002009,
     moveForcesPacked 7 52 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24001688010_8000200e001009),
     moveForcesPacked 2 62 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24001688002_200000200e800009),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24001688000_200200e000009,
     True.intro⟩

public theorem win_2008611000_4007000011 : Winning 27 0x2008611000 0x4007000011 :=
  nodePacked 41 1 false
    [(0x2020000000002262, .force 7 52 (.force 3 60 (.force 15 11 (.force 39 51 (.fork 23 20 55))))),
    (0xcfdbfc9ff08e8d84, .force 5 53 (.force 3 60 (.force 9 6 (.fork 1 13 61)))),
    (0x1000000000000008, .force 1 61 (.force 33 45 (.force 17 49 (.force 19 18 (.fork 23 20 31))))),
    (0x10000100000, .force 5 53 (.force 1 61 (.force 9 13 (.fork 3 6 60))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6024480001_4000222010c,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6024480001_80004000222000c,
     True.intro⟩

public theorem win_2008611000_4007000081 : Winning 27 0x2008611000 0x4007000081 :=
  nodePacked 41 1 false
    [(0x2020000000002262, .force 33 45 (.force 23 20 (.force 19 31 (.force 18 17 (.fork 3 48 60))))),
    (0xcfdbfc9ff08e8d14, .force 3 60 (.force 9 6 (.force 5 53 (.fork 1 13 61)))),
    (0x1000000000000008, .force 1 61 (.force 33 45 (.force 17 49 (.force 19 18 (.fork 23 20 31))))),
    (0x10000100000, .force 5 53 (.force 1 61 (.force 9 13 (.fork 3 6 60))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6024480001_40002224108,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6024480001_800040002224008,
     True.intro⟩

public theorem win_2008611000_4007004001 : Winning 27 0x2008611000 0x4007004001 :=
  nodePacked 50 1 false
    [(0x6f03760370042766, .force 23 20 (.force 31 19 (.force 7 52 (.force 39 55 (.force 15 51 (.force 63 47 (.fork 3 11 43))))))),
    (0x891c801a0808, .force 53 5 (.force 52 7 (.force 54 55 (.force 58 62 (.force 48 63 (.force 51 49 (.fork 60 56 57))))))),
    (0x8008000008000, .force 5 53 (.force 7 52 (.force 6 4 (.force 3 9 (.force 41 60 (.force 61 1 (.force 45 33 (.force 29 13 (.force 63 46 (.fork 23 20 43)))))))))),
    (0x9000000000800000, .force 7 52 (.force 5 53 (.force 6 4 (.force 3 9 (.force 15 11 (.force 51 39 (.force 48 49 (.force 18 33 (.fork 19 17 35))))))))),
    (0x40000000000000, .force 23 20 (.force 31 19 (.force 53 5 (.force 7 52 (.force 39 55 (.force 15 51 (.force 63 47 (.fork 3 11 43))))))))]
    [4, 7, 52, 53, 55] (by decide +kernel)
    ⟨transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_1004008002409_804840000d000,
     transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_1004008002409_804820000d000,
     transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_1004008002409_804800004d000,
     transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_1004008002409_804800001d000,
     transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_1004008002409_804800002d000,
     True.intro⟩

public theorem win_2008611000_4007100001 : Winning 27 0x2008611000 0x4007100001 :=
  nodePacked 60 1 false
    [(0xec0bed87f08ea506, .force 5 53 (.force 7 52 (.force 3 41 (.fork 6 4 9)))),
    (0x120000000008, .force 53 5 (.force 52 7 (.force 54 55 (.force 57 51 (.force 61 49 (.force 63 62 (.fork 48 56 58))))))),
    (0x3f0001800000af0, .force 44 28 (.force 41 3 (.force 45 33 (.force 46 47 (.force 63 29 (.fork 61 1 62))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_1000804421001_1048000000290008,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_1000804421001_1208000000290008,
     True.intro⟩

public theorem win_2008611000_4004007000001 : Winning 27 0x2008611000 0x4004007000001 :=
  nodePacked 14 1 false
    [(0xff60ff1bf00c0f7e, .force 7 52 (.force 15 13 (.force 39 51 (.fork 23 20 55)))),
    (0x10000000000080, .force 23 20 (.force 31 19 (.force 15 13 (.force 51 39 (.force 63 47 (.force 59 55 (.fork 43 3 11))))))),
    (0x2000, .force 5 53 (.force 7 52 (.force 6 4 (.force 3 9 (.force 11 15 (.force 43 59 (.fork 23 20 63))))))),
    (0x8000, .force 5 53 (.force 7 52 (.force 6 4 (.force 2 10 (.force 3 9 (.force 41 60 (.force 45 33 (.force 61 1 (.force 29 13 (.force 46 63 (.fork 62 30 42))))))))))),
    (0x8b008400920000, .force 7 52 (.force 15 13 (.force 3 11 (.force 6 9 (.fork 5 4 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2008611000_10004007000001 : Winning 27 0x2008611000 0x10004007000001 :=
  nodePacked 41 1 false
    [(0x2020000000002262, .force 23 20 (.force 19 31 (.force 18 17 (.force 33 45 (.fork 3 48 60))))),
    (0xcd09dd9fd09e8d94, .force 5 53 (.force 1 61 (.force 9 13 (.fork 3 6 60)))),
    (0x1000000000000008, .force 1 61 (.force 33 45 (.force 17 49 (.force 19 18 (.fork 23 20 31))))),
    (0x2c2200020000000, .force 1 61 (.force 3 60 (.force 9 6 (.fork 5 13 53))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6024480001_4040002220108,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6024480001_804040002220008,
     True.intro⟩

public theorem win_2008611000_20004007000001 : Winning 27 0x2008611000 0x20004007000001 :=
  nodePacked 15 1 false
    [(0xff03ff1bf00c2f7e, .force 7 52 (.force 39 51 (.fork 23 20 55))),
    (0xd4000000000080, .force 14 13 (.force 23 20 (.force 19 31 (.force 18 17 (.force 51 39 (.force 3 35 (.force 33 48 (.fork 41 45 60)))))))),
    (0x8008400020000, .force 7 52 (.force 3 11 (.force 23 20 (.force 31 19 (.fork 63 43 47))))),
    (0x900000, .force 7 52 (.force 3 11 (.force 51 39 (.force 19 35 (.force 18 17 (.force 33 48 (.fork 41 45 60)))))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008619000_20004007004001,
     True.intro⟩

public theorem win_2008611000_80004007000001 : Winning 27 0x2008611000 0x80004007000001 :=
  nodePacked 15 1 false
    [(0xfc0bfd9ff09e2006, .force 7 52 (.force 3 11 (.force 6 9 (.fork 5 4 53)))),
    (0x8, .force 5 53 (.force 14 13 (.force 23 20 (.force 31 19 (.force 47 63 (.force 42 32 (.force 2 62 (.force 6 10 (.fork 7 4 52))))))))),
    (0x374020000000ff0, .force 14 13 (.force 23 20 (.force 31 19 (.force 47 63 (.force 42 32 (.force 62 2 (.force 30 46 (.force 28 29 (.fork 60 44 45)))))))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008619000_80004007004001,
     True.intro⟩

public theorem win_2008618000_8000000080884008 : Winning 27 0x2008618000 0x8000000080884008 :=
  nodePacked 43 0 false
    [(0x1000104000401, .force 7 52 (.force 39 51 (.force 35 47 (.force 38 36 (.force 6 54 (.fork 5 4 53)))))),
    (0x7fd2f79673163bd6, .force 5 53 (.force 48 26 (.fork 0 10 32))),
    (0x20000000000020, .force 48 26 (.force 32 0 (.force 47 42 (.fork 39 35 51)))),
    (0x4004800000000, .force 51 39 (.force 5 53 (.force 0 10 (.fork 48 26 32))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14001681000_1001000010112001,
     True.intro⟩

public theorem win_2008618000_8000080080884000 : Winning 27 0x2008618000 0x8000080080884000 :=
  nodePacked 3 0 false
    [(0x7feff7df77163777, .fork 7 11 52),
    (0x10000000000880, .force 48 26 (.force 33 18 (.fork 41 45 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a001808_b000004008100 : Winning 27 0x200a001808 0xb000004008100 :=
  nodePacked 50 0 false
    [(0x400020a20001, .force 43 59 (.force 9 6 (.force 41 57 (.force 40 42 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 36 32 39)))))))),
    (0x4090b0dfd05d64b6, .force 9 6 (.force 41 57 (.force 43 59 (.force 63 23 (.force 42 40 (.force 29 46 (.fork 21 0 17))))))),
    (0x40, .force 43 59 (.force 63 23 (.force 29 46 (.force 21 17 (.force 0 42 (.force 1 2 (.force 61 41 (.force 13 45 (.fork 5 9 53))))))))),
    (0x3340030001000000, .force 9 6 (.force 43 59 (.force 63 23 (.force 29 46 (.force 21 17 (.force 0 42 (.force 1 2 (.fork 5 13 53)))))))),
    (0x20040000000000, .force 43 59 (.force 63 23 (.force 29 46 (.force 21 17 (.force 9 6 (.force 41 57 (.force 61 1 (.force 33 45 (.fork 60 22 62))))))))),
    (0x8c00080000000000, .force 9 6 (.force 41 57 (.force 45 33 (.force 60 22 (.force 44 28 (.force 38 35 (.force 36 39 (.force 47 46 (.fork 32 40 42)))))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_1004008203020_2007008050,
     True.intro⟩

public theorem win_200a400018_8000c000208080 : Winning 27 0x200a400018 0x8000c000208080 :=
  nodePacked 23 0 false
    [(0xff7fff1f65177f67, .fork 19 28 31),
    (0x90080000, .force 26 24 (.force 18 30 (.force 33 48 (.fork 41 45 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a400018_8000c004200080 : Winning 27 0x200a400018 0x8000c004200080 :=
  nodePacked 23 0 false
    [(0xff7bff1f6116bf67, .fork 19 28 31),
    (0x10000, .force 31 19 (.force 41 60 (.force 43 63 (.force 59 11 (.fork 42 8 40))))),
    (0x10080000, .force 43 63 (.force 59 11 (.force 42 8 (.fork 41 40 60))))]
    [14, 31, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200ac00018_8000c004204080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200ac00018_8000c084200080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200ac00018_8400c004200080,
     True.intro⟩

public theorem win_200a400018_8000c004204000 : Winning 27 0x200a400018 0x8000c004204000 :=
  nodePacked 50 0 false
    [(0xff70ff1761160f67, .force 19 28 (.force 49 13 (.fork 51 35 48))),
    (0x9000, .force 19 28 (.force 51 35 (.fork 49 13 48))),
    (0xb000810882000, .force 7 52 (.force 6 5 (.force 15 11 (.force 9 12 (.fork 41 57 60)))))]
    [7, 16, 31] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5004282001_2002013410000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5004282001_2002013400080,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5004282001_12002013400000,
     True.intro⟩

public theorem win_200a400018_8000c004210000 : Winning 27 0x200a400018 0x8000c004210000 :=
  nodePacked 31 0 false
    [(0xff7bff1f6116bf67, .fork 19 23 28),
    (0x80, .force 23 19 (.force 41 60 (.force 43 63 (.force 59 11 (.fork 42 8 40))))),
    (0x10880000, .force 7 52 (.force 6 5 (.force 9 12 (.fork 41 57 60))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208a400018_8000c004214000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208a400018_8400c004210000,
     True.intro⟩

public theorem win_200a400018_8000c084200000 : Winning 27 0x200a400018 0x8000c084200000 :=
  nodePacked 16 0 false
    [(0xed0bfd1f719ead07, .force 7 52 (.force 6 5 (.force 9 12 (.fork 41 57 60)))),
    (0x1270020000001260, .force 19 28 (.force 18 17 (.force 48 33 (.force 49 13 (.fork 51 35 50)))))]
    [7, 14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a410018_8000c084200080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a410018_8000c084204000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a410018_8400c084200000,
     True.intro⟩

public theorem win_200a400018_8400c004200000 : Winning 27 0x200a400018 0x8400c004200000 :=
  nodePacked 14 0 false
    [(0xed0bfd1f719ead07, .force 7 52 (.force 6 5 (.force 9 12 (.fork 41 57 60)))),
    (0x270000000000260, .force 28 19 (.force 13 49 (.force 12 15 (.fork 60 41 44)))),
    (0x1000020000001000, .force 19 28 (.force 7 52 (.force 11 15 (.force 43 59 (.fork 23 31 63)))))]
    [7, 16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a404018_8400c004200080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a404018_8400c004210000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a404018_8400c084200000,
     True.intro⟩

public theorem win_200a401020_b048000008000 : Winning 27 0x200a401020 0xb048000008000 :=
  nodePacked 50 0 false
    [(0x59d0fb5f65076fdf, .force 21 53 (.force 23 20 (.fork 19 28 31))),
    (0xa620000090b80000, .force 26 24 (.force 7 52 (.force 38 14 (.fork 6 4 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a401020_e048000008000 : Winning 27 0x200a401020 0xe048000008000 :=
  nodePacked 48 0 false
    [(0xfff0fb4ff0bf6fdf, .fork 24 26 36),
    (0x1005000000, .force 28 19 (.force 60 44 (.fork 52 7 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a404008_400c004200010 : Winning 27 0x200a404008 0x400c004200010 :=
  nodePacked 55 0 false
    [(0xfe69fd0f718e0767, .force 7 52 (.force 15 11 (.fork 13 12 49))),
    (0x1200100010b880, .force 19 28 (.force 51 35 (.force 63 59 (.fork 23 31 43)))),
    (0x100020000000000, .force 7 52 (.force 13 49 (.fork 15 11 12)))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2802408210_2080124000200040,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2802408210_80124000200042,
     True.intro⟩

public theorem win_200a404008_400c004210000 : Winning 27 0x200a404008 0x400c004210000 :=
  nodePacked 31 0 false
    [(0xff7bff1f6116bfe7, .fork 19 23 28),
    (0x10880000, .force 7 52 (.force 13 49 (.fork 15 11 12)))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208a404008_400c004210010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208a404008_8400c004210000,
     True.intro⟩

public theorem win_200a404008_400c084200000 : Winning 27 0x200a404008 0x400c084200000 :=
  nodePacked 16 0 false
    [(0xff60ff1f719e0767, .force 7 52 (.force 13 49 (.fork 15 11 12))),
    (0x1a00000000a880, .force 19 28 (.force 18 17 (.force 41 60 (.fork 33 45 48)))),
    (0x1000000001000, .force 49 13 (.force 41 60 (.force 33 45 (.force 17 1 (.fork 19 18 28)))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a414008_400c084200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a414008_8400c084200000,
     True.intro⟩

public theorem win_200a404008_8400c004200000 : Winning 27 0x200a404008 0x8400c004200000 :=
  nodePacked 4 0 false
    [(0xed0bfd1f719ead07, .force 7 52 (.force 6 5 (.force 9 12 (.fork 41 57 60)))),
    (0x270000000000260, .force 28 19 (.force 13 49 (.force 12 15 (.fork 60 41 44)))),
    (0x1000020000001000, .force 19 28 (.force 7 52 (.force 11 15 (.force 43 59 (.fork 23 31 63)))))]
    [7, 16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a404018_8400c004200080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a404018_8400c004210000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a404018_8400c084200000,
     True.intro⟩

public theorem win_200a410008_c084200010 : Winning 27 0x200a410008 0xc084200010 :=
  nodePacked 55 0 false
    [(0xef7add1d0190bfe7, .force 19 28 (.force 18 17 (.force 33 48 (.fork 41 45 60)))),
    (0x12002700e0000, .force 49 13 (.force 52 7 (.force 53 54 (.force 41 60 (.fork 57 9 61))))),
    (0x1000020000000000, .force 19 28 (.force 18 17 (.force 49 13 (.force 48 33 (.fork 51 35 50)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5014200081_12002003480000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5014200081_10002003482000,
     True.intro⟩

public theorem win_200a410008_c084204000 : Winning 27 0x200a410008 0xc084204000 :=
  nodePacked 50 0 false
    [(0xef7add1d0190bfe7, .force 19 28 (.force 18 17 (.force 33 48 (.fork 41 45 60)))),
    (0x2002700e0000, .force 52 7 (.force 49 13 (.force 48 51 (.fork 60 41 56)))),
    (0x1001020000000000, .force 49 13 (.force 7 52 (.force 19 28 (.force 17 18 (.force 1 33 (.force 0 2 (.fork 51 34 35)))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5004202081_12002003480000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5004202081_12002013400000,
     True.intro⟩

public theorem win_200a410008_400c084200000 : Winning 27 0x200a410008 0x400c084200000 :=
  nodePacked 14 0 false
    [(0xff60ff1f719e0767, .force 7 52 (.force 13 49 (.fork 15 11 12))),
    (0x1a00000000a880, .force 19 28 (.force 18 17 (.force 41 60 (.fork 33 45 48)))),
    (0x1000000001000, .force 49 13 (.force 41 60 (.force 33 45 (.force 17 1 (.fork 19 18 28)))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a414008_400c084200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a414008_8400c084200000,
     True.intro⟩

public theorem win_200a410008_8000c084200000 : Winning 27 0x200a410008 0x8000c084200000 :=
  nodePacked 4 0 false
    [(0xed0bfd1f719ead07, .force 7 52 (.force 6 5 (.force 9 12 (.fork 41 57 60)))),
    (0x1270020000001260, .force 19 28 (.force 18 17 (.force 48 33 (.force 49 13 (.fork 51 35 50)))))]
    [7, 14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a410018_8000c084200080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a410018_8000c084204000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a410018_8400c084200000,
     True.intro⟩

public theorem win_200a600010_800c00000b000 : Winning 27 0x200a600010 0x800c00000b000 :=
  nodePacked 14 0 false
    [(0xfff7ff1f65070fef, .force 23 20 (.fork 19 28 31)),
    (0x90980000, .force 5 53 (.fork 7 6 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a600400_408040004080008 : Winning 27 0x200a600400 0x408040004080008 :=
  nodePacked 35 0 false
    [(0xd9d4d9d5d191dbd5, .force 17 29 (.force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57))))),
    (0x2203220220062002, .force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54))))),
    (0x20, .force 7 52 (.force 13 49 (.force 23 20 (.force 29 17 (.force 39 55 (.force 45 61 (.force 47 43 (.force 44 46 (.fork 38 36 41))))))))),
    (0x20000000000000, .force 7 52 (.force 13 49 (.force 23 20 (.force 29 17 (.force 55 39 (.force 4 38 (.force 5 6 (.force 61 45 (.fork 1 9 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a600400_408040804080000 : Winning 27 0x200a600400 0x408040804080000 :=
  nodePacked 3 0 false
    [(0x80f10000000088a1, .force 17 29 (.force 49 13 (.force 1 33 (.fork 41 60 61)))),
    (0x7b06fbd7f1977356, .force 5 53 (.force 7 52 (.fork 15 0 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610000_80880111 : Winning 27 0x200a610000 0x80880111 :=
  nodePacked 12 1 false
    [(0xfff5ff1f75160eee, .force 13 49 (.force 15 14 (.fork 51 38 39))),
    (0xa00c00000e000, .force 24 26 (.force 28 20 (.force 60 44 (.force 48 36 (.fork 52 7 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610000_80880421 : Winning 27 0x200a610000 0x80880421 :=
  nodePacked 15 1 false
    [(0xfffeffdf70167bde, .fork 26 24 48),
    (0x1000005000000, .force 13 49 (.force 51 39 (.fork 12 14 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610000_80881011 : Winning 27 0x200a610000 0x80881011 :=
  nodePacked 8 1 false
    [(0x222a200620022222, .force 7 52 (.force 26 24 (.force 59 42 (.force 11 43 (.fork 15 3 48))))),
    (0xddd5ddd95514cccc, .force 5 53 (.force 13 49 (.force 29 17 (.force 61 45 (.fork 1 9 41))))),
    (0x20000000000, .force 5 53 (.force 13 49 (.force 9 1 (.force 11 10 (.fork 59 42 43)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
