module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank12

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1027802209800_408148205004208 : Winning 22 0x1027802209800 0x408148205004208 :=
  nodePacked 10 0 false
    [(0x20000000000021, .force 4 55 (.force 13 49 (.force 52 20 (.force 60 56 (.force 45 30 (.fork 29 17 61)))))),
    (0xfbd6e905f8df21d6, .fork 5 0 53)]
    [] (by decide +kernel)
    True.intro

public theorem win_1027802209800_40a148205000208 : Winning 22 0x1027802209800 0x40a148205000208 :=
  nodePacked 10 0 false
    [(0x20021, .force 1 61 (.force 4 55 (.force 14 13 (.force 6 2 (.force 20 52 (.fork 22 23 54)))))),
    (0x20000000000002, .force 17 29 (.force 4 55 (.fork 0 5 8))),
    (0xfbd4e905f8dd61d4, .fork 5 0 53)]
    [] (by decide +kernel)
    True.intro

public theorem win_1028086804940_8100880801089208 : Winning 22 0x1028086804940 0x8100880801089208 :=
  nodePacked 51 0 false
    [(0x7ef03537587724b7, .fork 50 38 49),
    (0x6004000000000, .force 42 59 (.fork 10 2 58))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym188 (by decide +kernel) (by decide +kernel) win_9020492844048_84004a0d710000,
     transportedSparse sym188 (by decide +kernel) (by decide +kernel) win_9020492844048_4004a0d710010,
     True.intro⟩

public theorem win_1028086804940_8100880821009208 : Winning 22 0x1028086804940 0x8100880821009208 :=
  nodePacked 46 0 false
    [(0x76f23133587724b7, .force 38 50 (.fork 42 34 59)),
    (0x80c044400000000, .force 19 27 (.force 21 16 (.fork 22 20 28)))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12840a4404a04_8004d00010849048,
     True.intro⟩

public theorem win_1028086804940_8100c80801009208 : Winning 22 0x1028086804940 0x8100c80801009208 :=
  nodePacked 29 0 false
    [(0x7ef60577585424b7, .fork 21 16 17),
    (0x8000000230000, .force 19 27 (.fork 28 22 30))]
    [19, 44, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10280a6804940_8100c80801089208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10280a6804940_8100d80801009208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10280a6804940_8100e80801009208,
     True.intro⟩

public theorem win_1028a02242801_10a0000088b800a : Winning 22 0x1028a02242801 0x10a0000088b800a :=
  nodePacked 31 2 false
    [(0x7ef47075755057f4, .force 43 47 (.fork 42 40 63)),
    (0x890000000000, .force 63 42 (.force 38 44 (.fork 37 36 45))),
    (0x8000040000000000, .force 43 47 (.force 38 44 (.fork 37 36 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1028a02242801_10a0000880b800a : Winning 22 0x1028a02242801 0x10a0000880b800a :=
  nodePacked 23 2 false
    [(0xfe74653575505764, .force 47 43 (.force 38 44 (.fork 55 4 7))),
    (0x80984000000090, .force 63 42 (.force 37 45 (.fork 53 5 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_102a880001d01_80d0008888218 : Winning 22 0x102a880001d01 0x80d0008888218 :=
  nodePacked 63 1 false
    [(0x7ff6e007777760e6, .fork 38 36 44),
    (0x105000000000, .force 26 56 (.fork 16 21 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_102c481420009_100800004e258002 : Winning 22 0x102c481420009 0x100800004e258002 :=
  nodePacked 45 2 false
    [(0xedb6dd0b30986ff4, .fork 36 12 37),
    (0x200003000001000, .force 54 6 (.force 44 35 (.fork 46 42 47)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_122c481420009_104800004e258002,
     True.intro⟩

public theorem win_102c481420009_100820000e258002 : Winning 22 0x102c481420009 0x100820000e258002 :=
  nodePacked 30 2 false
    [(0xedb6dd0b30986ff4, .fork 36 12 37),
    (0x200003000001000, .force 54 6 (.force 42 46 (.force 43 40 (.fork 35 44 47))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102c4c1420009_104820000e258002,
     True.intro⟩

public theorem win_102c481420009_104800000e258002 : Winning 22 0x102c481420009 0x104800000e258002 :=
  nodePacked 57 2 false
    [(0xedb6dd0b30986ff4, .fork 36 12 37),
    (0x3000001000, .force 42 46 (.force 43 40 (.fork 35 44 47)))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2060420509428_1208012002222281,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2060420509428_1048012002222281,
     True.intro⟩

public theorem win_1038016280090_1010007001510041 : Winning 22 0x1038016280090 0x1010007001510041 :=
  nodePacked 54 1 false
    [(0xef2efc0f0004ff2e, .force 23 55 (.force 31 27 (.fork 29 17 30))),
    (0x800000e8820000, .force 9 57 (.force 42 43 (.force 8 59 (.fork 11 10 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040016804069_400171b014 : Winning 22 0x1040016804069 0x400171b014 :=
  nodePacked 55 1 false
    [(0x7766f3afe80e0e82, .force 63 43 (.fork 59 8 51)),
    (0x808000000000100, .force 58 10 (.fork 63 43 53)),
    (0x80000000000, .force 58 10 (.force 59 8 (.fork 63 51 53))),
    (0x8000000000000000, .force 39 7 (.force 18 33 (.force 58 10 (.force 59 8 (.force 56 57 (.force 52 60 (.force 54 53 (.force 11 41 (.force 27 43 (.force 31 19 (.force 62 50 (.fork 30 29 46))))))))))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_10480844a1281_80800002a248d08,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_10480844a1281_808002a248d08,
     True.intro⟩

public theorem win_10404c4581020_1008000018878401 : Winning 22 0x10404c4581020 0x1008000018878401 :=
  nodePacked 39 1 false
    [(0xadb6bb3b23202bda, .force 46 38 (.fork 62 2 14)),
    (0x4000400000004004, .force 36 24 (.force 37 38 (.fork 52 4 7))),
    (0x4000000000, .force 36 24 (.force 52 4 (.force 37 7 (.force 32 47 (.force 33 35 (.force 40 44 (.fork 41 43 45)))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10484c4581020_1048000018878401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10484c4581020_1208000018878401,
     True.intro⟩

public theorem win_10404c4581020_1008008010878401 : Winning 22 0x10404c4581020 0x1008008010878401 :=
  nodePacked 27 1 false
    [(0xed36fb6b20206b5e, .fork 24 25 36),
    (0x1003000000, .force 62 2 (.fork 46 14 38))]
    [7, 54, 55, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10404cc581020_1008008010878481,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10404cc581020_1048008010878401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10404cc581020_1088008010878401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10404cc581020_1208008010878401,
     True.intro⟩

public theorem win_10404c4581020_1048000010878401 : Winning 22 0x10404c4581020 0x1048000010878401 :=
  nodePacked 57 1 false
    [(0xadb6bb3b23202bda, .force 46 38 (.fork 62 2 14)),
    (0x4000004000004004, .force 36 24 (.force 52 4 (.force 37 7 (.force 32 47 (.force 40 44 (.force 33 35 (.fork 41 43 45))))))),
    (0x400000000000, .force 36 24 (.force 52 4 (.force 37 7 (.force 32 47 (.force 44 40 (.force 35 33 (.fork 38 39 41)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym85 (by decide +kernel) (by decide +kernel) win_380401020068d_42102482962,
     transportedSparse sym85 (by decide +kernel) (by decide +kernel) win_380401020068d_800042102482862,
     True.intro⟩

public theorem win_10404c4581020_1208000010878401 : Winning 22 0x10404c4581020 0x1208000010878401 :=
  nodePacked 54 1 false
    [(0xedb6bb3b23206b9e, .fork 38 6 46),
    (0x404000000040, .force 36 24 (.force 52 4 (.force 37 7 (.fork 53 21 55))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_2024101109185_4010053012412010,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_2024101109185_4010053002492010,
     True.intro⟩

public theorem win_104208e804208_820000002168b800 : Winning 22 0x104208e804208 0x820000002168b800 :=
  nodePacked 46 0 false
    [(0x5dfa9b9b501705f7, .fork 38 34 50),
    (0x4004400000000, .force 47 32 (.force 33 18 (.fork 45 41 44)))]
    [45, 61] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_10c20a6004448_8400e14000409804,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_10c20a6004448_8400d14000409804,
     True.intro⟩

public theorem win_104208e804208_820040000168b800 : Winning 22 0x104208e804208 0x820040000168b800 :=
  nodePacked 29 0 false
    [(0x70babb99501301b3, .force 10 58 (.force 2 6 (.force 18 33 (.fork 50 34 38)))),
    (0x4, .force 8 59 (.force 32 47 (.force 33 18 (.force 34 35 (.force 50 38 (.force 51 49 (.fork 0 16 17))))))),
    (0x400000000000440, .force 18 33 (.force 32 47 (.force 0 16 (.force 2 1 (.fork 50 34 38))))),
    (0x40000, .force 10 58 (.force 2 6 (.force 0 1 (.fork 32 16 47)))),
    (0x944004600000000, .force 32 47 (.force 0 16 (.force 2 1 (.fork 10 6 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10424a8401404_4008000117230001 : Winning 22 0x10424a8401404 0x4008000117230001 :=
  nodePacked 20 1 false
    [(0x3ff6bb9a4080ebfa, .fork 46 38 63),
    (0x4000040000, .force 19 23 (.force 14 6 (.force 15 13 (.fork 63 46 47)))),
    (0x8000400000080000, .force 18 50 (.force 3 33 (.fork 6 9 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044028208249_8000421007001c02 : Winning 22 0x1044028208249 0x8000421007001c02 :=
  nodePacked 56 2 false
    [(0x6eaeb8afd00f61b4, .force 22 54 (.force 20 23 (.fork 60 40 52))),
    (0x1050010000d00000, .force 51 39 (.force 17 34 (.force 18 33 (.fork 19 16 35))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044083841021_8001054710410 : Winning 22 0x1044083841021 0x8001054710410 :=
  nodePacked 52 1 false
    [(0x6666faaf280aeace, .force 8 59 (.fork 56 40 60)),
    (0x9980010000000100, .force 3 33 (.force 1 2 (.fork 9 6 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044092841021_8001045710410 : Winning 22 0x1044092841021 0x8001045710410 :=
  nodePacked 52 1 false
    [(0xeee6ebaf280aebce, .fork 60 44 56),
    (0x1100100000000000, .force 46 34 (.force 63 29 (.fork 3 33 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044092841021_18000045710410 : Winning 22 0x1044092841021 0x18000045710410 :=
  nodePacked 36 1 false
    [(0x2000062ce, .force 37 39 (.force 32 47 (.fork 44 40 60))),
    (0xffe6fb8d280a8900, .force 3 33 (.force 1 2 (.fork 9 6 13)))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1045092841021_18002045710410,
     True.intro⟩

public theorem win_10440c2021029_80008047d0410 : Winning 22 0x10440c2021029 0x80008047d0410 :=
  nodePacked 23 1 false
    [(0x20006246, .force 63 43 (.force 47 15 (.force 37 32 (.fork 36 24 39)))),
    (0xffe6fba709008980, .force 28 29 (.force 9 6 (.fork 1 2 13))),
    (0x10000000000000, .force 36 24 (.force 28 29 (.force 9 6 (.fork 1 2 13))))]
    [28, 36] (by decide +kernel)
    ⟨moveForcesPacked 24 36 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c3821029_80018147d0410),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c2821029_80018047d0410,
     True.intro⟩

public theorem win_10440c2021029_8000804ed0410 : Winning 22 0x10440c2021029 0x8000804ed0410 :=
  nodePacked 20 1 false
    [(0x7ff6bbb30900ebc6, .force 29 28 (.fork 46 34 63)),
    (0x8000400430000000, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_10440c2121021_8000004ed0418 : Winning 22 0x10440c2121021 0x8000004ed0418 :=
  nodePacked 35 1 false
    [(0x6ff6e2b70900ebc6, .force 60 40 (.fork 28 29 44)),
    (0x100030000000, .force 8 59 (.force 24 36 (.fork 40 56 60))),
    (0x1000010000000000, .force 41 44 (.force 29 28 (.fork 46 34 63)))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10448c2121021_8080004ed0418,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10448c2121021_8008000004ed0418,
     True.intro⟩

public theorem win_10440c2121021_8000804ed0410 : Winning 22 0x10440c2121021 0x8000804ed0410 :=
  nodePacked 3 1 false
    [(0x7ff6bbb30900ebc6, .force 29 28 (.fork 46 34 63)),
    (0x8000400430000000, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_10440c2821021_80000047d0418 : Winning 22 0x10440c2821021 0x80000047d0418 :=
  nodePacked 35 1 false
    [(0xefe6e9a70900ebc6, .force 28 29 (.fork 44 41 60)),
    (0x1000000020000000, .force 41 44 (.force 43 40 (.force 39 47 (.fork 36 24 37)))),
    (0x10100000000000, .force 36 24 (.force 28 29 (.force 34 46 (.force 32 33 (.fork 37 39 47)))))]
    [28, 36, 41] (by decide +kernel)
    ⟨moveForcesPacked 24 36 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10448c3821021_80010147d0418),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10448c2821021_80010047d0418,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10448c2821021_80200047d0418,
     True.intro⟩

public theorem win_10440c2821021_80008047d0410 : Winning 22 0x10440c2821021 0x80008047d0410 :=
  nodePacked 3 1 false
    [(0x20006246, .force 63 43 (.force 47 15 (.force 37 32 (.fork 36 24 39)))),
    (0xffe6fba709008980, .force 28 29 (.force 9 6 (.fork 1 2 13))),
    (0x10000000000000, .force 36 24 (.force 28 29 (.force 9 6 (.fork 1 2 13))))]
    [28, 36] (by decide +kernel)
    ⟨moveForcesPacked 24 36 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c3821029_80018147d0410),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c2821029_80018047d0410,
     True.intro⟩

public theorem win_10440c2821021_80010047d0410 : Winning 22 0x10440c2821021 0x80010047d0410 :=
  nodePacked 52 1 false
    [(0xeee6eba70900ebc6, .force 28 29 (.fork 60 44 56)),
    (0x1100100020000000, .force 46 34 (.force 14 62 (.force 13 15 (.force 1 9 (.fork 49 33 37)))))]
    [3, 28, 35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_30600a8500029_1000000217231402,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_30600a8500029_10000002172b0402,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_30600a8500029_1000100217230402,
     True.intro⟩

public theorem win_10440c3801021_8001014750410 : Winning 22 0x10440c3801021 0x8001014750410 :=
  nodePacked 52 1 false
    [(0xe4a6f8af2800eac6, .force 56 60 (.fork 8 40 59)),
    (0x1b40030000020108, .force 19 27 (.force 46 34 (.force 14 62 (.force 15 13 (.fork 63 29 47)))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_30600a8440029_10000002172b0402,
     True.intro⟩

public theorem win_104480c88a008_e08a082400880 : Winning 22 0x104480c88a008 0xe08a082400880 :=
  nodePacked 52 0 false
    [(0xffe0b31071335777, .force 33 18 (.fork 34 32 46)),
    (0x400700040000, .force 12 14 (.force 60 56 (.fork 44 28 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_104480c88a008_1e08a082400800 : Winning 22 0x104480c88a008 0x1e08a082400800 :=
  nodePacked 7 0 false
    [(0xffe0b31071335777, .force 33 18 (.fork 34 32 46)),
    (0x400700040000, .force 12 14 (.force 9 6 (.force 10 58 (.fork 5 0 1))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10448c2021021_80000047d0418 : Winning 22 0x10448c2021021 0x80000047d0418 :=
  nodePacked 23 1 false
    [(0xefe6e9a70900ebc6, .force 28 29 (.fork 44 41 60)),
    (0x1000000020000000, .force 41 44 (.force 43 40 (.force 39 47 (.fork 36 24 37)))),
    (0x10100000000000, .force 36 24 (.force 28 29 (.force 34 46 (.force 32 33 (.fork 37 39 47)))))]
    [28, 36, 41] (by decide +kernel)
    ⟨moveForcesPacked 24 36 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10448c3821021_80010147d0418),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10448c2821021_80010047d0418,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10448c2821021_80200047d0418,
     True.intro⟩

public theorem win_10448c2021021_8000004ed0418 : Winning 22 0x10448c2021021 0x8000004ed0418 :=
  nodePacked 20 1 false
    [(0x6ff6e2b70900ebc6, .force 60 40 (.fork 28 29 44)),
    (0x100030000000, .force 8 59 (.force 24 36 (.fork 40 56 60))),
    (0x1000010000000000, .force 41 44 (.force 29 28 (.fork 46 34 63)))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10448c2121021_8080004ed0418,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10448c2121021_8008000004ed0418,
     True.intro⟩

public theorem win_10448c2021021_80200046d0418 : Winning 22 0x10448c2021021 0x80200046d0418 :=
  nodePacked 60 1 false
    [(0xcef6e9b70900e3c4, .fork 28 29 44),
    (0x100030000800, .force 56 52 (.force 8 59 (.fork 24 36 40))),
    (0x800000, .force 20 40 (.fork 28 29 44))]
    [1, 20, 56, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_9160088500029_1000004017211412,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_9160088500029_1000004017231402,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_9160088500029_1004004017211402,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_9160088500029_1080004017211402,
     True.intro⟩

public theorem win_1044e22608000_8008d22180020004 : Winning 22 0x1044e22608000 0x8008d22180020004 :=
  nodePacked 45 0 false
    [(0x80008000484010b, .force 55 4 (.force 54 6 (.force 52 53 (.fork 60 30 56)))),
    (0x67f6008019197ef0, .force 59 8 (.force 18 3 (.fork 30 26 60))),
    (0x1000000040000000, .force 55 4 (.force 23 20 (.force 7 39 (.fork 3 11 18))))]
    [36, 40] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1064462248004_4404400804427001,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1064462248004_4044400804427001,
     True.intro⟩

public theorem win_1044e22608000_8008e22180020004 : Winning 22 0x1044e22608000 0x8008e22180020004 :=
  nodePacked 44 0 false
    [(0x7f6609005d097763, .force 55 4 (.force 23 20 (.force 7 39 (.fork 3 11 18)))),
    (0x90008000000898, .force 59 8 (.force 28 19 (.force 12 60 (.force 24 36 (.fork 20 16 23))))),
    (0x1000940000, .force 55 4 (.force 54 6 (.force 52 53 (.force 60 56 (.fork 28 12 19)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1045082841021_18000045710410 : Winning 22 0x1045082841021 0x18000045710410 :=
  nodePacked 28 1 false
    [(0x2000062ce, .force 37 39 (.force 32 47 (.fork 44 40 60))),
    (0xffe6fb8d280a8900, .force 3 33 (.force 1 2 (.fork 9 6 13)))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1045092841021_18002045710410,
     True.intro⟩

public theorem win_1045092801021_8000025750410 : Winning 22 0x1045092801021 0x8000025750410 :=
  nodePacked 30 1 false
    [(0xedb6e0a60800ebc6, .force 44 60 (.force 40 32 (.fork 41 35 43))),
    (0x12401b0900000008, .force 37 39 (.force 13 49 (.force 46 34 (.fork 14 15 62)))),
    (0x20000, .force 19 27 (.force 44 60 (.force 41 35 (.fork 40 32 43))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10450d2801021_80000257d0410,
     True.intro⟩

public theorem win_1045092801021_8000065710410 : Winning 22 0x1045092801021 0x8000065710410 :=
  nodePacked 18 1 false
    [(0x20000624e, .force 37 39 (.force 32 47 (.fork 44 40 60))),
    (0xfff6fbad080a8980, .force 3 33 (.force 1 2 (.fork 9 6 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1045092801021_8000445710410 : Winning 22 0x1045092801021 0x8000445710410 :=
  nodePacked 18 1 false
    [(0x20000624e, .force 37 39 (.force 32 47 (.fork 44 40 60))),
    (0xfff6fba0280a8980, .force 3 33 (.force 1 2 (.fork 9 6 13))),
    (0x900000000, .force 37 39 (.force 13 49 (.force 1 9 (.fork 3 2 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1045092801021_8400045710410 : Winning 22 0x1045092801021 0x8400045710410 :=
  nodePacked 18 1 false
    [(0x20000224e, .force 37 39 (.force 32 47 (.fork 44 40 60))),
    (0xbff6bbad280a8980, .force 3 33 (.force 1 2 (.fork 9 6 13)))]
    [14, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1045092841021_8400045714410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1045092841021_4008400045710410,
     True.intro⟩

public theorem win_1045092801021_18000045710410 : Winning 22 0x1045092801021 0x18000045710410 :=
  nodePacked 18 1 false
    [(0x2000062ce, .force 37 39 (.force 32 47 (.fork 44 40 60))),
    (0xffe6fb8d280a8900, .force 3 33 (.force 1 2 (.fork 9 6 13)))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1045092841021_18002045710410,
     True.intro⟩

public theorem win_1045092801021_18002005710410 : Winning 22 0x1045092801021 0x18002005710410 :=
  nodePacked 7 1 false
    [(0x7fe6bb8b080aeb4e, .force 46 34 (.fork 29 30 63)),
    (0x40000, .force 30 29 (.force 44 60 (.force 40 32 (.fork 41 35 43)))),
    (0x8000400420000000, .force 44 60 (.force 40 32 (.fork 41 35 43)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10450928010a1_18002045710410,
     True.intro⟩

public theorem win_1045092801021_8008000045710410 : Winning 22 0x1045092801021 0x8008000045710410 :=
  nodePacked 18 1 false
    [(0x408440060000400e, .force 59 8 (.force 37 39 (.force 32 47 (.fork 44 40 60)))),
    (0x3772bba9280aabc0, .force 3 33 (.force 34 46 (.fork 2 1 50)))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1045092841021_8808000045710410,
     True.intro⟩

public theorem win_1045092801021_8808000005710410 : Winning 22 0x1045092801021 0x8808000005710410 :=
  nodePacked 55 1 false
    [(0x7776fb0f280aeb4e, .fork 39 7 37),
    (0xa000040080, .force 30 29 (.force 44 60 (.force 40 32 (.fork 41 35 43))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_902403844200a_100210a2022a1020,
     True.intro⟩

public theorem win_10460c0421404_4008400704214001 : Winning 22 0x10460c0421404 0x4008400704214001 :=
  nodePacked 35 1 false
    [(0xbff6bb003a9cabfa, .fork 36 24 39),
    (0x9001000000, .force 28 29 (.fork 44 41 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_10460c0421404_4008400d04214001 : Winning 22 0x10460c0421404 0x4008400d04214001 :=
  nodePacked 33 1 false
    [(0xbff6bb003a94abf2, .fork 36 24 39),
    (0x9001080000, .force 3 18 (.fork 6 9 54))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10462c0421404_4008400d04214009,
     True.intro⟩

public theorem win_1046280421404_4008000d04214009 : Winning 22 0x1046280421404 0x4008000d04214009 :=
  nodePacked 19 1 false
    [(0xbff6bb003a94abf2, .fork 36 24 39),
    (0x9001000000, .force 49 1 (.fork 25 13 28))]
    [30, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10462804a1404_4008000d44214009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10462804a1404_4008400d04214009,
     True.intro⟩

public theorem win_1046280421404_4008000d44214001 : Winning 22 0x1046280421404 0x4008000d44214001 :=
  nodePacked 46 1 false
    [(0xbff6bb003a94abf2, .fork 36 24 39),
    (0x9001080000, .force 3 18 (.fork 6 9 54))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10e3082100508_180011010c211801,
     True.intro⟩

public theorem win_1046280421404_4008400d04214001 : Winning 22 0x1046280421404 0x4008400d04214001 :=
  nodePacked 30 1 false
    [(0xbff6bb003a94abf2, .fork 36 24 39),
    (0x9001080000, .force 3 18 (.fork 6 9 54))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10462c0421404_4008400d04214009,
     True.intro⟩

public theorem win_1046880421404_4008000744214001 : Winning 22 0x1046880421404 0x4008000744214001 :=
  nodePacked 46 1 false
    [(0xbff6bb003a9cabfa, .fork 36 24 39),
    (0x9001000000, .force 52 7 (.force 60 56 (.fork 41 3 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1046880421404_4008400704214001 : Winning 22 0x1046880421404 0x4008400704214001 :=
  nodePacked 30 1 false
    [(0xbff6bb003a9cabfa, .fork 36 24 39),
    (0x9001000000, .force 28 29 (.fork 44 41 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_1048084434408_40c000708288001 : Winning 22 0x1048084434408 0x40c000708288001 :=
  nodePacked 35 1 false
    [(0xbbb2fb7073943bb2, .fork 2 6 62),
    (0x44, .force 18 30 (.force 43 47 (.fork 41 40 60))),
    (0x40000000000000, .force 62 2 (.force 18 30 (.force 43 47 (.fork 41 40 60))))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1048884434408_440c000708288001,
     True.intro⟩

public theorem win_1048084434408_40c000e08288001 : Winning 22 0x1048084434408 0x40c000e08288001 :=
  nodePacked 32 1 false
    [(0xbbb2fb7073943bb2, .fork 2 6 62),
    (0x44, .force 18 30 (.force 37 47 (.force 52 7 (.fork 60 41 56)))),
    (0x40000000000000, .force 62 2 (.force 18 30 (.force 37 47 (.force 52 7 (.fork 60 41 56)))))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1048184434408_440c000e08288001,
     True.intro⟩

public theorem win_1048084434408_440c000608288001 : Winning 22 0x1048084434408 0x440c000608288001 :=
  nodePacked 54 1 false
    [(0xbbb2fb3073903bb2, .fork 6 2 38),
    (0x4000000044, .force 18 30 (.force 60 41 (.force 52 56 (.force 55 53 (.fork 7 23 37))))),
    (0x40000, .force 2 6 (.force 60 41 (.force 52 56 (.force 55 53 (.fork 7 23 37)))))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_20202102481c9_20012020024a2e00,
     transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_20202102481c9_20010020224a2e00,
     True.intro⟩

public theorem win_10480844a1081_800002a248d08 : Winning 22 0x10480844a1081 0x800002a248d08 :=
  nodePacked 9 1 false
    [(0xf7e6f30f50916076, .force 37 52 (.fork 36 24 38)),
    (0x5001000000, .force 32 16 (.fork 37 47 52)),
    (0x2000000000, .force 55 23 (.force 2 62 (.force 32 16 (.force 36 24 (.force 40 44 (.force 43 41 (.force 35 47 (.force 20 60 (.force 4 52 (.force 5 6 (.force 33 34 (.fork 1 13 49)))))))))))),
    (0x10000000000000, .force 32 16 (.force 36 24 (.fork 37 38 47)))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10480844a1281_808002a248d08,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10480844a1281_80800002a248d08,
     True.intro⟩

public theorem win_10480844a1081_808002a248c08 : Winning 22 0x10480844a1081 0x808002a248c08 :=
  nodePacked 59 1 false
    [(0x77e6735e51106076, .force 32 16 (.fork 37 47 52)),
    (0x10002000000200, .force 8 4 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))),
    (0x8000800100010000, .force 23 55 (.force 36 24 (.fork 37 38 52)))]
    [8, 23] (by decide +kernel)
    ⟨transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_2026018168009_d008082e80082,
     transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_2026018168009_d000082e90082,
     True.intro⟩

public theorem win_10480844a1081_80800002a248c08 : Winning 22 0x10480844a1081 0x80800002a248c08 :=
  nodePacked 43 1 false
    [(0xf776735651106076, .force 55 23 (.force 32 16 (.fork 47 35 37))),
    (0x802900810200, .force 8 4 (.force 24 36 (.fork 40 41 56)))]
    [8, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c80844a1081_80800002a248d08,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c80844a1081_88800002a248c08,
     True.intro⟩

public theorem win_10640a8540100_5172b0001 : Winning 22 0x10640a8540100 0x5172b0001 :=
  nodePacked 51 1 false
    [(0xeff6f9b04080fef6, .fork 3 33 60),
    (0x200000008, .force 35 44 (.force 39 15 (.fork 43 40 47))),
    (0x1000000800000000, .force 33 3 (.force 37 45 (.fork 39 15 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1066038404008_d000501007001040 : Winning 22 0x1066038404008 0xd000501007001040 :=
  nodePacked 61 0 false
    [(0xffe888cc0bf8fb7, .fork 45 13 33),
    (0x100002000, .force 40 43 (.fork 33 18 45)),
    (0x200200000000, .force 47 32 (.force 40 43 (.force 21 1 (.force 23 20 (.fork 31 19 30))))),
    (0x10000000000, .force 32 47 (.fork 45 13 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_108001468b001_8088102082844008 : Winning 22 0x108001468b001 0x8088102082844008 :=
  nodePacked 59 1 false
    [(0x7776e60e68020f76, .force 24 36 (.fork 16 20 32)),
    (0x15101110000, .force 10 5 (.force 11 27 (.fork 8 4 9)))]
    [7, 39] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2040204e09241_8040222022102128,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2040204e09241_a040222002102128,
     True.intro⟩

end TicTacToe.Qubic
