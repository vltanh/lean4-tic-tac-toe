module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank13

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_107c008804302_880048110000144d : Winning 21 0x107c008804302 0x880048110000144d :=
  nodePacked 29 4 false
    [(0x2000000000208890, .force 5 13 (.force 24 56 (.fork 25 26 57))),
    (0x20, .force 15 51 (.force 55 7 (.force 4 21 (.fork 26 37 50)))),
    (0x577eb02ed75f2000, .force 55 7 (.fork 21 4 61)),
    (0x80000000000000, .force 51 15 (.force 5 13 (.fork 50 26 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_107c020800164_800048110000720b : Winning 21 0x107c020800164 0x800048110000720b :=
  nodePacked 15 4 false
    [(0x80000000400090, .force 56 24 (.fork 26 11 37)),
    (0x3f7eb02edf3f0c00, .force 62 22 (.fork 7 4 55))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_107c020808164_c00048110000720b,
     True.intro⟩

public theorem win_107c020802144_800048110000162b : Winning 21 0x107c020802144 0x800048110000162b :=
  nodePacked 15 4 false
    [(0x3fbeb02edf3f4890, .fork 22 54 62),
    (0x4040000000400000, .force 37 26 (.fork 45 33 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_107c020804302_800048110000146d : Winning 21 0x107c020804302 0x800048110000146d :=
  nodePacked 15 4 false
    [(0x4002004000010, .force 7 55 (.fork 25 57 59)),
    (0x7ffab00edb7f2800, .fork 26 37 50)]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_107c02080c302_80004811000014ed,
     True.intro⟩

public theorem win_107c02080c202_800048110000145d : Winning 21 0x107c02080c202 0x800048110000145d :=
  nodePacked 8 5 false
    [(0x4002004002020, .force 7 55 (.fork 25 57 59)),
    (0x7feab00edb6f0880, .force 5 13 (.fork 26 37 50))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_107c02080c302_800048110010145d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_107c02080c302_801048110000145d,
     True.intro⟩

public theorem win_107c02080c202_800048110000154d : Winning 21 0x107c02080c202 0x800048110000154d :=
  nodePacked 4 5 false
    [(0x7f7eb02edf5f2820, .fork 55 7 21),
    (0x80000000200080, .fork 26 37 50)]
    [] (by decide +kernel)
    True.intro

public theorem win_107c028800144_880048110000122b : Winning 21 0x107c028800144 0x880048110000122b :=
  nodePacked 13 4 false
    [(0x3736b02e973f8890, .force 10 14 (.fork 22 54 62)),
    (0x4040000000400400, .force 15 51 (.force 55 7 (.force 24 56 (.fork 26 25 37)))),
    (0x8000040004000, .force 55 7 (.fork 22 54 62)),
    (0x80000000000000, .force 51 15 (.force 10 14 (.fork 22 54 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_107c028800144_880048110000320b : Winning 21 0x107c028800144 0x880048110000320b :=
  nodePacked 5 4 false
    [(0x3736b02ed73f8890, .force 14 10 (.fork 22 54 62)),
    (0x8000000000400, .force 55 7 (.fork 22 54 62)),
    (0x4000, .force 15 51 (.force 55 7 (.fork 22 54 62))),
    (0x40c0000000400000, .force 51 15 (.force 14 10 (.fork 50 26 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_107c028800302_880048110000144d : Winning 21 0x107c028800302 0x880048110000144d :=
  nodePacked 14 4 false
    [(0x2000000000208890, .force 5 13 (.force 24 56 (.fork 25 26 57))),
    (0x20, .force 15 51 (.force 55 7 (.force 4 21 (.fork 26 37 50)))),
    (0x577eb02ed75f2000, .force 55 7 (.fork 21 4 61)),
    (0x80000000000000, .force 51 15 (.force 5 13 (.fork 50 26 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1081380620809_7a0088d0082 : Winning 21 0x1081380620809 0x7a0088d0082 :=
  nodePacked 55 2 false
    [(0xff76f04077107774, .fork 34 35 51),
    (0x8000, .force 51 34 (.force 25 29 (.fork 12 24 38))),
    (0xc00000000, .force 12 24 (.fork 4 8 38))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym184 (by decide +kernel) (by decide +kernel) win_10e08c4120901_81008100130d8408,
     True.intro⟩

public theorem win_1081380620809_800720088d0082 : Winning 21 0x1081380620809 0x800720088d0082 :=
  nodePacked 39 2 false
    [(0xff7e70407710f774, .fork 35 34 47),
    (0x800c00000000, .force 12 24 (.force 8 4 (.fork 9 6 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10840c4402a05_804000000084d478 : Winning 21 0x10840c4402a05 0x804000000084d478 :=
  nodePacked 7 1 false
    [(0x7fbeb7be1b1a0102, .fork 16 21 32),
    (0x400100210000, .force 29 28 (.force 56 41 (.fork 52 37 60)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10840c4402a85_804000002084d478,
     True.intro⟩

public theorem win_10840c4402a05_804000000084d4e8 : Winning 21 0x10840c4402a05 0x804000000084d4e8 :=
  nodePacked 4 1 false
    [(0x7f3eb73f1b1a0102, .fork 21 16 55),
    (0x400000210000, .force 29 28 (.force 41 56 (.fork 42 40 62))),
    (0x8000000000, .force 55 21 (.force 41 56 (.fork 42 40 62)))]
    [29, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10840c4402a15_804000002084d4e8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10840c4402a15_80c000000084d4e8,
     True.intro⟩

public theorem win_10840c4402a05_804000002084d468 : Winning 21 0x10840c4402a05 0x804000002084d468 :=
  nodePacked 46 1 false
    [(0x7fbeb7be1b1a0102, .fork 16 21 32),
    (0x100210000, .fork 42 34 62)]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14840c4402a05_804000002084d478,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14840c4402a05_804000002084d4e8,
     True.intro⟩

public theorem win_10a001e100164_110011010100320b : Winning 21 0x10a001e100164 0x110011010100320b :=
  nodePacked 36 4 false
    [(0x10000000004490, .force 15 37 (.fork 59 11 42)),
    (0xeeeee4eee0ef8800, .force 14 10 (.fork 4 7 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_10a001e100164_110011100100320b : Winning 21 0x10a001e100164 0x110011100100320b :=
  nodePacked 32 4 false
    [(0xe6fee00ee0ef4490, .force 15 37 (.fork 59 11 42)),
    (0x80004e000008800, .force 14 10 (.force 19 22 (.force 31 23 (.force 21 16 (.fork 29 17 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10a001e102144_110011010100122b : Winning 21 0x10a001e102144 0x110011010100122b :=
  nodePacked 36 4 false
    [(0xeefce4cee0ef4890, .fork 37 15 49),
    (0x400, .force 15 37 (.fork 59 11 42)),
    (0x2002000008000, .force 10 14 (.fork 42 58 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_10a001e102144_110011100100122b : Winning 21 0x10a001e102144 0x110011100100122b :=
  nodePacked 32 4 false
    [(0xe6fee0eee0ef8090, .force 10 14 (.fork 59 11 42)),
    (0x800040000004c00, .force 15 37 (.force 19 22 (.force 31 23 (.force 21 16 (.fork 29 17 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10a011e100144_110011100100122b : Winning 21 0x10a011e100144 0x110011100100122b :=
  nodePacked 13 4 false
    [(0xe6fee0eee0ef8090, .force 10 14 (.fork 59 11 42)),
    (0x800040000004c00, .force 15 37 (.force 19 22 (.force 31 23 (.force 21 16 (.fork 29 17 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10a011e100144_110011100100320b : Winning 21 0x10a011e100144 0x110011100100320b :=
  nodePacked 5 4 false
    [(0xe6fee00ee0ef4490, .force 15 37 (.fork 59 11 42)),
    (0x80004e000008800, .force 14 10 (.force 19 22 (.force 31 23 (.force 21 16 (.fork 29 17 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10a101e100144_110011010100122b : Winning 21 0x10a101e100144 0x110011010100122b :=
  nodePacked 13 4 false
    [(0xeefce4cee0ef4890, .fork 37 15 49),
    (0x400, .force 15 37 (.fork 59 11 42)),
    (0x2002000008000, .force 10 14 (.fork 42 58 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_10a101e100144_110011010100320b : Winning 21 0x10a101e100144 0x110011010100320b :=
  nodePacked 5 4 false
    [(0x10000000004490, .force 15 37 (.fork 59 11 42)),
    (0xeeeee4eee0ef8800, .force 14 10 (.fork 4 7 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c00a1480219_80002004e270900 : Winning 21 0x10c00a1480219 0x80002004e270900 :=
  nodePacked 56 1 false
    [(0xc6e6f1af1080e4e4, .force 36 12 (.fork 52 20 60)),
    (0x3018005000101000, .force 1 2 (.force 5 13 (.force 15 10 (.fork 63 23 47))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_30404460812a4_8000208068d1b,
     True.intro⟩

public theorem win_10c3288620004_4018808d00018021 : Winning 21 0x10c3288620004 0x4018808d00018021 :=
  nodePacked 10 1 false
    [(0xbfe6504077987bd2, .force 3 18 (.fork 41 40 45)),
    (0x20000040008, .force 19 23 (.fork 25 28 29)),
    (0x10000000000, .force 3 18 (.fork 41 45 60)),
    (0x200000000000, .force 3 18 (.fork 41 40 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c81460a0084_808000e08048c09 : Winning 21 0x10c81460a0084 0x808000e08048c09 :=
  nodePacked 5 1 false
    [(0x3776f370a1b17052, .fork 22 28 62),
    (0xc000000010400000, .force 55 23 (.force 21 29 (.fork 4 6 38)))]
    [8, 9, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c81460a00a4_808000e08048d09,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c81460a00a4_808000e08048e09,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c81460a00a4_888000e08048c09,
     True.intro⟩

public theorem win_10c81460a0084_888000e08048809 : Winning 21 0x10c81460a0084 0x888000e08048809 :=
  nodePacked 63 1 false
    [(0x6776f17001917352, .force 28 22 (.fork 29 21 31)),
    (0x10000200b0600020, .force 10 58 (.force 14 6 (.force 38 50 (.fork 37 36 47))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_30404460812a4_8000208068d1b,
     True.intro⟩

public theorem win_1182480203109_8000871102008212 : Winning 21 0x1182480203109 0x8000871102008212 :=
  nodePacked 57 2 false
    [(0x6da460c86dcd4ce4, .force 51 17 (.fork 60 28 54)),
    (0xa000000020000, .force 26 16 (.force 28 60 (.force 30 29 (.fork 18 22 33)))),
    (0x1040000210000000, .force 51 17 (.force 49 50 (.fork 53 5 61)))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2027440218148_1808b04441031,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2027440218148_1088b04441031,
     True.intro⟩

public theorem win_1182480203109_8000871102108012 : Winning 21 0x1182480203109 0x8000871102108012 :=
  nodePacked 52 2 false
    [(0x6eee60ca6dcf4c04, .force 9 6 (.fork 60 28 56)),
    (0x11000000100000e0, .force 17 51 (.force 18 33 (.fork 16 19 26)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_20a7440218048_1808b04441031,
     True.intro⟩

public theorem win_1182480203109_8010871102008012 : Winning 21 0x1182480203109 0x8010871102008012 :=
  nodePacked 20 2 false
    [(0x7de460c075054ce4, .force 51 17 (.force 19 35 (.fork 23 22 27))),
    (0x20a000a08ca0000, .force 9 6 (.force 28 60 (.fork 16 24 26)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1182480303109_8010871102008212,
     True.intro⟩

public theorem win_11ce0a0002280_8000e01440809048 : Winning 21 0x11ce0a0002280 0x8000e01440809048 :=
  nodePacked 60 0 false
    [(0x2eee030b1f3f0d37, .fork 52 22 56),
    (0x110000000400000, .fork 41 35 40)]
    [14, 62] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_14840c4402a05_804000002084d4e8,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_14840c4402a05_804000002084d478,
     True.intro⟩

public theorem win_124e184021008_800a801a0000e202 : Winning 21 0x124e184021008 0x800a801a0000e202 :=
  nodePacked 5 0 false
    [(0x1, .force 16 21 (.force 18 19 (.force 22 30 (.force 6 54 (.fork 7 4 52))))),
    (0x77745b047bdc0dd4, .fork 16 0 21),
    (0x10000, .force 21 53 (.force 25 29 (.force 27 24 (.force 23 19 (.fork 55 4 7))))),
    (0x200000, .force 16 0 (.force 18 19 (.force 22 30 (.force 6 54 (.fork 7 4 52)))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_124e184021028_808a801a0000e202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_124e184021028_880a801a0000e202,
     True.intro⟩

public theorem win_124e184021008_808a801a0000e002 : Winning 21 0x124e184021008 0x808a801a0000e002 :=
  nodePacked 59 0 false
    [(0x210021, .force 9 6 (.force 10 58 (.fork 8 11 25))),
    (0x77745b047bdc0dd4, .fork 16 0 21)]
    [9] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_b204114248208_20402b203130010,
     True.intro⟩

public theorem win_124e184021008_880a801a0000e002 : Winning 21 0x124e184021008 0x880a801a0000e002 :=
  nodePacked 55 0 false
    [(0x210445, .force 7 23 (.force 22 52 (.force 30 18 (.force 28 29 (.fork 60 41 44))))),
    (0x77745b047bdc09b0, .force 9 6 (.fork 16 0 21))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_9148083401031_4020407470300100,
     True.intro⟩

public theorem win_124e184022008_808a801a0000d002 : Winning 21 0x124e184022008 0x808a801a0000d002 :=
  nodePacked 59 0 false
    [(0x400000010001, .force 29 61 (.fork 25 8 21)),
    (0x77741b045bdc0ff4, .fork 16 0 21),
    (0x20200000, .force 46 34 (.force 25 8 (.force 27 24 (.force 19 23 (.fork 16 0 18)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_124e184022008_880a801a0000d002 : Winning 21 0x124e184022008 0x880a801a0000d002 :=
  nodePacked 55 0 false
    [(0x5545b045bdc0fe5, .force 29 61 (.fork 21 4 16)),
    (0x10, .force 29 61 (.fork 21 16 25)),
    (0x10000, .force 29 61 (.fork 21 4 25)),
    (0x7220000020200000, .force 46 34 (.force 23 7 (.force 19 27 (.fork 16 0 18))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200250460920a_d020002072841 : Winning 21 0x200250460920a 0xd020002072841 :=
  nodePacked 19 2 false
    [(0x77f070da790044b4, .force 47 42 (.force 63 31 (.fork 23 20 43))),
    (0x88008d0080000100, .force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54))))),
    (0x900000, .force 42 47 (.force 46 38 (.force 53 5 (.force 61 57 (.force 62 2 (.fork 63 29 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004124601684_100200205a03b : Winning 21 0x2004124601684 0x100200205a03b :=
  nodePacked 33 6 false
    [(0xbbfcfb9cd9904940, .fork 42 58 62),
    (0x4400040000000000, .fork 6 14 54)]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004324601684_100200207a03b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004324601684_10020020da03b,
     True.intro⟩

public theorem win_2004224209388_2000722002002870 : Winning 21 0x2004224209388 0x2000722002002870 :=
  nodePacked 47 0 false
    [(0x5ffd0d9d59de4407, .fork 31 16 63),
    (0x8000000080010000, .force 48 18 (.fork 50 14 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004a02609405_d0400040e4128 : Winning 21 0x2004a02609405 0xd0400040e4128 :=
  nodePacked 16 1 false
    [(0xfff0c995f9900ad2, .force 41 44 (.fork 37 13 45)),
    (0x222000002000, .force 20 23 (.force 28 24 (.fork 60 40 44))),
    (0x100000000000, .force 37 13 (.force 36 39 (.force 52 7 (.fork 4 20 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200619c220208_d028002498021 : Winning 21 0x200619c220208 0xd028002498021 :=
  nodePacked 10 1 false
    [(0xfbf0791e619479d6, .fork 42 47 58),
    (0x400840000000000, .force 12 6 (.force 29 30 (.force 63 46 (.force 43 23 (.fork 11 8 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200701e214040_45108081183020 : Winning 21 0x200701e214040 0x45108081183020 :=
  nodePacked 62 0 false
    [(0xbfb8ab0b20868999, .force 46 30 (.force 42 34 (.fork 2 10 22))),
    (0x404, .force 17 29 (.force 1 33 (.force 61 41 (.force 63 60 (.force 46 30 (.fork 42 0 34)))))),
    (0x400040400000, .force 4 55 (.force 10 2 (.force 42 58 (.force 17 29 (.force 63 0 (.force 1 33 (.fork 61 41 60))))))),
    (0x400000000, .force 17 29 (.force 55 4 (.force 2 10 (.force 1 33 (.force 61 41 (.force 30 46 (.force 63 60 (.force 51 59 (.fork 0 3 42))))))))),
    (0x40000000000, .force 17 29 (.force 55 4 (.force 2 10 (.force 1 33 (.force 61 41 (.force 30 46 (.force 63 60 (.force 51 59 (.fork 0 3 34)))))))))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym23 (by decide +kernel) (by decide +kernel) win_b00110810d228_2408a803012442,
     transportedSparse sym23 (by decide +kernel) (by decide +kernel) win_b00110810d228_2480a803012442,
     True.intro⟩

public theorem win_2008587640020_d002048838401 : Winning 21 0x2008587640020 0xd002048838401 :=
  nodePacked 60 1 false
    [(0xa200080000000a82, .force 28 19 (.force 44 12 (.force 35 33 (.fork 41 3 38)))),
    (0x4df0f55a20105154, .force 19 28 (.force 41 3 (.force 1 61 (.fork 9 13 57)))),
    (0x8, .force 28 19 (.force 35 33 (.force 43 47 (.force 44 12 (.force 40 36 (.fork 41 38 42)))))),
    (0x10082000, .force 35 33 (.force 41 3 (.force 57 9 (.fork 61 1 53)))),
    (0x20000000000, .force 28 19 (.force 44 12 (.force 40 36 (.force 8 56 (.force 42 59 (.force 38 46 (.force 6 54 (.fork 4 7 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a801e05808_d12400e108200 : Winning 21 0x200a801e05808 0xd12400e108200 :=
  nodePacked 57 0 false
    [(0xfd60ed17f00f2577, .fork 7 52 55),
    (0x90000000000080, .fork 43 47 63)]
    [] (by decide +kernel)
    True.intro

public theorem win_20164004c9081_1019121b00010008 : Winning 21 0x20164004c9081 0x1019121b00010008 :=
  nodePacked 56 1 false
    [(0xeea4ec80eda24f26, .force 54 6 (.fork 25 13 28)),
    (0x12102040, .force 4 8 (.force 2 50 (.fork 42 46 62)))]
    [4, 54] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_9026810104a21_10101011004091d8,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_9026810104a21_10103010004091d8,
     True.intro⟩

public theorem win_20164004c90a0_1019121b00002008 : Winning 21 0x20164004c90a0 0x1019121b00002008 :=
  nodePacked 56 0 false
    [(0xeca4ec80ffa04f07, .force 16 17 (.fork 6 4 54)),
    (0x30040, .force 0 10 (.fork 8 4 24)),
    (0x100000, .force 4 6 (.fork 0 8 10)),
    (0x200000000000000, .force 54 6 (.force 8 24 (.fork 0 4 10)))]
    [4, 54] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_9026c10104a20_10141011004090d8,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_9026c10104a20_10143010004090d8,
     True.intro⟩

public theorem win_2020527048018_d0008088b1101 : Winning 21 0x2020527048018 0xd0008088b1101 :=
  nodePacked 31 1 false
    [(0xfff0fdf200306ee6, .fork 30 22 28),
    (0x50400000, .fork 11 7 56)]
    [] (by decide +kernel)
    True.intro

public theorem win_2020527048018_d0008880b1101 : Winning 21 0x2020527048018 0xd0008880b1101 :=
  nodePacked 23 1 false
    [(0xeff0fdf210306ee6, .fork 22 30 60),
    (0x1000000040400000, .fork 11 7 56)]
    [] (by decide +kernel)
    True.intro

public theorem win_2020527848010_d0008880b1101 : Winning 21 0x2020527848010 0xd0008880b1101 :=
  nodePacked 3 1 false
    [(0xeff0fdf210306ee6, .fork 22 30 60),
    (0x1000000040400000, .fork 11 7 56)]
    [] (by decide +kernel)
    True.intro

public theorem win_20205a7048010_d0008088b1101 : Winning 21 0x20205a7048010 0xd0008088b1101 :=
  nodePacked 3 1 false
    [(0xfff0fdf200306ee6, .fork 30 22 28),
    (0x50400000, .fork 11 7 56)]
    [] (by decide +kernel)
    True.intro

public theorem win_20240140291a1_2020e2202e10 : Winning 21 0x20240140291a1 0x2020e2202e10 :=
  nodePacked 61 1 false
    [(0xcffdcd9709dd404e, .fork 44 35 60),
    (0x1000100800000000, .force 51 34 (.fork 50 14 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_20240140291a1_20000020e2202e10 : Winning 21 0x20240140291a1 0x20000020e2202e10 :=
  nodePacked 45 1 false
    [(0xcffdcd9709dd404e, .fork 44 35 60),
    (0x1000100800000000, .force 51 34 (.fork 50 14 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_20240440291a1_20b2602e10 : Winning 21 0x20240440291a1 0x20b2602e10 :=
  nodePacked 19 1 false
    [(0xdff5cd9309054046, .force 35 44 (.fork 51 3 34)),
    (0x100800000008, .force 51 34 (.fork 50 14 48)),
    (0x2008000400000000, .force 45 60 (.force 14 50 (.force 44 35 (.fork 46 47 62))))]
    [20, 23, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240440a91a1_20b2702e10,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240440a91a1_20b2e02e10,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240440a91a1_2020b2602e10,
     True.intro⟩

public theorem win_20240440291a1_2020b2202e10 : Winning 21 0x20240440291a1 0x2020b2202e10 :=
  nodePacked 61 1 false
    [(0xdff0dd9b0995004e, .force 51 34 (.fork 50 14 48)),
    (0xd000400084000, .force 22 18 (.force 1 33 (.fork 3 2 60)))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym138 (by decide +kernel) (by decide +kernel) win_398420520000d_104073502040102,
     True.intro⟩

public theorem win_2027040218148_1008b04441031 : Winning 21 0x2027040218148 0x1008b04441031 :=
  nodePacked 34 1 false
    [(0x800440000000002, .force 25 13 (.force 9 57 (.fork 11 7 10))),
    (0xf7fc3100b99a4c84, .force 25 13 (.fork 42 46 59)),
    (0x2002200, .force 60 45 (.force 46 42 (.force 62 14 (.fork 61 1 63))))]
    [43, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2027440218148_1088b04441031,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2027440218148_1808b04441031,
     True.intro⟩

public theorem win_202810360c014_d007004031101 : Winning 21 0x202810360c014 0xd007004031101 :=
  nodePacked 34 1 false
    [(0x3220100010000202, .force 35 33 (.force 43 47 (.fork 42 40 62))),
    (0xcdd0ed0ae8942ce8, .force 19 28 (.force 61 1 (.fork 57 9 53)))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850360c014_d0070040b1101,
     True.intro⟩

public theorem win_202810360c104_d007004031011 : Winning 21 0x202810360c104 0xd007004031011 :=
  nodePacked 34 1 false
    [(0xb7f0f90af8002eea, .force 20 23 (.fork 42 59 62)),
    (0x4800040000840000, .force 19 28 (.force 9 57 (.fork 10 6 11)))]
    [19, 20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850360c104_d0070040b1011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850360c104_d007004131011,
     True.intro⟩

public theorem win_202810360c104_d007004111011 : Winning 21 0x202810360c104 0xd007004111011 :=
  nodePacked 52 1 false
    [(0xf6e0f00af88c2eea, .force 40 56 (.fork 42 43 59)),
    (0x100040400000000, .force 17 29 (.fork 1 33 61)),
    (0x10000000000, .force 60 3 (.fork 42 59 62)),
    (0x80000000000, .force 40 56 (.fork 42 59 62)),
    (0x800000000000000, .force 40 56 (.fork 42 43 62))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_304c881604802_800200e88b0c8,
     True.intro⟩

public theorem win_202850264c004_d0070040b1001 : Winning 21 0x202850264c004 0xd0070040b1001 :=
  nodePacked 24 1 false
    [(0x222000000000020a, .force 35 33 (.force 43 47 (.fork 42 40 62))),
    (0xddd0fd02f8902ce0, .force 61 1 (.fork 57 9 53)),
    (0x800000000, .force 3 60 (.force 57 9 (.fork 61 1 53)))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850364c004_d0070040b1011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850364c004_d0070040b1101,
     True.intro⟩

public theorem win_202850360c004_d007004031011 : Winning 21 0x202850360c004 0xd007004031011 :=
  nodePacked 8 1 false
    [(0xb7f0f90af8002eea, .force 20 23 (.fork 42 59 62)),
    (0x4800040000840000, .force 19 28 (.force 9 57 (.fork 10 6 11)))]
    [19, 20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850360c104_d0070040b1011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850360c104_d007004131011,
     True.intro⟩

public theorem win_202850360c004_d007004031101 : Winning 21 0x202850360c004 0xd007004031101 :=
  nodePacked 4 1 false
    [(0x3220100010000202, .force 35 33 (.force 43 47 (.fork 42 40 62))),
    (0xcdd0ed0ae8942ce8, .force 19 28 (.force 61 1 (.fork 57 9 53)))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850360c014_d0070040b1101,
     True.intro⟩

public theorem win_202850360c004_d0070040b1001 : Winning 21 0x202850360c004 0xd0070040b1001 :=
  nodePacked 18 1 false
    [(0x222000000000020a, .force 35 33 (.force 43 47 (.fork 42 40 62))),
    (0xddd0fd02f8902ce0, .force 61 1 (.fork 57 9 53)),
    (0x800000000, .force 3 60 (.force 57 9 (.fork 61 1 53)))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850364c004_d0070040b1011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850364c004_d0070040b1101,
     True.intro⟩

public theorem win_2046004c8d001_d008180252048 : Winning 21 0x2046004c8d001 0xd008180252048 :=
  nodePacked 33 1 false
    [(0xbbb0fb1c7b120b92, .force 2 62 (.fork 10 5 58)),
    (0x4440000000000424, .force 34 46 (.force 25 28 (.fork 8 4 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2046422318008_429408300422001 : Winning 21 0x2046422318008 0x429408300422001 :=
  nodePacked 63 1 false
    [(0x7bd43b18598c5ff6, .fork 31 26 47),
    (0x800084000000, .force 59 8 (.force 43 23 (.fork 11 7 27)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2046422318008_8029408300422001 : Winning 21 0x2046422318008 0x8029408300422001 :=
  nodePacked 58 1 false
    [(0x7354bb18598c5bf6, .fork 26 10 31),
    (0x400, .force 55 4 (.force 24 28 (.fork 26 27 31))),
    (0x80000004000000, .force 59 8 (.force 57 56 (.force 24 28 (.force 41 9 (.force 43 40 (.fork 11 7 27)))))),
    (0x800000080000000, .force 55 4 (.force 24 28 (.fork 26 10 27)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
