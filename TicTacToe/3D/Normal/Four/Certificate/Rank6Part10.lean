module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1489008_1000010810110000 : Winning 27 0x1489008 0x1000010810110000 :=
  nodePacked 0 1 false
    [(0x6666, .force 48 36 (.force 18 33 (.fork 26 30 37))),
    (0xeffffef7eea60990, .force 1 2 (.force 5 10 (.fork 9 6 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1501009_11112000010 : Winning 27 0x1501009 0x11112000010 :=
  nodePacked 44 1 false
    [(0xc000040000a00006, .force 6 9 (.force 41 60 (.fork 38 35 54))),
    (0x3fffeaeeec0fefe0, .force 2 1 (.force 21 23 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1501009_21012000210 : Winning 27 0x1501009 0x21012000210 :=
  nodePacked 57 1 false
    [(0x2, .force 60 40 (.force 51 54 (.force 17 34 (.force 19 35 (.force 18 16 (.force 30 26 (.force 15 45 (.force 27 39 (.fork 23 21 31))))))))),
    (0x40000000004, .force 23 21 (.force 60 40 (.force 43 63 (.force 51 54 (.force 19 35 (.force 27 31 (.force 15 39 (.fork 11 7 59)))))))),
    (0x3dfff9efec0fede0, .force 21 23 (.force 42 63 (.fork 2 1 62))),
    (0xc000000000a00000, .force 60 40 (.force 51 54 (.force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1501009_111012000010 : Winning 27 0x1501009 0x111012000010 :=
  nodePacked 32 1 false
    [(0xc000040000a00006, .force 6 9 (.force 38 54 (.force 48 16 (.force 18 33 (.force 26 30 (.force 15 37 (.fork 14 13 50))))))),
    (0x3fffeaeeec0fefe0, .force 2 1 (.force 21 23 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1601009_120b0010 : Winning 27 0x1601009 0x120b0010 :=
  nodePacked 18 1 false
    [(0xfffeffedec90efe6, .fork 48 33 36),
    (0x1001200000000, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_1601009_120e0010 : Winning 27 0x1601009 0x120e0010 :=
  nodePacked 16 1 false
    [(0xfffeffeeec90efe6, .fork 48 32 36),
    (0x1001100000000, .force 41 60 (.fork 1 2 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_1601009_44400010014 : Winning 27 0x1601009 0x44400010014 :=
  nodePacked 46 1 false
    [(0xeffbb8bbfe0aefe2, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 29 63 (.force 25 17 (.force 26 27 (.force 18 30 (.fork 48 33 36)))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206809008_2220a0002800,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206809008_2000222080002800,
     True.intro⟩

public theorem win_1601009_444000010014 : Winning 27 0x1601009 0x444000010014 :=
  nodePacked 34 1 false
    [(0xefffb8bbfe0eefe2, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 17 51 (.force 25 29 (.force 26 27 (.force 18 30 (.fork 48 33 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1601009_1020012000204 : Winning 27 0x1601009 0x1020012000204 :=
  nodePacked 57 1 false
    [(0x7dfef1ffec0fedf2, .force 23 20 (.fork 63 42 43)),
    (0x900000, .force 42 63 (.force 4 8 (.force 38 55 (.force 34 46 (.force 51 17 (.fork 54 6 60)))))),
    (0x80000c0000000000, .force 20 23 (.force 8 4 (.fork 40 56 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1608041_1005002001020 : Winning 27 0x1608041 0x1005002001020 :=
  nodePacked 51 1 false
    [(0x7766fb2ff40f6f0e, .force 39 27 (.force 23 20 (.force 55 7 (.fork 63 42 59)))),
    (0x8890040008000090, .force 20 23 (.force 16 28 (.force 60 40 (.force 30 45 (.fork 26 18 31))))),
    (0x900000, .force 42 63 (.force 2 62 (.force 10 14 (.force 34 17 (.force 18 50 (.fork 26 30 58))))))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2002411801_111020014008000,
     True.intro⟩

public theorem win_1608041_1007000001020 : Winning 27 0x1608041 0x1007000001020 :=
  nodePacked 39 1 false
    [(0x7766fb0ff60f6f0e, .force 51 27 (.force 23 20 (.force 55 7 (.fork 63 42 59)))),
    (0x90000000900090, .force 27 51 (.force 25 26 (.force 29 17 (.force 28 19 (.force 31 30 (.fork 63 42 47)))))),
    (0x8800040008000000, .force 23 20 (.force 7 55 (.force 3 11 (.force 1 2 (.fork 41 60 61)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_242201028_1001222000008200,
     True.intro⟩

public theorem win_1608041_100d000001020 : Winning 27 0x1608041 0x100d000001020 :=
  nodePacked 37 1 false
    [(0xeee6fc0ffc0f6716, .force 20 23 (.force 7 52 (.force 3 11 (.fork 60 40 41)))),
    (0x1110030000900888, .force 63 42 (.force 31 47 (.force 26 16 (.force 25 27 (.force 13 49 (.force 28 19 (.fork 29 17 30)))))))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001608041_100d002001020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001608041_900d000001020,
     True.intro⟩

public theorem win_1608041_7001000001020 : Winning 27 0x1608041 0x7001000001020 :=
  nodePacked 51 1 false
    [(0xedb0eeaefe0f6f9e, .force 20 23 (.force 60 40 (.fork 54 38 57))),
    (0x1240114100900000, .force 17 34 (.force 25 29 (.fork 27 26 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1608041_9005000001020 : Winning 27 0x1608041 0x9005000001020 :=
  nodePacked 25 1 false
    [(0xfff0ff0fec066f9e, .force 20 23 (.fork 28 16 19)),
    (0x10990000, .force 26 27 (.force 42 63 (.force 2 62 (.fork 10 14 58))))]
    [37, 39, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2419801_1101022014000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2419801_111022014000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2419801_101222014000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2419801_101022214000000,
     True.intro⟩

public theorem win_1608041_b001000001020 : Winning 27 0x1608041 0xb001000001020 :=
  nodePacked 50 1 false
    [(0x3310bbafdc9f6f9a, .force 42 63 (.force 62 2 (.fork 54 38 58))),
    (0xcca0440022000004, .force 38 54 (.force 26 14 (.force 20 23 (.fork 16 28 31)))),
    (0x40000000000000, .force 20 23 (.force 16 28 (.force 31 26 (.fork 63 42 47))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_202411801_101222014000000,
     True.intro⟩

public theorem win_1608041_d001000001020 : Winning 27 0x1608041 0xd001000001020 :=
  nodePacked 49 1 false
    [(0x50001b000090220e, .force 63 42 (.force 31 47 (.force 26 16 (.force 25 27 (.force 29 17 (.fork 28 19 30)))))),
    (0x2ff0e0aefc0f4d90, .force 20 23 (.force 60 40 (.force 3 41 (.force 2 1 (.fork 42 62 63))))),
    (0x8000040102000000, .force 38 54 (.force 20 23 (.force 16 28 (.force 26 31 (.force 30 18 (.fork 60 40 45))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_214201081_1010222000410000,
     True.intro⟩

public theorem win_1609010_100200e002000 : Winning 27 0x1609010 0x100200e002000 :=
  nodePacked 49 0 false
    [(0xff0cff9ff09f4505, .force 38 55 (.force 6 54 (.force 7 5 (.fork 3 9 11)))),
    (0xf0004000000aea, .force 20 23 (.force 28 16 (.force 60 44 (.fork 0 8 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1609080_800400e004000 : Winning 27 0x1609080 0x800400e004000 :=
  nodePacked 50 0 false
    [(0xf0002000000575, .force 20 23 (.force 28 16 (.force 60 44 (.fork 3 11 41)))),
    (0xff03ff9ff09f2a0a, .force 37 52 (.force 5 53 (.force 4 6 (.fork 0 8 10))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1618001_800800e001000 : Winning 27 0x1618001 0x800800e001000 :=
  nodePacked 38 1 false
    [(0xfff7ff3fe00e6ffe, .fork 20 23 28),
    (0x10900000, .force 6 54 (.force 5 10 (.fork 4 7 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1618001_800c00e000000 : Winning 27 0x1618001 0x800c00e000000 :=
  nodePacked 12 1 false
    [(0xfff2ff0ef09e2ffe, .fork 48 32 36),
    (0x5000100000000, .force 14 13 (.fork 20 23 28)),
    (0x2000000000, .force 36 48 (.fork 20 23 28))]
    [14, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1619001_800c00e004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1619001_800d00e000000,
     True.intro⟩

public theorem win_1821009_22780000 : Winning 27 0x1821009 0x22780000 :=
  nodePacked 28 1 false
    [(0x4002042200042006, .force 44 60 (.force 36 48 (.force 40 32 (.fork 8 4 56)))),
    (0xbffcfbcdcc01cff0, .force 1 2 (.force 33 49 (.fork 48 18 36))),
    (0x1001000000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1821009_32700000 : Winning 27 0x1821009 0x32700000 :=
  nodePacked 19 1 false
    [(0xfff7fff30c05eff6, .fork 51 34 35),
    (0x8000c40000000, .force 31 27 (.force 18 16 (.fork 48 33 36)))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18a1009_b2700000,
     True.intro⟩

public theorem win_1828009_10790000 : Winning 27 0x1828009 0x10790000 :=
  nodePacked 25 1 false
    [(0x7777f77b68047776, .force 7 11 (.force 55 39 (.force 51 34 (.fork 63 43 59)))),
    (0x8888088480000880, .force 26 27 (.force 1 2 (.force 33 49 (.fork 48 18 37))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_260a810_1729,
     True.intro⟩

public theorem win_1828009_12710000 : Winning 27 0x1828009 0x12710000 :=
  nodePacked 19 1 false
    [(0xfff7fff368047ff6, .fork 51 34 35),
    (0x8000c04000000, .force 31 27 (.fork 63 43 47))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18a8009_92710000,
     True.intro⟩

public theorem win_1828009_14710000 : Winning 27 0x1828009 0x14710000 :=
  nodePacked 31 1 false
    [(0x7fff77ff28007ff6, .fork 63 43 47),
    (0x8000880002000000, .force 19 27 (.fork 51 34 35))]
    [18, 19, 30] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2602850_170b,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2602850_1729,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2602850_170d,
     True.intro⟩

public theorem win_1828009_90710000 : Winning 27 0x1828009 0x90710000 :=
  nodePacked 26 1 false
    [(0xfff7ff7b00047ff6, .force 51 34 (.fork 27 25 39)),
    (0x80000, .force 25 27 (.force 1 2 (.force 49 33 (.fork 37 13 48)))),
    (0x8008408000000, .force 1 2 (.force 33 49 (.fork 48 18 37)))]
    [25, 29, 30] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2602818_9741,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2602818_5741,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2602818_1745,
     True.intro⟩

public theorem win_1829008_22780000 : Winning 27 0x1829008 0x22780000 :=
  nodePacked 28 0 false
    [(0xffacffad88010d85, .force 9 6 (.force 48 36 (.force 33 18 (.force 1 49 (.fork 13 5 14))))),
    (0x2, .force 14 13 (.force 7 11 (.force 6 9 (.force 5 4 (.fork 10 0 2))))),
    (0x13001244040010, .force 9 6 (.force 13 14 (.force 5 1 (.force 10 0 (.fork 11 7 8))))),
    (0x6260, .force 11 7 (.force 48 36 (.force 43 63 (.force 27 59 (.force 51 39 (.force 49 50 (.fork 33 1 18))))))),
    (0x40004000000000, .force 14 13 (.force 6 9 (.force 10 2 (.force 7 11 (.fork 5 0 4)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1829008_32700000 : Winning 27 0x1829008 0x32700000 :=
  nodePacked 19 0 false
    [(0x7fff77ff44056ff7, .force 31 27 (.fork 63 43 47)),
    (0x8000880008000000, .force 18 16 (.fork 48 33 36))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18a9008_b2700000,
     True.intro⟩

public theorem win_1841009_4e480000 : Winning 27 0x1841009 0x4e480000 :=
  nodePacked 28 1 false
    [(0xfffeffeda033eff6, .fork 48 33 36),
    (0x1001200000000, .force 60 44 (.fork 20 16 40))]
    [] (by decide +kernel)
    True.intro

public theorem win_1841009_5e400000 : Winning 27 0x1841009 0x5e400000 :=
  nodePacked 19 1 false
    [(0xfffeffed0033eff6, .fork 48 33 36),
    (0x1001200000000, .force 51 35 (.fork 17 16 34))]
    [29, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18c1009_7e400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18c1009_de400000,
     True.intro⟩

public theorem win_1849008_4e480000 : Winning 27 0x1849008 0x4e480000 :=
  nodePacked 28 0 false
    [(0xfffeffeda0336ff7, .fork 48 33 36),
    (0x1001200000000, .force 63 43 (.force 46 29 (.force 44 60 (.fork 47 31 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1849008_5e400000 : Winning 27 0x1849008 0x5e400000 :=
  nodePacked 19 0 false
    [(0xfffeffed00336ff7, .fork 48 33 36),
    (0x1001200000000, .force 7 11 (.force 35 51 (.force 39 55 (.fork 43 47 63))))]
    [29, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18c9008_7e400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18c9008_de400000,
     True.intro⟩

public theorem win_1881009_12720000 : Winning 27 0x1881009 0x12720000 :=
  nodePacked 29 1 false
    [(0x7fffb7ffcc05eff6, .fork 63 43 46),
    (0x8000480000000000, .force 48 36 (.force 33 18 (.force 35 51 (.fork 32 16 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1881009_1e440000 : Winning 27 0x1881009 0x1e440000 :=
  nodePacked 30 1 false
    [(0x646, .force 4 8 (.force 63 43 (.force 36 48 (.force 20 52 (.force 60 40 (.force 62 61 (.fork 46 14 29))))))),
    (0x35ffb5ff8011a1b0, .force 6 9 (.force 63 43 (.force 46 29 (.force 14 62 (.fork 2 1 10))))),
    (0xc800480020220800, .force 6 9 (.force 2 1 (.force 10 14 (.force 5 15 (.fork 4 7 8))))),
    (0x4000, .force 1 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))),
    (0x200020000000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1881009_32700000 : Winning 27 0x1881009 0x32700000 :=
  nodePacked 17 1 false
    [(0xfff7fff30c05eff6, .fork 51 34 35),
    (0x8000c40000000, .force 31 27 (.force 18 16 (.fork 48 33 36)))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18a1009_b2700000,
     True.intro⟩

public theorem win_1881009_5e400000 : Winning 27 0x1881009 0x5e400000 :=
  nodePacked 18 1 false
    [(0xfffeffed0033eff6, .fork 48 33 36),
    (0x1001200000000, .force 51 35 (.fork 17 16 34))]
    [29, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18c1009_7e400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18c1009_de400000,
     True.intro⟩

public theorem win_1889008_12720000 : Winning 27 0x1889008 0x12720000 :=
  nodePacked 29 0 false
    [(0x7fffb7ffcc056ff7, .fork 63 43 46),
    (0x8000480000000000, .force 51 35 (.fork 27 31 39))]
    [] (by decide +kernel)
    True.intro

public theorem win_1889008_1e440000 : Winning 27 0x1889008 0x1e440000 :=
  nodePacked 30 0 false
    [(0x3ffdb3df80330ff3, .force 14 13 (.force 46 62 (.fork 63 29 43))),
    (0x4002442020006004, .force 35 51 (.force 43 63 (.force 39 47 (.fork 7 11 55)))),
    (0x8000080000000000, .force 14 13 (.force 6 9 (.force 10 2 (.force 5 0 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1889008_32700000 : Winning 27 0x1889008 0x32700000 :=
  nodePacked 17 0 false
    [(0x7fff77ff44056ff7, .force 31 27 (.fork 63 43 47)),
    (0x8000880008000000, .force 18 16 (.fork 48 33 36))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18a9008_b2700000,
     True.intro⟩

public theorem win_1889008_5e400000 : Winning 27 0x1889008 0x5e400000 :=
  nodePacked 18 0 false
    [(0xfffeffed00336ff7, .fork 48 33 36),
    (0x1001200000000, .force 7 11 (.force 35 51 (.force 39 55 (.fork 43 47 63))))]
    [29, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18c9008_7e400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18c9008_de400000,
     True.intro⟩

public theorem win_1a08041_1001000041208 : Winning 27 0x1a08041 0x1001000041208 :=
  nodePacked 33 1 false
    [(0xff3effadfe0b6006, .force 5 10 (.force 4 7 (.force 22 20 (.fork 38 54 55)))),
    (0xc0004000500db0, .force 63 42 (.force 31 47 (.force 26 16 (.fork 27 19 25))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a08041_1001200001208 : Winning 27 0x1a08041 0x1001200001208 :=
  nodePacked 18 1 false
    [(0xff3effadfe0b6006, .force 5 10 (.force 4 7 (.force 22 20 (.fork 38 54 55)))),
    (0xc0004000500db0, .force 63 42 (.force 31 47 (.force 26 16 (.fork 27 19 25))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a08201_1001000041048 : Winning 27 0x1a08201 0x1001000041048 :=
  nodePacked 33 1 false
    [(0x2020220020006426, .force 63 42 (.force 31 47 (.force 26 16 (.fork 27 19 25)))),
    (0xdfdeddcdde5b0990, .force 5 10 (.force 1 13 (.force 41 61 (.fork 37 45 53)))),
    (0x2000000000, .force 10 5 (.force 8 11 (.force 40 56 (.fork 20 22 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a08201_1001200001048 : Winning 27 0x1a08201 0x1001200001048 :=
  nodePacked 18 1 false
    [(0x7ffe7bcc70526db6, .force 63 42 (.force 31 47 (.force 26 16 (.fork 27 19 25)))),
    (0x800084218e090000, .force 10 5 (.force 8 11 (.force 20 22 (.fork 40 56 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a48001_1001200001048 : Winning 27 0x1a48001 0x1001200001048 :=
  nodePacked 9 1 false
    [(0x7ffe7bcc70526db6, .force 63 42 (.force 31 47 (.force 26 16 (.fork 27 19 25)))),
    (0x800084218e090000, .force 10 5 (.force 8 11 (.force 20 22 (.fork 40 56 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a48001_1001200001208 : Winning 27 0x1a48001 0x1001200001208 :=
  nodePacked 6 1 false
    [(0xff3effadfe0b6006, .force 5 10 (.force 4 7 (.force 22 20 (.fork 38 54 55)))),
    (0xc0004000500db0, .force 63 42 (.force 31 47 (.force 26 16 (.fork 27 19 25))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1c08009_1101010000100100 : Winning 27 0x1c08009 0x1101010000100100 :=
  nodePacked 52 1 false
    [(0xeeeefedffe2f7676, .fork 7 11 37),
    (0x2000000880, .force 2 1 (.force 63 43 (.fork 42 21 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1c08009_1110010000100100 : Winning 27 0x1c08009 0x1110010000100100 :=
  nodePacked 48 1 false
    [(0xeeeefecdba2b7ee6, .force 18 33 (.fork 26 30 37)),
    (0x2244040010, .force 36 12 (.force 2 1 (.force 63 43 (.fork 42 21 62))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_200460200c_2002220220000002,
     True.intro⟩

public theorem win_2089201_8000b00000808 : Winning 27 0x2089201 0x8000b00000808 :=
  nodePacked 34 1 false
    [(0x6422, .force 8 4 (.force 42 59 (.force 63 21 (.fork 46 29 38)))),
    (0xfff6fff0fdf301d4, .force 5 10 (.fork 13 1 14))]
    [18, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_204019408_1000d00020101,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_204019408_9000d00000101,
     True.intro⟩

public theorem win_2089201_8000d00000808 : Winning 27 0x2089201 0x8000d00000808 :=
  nodePacked 33 1 false
    [(0x6422, .force 28 22 (.force 41 57 (.force 45 37 (.fork 60 30 44)))),
    (0xfff7fff0fdf701d4, .force 5 10 (.fork 13 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a0128_b411 : Winning 27 0x20a0128 0xb411 :=
  nodePacked 14 1 false
    [(0xa7feabfea8a00ac2, .force 18 16 (.force 22 28 (.force 42 59 (.force 62 2 (.fork 30 26 46))))),
    (0x4801540100000004, .force 16 18 (.force 28 22 (.force 24 20 (.force 26 27 (.fork 21 29 31))))),
    (0x1000000055550000, .force 21 29 (.force 35 51 (.force 37 53 (.force 42 59 (.force 32 47 (.force 33 34 (.force 1 49 (.fork 41 45 61))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a0128_d411 : Winning 27 0x20a0128 0xd411 :=
  nodePacked 13 1 false
    [(0xffddffdfddd50a82, .force 37 49 (.fork 21 29 53)),
    (0x22002020200000, .force 9 1 (.force 41 57 (.fork 22 28 60)))]
    [2, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a2128_d415,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a2128_d451,
     True.intro⟩

public theorem win_20a0218_409121 : Winning 27 0x20a0218 0x409121 :=
  nodePacked 10 1 false
    [(0x7d77adb7dd9508c6, .force 21 29 (.force 38 55 (.force 41 57 (.fork 35 44 51)))),
    (0x8000400020200000, .force 18 16 (.force 35 51 (.force 33 48 (.force 32 34 (.force 49 1 (.force 41 57 (.fork 37 13 45))))))),
    (0x88104800000000, .force 18 16 (.force 21 29 (.force 41 57 (.force 1 61 (.fork 33 48 49))))),
    (0x200020000000000, .force 18 16 (.force 21 29 (.force 38 55 (.force 48 33 (.force 51 35 (.force 50 49 (.force 14 26 (.fork 2 6 34))))))))]
    [13, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a0618_40b121,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a0618_40d121,
     True.intro⟩

public theorem win_20a0218_409501 : Winning 27 0x20a0218 0x409501 :=
  nodePacked 5 1 false
    [(0x22002000000002, .force 41 57 (.force 21 29 (.force 38 55 (.fork 35 44 51)))),
    (0xffddffdfdd9548c4, .force 13 1 (.force 37 49 (.fork 21 29 53))),
    (0x20200000, .force 13 1 (.force 18 16 (.force 48 33 (.force 51 35 (.fork 49 37 50)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a0238_40b501,
     True.intro⟩

public theorem win_20a0218_40b101 : Winning 27 0x20a0218 0x40b101 :=
  nodePacked 14 1 false
    [(0x5f7b9fbf599008c6, .force 21 29 (.force 38 55 (.force 16 18 (.fork 26 31 50)))),
    (0xa004600084050000, .force 35 51 (.force 41 57 (.force 38 44 (.fork 21 29 55)))),
    (0x20200000, .force 51 35 (.force 57 41 (.force 60 54 (.force 18 16 (.force 48 33 (.force 56 52 (.force 58 59 (.force 49 50 (.fork 53 61 63))))))))),
    (0x80004000000000, .force 18 16 (.force 21 29 (.force 35 51 (.force 33 48 (.force 32 34 (.force 41 57 (.fork 1 49 61)))))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a4218_40b121,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a4218_40b501,
     True.intro⟩

public theorem win_20a0218_40d101 : Winning 27 0x20a0218 0x40d101 :=
  nodePacked 13 1 false
    [(0x2002000000002, .force 35 51 (.force 41 57 (.force 38 44 (.fork 21 29 55)))),
    (0xffecffddf9b50844, .force 49 37 (.fork 1 5 33)),
    (0x11000204000480, .force 5 1 (.force 37 49 (.fork 21 29 53)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a2218_40d121,
     True.intro⟩

public theorem win_20a0218_20000409101 : Winning 27 0x20a0218 0x20000409101 :=
  nodePacked 63 1 false
    [(0x7777edb7dd9508c6, .force 21 29 (.force 51 35 (.fork 55 38 59))),
    (0x20200000, .force 18 16 (.force 51 35 (.force 59 55 (.force 48 33 (.force 50 49 (.force 58 53 (.force 57 56 (.fork 54 60 62)))))))),
    (0x888104800000000, .force 21 29 (.force 23 43 (.force 16 18 (.fork 31 26 27))))]
    [5, 10, 13, 14] (by decide +kernel)
    ⟨transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_20a40a800_8222000201002,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_20a40a800_2008222000201000,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_20a40a800_8222000201020,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_20a40a800_28222000201000,
     True.intro⟩

public theorem win_20a1028_8711 : Winning 27 0x20a1028 0x8711 :=
  nodePacked 11 1 false
    [(0xfff7ffb7fdf560c6, .fork 51 35 38),
    (0x8004800000000, .force 22 28 (.force 41 60 (.force 26 56 (.fork 18 16 30))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a1408_8171 : Winning 27 0x20a1408 0x8171 :=
  nodePacked 7 1 false
    [(0xfff7ffb7fdf56a06, .fork 51 35 38),
    (0x8004800000000, .force 16 18 (.force 21 29 (.force 22 28 (.force 31 26 (.fork 23 20 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a2108_d031 : Winning 27 0x20a2108 0xd031 :=
  nodePacked 10 1 false
    [(0xedfffdffedb50006, .force 9 11 (.force 41 57 (.fork 22 28 60))),
    (0x1200020010400a00, .force 49 37 (.force 33 1 (.fork 18 16 48)))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a2508_d071,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a2508_d0b1,
     True.intro⟩

public theorem win_20a2108_d411 : Winning 27 0x20a2108 0xd411 :=
  nodePacked 5 1 false
    [(0xffddffdfddd50a82, .force 37 49 (.fork 21 29 53)),
    (0x22002020200000, .force 9 1 (.force 41 57 (.fork 22 28 60)))]
    [2, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a2128_d415,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a2128_d451,
     True.intro⟩

public theorem win_20a2408_d031 : Winning 27 0x20a2408 0xd031 :=
  nodePacked 8 1 false
    [(0xedfffdffedb50006, .force 9 11 (.force 41 57 (.fork 22 28 60))),
    (0x1200020010400a00, .force 49 37 (.force 33 1 (.fork 18 16 48)))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a2508_d071,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a2508_d0b1,
     True.intro⟩

public theorem win_20a2408_d121 : Winning 27 0x20a2408 0xd121 :=
  nodePacked 4 1 false
    [(0x20000004200002, .force 18 16 (.force 48 33 (.force 51 35 (.fork 49 37 50)))),
    (0xffdcffddf9d00ac4, .force 49 37 (.force 33 1 (.fork 18 16 48))),
    (0x3002200050000, .force 22 28 (.force 35 51 (.force 21 29 (.force 38 55 (.fork 41 44 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a4208_40b011 : Winning 27 0x20a4208 0x40b011 :=
  nodePacked 8 1 false
    [(0x53ff1bff099000e6, .force 10 11 (.force 16 18 (.force 21 29 (.force 26 31 (.fork 42 58 59))))),
    (0x800, .force 16 18 (.force 21 29 (.force 26 31 (.force 24 27 (.force 38 50 (.force 41 57 (.fork 35 44 51))))))),
    (0xac00e400e0250000, .force 35 51 (.force 41 57 (.force 38 44 (.force 26 50 (.fork 11 10 56))))),
    (0x14000000, .force 51 35 (.force 59 42 (.force 63 55 (.force 43 23 (.fork 11 10 27)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a4308_40b411,
     True.intro⟩

end TicTacToe.Qubic
