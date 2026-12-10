module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank14

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_107c02080c302_80004811000014ed : Winning 20 0x107c02080c302 0x80004811000014ed :=
  nodePacked 4 11 false
    [(0x5f7eb02edf5f2800, .fork 21 55 61),
    (0x2080000000200000, .fork 26 37 50)]
    [] (by decide +kernel)
    True.intro

public theorem win_107c02080c302_800048110010145d : Winning 20 0x107c02080c302 0x800048110010145d :=
  nodePacked 52 5 false
    [(0x4002004002020, .force 7 55 (.fork 25 57 59)),
    (0x7feab00edb6f0880, .force 5 13 (.fork 26 37 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_107c02080c302_801048110000145d : Winning 20 0x107c02080c302 0x801048110000145d :=
  nodePacked 20 5 false
    [(0x4002004002020, .force 7 55 (.fork 25 57 59)),
    (0x7feab00edb6f0880, .force 5 13 (.fork 26 37 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_10840c4402a15_804000002084d4e8 : Winning 20 0x10840c4402a15 0x804000002084d4e8 :=
  nodePacked 46 1 false
    [(0x3f3eb33b1b3b0102, .fork 42 34 62),
    (0x4000048400000000, .force 55 21 (.force 27 59 (.force 25 24 (.fork 41 56 57))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14840c4402a15_80c000002084d4e8,
     True.intro⟩

public theorem win_10840c4402a15_80c000000084d4e8 : Winning 20 0x10840c4402a15 0x80c000000084d4e8 :=
  nodePacked 39 1 false
    [(0x6706e73e0b1a0102, .force 29 28 (.fork 16 21 32)),
    (0x1008100110210000, .force 59 27 (.force 41 56 (.fork 42 40 62)))]
    [29, 52, 53, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108c0c4402a15_80c000002084d4e8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108c0c4402a15_80d000000084d4e8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108c0c4402a15_80e000000084d4e8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108c0c4402a15_88c000000084d4e8,
     True.intro⟩

public theorem win_10840c4402a85_804000002084d478 : Winning 20 0x10840c4402a85 0x804000002084d478 :=
  nodePacked 46 1 false
    [(0x3fbeb3bb1b3b0102, .fork 42 34 62),
    (0x4000040400000000, .fork 16 21 32)]
    [] (by decide +kernel)
    True.intro

public theorem win_108c032718200_b0100010058a1048 : Winning 20 0x108c032718200 0xb0100010058a1048 :=
  nodePacked 62 0 false
    [(0xdee652740046db7, .force 35 47 (.fork 41 44 57)),
    (0x8000000, .force 31 30 (.force 35 47 (.fork 41 44 57))),
    (0x80000000, .force 27 51 (.force 35 47 (.fork 41 44 57))),
    (0x800000000, .force 51 27 (.force 31 30 (.force 42 2 (.fork 41 40 57)))),
    (0x200920000000000, .force 42 2 (.force 46 34 (.fork 30 14 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_108c032718200_d0100010058a1048 : Winning 20 0x108c032718200 0xd0100010058a1048 :=
  nodePacked 61 0 false
    [(0xfee652740046db5, .force 35 47 (.fork 41 1 44)),
    (0x2, .force 35 47 (.fork 41 44 57)),
    (0x800008000000, .force 31 30 (.fork 41 1 57)),
    (0x20080000000, .force 27 51 (.force 35 47 (.force 13 45 (.force 37 49 (.fork 5 1 53))))),
    (0x800000000, .force 51 27 (.force 31 30 (.fork 41 1 57))),
    (0x100000000000, .force 35 47 (.fork 41 1 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c81460a00a4_808000e08048d09 : Winning 20 0x10c81460a00a4 0x808000e08048d09 :=
  nodePacked 9 1 false
    [(0x7576f070b1f17002, .force 4 6 (.fork 41 40 57)),
    (0x8200030000000040, .force 55 23 (.fork 22 28 62))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c81460a02a4_808000e08048d19,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c81460a02a4_888000e08048d09,
     True.intro⟩

public theorem win_10c81460a00a4_808000e08048e09 : Winning 20 0x10c81460a00a4 0x808000e08048e09 :=
  nodePacked 8 1 false
    [(0xb776f370a1316012, .force 55 23 (.fork 22 28 62)),
    (0x4000000010c01000, .force 6 4 (.force 21 29 (.fork 37 47 53)))]
    [6, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c81460a01a4_808000e08048e49,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c81460a01a4_888000e08048e09,
     True.intro⟩

public theorem win_10c81460a00a4_888000e08048c09 : Winning 20 0x10c81460a00a4 0x888000e08048c09 :=
  nodePacked 63 1 false
    [(0x3776f370a1b17052, .fork 22 28 62),
    (0x4000000010400000, .force 21 29 (.fork 53 37 58))]
    [8, 9] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_30484460812a4_808000208068d1b,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_30484460812a4_8080208068d1b,
     True.intro⟩

public theorem win_10e004219c009_1118de01804 : Winning 20 0x10e004219c009 0x1118de01804 :=
  nodePacked 44 1 false
    [(0xfefee0ec300026f2, .fork 18 17 33),
    (0x100000200060000, .force 8 59 (.fork 35 38 51))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1128522289081_e4620007201a,
     True.intro⟩

public theorem win_10e08c4120901_81008100130d8408 : Winning 20 0x10e08c4120901 0x81008100130d8408 :=
  nodePacked 22 1 false
    [(0x7676203320a072f6, .force 34 51 (.fork 38 44 46)),
    (0x808008408000000, .force 21 23 (.force 38 44 (.fork 4 12 55))),
    (0x80504000000000, .force 21 23 (.force 1 61 (.force 49 33 (.fork 51 34 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11820822010e9_802082c808428210 : Winning 20 0x11820822010e9 0x802082c808428210 :=
  nodePacked 51 1 false
    [(0x7fd66516719c6d06, .fork 16 26 32),
    (0x104010000, .fork 49 13 50)]
    [] (by decide +kernel)
    True.intro

public theorem win_11820822010e9_802882c800428210 : Winning 20 0x11820822010e9 0x802882c800428210 :=
  nodePacked 27 1 false
    [(0x77566507709d6d06, .fork 24 26 36),
    (0x80001001000000, .force 59 11 (.fork 16 26 32)),
    (0x4000000, .force 36 24 (.fork 32 16 40))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118208a2010e9_882882c800428210,
     True.intro⟩

public theorem win_118208a2010e8_882882c800408210 : Winning 20 0x118208a2010e8 0x882882c800408210 :=
  nodePacked 55 0 false
    [(0x77566507709f6d07, .fork 24 26 36),
    (0x1005000000, .force 29 17 (.fork 28 30 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_1182480303109_8010871102008212 : Winning 20 0x1182480303109 0x8010871102008212 :=
  nodePacked 57 2 false
    [(0xdee40ca28ce4ce4, .force 28 60 (.fork 16 24 26)),
    (0x7000200055010000, .force 51 17 (.force 19 35 (.fork 23 22 27)))]
    [] (by decide +kernel)
    True.intro

public theorem win_124e184021028_808a801a0000e202 : Winning 20 0x124e184021028 0x808a801a0000e202 :=
  nodePacked 59 0 false
    [(0x210001, .force 58 10 (.force 56 57 (.force 60 52 (.fork 41 11 22)))),
    (0x77745b047bdc0dd4, .fork 16 0 21)]
    [] (by decide +kernel)
    True.intro

public theorem win_124e184021028_880a801a0000e202 : Winning 20 0x124e184021028 0x880a801a0000e202 :=
  nodePacked 55 0 false
    [(0x77745b047bdc0dc5, .fork 21 4 16),
    (0x10, .fork 21 16 53),
    (0x10000, .fork 21 4 53),
    (0x200000, .force 7 23 (.force 0 16 (.fork 4 6 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_124e184421008_800a801a0001e202 : Winning 20 0x124e184421008 0x800a801a0001e202 :=
  nodePacked 5 0 false
    [(0x666459047bbc0d55, .force 52 7 (.fork 60 41 56)),
    (0x1110020000000080, .force 21 53 (.force 30 18 (.fork 29 25 28)))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_124e184421028_808a801a0001e202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_124e184421028_880a801a0001e202,
     True.intro⟩

public theorem win_124e184421008_808a801a0001e002 : Winning 20 0x124e184421008 0x808a801a0001e002 :=
  nodePacked 59 0 false
    [(0x666459047bbc0d55, .force 52 7 (.fork 60 41 56)),
    (0x11100200000000a0, .force 9 6 (.force 10 58 (.fork 8 11 25)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_18144227488001_1103000818037022,
     True.intro⟩

public theorem win_124e184421008_880a801a0001e002 : Winning 20 0x124e184421008 0x880a801a0001e002 :=
  nodePacked 55 0 false
    [(0x77645b047b3c0d55, .fork 7 23 52),
    (0x100000008000a0, .force 9 6 (.force 4 21 (.force 10 58 (.fork 8 0 11))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_9148083401039_4020407478300100,
     True.intro⟩

public theorem win_124e184422008_808a801a0001d002 : Winning 20 0x124e184422008 0x808a801a0001d002 :=
  nodePacked 59 0 false
    [(0x57741b040bb80ff5, .force 30 18 (.fork 29 28 61)),
    (0x400050040000, .force 29 61 (.fork 25 8 21)),
    (0x2000000020000000, .force 46 34 (.force 52 7 (.fork 60 41 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_124e184422008_880a801a0001d002 : Winning 20 0x124e184422008 0x880a801a0001d002 :=
  nodePacked 55 0 false
    [(0x77641b007b3c0f75, .force 46 34 (.fork 7 23 52)),
    (0x10400400800080, .force 29 61 (.fork 21 4 25))]
    [] (by decide +kernel)
    True.intro

public theorem win_13c1480203009_800882eb01008010 : Winning 20 0x13c1480203009 0x800882eb01008010 :=
  nodePacked 27 1 false
    [(0x80000000000266, .force 59 11 (.force 29 61 (.fork 28 30 60))),
    (0x7776410076df4d80, .force 1 2 (.fork 9 5 6))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_13c1488203009_880882eb01008010,
     True.intro⟩

public theorem win_14840c4402a05_804000002084d478 : Winning 20 0x14840c4402a05 0x804000002084d478 :=
  nodePacked 7 1 false
    [(0x3fbeb3bb1b3b0102, .fork 42 34 62),
    (0x4000040400000000, .fork 16 21 32)]
    [] (by decide +kernel)
    True.intro

public theorem win_14840c4402a05_804000002084d4e8 : Winning 20 0x14840c4402a05 0x804000002084d4e8 :=
  nodePacked 4 1 false
    [(0x3f3eb33b1b3b0102, .fork 42 34 62),
    (0x4000048400000000, .force 55 21 (.force 27 59 (.force 25 24 (.fork 41 56 57))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14840c4402a15_80c000002084d4e8,
     True.intro⟩

public theorem win_2004324601684_100200207a03b : Winning 20 0x2004324601684 0x100200207a03b :=
  nodePacked 19 6 false
    [(0xbbf4fb98d9904940, .fork 42 58 62),
    (0x4408040000000000, .force 34 35 (.fork 14 6 50))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004324681684_100240207a03b,
     True.intro⟩

public theorem win_2004324601684_10020020da03b : Winning 20 0x2004324601684 0x10020020da03b :=
  nodePacked 17 6 false
    [(0xbbf4fb94d9904940, .fork 42 58 62),
    (0x4408040000000000, .force 35 34 (.fork 14 6 50))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004324621684_10028020da03b,
     True.intro⟩

public theorem win_200442548220b_d020002279024 : Winning 20 0x200442548220b 0xd020002279024 :=
  nodePacked 37 4 false
    [(0x3240200048000050, .force 39 36 (.force 42 46 (.force 47 32 (.force 43 35 (.force 23 63 (.fork 7 52 55)))))),
    (0x90000000000080, .force 42 46 (.force 10 58 (.force 8 11 (.force 32 47 (.force 40 56 (.force 60 20 (.fork 36 39 44))))))),
    (0xcd00dd1b90904d00, .force 52 7 (.force 61 45 (.force 53 57 (.fork 54 6 55)))),
    (0x20000000000000, .force 7 52 (.force 39 36 (.force 23 55 (.force 54 6 (.force 42 46 (.force 47 32 (.fork 43 35 63)))))))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200642548220b_d028002279024,
     True.intro⟩

public theorem win_200619c220608_d02800249b001 : Winning 20 0x200619c220608 0xd02800249b001 :=
  nodePacked 14 1 false
    [(0xfbf0790e609400f6, .force 8 11 (.fork 42 47 58)),
    (0x840000000900, .force 4 55 (.force 5 53 (.fork 6 2 7))),
    (0x400000000000000, .force 33 1 (.force 34 35 (.fork 42 46 47)))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200619c224608_d02800349b001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200619c224608_d02900249b001,
     True.intro⟩

public theorem win_200619c220608_d02800249d001 : Winning 20 0x200619c220608 0xd02800249d001 :=
  nodePacked 13 1 false
    [(0xfbf0790e609400f6, .force 8 11 (.fork 42 47 58)),
    (0x400840000000900, .force 4 55 (.fork 1 5 33))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200619c222608_d02800349d001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200619c222608_d02900249d001,
     True.intro⟩

public theorem win_200619c220608_d028003499001 : Winning 20 0x200619c220608 0xd028003499001 :=
  nodePacked 36 1 false
    [(0x7370790e60140966, .force 4 55 (.fork 42 47 58)),
    (0x8c80840000800090, .force 8 11 (.force 1 33 (.fork 5 13 53)))]
    [13, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200719c220608_d02800349b001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200719c220608_d02800349d001,
     True.intro⟩

public theorem win_200619c220608_d029002499001 : Winning 20 0x200619c220608 0xd029002499001 :=
  nodePacked 24 1 false
    [(0x7370790e60140966, .force 4 55 (.fork 42 47 58)),
    (0x8c80840000800090, .force 8 11 (.force 1 33 (.fork 5 13 53)))]
    [13, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200619d220608_d02900249b001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200619d220608_d02900249d001,
     True.intro⟩

public theorem win_2006600c8d201_d02800024206e : Winning 20 0x2006600c8d201 0xd02800024206e :=
  nodePacked 61 4 false
    [(0xc40900000110, .force 7 52 (.force 31 27 (.force 28 25 (.force 60 44 (.fork 30 29 45))))),
    (0xdff03910ff130c80, .force 4 8 (.force 42 46 (.fork 32 35 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006893440601_d04100429b008 : Winning 20 0x2006893440601 0xd04100429b008 :=
  nodePacked 14 1 false
    [(0xfdf0e907609200f6, .force 11 8 (.fork 41 44 57)),
    (0x200120000000900, .force 7 52 (.fork 6 2 54))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006893444601_d04100c29b008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006893444601_d04900429b008,
     True.intro⟩

public theorem win_202160a284061_d00000104b28e : Winning 20 0x202160a284061 0xd00000104b28e :=
  nodePacked 11 4 false
    [(0xffd0ddc9f4d30510, .fork 37 45 53),
    (0x20202000000000, .force 26 56 (.fork 31 16 23))]
    [] (by decide +kernel)
    True.intro

public theorem win_202160a284061_d00200104b20e : Winning 20 0x202160a284061 0xd00200104b20e :=
  nodePacked 26 4 false
    [(0x80810090, .force 11 56 (.force 43 59 (.fork 42 40 63))),
    (0xfff0fdc970520d00, .force 7 4 (.fork 31 16 23))]
    [] (by decide +kernel)
    True.intro

public theorem win_20240440a91a1_20b2702e10 : Winning 20 0x20240440a91a1 0x20b2702e10 :=
  nodePacked 23 1 false
    [(0xdf65dd0b0100404e, .force 16 18 (.force 39 55 (.fork 51 27 34))),
    (0x2088008408040000, .force 45 60 (.force 14 50 (.force 44 35 (.fork 46 47 62))))]
    [16, 36, 45, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240448a91a1_20b2712e10,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240448a91a1_30b2702e10,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240448a91a1_2020b2702e10,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240448a91a1_100020b2702e10,
     True.intro⟩

public theorem win_20240440a91a1_20b2e02e10 : Winning 20 0x20240440a91a1 0x20b2e02e10 :=
  nodePacked 20 1 false
    [(0xcffddc9f0905404e, .fork 60 40 45),
    (0x1000010000000000, .force 51 34 (.fork 50 14 48)),
    (0x2000000000000000, .force 45 60 (.force 35 44 (.fork 51 3 34)))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240441a91a1_2020b2e02e10,
     True.intro⟩

public theorem win_20240440a91a1_2020b2602e10 : Winning 20 0x20240440a91a1 0x2020b2602e10 :=
  nodePacked 61 1 false
    [(0xdff0dd9b0905004e, .force 51 34 (.fork 50 14 48)),
    (0x5000400004000, .force 35 44 (.force 3 51 (.fork 1 2 33))),
    (0x8000000000000, .force 1 33 (.force 2 3 (.force 18 16 (.fork 50 14 34))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_b0a409124010c_c0404020eca0802,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_b0a409124010c_80404020eca0c02,
     True.intro⟩

public theorem win_20240a850b005_40002172b4202 : Winning 20 0x20240a850b005 0x40002172b4202 :=
  nodePacked 18 3 false
    [(0x1000010000000008, .fork 63 46 47),
    (0xeff9fcbd40800df0, .fork 60 3 40)]
    [] (by decide +kernel)
    True.intro

public theorem win_2027440218148_1088b04441031 : Winning 20 0x2027440218148 0x1088b04441031 :=
  nodePacked 47 1 false
    [(0xabfc0100bb9a6a82, .force 46 42 (.fork 45 44 60)),
    (0x5400740000000404, .force 25 13 (.force 29 17 (.fork 31 28 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2027440218148_1808b04441031 : Winning 20 0x2027440218148 0x1808b04441031 :=
  nodePacked 43 1 false
    [(0xfffc3000bb9a6e86, .fork 42 40 46),
    (0x450000000000, .force 11 7 (.force 25 13 (.fork 9 10 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202850360c014_d0070040b1101 : Winning 20 0x202850360c014 0xd0070040b1101 :=
  nodePacked 18 1 false
    [(0x222000000000020a, .force 35 33 (.force 43 47 (.fork 42 40 62))),
    (0xddd0fd02f8902ce0, .force 61 1 (.fork 57 9 53)),
    (0x800000000, .force 3 60 (.force 61 1 (.fork 57 9 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202850360c104_d0070040b1011 : Winning 20 0x202850360c104 0xd0070040b1011 :=
  nodePacked 18 1 false
    [(0xb7f0f90270002ee2, .force 20 23 (.fork 42 59 62)),
    (0x4800040000000008, .force 35 33 (.force 9 57 (.fork 10 6 11))),
    (0x888800000, .force 3 60 (.fork 42 59 62))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850364c104_d0070041b1011,
     True.intro⟩

public theorem win_202850360c104_d007004131011 : Winning 20 0x202850360c104 0xd007004131011 :=
  nodePacked 52 1 false
    [(0xf6e0f00af8802eea, .force 40 56 (.fork 42 43 59)),
    (0x40000040000, .force 19 28 (.force 10 6 (.fork 9 11 57))),
    (0x100010000000000, .force 60 3 (.fork 42 59 62)),
    (0x80000000000, .force 40 56 (.fork 42 59 62)),
    (0x800000000000000, .force 40 56 (.fork 42 43 62))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_304c881604a02_800200e88b0d8,
     True.intro⟩

public theorem win_202850364c004_d0070040b1011 : Winning 20 0x202850364c004 0xd0070040b1011 :=
  nodePacked 8 1 false
    [(0xb7f0f90270002ee2, .force 20 23 (.fork 42 59 62)),
    (0x4800040000000008, .force 35 33 (.force 9 57 (.fork 10 6 11))),
    (0x888800000, .force 3 60 (.fork 42 59 62))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850364c104_d0070041b1011,
     True.intro⟩

public theorem win_202850364c004_d0070040b1101 : Winning 20 0x202850364c004 0xd0070040b1101 :=
  nodePacked 4 1 false
    [(0x222000000000020a, .force 35 33 (.force 43 47 (.fork 42 40 62))),
    (0xddd0fd02f8902ce0, .force 61 1 (.fork 57 9 53)),
    (0x800000000, .force 3 60 (.force 61 1 (.fork 57 9 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2040451a0d00a_400208e4c2484 : Winning 20 0x2040451a0d00a 0x400208e4c2484 :=
  nodePacked 52 0 false
    [(0x8000080000110001, .force 17 33 (.fork 60 44 45)),
    (0x7fe9f3db20020b70, .force 16 20 (.fork 63 0 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_204300642c00b_9020201203d44 : Winning 20 0x204300642c00b 0x9020201203d44 :=
  nodePacked 9 4 false
    [(0xfef0f80df89d00b0, .fork 38 39 50),
    (0x400c000000000, .force 18 30 (.fork 19 16 28))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204300642c20b_9030201203d44,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204300642c20b_109020201203d44,
     True.intro⟩

public theorem win_2045816c40201_d00004119144c : Winning 20 0x2045816c40201 0xd00004119144c :=
  nodePacked 14 1 false
    [(0xfff0fb07a82289b2, .fork 37 13 39),
    (0xa000002000, .fork 41 44 57)]
    [] (by decide +kernel)
    True.intro

public theorem win_204a024893009_d00001b748004 : Winning 20 0x204a024893009 0xd00001b748004 :=
  nodePacked 34 1 false
    [(0xfff0bb0bc0024ff2, .fork 38 36 46),
    (0x405000000000, .force 47 32 (.fork 43 35 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_204a4410a5009_d00401e448044 : Winning 20 0x204a4410a5009 0xd00401e448044 :=
  nodePacked 54 1 false
    [(0x800b00000002, .force 46 62 (.fork 63 21 29)),
    (0xffb07b10a0b12fb0, .force 33 1 (.fork 32 35 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_204a451025009_d00400e4c8044 : Winning 20 0x204a451025009 0xd00400e4c8044 :=
  nodePacked 54 1 false
    [(0xefb0ea1b20002fb2, .force 20 16 (.fork 60 40 44)),
    (0x1000110000b10000, .force 31 29 (.force 32 47 (.fork 33 1 35)))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_18344800558802_110103270500000d,
     True.intro⟩

public theorem win_204a451025009_d00408e4c8004 : Winning 20 0x204a451025009 0xd00408e4c8004 :=
  nodePacked 23 1 false
    [(0x7fb0f31b20102fb2, .fork 63 21 43),
    (0x10000, .force 21 63 (.force 47 32 (.force 46 62 (.fork 44 45 60)))),
    (0x80000200000, .force 16 20 (.force 33 1 (.fork 32 35 47))),
    (0x40000000000000, .force 6 9 (.fork 63 21 43)),
    (0x8000000000000000, .force 47 32 (.force 44 60 (.fork 46 45 62)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204a451825009_d00408e4c8044,
     True.intro⟩

public theorem win_204a451821009_d00408e4c8004 : Winning 20 0x204a451821009 0xd00408e4c8004 :=
  nodePacked 14 1 false
    [(0x7fb0f31b20102fb2, .fork 63 21 43),
    (0x10000, .force 21 63 (.force 47 32 (.force 46 62 (.fork 44 45 60)))),
    (0x80000200000, .force 16 20 (.force 33 1 (.fork 32 35 47))),
    (0x40000000000000, .force 6 9 (.fork 63 21 43)),
    (0x8000000000000000, .force 47 32 (.force 44 60 (.fork 46 45 62)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204a451825009_d00408e4c8044,
     True.intro⟩

public theorem win_206308202840b_9000205313824 : Winning 20 0x206308202840b 0x9000205313824 :=
  nodePacked 28 4 false
    [(0xeff4f9cd688443d0, .fork 22 19 60),
    (0x1000000000080000, .fork 47 32 63)]
    [22] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206309202840b_9000205713824,
     True.intro⟩

public theorem win_206308202840b_9000215213824 : Winning 20 0x206308202840b 0x9000215213824 :=
  nodePacked 20 4 false
    [(0xeff4f8cd688c43d0, .fork 60 22 40),
    (0x10000400000, .fork 47 32 63)]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206308212840b_1009000215213824,
     True.intro⟩

public theorem win_20a7440218048_1808b04441031 : Winning 20 0x20a7440218048 0x1808b04441031 :=
  nodePacked 8 1 false
    [(0xfffc3000bb9a6e86, .fork 42 40 46),
    (0x450000000000, .force 11 7 (.force 25 13 (.fork 9 10 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_214821360c008_d227804081800 : Winning 20 0x214821360c008 0xd227804081800 :=
  nodePacked 56 0 false
    [(0xf6f0c805e89726f7, .fork 8 40 59),
    (0x800010000000100, .fork 17 1 29)]
    [] (by decide +kernel)
    True.intro

public theorem win_21c121260c008_da2e804080800 : Winning 20 0x21c121260c008 0xda2e804080800 :=
  nodePacked 56 0 false
    [(0xeef04105e99707f7, .fork 12 13 60),
    (0x1000000000003000, .fork 17 1 29)]
    [] (by decide +kernel)
    True.intro

public theorem win_234011264c008_d026e04080804 : Winning 20 0x234011264c008 0xd026e04080804 :=
  nodePacked 56 0 false
    [(0xeef0c900899127f3, .force 17 29 (.fork 60 12 30)),
    (0x1000008040001000, .force 36 40 (.force 47 46 (.fork 63 0 31))),
    (0x20020000, .force 0 63 (.fork 60 12 30))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_902c181602910_88828c280e008400,
     True.intro⟩

public theorem win_234011264c008_d027e04080004 : Winning 20 0x234011264c008 0xd027e04080004 :=
  nodePacked 39 0 false
    [(0x2001, .force 17 29 (.fork 60 12 30)),
    (0xeef0c900e99107f2, .fork 12 13 60),
    (0x20000, .force 0 63 (.fork 12 13 60)),
    (0x1100000000000000, .force 11 7 (.force 23 20 (.fork 63 0 43)))]
    [11, 12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234811264c008_d027e04080804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234811264c008_d027e04081004,
     True.intro⟩

end TicTacToe.Qubic
