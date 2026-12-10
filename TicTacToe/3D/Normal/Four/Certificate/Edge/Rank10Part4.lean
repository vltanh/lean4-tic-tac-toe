module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank11

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_6000639204_100010204203b : Winning 23 0x6000639204 0x100010204203b :=
  nodePacked 33 6 false
    [(0x44000084004440, .force 7 52 (.force 20 23 (.force 45 41 (.force 60 30 (.fork 28 24 44))))),
    (0xffbaff9c79980980, .force 6 54 (.force 14 10 (.fork 26 31 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600063b004_100010204403b : Winning 23 0x600063b004 0x100010204403b :=
  nodePacked 33 6 false
    [(0x8c000040, .force 7 52 (.force 20 23 (.force 41 45 (.force 44 35 (.fork 28 24 60))))),
    (0xc000c40421000080, .force 6 54 (.force 23 20 (.force 31 26 (.force 27 19 (.fork 39 36 51))))),
    (0x3ffe3b9850980f00, .force 31 26 (.force 42 62 (.force 46 34 (.fork 63 29 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6000669204_100020201203b : Winning 23 0x6000669204 0x100020201203b :=
  nodePacked 32 6 false
    [(0xaeee7b8cfd884d40, .force 7 52 (.fork 42 47 62)),
    (0x5110841000100080, .force 6 54 (.force 14 10 (.fork 50 26 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600066b004_100020201403b : Winning 23 0x600066b004 0x100020201403b :=
  nodePacked 32 6 false
    [(0x4040840000000040, .force 7 52 (.force 30 26 (.force 36 39 (.force 44 40 (.fork 60 28 45))))),
    (0xbfbe7b9cfd980f80, .force 6 54 (.fork 42 47 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_600160240d_104100600d102 : Winning 23 0x600160240d 0x104100600d102 :=
  nodePacked 59 4 false
    [(0xe7fef88ff80f0af0, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 4 55 (.force 6 54 (.fork 7 5 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600160240d_80104100600d002 : Winning 23 0x600160240d 0x80104100600d002 :=
  nodePacked 8 4 false
    [(0xe6fefa8ff80f0af0, .force 20 23 (.fork 40 56 60)),
    (0x1100010000900000, .force 5 53 (.force 6 54 (.fork 4 7 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002308384_8000080147b : Winning 23 0x6002308384 0x8000080147b :=
  nodePacked 63 11 false
    [(0x37eff39ffd0f6800, .force 22 52 (.fork 42 59 62)),
    (0x4810040000400000, .force 31 47 (.fork 26 16 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002308384_800000000080147b : Winning 23 0x6002308384 0x800000000080147b :=
  nodePacked 43 11 false
    [(0x75ffb09fdd4f6800, .force 41 57 (.fork 42 40 59)),
    (0xa00470000000000, .force 29 17 (.force 26 48 (.force 16 31 (.fork 24 27 28))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16004c01c12_10000000401082ed,
     True.intro⟩

public theorem win_6005238180_d001082001031 : Winning 23 0x6005238180 0xd001082001031 :=
  nodePacked 49 1 false
    [(0x110230300000802, .force 20 28 (.force 18 19 (.fork 22 23 30))),
    (0xeee0cc8c78cc664c, .force 56 40 (.force 41 11 (.fork 33 1 45))),
    (0x1000100000100000, .force 52 22 (.force 1 33 (.force 41 61 (.fork 11 3 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006300384_8100080107b : Winning 23 0x6006300384 0x8100080107b :=
  nodePacked 63 10 false
    [(0x400, .force 15 48 (.force 24 27 (.fork 31 16 47))),
    (0x7ffe778e784e6800, .force 31 16 (.fork 15 47 48)),
    (0x800180018000, .force 10 11 (.fork 42 58 59)),
    (0x1000000, .force 48 15 (.force 10 11 (.fork 42 58 59))),
    (0x1000000000000, .force 24 27 (.fork 16 28 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006300384_800000100080107b : Winning 23 0x6006300384 0x800000100080107b :=
  nodePacked 43 10 false
    [(0x400, .force 15 48 (.force 24 27 (.fork 16 28 31))),
    (0xc01040000000800, .force 24 27 (.fork 16 28 31)),
    (0x73feb38fd84fe000, .force 10 11 (.fork 42 58 59)),
    (0x1000000, .force 48 15 (.force 10 11 (.fork 42 58 59))),
    (0x400000000000, .force 29 17 (.force 10 11 (.fork 42 58 59)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006c00c12_10000080401080ed,
     True.intro⟩

public theorem win_601024810d_400e4400452 : Winning 23 0x601024810d 0x400e4400452 :=
  nodePacked 58 5 false
    [(0x8023000200000020, .force 7 11 (.force 34 50 (.force 39 36 (.fork 51 17 27)))),
    (0x20080, .force 5 53 (.force 34 50 (.force 33 48 (.force 35 32 (.fork 41 44 45))))),
    (0x7bdcfb9d0b997a00, .force 48 33 (.fork 53 5 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014a31008_102018a480201 : Winning 23 0x6014a31008 0x102018a480201 :=
  nodePacked 57 1 false
    [(0xfd7efd0e6114ed66, .force 55 4 (.fork 39 7 36)),
    (0x80009000000090, .force 53 5 (.force 61 49 (.force 63 43 (.fork 60 44 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601c231008_1020182c80201 : Winning 23 0x601c231008 0x1020182c80201 :=
  nodePacked 57 1 false
    [(0xfd6efd0e6004ed66, .force 4 55 (.force 20 24 (.fork 36 39 52))),
    (0x90000001100090, .force 60 44 (.force 51 54 (.fork 39 15 36))),
    (0x9000000000, .force 5 53 (.force 14 50 (.force 15 13 (.force 4 55 (.fork 7 6 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602024810d_400d4400452 : Winning 23 0x602024810d 0x400d4400452 :=
  nodePacked 58 5 false
    [(0xfaf3f99b09917220, .force 7 11 (.force 34 50 (.fork 17 25 51))),
    (0x20080, .force 5 53 (.force 39 36 (.force 51 27 (.force 50 34 (.fork 48 33 49))))),
    (0x10c020400080800, .force 25 17 (.force 49 13 (.force 48 33 (.fork 53 5 63))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_321410c400009_8040e2602010800,
     True.intro⟩

public theorem win_602024810d_400d6400052 : Winning 23 0x602024810d 0x400d6400052 :=
  nodePacked 19 5 false
    [(0x20000000000020, .force 7 11 (.force 34 50 (.fork 17 16 51))),
    (0xfbdffb9f00937a80, .fork 5 10 53),
    (0x400000000000000, .force 10 5 (.force 7 11 (.force 34 50 (.fork 17 16 51))))]
    [10, 24, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60202c810d_400d6400452,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60202c810d_400d7400052,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60202c810d_400de400052,
     True.intro⟩

public theorem win_602cc01024_800800222c441 : Winning 23 0x602cc01024 0x800800222c441 :=
  nodePacked 34 1 false
    [(0xbff7bb1bd11d2b9a, .fork 42 46 62),
    (0x40000000000, .force 63 46 (.fork 18 30 50)),
    (0x4000400000000000, .fork 18 30 50)]
    [] (by decide +kernel)
    True.intro

public theorem win_602cc01024_800840220c441 : Winning 23 0x602cc01024 0x800840220c441 :=
  nodePacked 17 1 false
    [(0x7ff7bf1b01112b9a, .force 63 46 (.force 30 18 (.fork 31 19 28))),
    (0xd00c0000, .force 62 42 (.force 63 46 (.force 60 61 (.fork 3 41 43)))),
    (0x8000400000000000, .force 42 62 (.force 30 18 (.fork 31 19 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6051a09800_8e4b4080 : Winning 23 0x6051a09800 0x8e4b4080 :=
  nodePacked 18 0 false
    [(0xfffeff0f2010277f, .fork 36 39 48),
    (0x1009000000000, .fork 60 44 45)]
    [] (by decide +kernel)
    True.intro

public theorem win_6051a09800_8e4d4080 : Winning 23 0x6051a09800 0x8e4d4080 :=
  nodePacked 17 0 false
    [(0xfffeff0f2010277f, .fork 36 39 48),
    (0x1009000000000, .fork 60 44 45)]
    [] (by decide +kernel)
    True.intro

public theorem win_6063308008_1201004473000 : Winning 23 0x6063308008 0x1201004473000 :=
  nodePacked 19 0 false
    [(0xfe5edd8e98804706, .force 4 55 (.force 7 11 (.fork 5 6 53))),
    (0x1a00200000008f0, .force 31 28 (.force 27 23 (.fork 51 35 39)))]
    [0, 32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6063388008_1201004473001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6063388008_1201104473000,
     True.intro⟩

public theorem win_6092440441_40041004291028 : Winning 23 0x6092440441 0x40041004291028 :=
  nodePacked 35 1 false
    [(0xdd9cc9850892cb96, .force 13 49 (.force 29 30 (.force 45 61 (.fork 41 33 44)))),
    (0x2000, .force 41 44 (.force 7 52 (.force 30 29 (.force 45 33 (.force 2 14 (.force 15 60 (.force 34 50 (.force 51 17 (.force 39 27 (.fork 47 43 63)))))))))),
    (0x2222000060000000, .force 2 14 (.force 34 50 (.force 33 32 (.fork 41 44 45)))),
    (0x220000000000, .force 2 14 (.force 34 50 (.force 17 51 (.force 33 32 (.fork 49 1 13))))),
    (0x100000000000, .force 2 14 (.force 7 52 (.force 13 49 (.force 29 30 (.force 34 50 (.force 45 61 (.fork 33 32 41)))))))]
    [24, 33, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6194220228_2002800a498041,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6194220228_20028402498041,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6194220228_28028002498041,
     True.intro⟩

public theorem win_6092440601_4100429b008 : Winning 23 0x6092440601 0x4100429b008 :=
  nodePacked 14 1 false
    [(0xffa6fb8768820922, .force 7 52 (.fork 6 2 54)),
    (0x500000001000d4, .force 11 8 (.force 30 29 (.force 41 57 (.force 45 33 (.force 46 62 (.fork 44 35 47))))))]
    [24, 35, 48, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092444601_4100529b008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092444601_4180429b008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092444601_104100429b008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092444601_804100429b008,
     True.intro⟩

public theorem win_6092440601_41005291048 : Winning 23 0x6092440601 0x41005291048 :=
  nodePacked 48 1 false
    [(0x8022, .force 29 30 (.force 41 57 (.force 45 33 (.fork 13 49 61)))),
    (0xfff4fb8768924994, .force 13 49 (.fork 5 1 15)),
    (0x2000000002000, .force 15 5 (.force 41 57 (.force 45 33 (.fork 30 29 60))))]
    [35, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006092440601_41805291048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006092440601_8041005291048,
     True.intro⟩

public theorem win_6092440601_41005299008 : Winning 23 0x6092440601 0x41005299008 :=
  nodePacked 48 1 false
    [(0xddd4d98508924176, .force 13 49 (.force 29 30 (.force 45 61 (.fork 41 33 57)))),
    (0x22000000000080, .force 11 8 (.force 6 54 (.force 14 2 (.force 30 29 (.force 41 57 (.force 45 33 (.force 46 62 (.fork 44 35 47)))))))),
    (0x2200220260000800, .force 7 52 (.force 6 54 (.force 13 49 (.fork 5 1 4))))]
    [13, 35, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006092440601_4100529b008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006092440601_41805299008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006092440601_8041005299008,
     True.intro⟩

public theorem win_6092440601_41804291048 : Winning 23 0x6092440601 0x41804291048 :=
  nodePacked 51 1 false
    [(0xfff0fb836890c9b2, .force 34 17 (.force 50 2 (.fork 49 13 48))),
    (0x6000400022004, .force 15 5 (.force 30 29 (.force 41 57 (.fork 45 33 60))))]
    [24, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1006094220608_2810a498021,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1006094220608_8028102498021,
     True.intro⟩

public theorem win_6092440601_41804299008 : Winning 23 0x6092440601 0x41804299008 :=
  nodePacked 51 1 false
    [(0xedb4f98768924136, .force 13 49 (.force 54 6 (.fork 57 41 60))),
    (0x1240020000000840, .force 7 52 (.force 34 17 (.force 50 2 (.fork 49 13 48)))),
    (0x2000000000080, .force 11 8 (.force 54 6 (.fork 57 41 60)))]
    [13, 24, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1006094220608_2810249d001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1006094220608_2810a499001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1006094220608_8028102499001,
     True.intro⟩

public theorem win_6092440601_1041004291048 : Winning 23 0x6092440601 0x1041004291048 :=
  nodePacked 24 1 false
    [(0x4000000008022, .force 29 30 (.force 41 57 (.force 45 33 (.fork 13 49 61)))),
    (0xfff0fb8768924994, .force 13 49 (.fork 5 1 15)),
    (0x2000000002000, .force 30 29 (.force 41 57 (.force 45 33 (.fork 15 5 60))))]
    [35, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6093440601_1041804291048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6093440601_9041004291048,
     True.intro⟩

public theorem win_6092440601_1041004299008 : Winning 23 0x6092440601 0x1041004299008 :=
  nodePacked 24 1 false
    [(0x11f40000001000f2, .force 11 8 (.force 41 57 (.force 45 33 (.force 29 30 (.fork 13 49 61))))),
    (0xee00fb8768824104, .force 13 49 (.force 6 54 (.force 7 52 (.fork 5 1 4)))),
    (0x2000000000800, .force 7 52 (.force 6 54 (.force 4 5 (.force 14 2 (.force 41 57 (.force 30 29 (.force 46 62 (.force 45 33 (.fork 44 35 47)))))))))]
    [13, 35, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6093440601_104100429b008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6093440601_1041804299008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6093440601_9041004299008,
     True.intro⟩

public theorem win_6092440601_8041004291048 : Winning 23 0x6092440601 0x8041004291048 :=
  nodePacked 35 1 false
    [(0xfdf6e9876892e9b6, .fork 41 44 57),
    (0x200120000000000, .force 13 49 (.fork 5 1 15))]
    [24, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6194220608_102800a498021,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6194220608_9028002498021,
     True.intro⟩

public theorem win_6092440601_8041004299008 : Winning 23 0x6092440601 0x8041004299008 :=
  nodePacked 35 1 false
    [(0xfdf6e907609200f6, .force 11 8 (.fork 41 44 57)),
    (0x120000004100, .force 13 49 (.force 7 52 (.force 6 54 (.fork 5 1 4)))),
    (0x200000000000800, .force 7 52 (.force 13 49 (.force 5 1 (.fork 6 4 54))))]
    [13, 24, 27, 39, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6194220608_102800249d001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6194220608_102800a499001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6194220608_1028003499001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6194220608_1029002499001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6194220608_9028002499001,
     True.intro⟩

public theorem win_6093440401_1041004291048 : Winning 23 0x6093440401 0x1041004291048 :=
  nodePacked 9 1 false
    [(0x4000000008022, .force 29 30 (.force 41 57 (.force 45 33 (.fork 13 49 61)))),
    (0xfff0fb8768924994, .force 13 49 (.fork 5 1 15)),
    (0x2000000002000, .force 30 29 (.force 41 57 (.force 45 33 (.fork 15 5 60))))]
    [35, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6093440601_1041804291048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6093440601_9041004291048,
     True.intro⟩

public theorem win_6093440401_1041004299008 : Winning 23 0x6093440401 0x1041004299008 :=
  nodePacked 9 1 false
    [(0x11f40000001000f2, .force 11 8 (.force 41 57 (.force 45 33 (.force 29 30 (.fork 13 49 61))))),
    (0xee00fb8768824104, .force 13 49 (.force 6 54 (.force 7 52 (.fork 5 1 4)))),
    (0x2000000000800, .force 7 52 (.force 6 54 (.force 4 5 (.force 14 2 (.force 41 57 (.force 30 29 (.force 46 62 (.force 45 33 (.fork 44 35 47)))))))))]
    [13, 35, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6093440601_104100429b008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6093440601_1041804299008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6093440601_9041004299008,
     True.intro⟩

public theorem win_6093440401_1041804291008 : Winning 23 0x6093440401 0x1041804291008 :=
  nodePacked 51 1 false
    [(0xffb2fb836890abb2, .force 6 54 (.force 34 17 (.fork 2 14 50))),
    (0x44000400024004, .force 7 52 (.force 15 5 (.force 39 27 (.force 55 23 (.fork 63 47 59)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100609c220208_8028102498021,
     True.intro⟩

public theorem win_6093440401_9041004291008 : Winning 23 0x6093440401 0x9041004291008 :=
  nodePacked 35 1 false
    [(0xec00fb8768826b06, .force 6 54 (.force 7 52 (.fork 5 4 15))),
    (0x13f00000001080b0, .force 29 30 (.force 41 44 (.force 45 33 (.fork 13 49 61)))),
    (0x4000000000000, .force 49 13 (.force 7 52 (.force 6 54 (.fork 5 4 15))))]
    [6, 49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_619c220208_9028002498021,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_619c220208_d028002498001,
     True.intro⟩

public theorem win_610026d002_1000202012079 : Winning 23 0x610026d002 0x1000202012079 :=
  nodePacked 7 2 false
    [(0xffe0ff9cb9980f04, .force 26 50 (.fork 22 30 52)),
    (0x1e000044400000, .force 36 39 (.force 44 40 (.fork 41 35 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_610026d002_10002020120b9 : Winning 23 0x610026d002 0x10002020120b9 :=
  nodePacked 6 2 false
    [(0x4000404000404, .force 36 39 (.force 41 61 (.fork 44 35 40))),
    (0xfffaff98f9d80b00, .force 2 10 (.fork 50 26 34))]
    [] (by decide +kernel)
    True.intro

public theorem win_6100629204_100000205203b : Winning 23 0x6100629204 0x100000205203b :=
  nodePacked 33 6 false
    [(0x4040840000000040, .force 7 52 (.force 35 34 (.fork 41 44 45))),
    (0xbfbe7b9cfd984d80, .force 6 54 (.fork 42 47 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_6100629204_100020201203b : Winning 23 0x6100629204 0x100020201203b :=
  nodePacked 18 6 false
    [(0xaeee7b8cfd884d40, .force 7 52 (.fork 42 47 62)),
    (0x5110841000100080, .force 6 54 (.force 14 10 (.fork 50 26 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_610062b004_100000205403b : Winning 23 0x610062b004 0x100000205403b :=
  nodePacked 33 6 false
    [(0xaeee7b8cfd880f40, .force 7 52 (.fork 42 47 62)),
    (0x5110841000100080, .force 6 54 (.force 35 34 (.fork 41 44 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_610062b004_100020201403b : Winning 23 0x610062b004 0x100020201403b :=
  nodePacked 18 6 false
    [(0x4040840000000040, .force 7 52 (.force 30 26 (.force 36 39 (.force 44 40 (.fork 60 28 45))))),
    (0xbfbe7b9cfd980f80, .force 6 54 (.fork 42 47 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_61024c8220_9808a10200048 : Winning 23 0x61024c8220 0x9808a10200048 :=
  nodePacked 43 0 false
    [(0xfff07714ed935d95, .fork 13 1 49),
    (0x2002, .force 41 57 (.force 26 30 (.force 42 40 (.fork 10 0 58)))),
    (0x4000000000000, .force 49 13 (.force 10 0 (.force 8 11 (.force 42 59 (.fork 26 30 58)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16804231440_d101580400021,
     True.intro⟩

public theorem win_61024c8220_b008a10200048 : Winning 23 0x61024c8220 0xb008a10200048 :=
  nodePacked 50 0 false
    [(0x4000040400020005, .force 1 13 (.fork 26 14 30)),
    (0x2, .force 17 16 (.fork 26 14 30)),
    (0xbff07310ed917d90, .force 2 34 (.fork 42 47 62)),
    (0x80000000000, .force 47 42 (.fork 26 14 30))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1004406242830_18000000142d501,
     True.intro⟩

public theorem win_6104729000_1011200042810011 : Winning 23 0x6104729000 0x1011200042810011 :=
  nodePacked 56 1 false
    [(0xeeeadf9eb90c0fee, .fork 14 13 50),
    (0x4000000006000, .force 41 11 (.force 44 35 (.fork 36 39 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6105628100_1010042115011 : Winning 23 0x6105628100 0x1010042115011 :=
  nodePacked 60 1 false
    [(0xadeeb08eb88c2466, .force 3 41 (.fork 7 11 52)),
    (0xe0000000a08, .force 39 36 (.force 52 7 (.force 51 27 (.fork 54 6 57)))),
    (0x210000000000080, .force 36 39 (.force 41 3 (.force 1 61 (.fork 33 45 49)))),
    (0x1000000000, .force 52 7 (.force 41 3 (.force 1 61 (.fork 33 45 49))))]
    [46, 62] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1044806c21002_80102012c010d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1044806c21002_1080002012c010d,
     True.intro⟩

public theorem win_6105628100_1400042115011 : Winning 23 0x6105628100 0x1400042115011 :=
  nodePacked 62 1 false
    [(0x2efeae0e988c2eee, .force 36 39 (.fork 40 44 56)),
    (0x100109000000000, .force 52 7 (.fork 42 2 47)),
    (0x1000000000000000, .force 40 56 (.force 52 7 (.fork 36 39 44)))]
    [29, 40, 63] (by decide +kernel)
    ⟨transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_1062826004030_70022b301,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_1062826004030_70020b341,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_1062826004030_800070020b301,
     True.intro⟩

public theorem win_6105628100_101400042015011 : Winning 23 0x6105628100 0x101400042015011 :=
  nodePacked 62 1 false
    [(0x3eee3b9e989c2e0a, .force 52 7 (.fork 42 2 47)),
    (0x400000000e4, .force 36 39 (.force 44 40 (.force 41 35 (.force 1 61 (.fork 33 45 49))))),
    (0x800000000000, .force 54 6 (.force 58 50 (.fork 42 2 10)))]
    [29, 52, 63] (by decide +kernel)
    ⟨transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_1062826004030_70022b181,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_1062826004030_70020b981,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_1062826004030_800070020b181,
     True.intro⟩

public theorem win_6105628100_111000042015011 : Winning 23 0x6105628100 0x111000042015011 :=
  nodePacked 60 1 false
    [(0xaeeeac06b89c2ee6, .force 36 39 (.force 44 40 (.fork 41 3 35))),
    (0x130800000008, .force 20 23 (.force 39 36 (.force 51 27 (.fork 54 6 57)))),
    (0x9000000000, .force 20 23 (.force 41 3 (.force 33 45 (.fork 1 49 61))))]
    [46, 62] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1044806c21002_e01000128010d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1044806c21002_10e00000128010d,
     True.intro⟩

public theorem win_6105628100_4001000042115011 : Winning 23 0x6105628100 0x4001000042115011 :=
  nodePacked 46 1 false
    [(0xaefeae0eb88c2eee, .force 36 39 (.fork 40 44 56)),
    (0x100109000000000, .force 52 7 (.fork 42 34 47)),
    (0x1000000000000000, .force 40 56 (.force 52 7 (.fork 36 39 44)))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_54806c21002_1080002012c010d,
     True.intro⟩

public theorem win_6105628100_4101000042015011 : Winning 23 0x6105628100 0x4101000042015011 :=
  nodePacked 46 1 false
    [(0xaeee3b9ab89c2eee, .fork 42 34 47),
    (0x40400000000, .force 36 39 (.force 44 40 (.force 45 47 (.fork 41 33 35)))),
    (0x1000800000000000, .force 52 7 (.force 36 39 (.force 34 42 (.force 35 33 (.fork 44 40 41)))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_54806c21002_10e00000128010d,
     True.intro⟩

public theorem win_6114a21008_102008a490201 : Winning 23 0x6114a21008 0x102008a490201 :=
  nodePacked 57 1 false
    [(0xfd7efd0e6114ed66, .force 39 36 (.fork 55 4 7)),
    (0x80009000000090, .force 42 47 (.force 46 34 (.fork 63 29 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_611c221008_1020082c90201 : Winning 23 0x611c221008 0x1020082c90201 :=
  nodePacked 57 1 false
    [(0xed7eec0e6114ed76, .force 36 39 (.fork 44 40 60)),
    (0x1080110000000080, .force 39 36 (.force 14 50 (.fork 15 13 51))),
    (0x9000000000, .force 55 4 (.force 60 44 (.force 54 51 (.fork 53 5 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6194220208_1028002498021 : Winning 23 0x6194220208 0x1028002498021 :=
  nodePacked 10 1 false
    [(0xfbf6791e619479d6, .fork 42 47 58),
    (0x400840000000000, .force 14 50 (.fork 6 2 12))]
    [27, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6194220608_102800a498021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6194220608_9028002498021,
     True.intro⟩

public theorem win_6194220208_102800a498001 : Winning 23 0x6194220208 0x102800a498001 :=
  nodePacked 51 1 false
    [(0x7b06fd1e61146d06, .force 5 53 (.force 4 55 (.fork 6 7 12))),
    (0x84f00000008010d0, .force 14 50 (.force 30 29 (.force 42 47 (.fork 46 34 62))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1006892440401_8041005291048,
     True.intro⟩

public theorem win_6194220208_9028002498001 : Winning 23 0x6194220208 0x9028002498001 :=
  nodePacked 27 1 false
    [(0x7300fd1e61146d06, .force 5 53 (.force 4 55 (.fork 6 7 12))),
    (0x8cf00000008010d0, .force 30 29 (.force 42 47 (.force 46 34 (.fork 14 50 62)))),
    (0x2000000000000, .force 50 14 (.force 4 55 (.force 5 53 (.fork 6 7 12))))]
    [5, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_619c220208_9028002498021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_619c220208_d028002498001,
     True.intro⟩

public theorem win_6200629204_100000205203b : Winning 23 0x6200629204 0x100000205203b :=
  nodePacked 32 6 false
    [(0x4040840000000040, .force 7 52 (.force 35 34 (.fork 41 44 45))),
    (0xbfbe7b9cfd984d80, .force 6 54 (.fork 42 47 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_6200629204_100010204203b : Winning 23 0x6200629204 0x100010204203b :=
  nodePacked 16 6 false
    [(0x44000084004440, .force 7 52 (.force 20 23 (.force 45 41 (.force 60 30 (.fork 28 24 44))))),
    (0xffbaff9c79980980, .force 6 54 (.force 14 10 (.fork 26 31 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_620062b004_100000205403b : Winning 23 0x620062b004 0x100000205403b :=
  nodePacked 32 6 false
    [(0xaeee7b8cfd880f40, .force 7 52 (.fork 42 47 62)),
    (0x5110841000100080, .force 6 54 (.force 35 34 (.fork 41 44 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_620062b004_100010204403b : Winning 23 0x620062b004 0x100010204403b :=
  nodePacked 16 6 false
    [(0x8c000040, .force 7 52 (.force 20 23 (.force 41 45 (.force 44 35 (.fork 28 24 60))))),
    (0xc000c40421000080, .force 6 54 (.force 23 20 (.force 31 26 (.force 27 19 (.fork 39 36 51))))),
    (0x3ffe3b9850980f00, .force 31 26 (.force 42 62 (.force 46 34 (.fork 63 29 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6225c00220_8021481000041048 : Winning 23 0x6225c00220 0x8021481000041048 :=
  nodePacked 58 0 false
    [(0x2000220000002007, .force 21 20 (.fork 25 17 27)),
    (0x5bde958dda3bcd90, .force 13 1 (.fork 45 41 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_6225c00600_8401481000041048 : Winning 23 0x6225c00600 0x8401481000041048 :=
  nodePacked 53 0 false
    [(0x7bdeb78dda0be997, .fork 21 5 20),
    (0x300020, .force 25 27 (.fork 41 45 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_6243308040_1001004443228 : Winning 23 0x6243308040 0x1001004443228 :=
  nodePacked 1 0 false
    [(0xdffedd8db88b4d95, .fork 41 45 61),
    (0x20000000000, .force 60 45 (.fork 17 29 49)),
    (0x2000200000000000, .fork 17 29 49)]
    [] (by decide +kernel)
    True.intro

public theorem win_6302488220_9808810240048 : Winning 23 0x6302488220 0x9808810240048 :=
  nodePacked 43 0 false
    [(0xfff07714ed935d95, .fork 13 1 49),
    (0x2002, .fork 41 45 57),
    (0x4000000000000, .force 49 13 (.fork 41 45 57))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16c04211440_d101180420021,
     True.intro⟩

public theorem win_6302488220_b008810240048 : Winning 23 0x6302488220 0xb008810240048 :=
  nodePacked 50 0 false
    [(0xfdf05514ed937d97, .fork 41 45 57),
    (0x2002a0000000000, .force 47 42 (.force 14 26 (.fork 13 1 12)))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1004406242c10_18000000142d121,
     True.intro⟩

end TicTacToe.Qubic
