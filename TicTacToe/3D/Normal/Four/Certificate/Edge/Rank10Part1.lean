module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank11

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1a1c620200_90000031c1048 : Winning 23 0x1a1c620200 0x90000031c1048 :=
  nodePacked 38 0 false
    [(0x130500000005, .force 37 39 (.force 5 53 (.fork 1 13 49))),
    (0x2000000000002, .force 50 14 (.force 37 39 (.fork 41 44 45))),
    (0xfff4eca0e081edb0, .force 49 1 (.force 44 41 (.fork 32 34 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a1c620200_b0000011c1048 : Winning 23 0x1a1c620200 0xb0000011c1048 :=
  nodePacked 50 0 false
    [(0x1e2010001, .force 38 14 (.force 37 39 (.fork 41 44 45))),
    (0xfff0ffa40080edb6, .force 31 16 (.fork 29 25 30)),
    (0x4000000000, .force 25 29 (.force 41 57 (.force 11 56 (.force 59 43 (.fork 8 10 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a44409018_726000044081 : Winning 23 0x1a44409018 0x726000044081 :=
  nodePacked 47 1 false
    [(0x7fff01013b3b2f66, .force 63 31 (.fork 43 23 39)),
    (0x80000c8080800000, .force 34 32 (.force 19 51 (.force 25 28 (.fork 24 27 48))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_7098029003_8007b12018,
     True.intro⟩

public theorem win_1a44409018_b26000044081 : Winning 23 0x1a44409018 0xb26000044081 :=
  nodePacked 46 1 false
    [(0x5fef01849b0b0f66, .force 20 52 (.force 63 29 (.fork 23 21 43))),
    (0xa0100c0020b02000, .force 32 34 (.force 24 48 (.force 25 27 (.fork 19 28 51))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_7088129003_8017292018,
     True.intro⟩

public theorem win_1a4ae00008_100822e000108001 : Winning 23 0x1a4ae00008 0x100822e000108001 :=
  nodePacked 40 1 false
    [(0xedb7dc01b0097bd6, .fork 26 18 24),
    (0x20000, .force 34 32 (.fork 18 26 48)),
    (0x401040000, .force 17 29 (.fork 19 28 31)),
    (0x4000000, .force 48 18 (.fork 32 34 44))]
    [5, 10, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11a4ae00008_100822e000108021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11a4ae00008_100822e000108401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11a4ae00008_104822e000108001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11a4ae00008_120822e000108001,
     True.intro⟩

public theorem win_1a4ae00008_100823e000108000 : Winning 23 0x1a4ae00008 0x100823e000108000 :=
  nodePacked 0 1 false
    [(0xedb7d005b00b7ff6, .fork 26 18 24),
    (0x80001040000, .force 42 63 (.fork 2 1 62)),
    (0x4000000, .force 48 18 (.fork 63 42 43)),
    (0x40000000000, .force 43 63 (.fork 18 26 48))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a4ae00009_104823e000108000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a4ae00009_120823e000108000,
     True.intro⟩

public theorem win_1a4ae00008_104822e000108000 : Winning 23 0x1a4ae00008 0x104822e000108000 :=
  nodePacked 57 0 false
    [(0xedb7dc05b00b7ff6, .fork 26 18 24),
    (0x1040000, .fork 19 28 31),
    (0x4000000, .force 48 18 (.fork 19 28 31))]
    [0, 40] (by decide +kernel)
    ⟨transportedSparse sym78 (by decide +kernel) (by decide +kernel) win_106a621010400_100820000e228021,
     transportedSparse sym78 (by decide +kernel) (by decide +kernel) win_106a621010400_820004e228021,
     True.intro⟩

public theorem win_1a4ae00008_120822e000108000 : Winning 23 0x1a4ae00008 0x120822e000108000 :=
  nodePacked 54 0 false
    [(0xedb7dc05b00b7ff6, .fork 26 18 24),
    (0x1040000, .fork 19 28 31),
    (0x4000000, .force 48 18 (.fork 19 28 31))]
    [0, 40] (by decide +kernel)
    ⟨transportedSparse sym78 (by decide +kernel) (by decide +kernel) win_106a621010020_100820000e228401,
     transportedSparse sym78 (by decide +kernel) (by decide +kernel) win_106a621010020_820004e228401,
     True.intro⟩

public theorem win_2000349941_100050444040b0 : Winning 23 0x2000349941 0x100050444040b0 :=
  nodePacked 50 1 false
    [(0xbfebbf8fbb8b2006, .fork 9 3 10),
    (0x608, .force 34 2 (.force 17 51 (.force 42 63 (.fork 25 29 59))))]
    [46, 62] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1008066280083_80a000208078808,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1008066280083_a080208078808,
     True.intro⟩

public theorem win_2000603a34_102002000210808b : Winning 23 0x2000603a34 0x102002000210808b :=
  nodePacked 40 6 false
    [(0x840000000004540, .force 42 62 (.force 32 47 (.force 36 44 (.fork 38 39 55)))),
    (0xe71fd89fbd8f0000, .force 10 8 (.force 6 14 (.fork 38 54 55))),
    (0x80004000000000, .force 8 10 (.force 24 56 (.force 42 62 (.force 32 47 (.fork 36 44 48))))),
    (0x40000000000, .force 8 10 (.force 24 56 (.force 38 55 (.fork 36 39 48))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_24022041ea_2800400842b011,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_24022041ea_2800c00042b011,
     True.intro⟩

public theorem win_2000603a34_102002004200808b : Winning 23 0x2000603a34 0x102002004200808b :=
  nodePacked 45 6 false
    [(0x6e0ed50fbd0f4540, .force 20 23 (.force 36 52 (.fork 38 39 55))),
    (0x8111089000800000, .force 10 8 (.force 6 14 (.fork 38 54 55))),
    (0x4000000000, .force 10 8 (.force 20 23 (.force 36 52 (.force 42 62 (.force 26 58 (.force 16 31 (.fork 24 28 48))))))),
    (0xc0000000000000, .force 42 62 (.force 47 32 (.force 46 44 (.fork 29 61 63))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5004402875_4100200124d088,
     True.intro⟩

public theorem win_2000603a34_102022000200808b : Winning 23 0x2000603a34 0x102022000200808b :=
  nodePacked 30 6 false
    [(0x4800450000004540, .force 20 23 (.force 36 52 (.fork 38 39 55))),
    (0xa7df98dfbd8f0000, .force 10 8 (.force 14 6 (.fork 62 42 46)))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200a2041ea_2800c00042b011,
     True.intro⟩

public theorem win_2000603b21_102002000200849a : Winning 23 0x2000603b21 0x102002000200849a :=
  nodePacked 16 2 false
    [(0x6ace59dcbd9a4044, .force 32 48 (.fork 42 47 63)),
    (0x8510840200040000, .force 48 32 (.force 24 36 (.fork 20 23 28))),
    (0x1000100000000, .force 20 23 (.force 28 24 (.force 63 42 (.force 29 46 (.fork 31 26 30)))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000613b21_102002004200849a,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000613b21_102022000200849a,
     True.intro⟩

public theorem win_200062a854_40002000172b : Winning 23 0x200062a854 0x40002000172b :=
  nodePacked 63 7 false
    [(0x7f3fbf9fdf9d4080, .fork 38 54 55),
    (0xc0004000000000, .force 20 23 (.fork 52 7 36))]
    [] (by decide +kernel)
    True.intro

public theorem win_200062a854_800000002000172b : Winning 23 0x200062a854 0x800000002000172b :=
  nodePacked 46 7 false
    [(0x6f3fbe9fdf0d4080, .force 23 20 (.fork 38 54 55)),
    (0x10c0014000100000, .force 26 48 (.force 18 30 (.fork 16 19 31)))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004c03c14_10000000401082eb,
     True.intro⟩

public theorem win_2000a0b22c_1020020002104443 : Winning 23 0x2000a0b22c 0x1020020002104443 :=
  nodePacked 40 4 false
    [(0x6fde7457794e0990, .force 63 43 (.force 31 47 (.fork 26 16 48))),
    (0x8000880080010000, .force 7 11 (.force 39 55 (.force 36 38 (.fork 48 24 26)))),
    (0x1008804000000, .force 63 43 (.force 47 31 (.force 46 29 (.force 44 45 (.fork 32 36 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000a0b628_1020020002104047 : Winning 23 0x2000a0b628 0x1020020002104047 :=
  nodePacked 40 4 false
    [(0xefdffcdffd4f0010, .fork 11 7 8),
    (0x980, .force 63 43 (.force 31 47 (.fork 26 16 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200183180b_9e2800a4 : Winning 23 0x200183180b 0x9e2800a4 :=
  nodePacked 22 4 false
    [(0x801041100000110, .force 6 9 (.force 33 49 (.fork 41 45 60))),
    (0xf7fefbce0014e640, .force 4 8 (.fork 48 32 36))]
    [29, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001c3180b_be2800a4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001c3180b_de2800a4,
     True.intro⟩

public theorem win_20018a500b_92712024 : Winning 23 0x20018a500b 0x92712024 :=
  nodePacked 26 4 false
    [(0xbffefbcf08040fd0, .fork 48 15 36),
    (0x1001000008000, .fork 51 34 35)]
    [29, 30, 42, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20058a500b_b2712024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20058a500b_d2712024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20058a500b_40092712024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20058a500b_4000000092712024,
     True.intro⟩

public theorem win_20018a500b_40012712024 : Winning 23 0x20018a500b 0x40012712024 :=
  nodePacked 62 4 false
    [(0x98005c040000d0, .force 31 27 (.force 63 43 (.fork 46 29 30))),
    (0xbf67fb8368048e00, .force 8 4 (.fork 51 34 35))]
    [8, 31] (by decide +kernel)
    ⟨transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_107c000804302_800048110000144d,
     transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_107c000804302_800008110000146d,
     True.intro⟩

public theorem win_20018a500b_4000000012712024 : Winning 23 0x20018a500b 0x4000000012712024 :=
  nodePacked 42 4 false
    [(0xbff7fbd368048fd0, .fork 51 34 35),
    (0x8000c04000000, .force 31 27 (.force 47 32 (.fork 63 15 43)))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1830240c00b_40009e2800002204,
     True.intro⟩

public theorem win_2001c39003_be282008 : Winning 23 0x2001c39003 0xbe282008 :=
  nodePacked 30 2 false
    [(0xdff6dfca00144ff4, .force 51 34 (.fork 48 32 36)),
    (0x2001001500000000, .force 45 60 (.fork 33 41 49))]
    [45, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202a158019_80d4e81080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202a158019_10000000d4e81080,
     True.intro⟩

public theorem win_2001c39003_de282008 : Winning 23 0x2001c39003 0xde282008 :=
  nodePacked 29 2 false
    [(0xfff6ffc600144ff4, .fork 48 32 36),
    (0x1001900000000, .force 51 34 (.force 4 8 (.force 5 10 (.fork 7 6 52))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2021c39003_80000de282008,
     True.intro⟩

public theorem win_2001c39003_800009e282008 : Winning 23 0x2001c39003 0x800009e282008 :=
  nodePacked 35 2 false
    [(0xfff6ffc600144ff4, .fork 48 32 36),
    (0x1001100000000, .force 4 8 (.force 7 52 (.fork 5 6 10)))]
    [29, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2801c39003_80000be282008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2801c39003_80000de282008,
     True.intro⟩

public theorem win_2002622c14_20000200082eb : Winning 23 0x2002622c14 0x20000200082eb :=
  nodePacked 12 8 false
    [(0xff75ff9fdd9d4100, .fork 38 51 55),
    (0x88004000000000, .force 42 62 (.force 26 58 (.force 27 24 (.fork 59 8 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002627220_22024020108442 : Winning 23 0x2002627220 0x22024020108442 :=
  nodePacked 0 2 false
    [(0x55cde987dd8d088c, .force 8 4 (.fork 42 59 63)),
    (0x810001000000110, .force 19 28 (.force 16 18 (.force 42 63 (.fork 32 47 48)))),
    (0x8000040000000000, .force 19 28 (.force 16 18 (.force 48 32 (.force 24 36 (.fork 26 27 31)))))]
    [35, 44, 57, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002627221_22024820108442,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002627221_22124020108442,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002627221_222024020108442,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002627221_2022024020108442,
     True.intro⟩

public theorem win_2002627220_22024820008442 : Winning 23 0x2002627220 0x22024820008442 :=
  nodePacked 44 0 false
    [(0xcddded97cd95099d, .fork 28 19 60),
    (0x1000000010080000, .force 20 23 (.force 52 7 (.force 36 4 (.force 32 40 (.force 48 24 (.force 0 16 (.fork 42 47 63)))))))]
    [57, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_28027008e8_70124000808610,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_28027008e8_b0124000808610,
     True.intro⟩

public theorem win_2002627220_22124020008442 : Winning 23 0x2002627220 0x22124020008442 :=
  nodePacked 35 0 false
    [(0xdddded970100099d, .force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))),
    (0xc950000, .force 19 28 (.force 51 3 (.force 0 34 (.force 8 4 (.fork 42 59 63))))),
    (0xd0080000, .force 20 23 (.force 52 7 (.force 4 36 (.force 0 8 (.force 34 51 (.force 32 33 (.fork 42 47 63)))))))]
    [57, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802627220_222124020008442,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802627220_2022124020008442,
     True.intro⟩

public theorem win_2002627220_222024020008442 : Winning 23 0x2002627220 0x222024020008442 :=
  nodePacked 61 0 false
    [(0xdddded970100099d, .force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))),
    (0xdc0d0000, .force 20 23 (.force 52 7 (.force 4 36 (.force 0 8 (.force 60 40 (.fork 63 42 62)))))),
    (0x800000, .force 19 28 (.force 18 16 (.force 30 26 (.force 62 46 (.force 42 2 (.fork 63 0 60))))))]
    [20, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_28827e0008_8020674810020,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_28827e0008_108020674810000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_28827e0008_8020674810800,
     True.intro⟩

public theorem win_2002627220_2022024020008442 : Winning 23 0x2002627220 0x2022024020008442 :=
  nodePacked 57 0 false
    [(0xdddded970100099d, .force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))),
    (0xdc0d0000, .force 52 7 (.force 20 23 (.force 4 36 (.force 0 8 (.force 51 34 (.fork 60 40 54)))))),
    (0x800000, .force 19 28 (.force 18 16 (.force 30 26 (.force 62 46 (.force 42 2 (.force 8 59 (.fork 0 4 63)))))))]
    [20, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_28427e0008_80206b4810020,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_28427e0008_1080206b4810000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_28427e0008_80206b4810800,
     True.intro⟩

public theorem win_2004622548_4000200498b1 : Winning 23 0x2004622548 0x4000200498b1 :=
  nodePacked 63 1 false
    [(0x7fffb7dfdb094206, .fork 23 20 43),
    (0x80000900000, .force 42 58 (.fork 2 14 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004622548_80000000200498b1 : Winning 23 0x2004622548 0x80000000200498b1 :=
  nodePacked 46 1 false
    [(0x7fbb3f9f5b990202, .force 38 54 (.fork 14 2 50)),
    (0x44804000004004, .force 31 16 (.force 25 49 (.fork 42 58 59)))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c08612_100000001810704d,
     True.intro⟩

public theorem win_200462920a_9020402012841 : Winning 23 0x200462920a 0x9020402012841 :=
  nodePacked 32 2 false
    [(0x67f470d8600c45b4, .force 49 33 (.force 23 20 (.force 63 43 (.fork 47 31 42)))),
    (0x900000, .force 30 18 (.force 47 42 (.force 31 63 (.force 28 29 (.fork 60 44 45))))),
    (0x98008d0299000000, .force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_210462920a_b020402012841,
     True.intro⟩

public theorem win_200462920a_b020402002841 : Winning 23 0x200462920a 0xb020402002841 :=
  nodePacked 50 2 false
    [(0xfff0fddb399045b4, .force 16 31 (.fork 18 19 30)),
    (0xc00c0000, .force 20 23 (.force 52 7 (.force 4 36 (.fork 38 14 55))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1008016508019_1080007041281020,
     True.intro⟩

public theorem win_200588500b_12732024 : Winning 23 0x200588500b 0x12732024 :=
  nodePacked 29 4 false
    [(0xbffefbcfc8040fd0, .fork 48 15 36),
    (0x1001000008000, .fork 63 43 46)]
    [42, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202588500b_40012732024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202588500b_4000000012732024,
     True.intro⟩

public theorem win_200588500b_32712024 : Winning 23 0x200588500b 0x32712024 :=
  nodePacked 17 4 false
    [(0x9ff7dbd308048fd0, .fork 51 34 35),
    (0x8000c40000000, .force 31 27 (.fork 48 15 36))]
    [31, 42, 45, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20058a500b_b2712024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20058a500b_40032712024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20058a500b_200032712024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20058a500b_2000000032712024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20058a500b_4000000032712024,
     True.intro⟩

public theorem win_200588500b_40012712024 : Winning 23 0x200588500b 0x40012712024 :=
  nodePacked 62 4 false
    [(0x37ffb3df08048ed0, .force 46 30 (.fork 63 29 43)),
    (0x88004800c0000000, .force 8 4 (.fork 48 15 36))]
    [8, 17, 29] (by decide +kernel)
    ⟨transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_107c00080c202_800048110000144d,
     transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_107c00080c202_800008110000154d,
     transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_107c00080c202_800008110000145d,
     True.intro⟩

public theorem win_200588500b_4000000012712024 : Winning 23 0x200588500b 0x4000000012712024 :=
  nodePacked 42 4 false
    [(0xbffefbcfc8040fd0, .fork 48 15 36),
    (0x1001000008000, .force 9 6 (.force 10 58 (.fork 8 4 11)))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1c10240c00b_40008e2a00002204,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1c10240c00b_4000ae2800002204,
     True.intro⟩

public theorem win_200a151089_b4e88020 : Winning 23 0x200a151089 0xb4e88020 :=
  nodePacked 30 1 false
    [(0x7ffe7fdc01026f56, .fork 48 32 33),
    (0x1000300000000, .force 4 8 (.force 36 52 (.fork 38 39 51)))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2049433009_8000b6a88020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2049433009_80000000b6a88020,
     True.intro⟩

public theorem win_200a151089_d4e88020 : Winning 23 0x200a151089 0xd4e88020 :=
  nodePacked 29 1 false
    [(0x6ffe7edc01026f56, .force 60 40 (.fork 48 32 33)),
    (0x1810300000000, .force 63 46 (.force 2 1 (.force 34 50 (.fork 51 17 38))))]
    [60, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202a151089_10000000d4e88020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202a151089_80000000d4e88020,
     True.intro⟩

public theorem win_200a151089_800094e88020 : Winning 23 0x200a151089 0x800094e88020 :=
  nodePacked 63 1 false
    [(0x7ffe7fdc01026f56, .fork 48 32 33),
    (0x1000340000000, .force 29 46 (.force 4 8 (.force 36 52 (.fork 38 39 51))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_10400026450a2_40000000401874d,
     True.intro⟩

public theorem win_200a151089_8000000094e88020 : Winning 23 0x200a151089 0x8000000094e88020 :=
  nodePacked 47 1 false
    [(0x7ffe7fdc01026f56, .fork 48 32 33),
    (0x1000300000000, .force 4 8 (.force 36 52 (.fork 38 39 51)))]
    [29, 30] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1c384001809_8000de2800008400,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1c384001809_8000be2800008400,
     True.intro⟩

public theorem win_200a155009_d4e82020 : Winning 23 0x200a155009 0xd4e82020 :=
  nodePacked 29 1 false
    [(0x4001040300000006, .force 9 6 (.force 4 8 (.force 36 52 (.fork 38 39 51)))),
    (0xbffefbdc01028fd0, .force 1 2 (.fork 48 32 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a2001ea_2800c00040b011 : Winning 23 0x200a2001ea 0x2800c00040b011 :=
  nodePacked 14 2 false
    [(0x48000c0400000e04, .force 17 29 (.force 33 49 (.fork 41 45 61))),
    (0xb7d7f31bf59d0000, .force 10 2 (.force 11 9 (.fork 59 42 43)))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a2041ea_2800c00042b011,
     True.intro⟩

public theorem win_200a2001ea_2800c000429011 : Winning 23 0x200a2001ea 0x2800c000429011 :=
  nodePacked 34 2 false
    [(0xffd5ff1bf59d4c04, .fork 13 9 49),
    (0x2000000000200, .force 26 24 (.force 59 42 (.force 11 43 (.fork 41 56 61))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240a2001ea_2800c00042b011,
     True.intro⟩

public theorem win_201812500b_82e92024 : Winning 23 0x201812500b 0x82e92024 :=
  nodePacked 26 4 false
    [(0xafffeadf61048fd0, .fork 60 40 44),
    (0x1000110000000000, .force 33 49 (.fork 48 15 18))]
    [42, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201c12500b_40082e92024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201c12500b_4000000082e92024,
     True.intro⟩

public theorem win_201812500b_40082e82024 : Winning 23 0x201812500b 0x40082e82024 :=
  nodePacked 62 4 false
    [(0x10801140040000d0, .force 16 24 (.force 48 32 (.fork 33 18 49))),
    (0xaf7fea9f61048e00, .force 8 4 (.fork 60 40 44))]
    [8, 16] (by decide +kernel)
    ⟨transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_107c000802144_800048110000122b,
     transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_107c000802144_800008110000162b,
     True.intro⟩

public theorem win_201812500b_4000000082e82024 : Winning 23 0x201812500b 0x4000000082e82024 :=
  nodePacked 42 4 false
    [(0xafffeadf61048fd0, .fork 60 40 44),
    (0x1000110004000000, .force 16 24 (.fork 32 47 48))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_24020858189_1000000d4680850,
     True.intro⟩

public theorem win_2022e4c001_80884000c0121400 : Winning 23 0x2022e4c001 0x80884000c0121400 :=
  nodePacked 59 1 false
    [(0x73763bde08082afe, .force 48 26 (.force 32 16 (.fork 42 8 47))),
    (0x800111010100, .force 48 26 (.force 3 33 (.fork 7 11 52))),
    (0x401040004000000, .force 7 52 (.force 3 11 (.force 1 2 (.fork 41 60 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2022e4c001_88084000c0121400 : Winning 23 0x2022e4c001 0x88084000c0121400 :=
  nodePacked 55 1 false
    [(0x7767bf5f1d092b7e, .fork 7 39 52),
    (0x10008000000080, .force 26 48 (.fork 38 4 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_20282c8809_d6510082 : Winning 23 0x20282c8809 0xd6510082 :=
  nodePacked 24 2 false
    [(0xfff7ff5700827774, .fork 51 35 39),
    (0x8008800000000, .fork 5 10 53)]
    [] (by decide +kernel)
    True.intro

public theorem win_20282c8809_d7410082 : Winning 23 0x20282c8809 0xd7410082 :=
  nodePacked 20 2 false
    [(0xfff7ff5700827774, .fork 51 35 39),
    (0x8008800000000, .fork 5 10 53)]
    [] (by decide +kernel)
    True.intro

public theorem win_20282c900c_d6512001 : Winning 23 0x20282c900c 0xd6512001 :=
  nodePacked 24 1 false
    [(0xeffefecd00824ff2, .fork 48 33 36),
    (0x1200000000, .fork 51 35 39)]
    [40, 48, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20292c900c_100d6512001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20292c900c_10000d6512001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20292c900c_10000000d6512001,
     True.intro⟩

public theorem win_20282c900c_d7412001 : Winning 23 0x20282c900c 0xd7412001 :=
  nodePacked 20 1 false
    [(0xfff6ff5600824ff2, .fork 51 35 39),
    (0x8008900000000, .force 48 33 (.force 53 5 (.fork 63 46 58)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20283c900c_10000d7412001,
     True.intro⟩

public theorem win_20282c900c_10000d6412001 : Winning 23 0x20282c900c 0x10000d6412001 :=
  nodePacked 32 1 false
    [(0xfff6ff5600824ff2, .fork 51 35 39),
    (0x8008800000000, .force 11 7 (.force 63 46 (.fork 43 23 59)))]
    [20, 24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21282c900c_10000d6512001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21282c900c_10000d7412001,
     True.intro⟩

public theorem win_2028d48009_80000000172b0080 : Winning 23 0x2028d48009 0x80000000172b0080 :=
  nodePacked 31 1 false
    [(0x6ffffcdf40007f76, .fork 60 40 41),
    (0x1000030000000000, .force 1 2 (.force 5 10 (.force 9 13 (.force 39 51 (.force 38 36 (.fork 6 12 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2029c48009_80000000163b0080 : Winning 23 0x2029c48009 0x80000000163b0080 :=
  nodePacked 31 1 false
    [(0x6bdedddd40007f76, .force 33 48 (.fork 41 45 60)),
    (0x1000200000000, .force 1 2 (.force 60 41 (.force 45 30 (.force 13 61 (.fork 5 9 10))))),
    (0x1420220000000000, .force 39 51 (.force 48 33 (.fork 36 12 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204808d105_4800040016402410 : Winning 23 0x204808d105 0x4800040016402410 :=
  nodePacked 58 1 false
    [(0x800880000000a, .force 31 23 (.force 63 47 (.force 46 29 (.force 48 53 (.force 24 36 (.force 40 56 (.fork 60 20 45))))))),
    (0xb3f7fb57a1b70ae0, .force 51 39 (.fork 3 1 35))]
    [] (by decide +kernel)
    True.intro

public theorem win_2048299108_8017d00081 : Winning 23 0x2048299108 0x8017d00081 :=
  nodePacked 55 1 false
    [(0xef76dc59a0006e76, .force 18 17 (.force 33 48 (.fork 45 41 60))),
    (0x9220600060000, .force 5 53 (.force 9 6 (.fork 13 1 14))),
    (0x10000000000, .force 60 45 (.force 5 53 (.force 13 14 (.fork 9 1 6))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000426404861_402000024b20e,
     True.intro⟩

public theorem win_2048299108_1000000017d00081 : Winning 23 0x2048299108 0x1000000017d00081 :=
  nodePacked 40 1 false
    [(0xef77fe57a0066e76, .fork 51 35 39),
    (0x8000800000000, .force 5 53 (.force 13 14 (.fork 9 1 6))),
    (0x80000000000000, .force 39 51 (.force 5 53 (.force 9 6 (.fork 13 1 14))))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_245821900c_82000264e2001,
     True.intro⟩

public theorem win_204829d001_1017d02010 : Winning 23 0x204829d001 0x1017d02010 :=
  nodePacked 52 1 false
    [(0xffcfffcfa0060bce, .fork 5 10 53),
    (0x20000000000420, .force 17 18 (.fork 51 34 39))]
    [] (by decide +kernel)
    True.intro

public theorem win_204829d001_10000017d02010 : Winning 23 0x204829d001 0x10000017d02010 :=
  nodePacked 36 1 false
    [(0xffcfffcfa0060bce, .fork 5 10 53),
    (0x20000000000420, .fork 39 38 51)]
    [] (by decide +kernel)
    True.intro

public theorem win_2048389108_197410081 : Winning 23 0x2048389108 0x197410081 :=
  nodePacked 48 1 false
    [(0xfff6ff5620866e76, .fork 51 35 39),
    (0x8008800000000, .force 33 18 (.fork 45 41 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_2048389108_1000097410081 : Winning 23 0x2048389108 0x1000097410081 :=
  nodePacked 32 1 false
    [(0xfff6ff5620866e76, .fork 51 35 39),
    (0x8008800000000, .force 5 53 (.force 13 14 (.fork 9 1 6)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
