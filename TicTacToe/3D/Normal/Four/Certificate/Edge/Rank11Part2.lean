module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank12

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_619c220208_d028002498001 : Winning 22 0x619c220208 0xd028002498001 :=
  nodePacked 49 1 false
    [(0xcc0e00000402, .force 5 53 (.force 4 55 (.fork 6 7 12))),
    (0xfff03110619479d4, .force 33 1 (.force 34 35 (.fork 42 46 47)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200619c220208_d028002498021,
     True.intro⟩

public theorem win_6304721004_1007000402850011 : Winning 22 0x6304721004 0x1007000402850011 :=
  nodePacked 51 1 false
    [(0xaee07b98f908efea, .fork 42 47 62),
    (0x4100840000000000, .force 52 7 (.force 41 45 (.force 44 35 (.fork 36 39 40))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1004006708324_1000002010817451,
     True.intro⟩

public theorem win_6304721004_1015000402850011 : Winning 22 0x6304721004 0x1015000402850011 :=
  nodePacked 56 1 false
    [(0xaee07b98f908efea, .fork 42 47 62),
    (0x4008840000000000, .force 49 1 (.fork 41 11 45))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_26100661824_20000e0208809b,
     True.intro⟩

public theorem win_700264b004_a0480040044c9 : Winning 22 0x700264b004 0xa0480040044c9 :=
  nodePacked 58 1 false
    [(0x7b54fb03f8110b02, .force 48 24 (.fork 53 5 63)),
    (0x10, .force 5 53 (.force 17 29 (.fork 19 16 28))),
    (0x20, .force 4 55 (.force 23 20 (.force 17 29 (.fork 19 16 28)))),
    (0x20000, .force 34 50 (.force 48 24 (.fork 53 5 63))),
    (0x800000, .force 55 4 (.force 5 53 (.force 17 29 (.fork 19 16 28)))),
    (0x8020000401000000, .force 17 29 (.fork 19 16 28)),
    (0x800000000, .force 19 28 (.fork 17 16 29)),
    (0x1000000000000, .force 50 34 (.force 17 29 (.fork 19 16 28))),
    (0x80000000000000, .force 23 20 (.force 17 29 (.fork 19 16 28)))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1046158600021_d030800007111000,
     True.intro⟩

public theorem win_700264b004_a0480040840c9 : Winning 22 0x700264b004 0xa0480040840c9 :=
  nodePacked 35 1 false
    [(0x2220000000020202, .force 34 50 (.force 48 24 (.force 33 32 (.fork 41 44 45)))),
    (0xd950e903f9110910, .force 5 53 (.force 1 9 (.fork 41 44 61))),
    (0x20, .force 4 55 (.force 23 20 (.force 41 44 (.force 61 1 (.fork 29 17 45))))),
    (0x800000, .force 55 4 (.force 5 53 (.force 1 9 (.fork 41 44 61)))),
    (0x400000000, .force 17 29 (.force 5 53 (.force 1 9 (.fork 41 44 61)))),
    (0x120000000000, .force 29 17 (.force 34 50 (.force 48 24 (.force 63 46 (.fork 53 5 58))))),
    (0x1000000000000, .force 50 34 (.force 17 29 (.force 5 53 (.force 1 9 (.fork 41 44 61))))),
    (0x4000000000000, .force 48 24 (.force 5 53 (.force 1 9 (.fork 41 44 61)))),
    (0x80000000000000, .force 23 20 (.force 5 53 (.force 1 9 (.fork 41 44 61))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_780264b004_a0480040844c9,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_780264b004_40a0480040840c9,
     True.intro⟩

public theorem win_700264b004_40a0480040040c9 : Winning 22 0x700264b004 0x40a0480040040c9 :=
  nodePacked 10 1 false
    [(0xfb70fb07c9100b02, .force 17 29 (.fork 19 16 28)),
    (0x10010010, .force 5 53 (.force 1 9 (.force 61 41 (.fork 29 17 45)))),
    (0x20, .force 4 55 (.force 23 20 (.force 17 29 (.fork 19 16 28)))),
    (0x20000, .force 34 50 (.force 48 24 (.force 5 53 (.force 1 9 (.force 61 41 (.force 45 29 (.force 60 30 (.fork 28 19 44)))))))),
    (0x800000, .force 55 4 (.force 5 53 (.force 17 29 (.fork 19 16 28)))),
    (0x800000000, .force 19 28 (.fork 17 16 29)),
    (0x1000000000000, .force 50 34 (.force 17 29 (.fork 19 16 28))),
    (0x4000000000000, .force 48 24 (.force 17 29 (.fork 19 16 28))),
    (0x80000000000000, .force 23 20 (.force 17 29 (.fork 19 16 28)))]
    [19, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_700264b404_40a0480040840c9,
     moveForcesPacked 5 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 24 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100700264b424_42a0480250040c9)),
     True.intro⟩

public theorem win_7088129003_8017292018 : Winning 22 0x7088129003 0x8017292018 :=
  nodePacked 22 2 false
    [(0xeef5dc0520844ee4, .force 33 49 (.force 60 40 (.fork 45 30 41))),
    (0x1102230a40000100, .force 51 34 (.force 5 10 (.force 52 7 (.force 54 6 (.force 55 53 (.fork 63 47 59))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7088529003_8008017292018,
     True.intro⟩

public theorem win_7098029003_8007b12018 : Winning 22 0x7098029003 0x8007b12018 :=
  nodePacked 22 2 false
    [(0x7fef370f000c4f64, .force 7 52 (.force 29 30 (.fork 63 46 47))),
    (0x10c00060000000, .force 33 49 (.force 44 60 (.fork 41 35 45)))]
    [7, 43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7098429003_8007b12098,
     moveForcesPacked 63 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_10e004219c009_1118de01804),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7098429003_8000008007b12018,
     True.intro⟩

public theorem win_1060ec11002_101500001114000d : Winning 22 0x1060ec11002 0x101500001114000d :=
  nodePacked 56 4 false
    [(0xeee2fea96002efe0, .force 51 38 (.fork 31 19 21)),
    (0x8004080280000, .force 49 17 (.force 37 13 (.fork 41 11 45)))]
    [4, 36] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_10a001e100164_110011010100320b,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_10a001e100164_110011100100320b,
     True.intro⟩

public theorem win_1060ec11002_110500001114000d : Winning 22 0x1060ec11002 0x110500001114000d :=
  nodePacked 52 4 false
    [(0xeee2feb96002eff0, .force 51 38 (.fork 31 19 21)),
    (0x8004080280000, .force 49 17 (.fork 37 7 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c16e40002_10080200411a000d : Winning 22 0x10c16e40002 0x10080200411a000d :=
  nodePacked 15 4 false
    [(0x53678d028007ff0, .force 31 16 (.force 47 63 (.force 32 33 (.fork 37 42 48)))),
    (0x8000000080010000, .force 37 48 (.force 32 33 (.force 36 44 (.force 39 38 (.fork 7 52 55))))),
    (0x6880840300000000, .force 16 31 (.force 37 48 (.force 5 53 (.fork 13 9 49)))),
    (0x1000000000000, .force 31 16 (.force 32 33 (.force 36 44 (.force 47 63 (.force 39 43 (.fork 37 38 42))))))]
    [37, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c16e48002_10080220411a000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c16e48002_10480200411a000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c16e48002_12080200411a000d,
     True.intro⟩

public theorem win_10c84201189_1101464000010c10 : Winning 22 0x10c84201189 0x1101464000010c10 :=
  nodePacked 52 1 false
    [(0xeee6b8b37bd4e266, .fork 51 17 19),
    (0x80000000a0000, .force 2 1 (.force 22 37 (.fork 18 30 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_11a4ae00008_100822e000108021 : Winning 22 0x11a4ae00008 0x100822e000108021 :=
  nodePacked 10 1 false
    [(0xedb7dc01b0097bd6, .fork 26 18 24),
    (0x20000, .force 34 32 (.fork 18 26 48)),
    (0x401040000, .force 17 29 (.fork 19 28 31)),
    (0x4000000, .force 48 18 (.fork 32 34 44))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11a4ae00408_104822e000108021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11a4ae00408_120822e000108021,
     True.intro⟩

public theorem win_11a4ae00008_100822e000108401 : Winning 22 0x11a4ae00008 0x100822e000108401 :=
  nodePacked 5 1 false
    [(0xedb7dc01b0097bd6, .fork 26 18 24),
    (0x20000, .force 34 32 (.fork 18 26 48)),
    (0x401040000, .force 17 29 (.fork 19 28 31)),
    (0x4000000, .force 48 18 (.fork 32 34 44))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11a4ae00028_104822e000108401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11a4ae00028_120822e000108401,
     True.intro⟩

public theorem win_11a4ae00008_104822e000108001 : Winning 22 0x11a4ae00008 0x104822e000108001 :=
  nodePacked 57 1 false
    [(0xedb7dc01b0097bd6, .fork 26 18 24),
    (0x20000, .force 34 32 (.fork 18 26 48)),
    (0x401040000, .force 17 29 (.fork 19 28 31)),
    (0x4000000, .force 48 18 (.fork 32 34 44))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym78 (by decide +kernel) (by decide +kernel) win_106a661010400_120820000e228021,
     transportedSparse sym78 (by decide +kernel) (by decide +kernel) win_106a661010400_104820000e228021,
     True.intro⟩

public theorem win_11a4ae00008_120822e000108001 : Winning 22 0x11a4ae00008 0x120822e000108001 :=
  nodePacked 54 1 false
    [(0xedb7dc01b0097bd6, .fork 26 18 24),
    (0x20000, .force 34 32 (.fork 18 26 48)),
    (0x401040000, .force 17 29 (.fork 19 28 31)),
    (0x4000000, .force 48 18 (.fork 32 34 44))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym78 (by decide +kernel) (by decide +kernel) win_106a661010020_120820000e228401,
     transportedSparse sym78 (by decide +kernel) (by decide +kernel) win_106a661010020_104820000e228401,
     True.intro⟩

public theorem win_1280240c40b_8e8004002a24 : Winning 22 0x1280240c40b 0x8e8004002a24 :=
  nodePacked 56 4 false
    [(0xf6f77057e1b711d0, .fork 19 28 51),
    (0x8000010080000, .force 60 20 (.fork 52 7 48))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_20240140291a1_2020e2202e10,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_20240140291a1_20000020e2202e10,
     True.intro⟩

public theorem win_14004c03c14_10000000401082eb : Winning 22 0x14004c03c14 0x10000000401082eb :=
  nodePacked 45 8 false
    [(0xabffdabfbb2f4100, .fork 42 58 62),
    (0x4400040000000000, .force 56 41 (.force 24 8 (.fork 25 27 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_14006c08612_100000001810704d : Winning 22 0x14006c08612 0x100000001810704d :=
  nodePacked 44 5 false
    [(0xedffecb7e02e09a0, .fork 41 35 57),
    (0x200020800000000, .force 42 58 (.fork 8 11 59))]
    [16, 24] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20c26408452_80000400b1b89,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20c26408452_80000400e1b89,
     True.intro⟩

public theorem win_14184648021_1000862240090404 : Winning 22 0x14184648021 0x1000862240090404 :=
  nodePacked 45 1 false
    [(0xef3f589c3b923b0a, .force 4 55 (.fork 6 7 54)),
    (0xc00000000000d0, .force 14 50 (.force 12 13 (.force 36 44 (.force 24 48 (.fork 25 27 51))))),
    (0x4000, .force 6 54 (.fork 4 7 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_14184648021_1000a62040090404 : Winning 22 0x14184648021 0x1000a62040090404 :=
  nodePacked 33 1 false
    [(0xed37089c3b927b0a, .force 6 54 (.fork 4 7 55)),
    (0xc00000000000d0, .force 14 50 (.force 12 13 (.force 48 3 (.fork 36 24 44)))),
    (0x208400000000000, .force 44 36 (.force 4 55 (.fork 6 7 54)))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14384648021_1000b62040090404,
     True.intro⟩

public theorem win_14284648021_1000a62040090404 : Winning 22 0x14284648021 0x1000a62040090404 :=
  nodePacked 32 1 false
    [(0xed37089c3b927b0a, .force 6 54 (.fork 4 7 55)),
    (0xc00000000000d0, .force 14 50 (.force 12 13 (.force 48 3 (.fork 36 24 44)))),
    (0x208400000000000, .force 44 36 (.force 4 55 (.fork 6 7 54)))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14384648021_1000b62040090404,
     True.intro⟩

public theorem win_15001ea8002_100800841014008d : Winning 22 0x15001ea8002 0x100800841014008d :=
  nodePacked 50 4 false
    [(0xcdb2ec20ee007f70, .force 44 32 (.fork 41 35 61)),
    (0x2200020900010000, .force 54 6 (.force 14 26 (.fork 12 13 48))),
    (0x200000000, .force 48 12 (.force 44 32 (.force 35 41 (.fork 26 14 37)))),
    (0x100000000000, .force 12 48 (.force 33 49 (.fork 14 13 26))),
    (0x1000000000000, .force 33 49 (.force 27 31 (.fork 25 26 29)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c008804302_880048110000144d,
     True.intro⟩

public theorem win_15001ea8002_104800841010008d : Winning 22 0x15001ea8002 0x104800841010008d :=
  nodePacked 57 4 false
    [(0xcd91ec29ee016f70, .force 61 41 (.fork 49 33 53)),
    (0x22000000001000, .force 44 32 (.fork 41 35 61)),
    (0x4000200000000, .force 18 16 (.force 41 61 (.fork 44 32 35))),
    (0x2000120000000000, .force 12 48 (.force 27 31 (.fork 25 26 29)))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c028800302_880048110000144d,
     True.intro⟩

public theorem win_15001ea8004_104800841010008b : Winning 22 0x15001ea8004 0x104800841010008b :=
  nodePacked 57 4 false
    [(0xedb7ee2b00056f70, .force 27 31 (.fork 25 26 29)),
    (0xee001000, .force 44 32 (.force 42 62 (.fork 41 35 43))),
    (0x100000000000, .force 12 48 (.force 31 27 (.fork 16 18 26)))]
    [] (by decide +kernel)
    True.intro

public theorem win_15401e88002_104800801012008d : Winning 22 0x15401e88002 0x104800801012008d :=
  nodePacked 57 4 false
    [(0xcdb6ec22ee047f70, .force 44 32 (.fork 41 35 61)),
    (0x2001020100010000, .force 42 46 (.force 27 31 (.force 25 26 (.fork 8 56 59)))),
    (0x100800000000, .force 12 48 (.force 42 46 (.fork 41 43 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_15401e88004_100800821012008b : Winning 22 0x15401e88004 0x100800821012008b :=
  nodePacked 49 4 false
    [(0xadb4aa28ee007f70, .force 44 32 (.fork 42 46 62)),
    (0x200000100010000, .force 54 6 (.fork 42 46 62)),
    (0x40000, .force 48 12 (.force 44 32 (.fork 42 46 62))),
    (0x4001440000000000, .force 18 50 (.force 27 31 (.fork 26 25 30))),
    (0x100000000000, .force 12 48 (.force 18 50 (.fork 42 46 62)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c008802144_880048110000122b,
     True.intro⟩

public theorem win_15401e88004_100a00801012008b : Winning 22 0x15401e88004 0x100a00801012008b :=
  nodePacked 33 4 false
    [(0xadb1aa29ee016f70, .force 50 18 (.fork 42 46 62)),
    (0x1000, .force 44 32 (.fork 42 46 62)),
    (0x4200440000040000, .force 54 6 (.fork 32 35 44)),
    (0x100000000000, .force 12 48 (.force 50 18 (.fork 14 13 26))),
    (0x4000000000000, .force 48 12 (.force 44 32 (.fork 42 46 62)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15601e88004_104a00801012008b,
     True.intro⟩

public theorem win_15401e88004_104800801012008b : Winning 22 0x15401e88004 0x104800801012008b :=
  nodePacked 57 4 false
    [(0xadb5aa29ee056f70, .fork 42 46 62),
    (0x1000, .force 44 32 (.fork 42 46 62)),
    (0x4000540000000000, .force 12 48 (.force 14 13 (.fork 50 18 26)))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c028800144_880048110000122b,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c028800144_880048110000320b,
     True.intro⟩

public theorem win_15600e88004_100e00800012008b : Winning 22 0x15600e88004 0x100e00800012008b :=
  nodePacked 48 4 false
    [(0xadb0ba29ff057f70, .fork 42 46 62),
    (0x4200440000000000, .force 54 6 (.fork 32 35 44))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1015600e88004_104e00800012008b,
     True.intro⟩

public theorem win_15600e88004_104a00800012008b : Winning 22 0x15600e88004 0x104a00800012008b :=
  nodePacked 57 4 false
    [(0xadb0ba29ff057f70, .fork 42 46 62),
    (0x4001440000000000, .force 50 18 (.fork 32 35 44))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c020800164_800048110000720b,
     True.intro⟩

public theorem win_16004c01c12_10000000401082ed : Winning 22 0x16004c01c12 0x10000000401082ed :=
  nodePacked 45 8 false
    [(0xeeffdc9dbb2f6100, .fork 41 33 56),
    (0x100020200000000, .force 42 58 (.force 32 47 (.fork 36 39 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_16006c00c12_10000080401080ed : Winning 22 0x16006c00c12 0x10000080401080ed :=
  nodePacked 45 8 false
    [(0x8020000000100, .force 27 24 (.fork 19 28 31)),
    (0x200, .force 12 51 (.force 27 24 (.fork 19 28 31))),
    (0xeef7dc1db12f7000, .force 9 8 (.fork 41 33 56)),
    (0x8000000, .force 51 12 (.force 9 8 (.fork 41 33 56))),
    (0x200000000, .force 9 8 (.fork 41 56 57)),
    (0x100000000000000, .force 9 8 (.fork 41 33 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_16105a05400_1084100050118021 : Winning 22 0x16105a05400 0x1084100050118021 :=
  nodePacked 45 1 false
    [(0xef7ace0e0a4e2bde, .fork 36 39 48),
    (0x1009000000000, .fork 42 47 58)]
    [29, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2a524240c08_21080008088b8021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2a524240c08_21080008880b8021,
     True.intro⟩

public theorem win_16105a05400_1084300010118021 : Winning 22 0x16105a05400 0x1084300010118021 :=
  nodePacked 30 1 false
    [(0xef734a9ea04e2bde, .force 47 42 (.fork 25 27 51)),
    (0x884000a000000, .force 46 62 (.fork 36 39 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_16145a04400_1084300010118021 : Winning 22 0x16145a04400 0x1084300010118021 :=
  nodePacked 12 1 false
    [(0xef734a9ea04e2bde, .force 47 42 (.fork 25 27 51)),
    (0x884000a000000, .force 46 62 (.fork 36 39 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_16145a05000_1084300010118021 : Winning 22 0x16145a05000 0x1084300010118021 :=
  nodePacked 10 1 false
    [(0xef734a9ea04e2bde, .force 47 42 (.fork 25 27 51)),
    (0x884000a000000, .force 46 62 (.fork 36 39 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_16804231440_d101580400021 : Winning 22 0x16804231440 0xd101580400021 :=
  nodePacked 49 1 false
    [(0xfff0ee82599c8b9a, .force 2 14 (.fork 25 13 29)),
    (0x4004, .force 18 19 (.fork 25 13 29)),
    (0x22002000, .force 1 33 (.force 41 61 (.fork 42 43 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_16c03c41000_10481000101b0081 : Winning 22 0x16c03c41000 0x10481000101b0081 :=
  nodePacked 57 1 false
    [(0xeda6ee83e0206f6e, .force 48 36 (.fork 26 15 27)),
    (0x11001004000010, .force 32 33 (.fork 42 46 47)),
    (0x8000, .force 48 36 (.fork 26 27 30)),
    (0x8000000, .force 48 36 (.fork 26 15 30))]
    [] (by decide +kernel)
    True.intro

public theorem win_16c04211440_d101180420021 : Winning 22 0x16c04211440 0xd101180420021 :=
  nodePacked 49 1 false
    [(0xfbf0aa827b9ceb9e, .fork 42 46 58),
    (0x400440000000000, .force 13 25 (.fork 14 2 15))]
    [] (by decide +kernel)
    True.intro

public theorem win_1830240c00b_9e2800022204 : Winning 22 0x1830240c00b 0x9e2800022204 :=
  nodePacked 38 4 false
    [(0xfffe0014fdb81df0, .fork 48 16 18),
    (0x1000000050000, .fork 51 12 27)]
    [45, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c30240c00b_be2800022204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c30240c00b_de2800022204,
     True.intro⟩

public theorem win_1830240c00b_29e2800002204 : Winning 22 0x1830240c00b 0x29e2800002204 :=
  nodePacked 38 4 false
    [(0xfffc0014fdba1df0, .fork 48 16 18),
    (0x1000000050000, .fork 51 12 27)]
    [45, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c30240c00b_2be2800002204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c30240c00b_2de2800002204,
     True.intro⟩

public theorem win_1830240c00b_40009e2800002204 : Winning 22 0x1830240c00b 0x40009e2800002204 :=
  nodePacked 38 4 false
    [(0xbff70014f5bf0df0, .fork 51 12 27),
    (0x8000008001000, .fork 48 16 18)]
    [45, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c30240c00b_4000be2800002204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c30240c00b_4000de2800002204,
     True.intro⟩

public theorem win_18a06401148_1127110000a01 : Winning 22 0x18a06401148 0x1127110000a01 :=
  nodePacked 16 1 false
    [(0xfff6680409b0e4b6, .force 18 30 (.fork 19 17 51)),
    (0x80400e00e0000, .force 47 43 (.fork 24 27 56)),
    (0x800000000000, .force 42 59 (.fork 24 27 56))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a00240c40b_8e0804002a24 : Winning 22 0x1a00240c40b 0x8e0804002a24 :=
  nodePacked 56 4 false
    [(0xf6f77007f1bf01d0, .force 38 36 (.fork 51 12 27)),
    (0x8001000001000, .force 60 20 (.fork 52 7 48)),
    (0x800000000000000, .force 27 51 (.force 60 20 (.fork 52 7 48)))]
    [27, 38] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_20240440291a1_2020b2202e10,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_20240440291a1_20b2602e10,
     True.intro⟩

public theorem win_1a00240c40b_8e4804002224 : Winning 22 0x1a00240c40b 0x8e4804002224 :=
  nodePacked 44 4 false
    [(0xeeff2013e9a701d0, .force 28 19 (.fork 60 12 20)),
    (0x1100000010181000, .force 11 7 (.force 32 36 (.force 51 27 (.force 48 16 (.force 33 18 (.fork 17 34 49))))))]
    [11, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2400838b405_40017414322,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2400838b405_40057414222,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2400838b405_40017454222,
     True.intro⟩

public theorem win_1c10240c00b_40008e2a00002204 : Winning 22 0x1c10240c00b 0x40008e2a00002204 :=
  nodePacked 45 4 false
    [(0xbff75014f5bf0df0, .fork 51 12 27),
    (0x8000008001000, .fork 60 20 30)]
    [] (by decide +kernel)
    True.intro

public theorem win_1c10240c00b_4000ae2800002204 : Winning 22 0x1c10240c00b 0x4000ae2800002204 :=
  nodePacked 33 4 false
    [(0x9ff70014d5bf0df0, .fork 51 12 27),
    (0x8400008001000, .force 44 36 (.fork 48 16 18))]
    [29, 44, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c30240c00b_4000ae2820002204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c30240c00b_4000be2800002204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c30240c00b_6000ae2800002204,
     True.intro⟩

public theorem win_1c304688008_8000ae2088800800 : Winning 22 0x1c304688008 0x8000ae2088800800 :=
  nodePacked 59 0 false
    [(0x77f70010731777f7, .fork 35 34 51),
    (0x8400c00000000, .force 44 36 (.fork 18 30 48))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1064224082025_202e002402270000,
     True.intro⟩

public theorem win_1c304688008_8000be2088800000 : Winning 22 0x1c304688008 0x8000be2088800000 :=
  nodePacked 46 0 false
    [(0x77f70010731777f7, .fork 35 34 51),
    (0x808000c00000000, .force 11 7 (.fork 18 30 48))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_6282a158008_80008880d4e00080,
     True.intro⟩

public theorem win_1c384001809_8000be2800008400 : Winning 22 0x1c384001809 0x8000be2800008400 :=
  nodePacked 46 1 false
    [(0x6ffe00143bde63f6, .fork 16 21 48),
    (0x1000040210000, .force 60 20 (.force 1 2 (.force 17 49 (.fork 51 25 34))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2083c149003_8008000082eb0208,
     True.intro⟩

public theorem win_1c384001809_8000de2800008400 : Winning 22 0x1c384001809 0x8000de2800008400 :=
  nodePacked 45 1 false
    [(0x7ffe00147bfa63f6, .fork 48 16 18),
    (0x1000000050000, .force 8 4 (.force 25 51 (.fork 24 27 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1e000c18803_a0000e1084200408 : Winning 22 0x1e000c18803 0xa0000e1084200408 :=
  nodePacked 58 2 false
    [(0x4b6ff00f7b0e7364, .force 60 20 (.fork 7 52 55)),
    (0x90000000100090, .force 51 27 (.force 17 34 (.force 19 18 (.fork 25 12 28))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_105704081080a_b100028004740001,
     True.intro⟩

public theorem win_1e000c18803_b0000e1084200008 : Winning 22 0x1e000c18803 0xb0000e1084200008 :=
  nodePacked 62 2 false
    [(0xb6ff00f7b1e7374, .fork 7 52 55),
    (0x490000000000080, .force 10 5 (.force 51 27 (.force 8 9 (.fork 12 4 25))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_207808300c011_d087004211020,
     True.intro⟩

public theorem win_20906a48024_80008ce08000000b : Winning 22 0x20906a48024 0x80008ce08000000b :=
  nodePacked 36 4 false
    [(0x7ffb7100795b7fd0, .fork 34 33 50),
    (0x4000200000000, .fork 22 20 30)]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21906a48024_80008ce48000000b,
     True.intro⟩

public theorem win_20a06428121_b0020002c0c0a : Winning 22 0x20a06428121 0xb0020002c0c0a :=
  nodePacked 50 2 false
    [(0xfff0ed95f99132d4, .fork 38 14 44),
    (0x104000004000, .force 24 27 (.force 40 56 (.fork 42 43 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a06428121_d0020002c0c0a : Winning 22 0x20a06428121 0xd0020002c0c0a :=
  nodePacked 49 2 false
    [(0xf7f02880f99172d4, .force 34 32 (.force 38 44 (.fork 42 46 59))),
    (0x800c51100000000, .force 38 44 (.force 6 54 (.fork 4 7 12))),
    (0x104000000000, .force 24 27 (.force 40 56 (.fork 42 43 59)))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_1040206282238_2200005d543,
     True.intro⟩

public theorem win_20c26400452_80000400a1b89 : Winning 22 0x20c26400452 0x80000400a1b89 :=
  nodePacked 15 2 false
    [(0xffb7edb399b06024, .fork 38 44 54),
    (0x40104000000000, .force 42 58 (.fork 2 14 62))]
    [16, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c26408452_80000400b1b89,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c26408452_80000400e1b89,
     True.intro⟩

public theorem win_20c26400452_80000400b1b09 : Winning 22 0x20c26400452 0x80000400b1b09 :=
  nodePacked 18 2 false
    [(0x400020000c004, .force 7 5 (.fork 38 44 54)),
    (0xfff3fdf099b02020, .force 32 33 (.fork 2 14 50))]
    [7, 32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c26440452_80000400b1b89,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c26440452_80001400b1b09,
     True.intro⟩

public theorem win_20c26400452_80000400e1b09 : Winning 22 0x20c26400452 0x80000400e1b09 :=
  nodePacked 16 2 false
    [(0xdff6fdf11990e004, .force 7 5 (.fork 21 31 61)),
    (0x2001000080200020, .force 33 32 (.fork 38 44 54))]
    [7, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c26410452_80000400e1b89,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c26410452_80002400e1b09,
     True.intro⟩

public theorem win_20c26410052_80000400e1b09 : Winning 22 0x20c26410052 0x80000400e1b09 :=
  nodePacked 10 2 false
    [(0xdff6fdf11990e004, .force 7 5 (.fork 21 31 61)),
    (0x2001000080200020, .force 33 32 (.fork 38 44 54))]
    [7, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c26410452_80000400e1b89,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c26410452_80002400e1b09,
     True.intro⟩

public theorem win_20c26410052_80002400e1309 : Winning 22 0x20c26410052 0x80002400e1309 :=
  nodePacked 48 2 false
    [(0xffb6edb199b0e0a4, .fork 38 44 54),
    (0x40104000000400, .force 11 56 (.fork 21 31 61))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c26410052_80002400e1b09,
     True.intro⟩

public theorem win_20c26440052_80000400b1b09 : Winning 22 0x20c26440052 0x80000400b1b09 :=
  nodePacked 10 2 false
    [(0x400020000c004, .force 7 5 (.fork 38 44 54)),
    (0xfff3fdf099b02020, .force 32 33 (.fork 2 14 50))]
    [7, 32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c26440452_80000400b1b89,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c26440452_80001400b1b09,
     True.intro⟩

public theorem win_20c26440052_80001400b1309 : Winning 22 0x20c26440052 0x80001400b1309 :=
  nodePacked 48 2 false
    [(0xfeb6ecb298b0e4a4, .force 11 56 (.fork 38 44 54)),
    (0x140114001000000, .force 7 5 (.fork 37 15 52))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c26440052_80001400b1b09,
     True.intro⟩

end TicTacToe.Qubic
