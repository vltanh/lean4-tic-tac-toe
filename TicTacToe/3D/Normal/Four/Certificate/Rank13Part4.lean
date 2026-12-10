module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank14

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_204c89410108a_200d02000ae88200 : Winning 20 0x204c89410108a 0x200d02000ae88200 :=
  nodePacked 57 0 false
    [(0x4df0993301076d75, .force 29 30 (.fork 46 34 63)),
    (0x9000600460000000, .force 17 33 (.force 37 36 (.fork 47 32 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204c894121088_d02002ae88002 : Winning 20 0x204c894121088 0xd02002ae88002 :=
  nodePacked 61 0 false
    [(0xdff0710641056d35, .force 9 6 (.force 37 36 (.fork 47 32 43))),
    (0x3100000040, .force 46 34 (.force 47 43 (.fork 44 45 60))),
    (0x880000000200, .force 57 53 (.force 34 46 (.force 32 33 (.force 44 60 (.fork 36 37 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204c894121088_d02002ae88200 : Winning 20 0x204c894121088 0xd02002ae88200 :=
  nodePacked 57 0 false
    [(0xddf0b93041056d75, .force 34 46 (.fork 33 1 32)),
    (0x400600000002, .force 61 53 (.force 37 36 (.fork 47 32 43))),
    (0x2000000100000000, .force 1 33 (.force 60 44 (.fork 0 2 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20602102281e8_20000020064c2e12 : Winning 20 0x20602102281e8 0x20000020064c2e12 :=
  nodePacked 30 0 false
    [(0x8000000000000001, .force 29 31 (.force 40 43 (.force 24 56 (.force 60 45 (.force 44 12 (.force 32 36 (.fork 35 34 38))))))),
    (0x5ffd59dd00915004, .force 63 0 (.fork 31 29 47)),
    (0x8000a0000000, .force 45 60 (.force 63 0 (.fork 43 23 40))),
    (0x200000000000, .force 29 31 (.force 43 40 (.fork 63 0 23)))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20602502281e8_20000020074c2e12,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20602502281e8_200000200e4c2e12,
     True.intro⟩

public theorem win_20602102281e8_20000020224c2e12 : Winning 20 0x20602102281e8 0x20000020224c2e12 :=
  nodePacked 45 0 false
    [(0x8000000000000001, .force 40 43 (.force 24 56 (.force 16 20 (.force 60 30 (.force 26 31 (.force 44 12 (.force 46 47 (.fork 38 34 35)))))))),
    (0x5ffdd0dd89115004, .force 43 40 (.fork 63 0 23)),
    (0x90000800000, .force 0 63 (.force 34 51 (.force 35 32 (.fork 38 44 46)))),
    (0x4000000, .force 30 60 (.force 63 0 (.fork 43 23 40)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22602102281e8_20000020624c2e12,
     True.intro⟩

public theorem win_20602102281e8_20000020424c2e12 : Winning 20 0x20602102281e8 0x20000020424c2e12 :=
  nodePacked 26 0 false
    [(0xdeedd0cd00005005, .force 16 31 (.force 24 20 (.fork 40 43 56))),
    (0x110091089910000, .force 0 63 (.force 34 51 (.force 35 32 (.fork 38 44 46))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20602142281e8_20000020624c2e12,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20602142281e8_20002020424c2e12,
     True.intro⟩

public theorem win_20602102281e8_20002020024c2e12 : Winning 20 0x20602102281e8 0x20002020024c2e12 :=
  nodePacked 29 0 false
    [(0x8000000000800001, .force 40 43 (.force 24 56 (.force 16 20 (.fork 31 26 30)))),
    (0x5ffdd0dd89115004, .force 43 40 (.fork 63 0 23)),
    (0x90004000000, .force 30 31 (.force 0 63 (.force 34 51 (.force 35 32 (.fork 38 44 46)))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20602302281e8_20002020424c2e12,
     True.intro⟩

public theorem win_2062221c08043_a021281000023228 : Winning 20 0x2062221c08043 0xa021281000023228 :=
  nodePacked 58 2 false
    [(0x44004000000004, .force 26 10 (.force 20 21 (.force 28 16 (.fork 30 18 31)))),
    (0x1b98d18dde3d4d90, .force 62 2 (.fork 54 38 50))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_244a1004648205_e401000441805448,
     True.intro⟩

public theorem win_2062221c08043_a401281000023228 : Winning 20 0x2062221c08043 0xa401281000023228 :=
  nodePacked 53 2 false
    [(0xd0004000000084, .force 20 21 (.force 28 16 (.force 31 30 (.fork 19 25 27)))),
    (0x1b0cd18dde3d4d10, .force 62 2 (.force 52 7 (.fork 54 38 55)))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22062221c08043_e401281000023228,
     True.intro⟩

public theorem win_2062221c08043_e001281000023228 : Winning 20 0x2062221c08043 0xe001281000023228 :=
  nodePacked 60 2 false
    [(0xbdcd0cdde0d4d94, .fork 20 21 40),
    (0x10000300000, .force 32 47 (.force 35 34 (.fork 38 44 54)))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_18047022848211_88a14082001010e8,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_18047022848211_8c814082001010e8,
     True.intro⟩

public theorem win_20640102085e8_8002402483a13 : Winning 20 0x20640102085e8 0x8002402483a13 :=
  nodePacked 17 2 false
    [(0x404000004004004, .force 35 44 (.force 43 40 (.force 47 39 (.fork 63 23 31)))),
    (0xfbf1f99be9950000, .force 26 58 (.fork 14 2 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_208805422818c_480084200a4d2800 : Winning 20 0x208805422818c 0x480084200a4d2800 :=
  nodePacked 32 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x8080000000800000, .force 31 29 (.fork 1 0 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_208805424818c_480084200a4b2800 : Winning 20 0x208805424818c 0x480084200a4b2800 :=
  nodePacked 32 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x8080000000800000, .force 31 29 (.force 33 48 (.fork 34 35 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208815420818c_480084200a4b2800 : Winning 20 0x208815420818c 0x480084200a4b2800 :=
  nodePacked 18 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x8080000000800000, .force 31 29 (.force 33 48 (.fork 34 35 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208815420818c_480084200a4d2800 : Winning 20 0x208815420818c 0x480084200a4d2800 :=
  nodePacked 17 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x8080000000800000, .force 31 29 (.fork 1 0 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088154228188_80084200a4d2804 : Winning 20 0x2088154228188 0x80084200a4d2804 :=
  nodePacked 62 0 false
    [(0x3779735aa1105673, .fork 23 55 63),
    (0x8080000000800000, .force 31 29 (.force 33 1 (.force 34 35 (.force 51 0 (.force 50 48 (.fork 14 38 46))))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym152 (by decide +kernel) (by decide +kernel) win_2a480297000045_c4050004288c1208,
     transportedSparse sym152 (by decide +kernel) (by decide +kernel) win_2a480297000045_84450004288c1208,
     True.intro⟩

public theorem win_2088154228188_480084200a4d2800 : Winning 20 0x2088154228188 0x480084200a4d2800 :=
  nodePacked 2 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x8080000000800000, .force 31 29 (.fork 1 0 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088154248188_80084200a4b2804 : Winning 20 0x2088154248188 0x80084200a4b2804 :=
  nodePacked 62 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x800000, .force 31 29 (.force 14 46 (.force 48 33 (.fork 50 38 51)))),
    (0x8080000000000000, .force 14 46 (.force 48 33 (.fork 50 38 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088154248188_480084200a4b2800 : Winning 20 0x2088154248188 0x480084200a4b2800 :=
  nodePacked 2 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x8080000000800000, .force 31 29 (.force 33 48 (.fork 34 35 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20881d4208188_80084202ac92800 : Winning 20 0x20881d4208188 0x80084202ac92800 :=
  nodePacked 61 0 false
    [(0x200000001, .force 41 1 (.force 60 45 (.force 44 12 (.force 38 35 (.force 14 50 (.fork 62 46 63)))))),
    (0x1000000000002, .force 60 45 (.force 62 63 (.force 12 44 (.force 46 14 (.force 4 0 (.fork 6 5 9)))))),
    (0x95f8715001105470, .force 1 41 (.force 33 17 (.force 18 48 (.force 2 0 (.fork 34 35 50))))),
    (0x204000c00000200, .force 60 45 (.force 44 12 (.force 40 36 (.force 0 20 (.fork 1 2 41)))))]
    [2, 17, 18, 41, 62] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_390e240120608_1048211d00048023,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_390e240120608_1008211d00048027,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_390e240120608_100c211d00048023,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_390e240120608_1008211d00049023,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_390e240120608_1208211d00048023,
     True.intro⟩

public theorem win_20c0224609241_e000222002806128 : Winning 20 0x20c0224609241 0xe000222002806128 :=
  nodePacked 60 1 false
    [(0xffdc1dd091b0c96, .force 30 18 (.fork 28 31 44)),
    (0x100090040000, .force 17 1 (.force 51 34 (.fork 54 38 57)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_18441006a08249_888000e0284018a4,
     True.intro⟩

public theorem win_2124034940029_b8a6b0402 : Winning 20 0x2124034940029 0xb8a6b0402 :=
  nodePacked 34 2 false
    [(0xeffdecb04100ebd4, .fork 60 12 40),
    (0x1000010000001000, .fork 50 2 14)]
    [] (by decide +kernel)
    True.intro

public theorem win_2124034940029_e8a6b0402 : Winning 20 0x2124034940029 0xe8a6b0402 :=
  nodePacked 32 2 false
    [(0xeffdecb04100ebd4, .fork 60 12 40),
    (0x1000010000001000, .force 11 56 (.force 15 7 (.force 50 14 (.fork 48 37 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_212403c140029_b82eb0402 : Winning 20 0x212403c140029 0xb82eb0402 :=
  nodePacked 34 2 false
    [(0xeffdecb04100ebd4, .fork 60 12 40),
    (0x1000010000001000, .fork 50 2 14)]
    [] (by decide +kernel)
    True.intro

public theorem win_212403c140029_e82eb0402 : Winning 20 0x212403c140029 0xe82eb0402 :=
  nodePacked 32 2 false
    [(0xeffdecb04100ebd4, .fork 60 12 40),
    (0x1000010000001000, .force 11 56 (.force 15 7 (.force 39 51 (.fork 37 36 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2142066384008_100022021083b022 : Winning 20 0x2142066384008 0x100022021083b022 :=
  nodePacked 9 0 false
    [(0xe3fdc9dd894400d5, .force 10 58 (.fork 8 11 59)),
    (0xc00000000000d00, .force 0 63 (.force 38 50 (.fork 46 34 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_22110442a1181_20100420b2502014 : Winning 20 0x22110442a1181 0x20100420b2502014 :=
  nodePacked 62 1 false
    [(0x9eec5ace0885ce6a, .fork 24 48 56),
    (0x100000001000000, .force 16 18 (.fork 32 44 48)),
    (0x1800000000000, .force 32 44 (.force 33 1 (.fork 34 35 51)))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1280c01830060d_80042182c821a2,
     True.intro⟩

public theorem win_22110442a1181_20100421b2502010 : Winning 20 0x22110442a1181 0x20100421b2502010 :=
  nodePacked 47 1 false
    [(0x9eec5ace0885ce6a, .fork 24 48 56),
    (0x101000001000000, .force 16 18 (.force 33 1 (.force 51 34 (.force 3 35 (.fork 15 11 60)))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2424338808188_2800bc2002482804,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2424338808188_6800bc2002482800,
     True.intro⟩

public theorem win_22110442a1181_60100420b2502010 : Winning 20 0x22110442a1181 0x60100420b2502010 :=
  nodePacked 2 1 false
    [(0xeec5ace0885ce6a, .fork 24 48 56),
    (0x1000000, .force 16 18 (.fork 32 44 48)),
    (0x101800000000000, .force 32 44 (.fork 1 3 33))]
    [32, 60, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22110442a1185_60100421b2502010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22110442a1185_70100420b2502010,
     moveForcesPacked 60 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1200c11830860d_8088842082c820a2),
     True.intro⟩

public theorem win_2411114201189_10b42003502014 : Winning 20 0x2411114201189 0x10b42003502014 :=
  nodePacked 62 1 false
    [(0x3fed08cc088ece62, .force 29 63 (.fork 31 16 30)),
    (0x80000000c0010000, .force 9 6 (.fork 11 10 15))]
    [29, 33, 41] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_388401020078d_80004210ac82862,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_388401020078d_80004210b482862,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_388401020078d_80004210e482862,
     True.intro⟩

public theorem win_2411114201189_10b42023502010 : Winning 20 0x2411114201189 0x10b42023502010 :=
  nodePacked 61 1 false
    [(0x9fec08cc488ece62, .fork 16 31 48),
    (0x1000280010000, .force 41 1 (.fork 11 15 56)),
    (0x4000000000000000, .force 2 1 (.fork 16 31 48))]
    [2, 41] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_308409020078d_80004210ac82862,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_308409020078d_80004200ec82862,
     True.intro⟩

public theorem win_2411114201189_10b42203502010 : Winning 20 0x2411114201189 0x10b42203502010 :=
  nodePacked 41 1 false
    [(0x3fed08cc088ece62, .force 29 63 (.fork 31 16 30)),
    (0xc0000000c0010000, .force 2 1 (.fork 11 15 56)),
    (0x20000000, .force 61 1 (.fork 16 31 48))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2431114201189_10b42203502014,
     True.intro⟩

public theorem win_2411114201189_10b62003502010 : Winning 20 0x2411114201189 0x10b62003502010 :=
  nodePacked 33 1 false
    [(0x2040000000020042, .force 29 63 (.fork 31 16 30)),
    (0x9fad0884c88dcc20, .force 9 6 (.fork 1 2 17)),
    (0x4000000000, .force 35 34 (.fork 16 31 48)),
    (0x4000000000000000, .force 2 1 (.fork 48 16 18))]
    [2, 9, 29, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2411314201189_10b62003502014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2411314201189_10b62003502210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2411314201189_10b62023502010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2411314201189_10b62803502010,
     True.intro⟩

public theorem win_2424318808188_800bc2002482804 : Winning 20 0x2424318808188 0x800bc2002482804 :=
  nodePacked 62 0 false
    [(0x9775011cc5375673, .fork 39 51 55),
    (0x88008000000000, .force 35 34 (.force 30 14 (.force 29 31 (.force 63 12 (.force 61 60 (.fork 1 17 21))))))]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_2a480297000045_c4050004288c1208,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_2a480297000045_84450004288c1208,
     True.intro⟩

public theorem win_2424318808188_800bc2022482800 : Winning 20 0x2424318808188 0x800bc2022482800 :=
  nodePacked 61 0 false
    [(0x9775011cc5155673, .fork 39 51 55),
    (0x20000, .force 21 1 (.fork 39 51 55)),
    (0x200000, .force 17 1 (.fork 39 51 55)),
    (0x88008000000000, .force 35 34 (.fork 1 17 21))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_320849070060c_10480002488aa023,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_320849070060c_12080002488aa023,
     True.intro⟩

public theorem win_2424318808188_2800bc2002482800 : Winning 20 0x2424318808188 0x2800bc2002482800 :=
  nodePacked 29 0 false
    [(0x9775011cc5375673, .fork 39 51 55),
    (0x88008000000000, .force 35 34 (.force 17 1 (.force 48 18 (.force 0 16 (.fork 12 4 63)))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2424338808188_2800bc2002482804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2424338808188_6800bc2002482800,
     True.intro⟩

public theorem win_2424318808188_4800bc2002482800 : Winning 20 0x2424318808188 0x4800bc2002482800 :=
  nodePacked 2 0 false
    [(0x9775011cc5375673, .fork 39 51 55),
    (0x88008000000000, .force 35 34 (.fork 1 0 17))]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242431880818c_4800bc2022482800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242431880818c_6800bc2002482800,
     True.intro⟩

public theorem win_3000888621684_800b00209a02b : Winning 20 0x3000888621684 0x800b00209a02b :=
  nodePacked 38 4 false
    [(0xffb4ff0775940910, .fork 6 14 54),
    (0x40000000004040, .force 42 62 (.force 46 34 (.force 58 26 (.fork 63 29 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_300849070060c_10080002488aa023 : Winning 20 0x300849070060c 0x10080002488aa023 :=
  nodePacked 45 4 false
    [(0xedb4df79220409d0, .fork 16 24 26),
    (0x1000, .force 14 6 (.fork 16 24 26)),
    (0x4000, .force 12 6 (.fork 16 24 26)),
    (0x5010000, .force 18 50 (.fork 6 12 14))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_320849070060c_10480002488aa023,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_320849070060c_12080002488aa023,
     True.intro⟩

public theorem win_300849070060c_10480002088aa023 : Winning 20 0x300849070060c 0x10480002088aa023 :=
  nodePacked 57 4 false
    [(0xedb4df79220409d0, .fork 16 24 26),
    (0x1000, .force 14 6 (.fork 16 24 26)),
    (0x4000, .force 12 6 (.fork 24 16 36)),
    (0x5010000, .force 18 50 (.fork 6 12 14)),
    (0x200000000000, .force 30 29 (.force 61 53 (.fork 18 26 50)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1280c09030060d_8004210ac821a2,
     True.intro⟩

public theorem win_300849070060c_12080002088aa023 : Winning 20 0x300849070060c 0x12080002088aa023 :=
  nodePacked 54 4 false
    [(0xedb4df79220409d0, .fork 16 24 26),
    (0x1000, .force 14 6 (.fork 16 24 26)),
    (0x4000, .force 12 6 (.fork 16 24 26)),
    (0x5010000, .force 18 50 (.fork 6 12 14))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1200c19030060d_8084200ac821a2,
     moveForcesPacked 30 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1200c19030070d_88084200ac828a2),
     True.intro⟩

public theorem win_3008880621684_800200b09a02b : Winning 20 0x3008880621684 0x800200b09a02b :=
  nodePacked 26 4 false
    [(0xbbf4fb5760844950, .fork 42 58 62),
    (0x4400040010000000, .force 20 23 (.force 14 6 (.force 18 30 (.fork 50 34 38))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3008884621684_800200b19a02b,
     True.intro⟩

public theorem win_30600a8501029_10001002172b0402 : Winning 20 0x30600a8501029 0x10001002172b0402 :=
  nodePacked 18 2 false
    [(0xeffce9fd4080e004, .force 6 9 (.fork 4 7 8)),
    (0xbd0, .force 63 46 (.fork 43 23 40))]
    [] (by decide +kernel)
    True.intro

public theorem win_30600a8540029_10000002172b1402 : Winning 20 0x30600a8540029 0x10000002172b1402 :=
  nodePacked 44 2 false
    [(0x4004400c00000004, .force 43 40 (.force 11 59 (.force 15 7 (.fork 63 23 47)))),
    (0xaff8a9b14080ebd0, .force 38 35 (.force 34 46 (.fork 2 50 62)))]
    [38] (by decide +kernel)
    ⟨moveForcesPacked 51 50 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_b1600a8540029_10040042172b1402),
     True.intro⟩

public theorem win_30600a8540029_10001002172b0402 : Winning 20 0x30600a8540029 0x10001002172b0402 :=
  nodePacked 12 2 false
    [(0xeffce9fd4080e004, .force 6 9 (.fork 4 7 8)),
    (0xbd0, .force 63 46 (.fork 43 23 40))]
    [] (by decide +kernel)
    True.intro

public theorem win_30c0220609241_e040222002802128 : Winning 20 0x30c0220609241 0xe040222002802128 :=
  nodePacked 60 1 false
    [(0x8000400020002, .force 44 28 (.force 32 16 (.fork 36 24 40))),
    (0xbb0d1d9dd1d4c94, .force 17 1 (.fork 51 34 50)),
    (0x400000000000000, .force 50 51 (.force 44 28 (.force 32 16 (.fork 36 24 40))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_1905401468a100_100208b842111011,
     True.intro⟩

public theorem win_312d124004009_8004c9280201b000 : Winning 20 0x312d124004009 0x8004c9280201b000 :=
  nodePacked 31 1 false
    [(0x600060006, .force 56 11 (.fork 60 22 52)),
    (0x7ff8240059f80ff0, .force 1 2 (.fork 33 17 18))]
    [] (by decide +kernel)
    True.intro

public theorem win_312d124004009_8004c92882013000 : Winning 20 0x312d124004009 0x8004c92882013000 :=
  nodePacked 15 1 false
    [(0x7ef8240659fe0776, .fork 11 7 56),
    (0x100000000000880, .force 18 33 (.fork 22 30 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_312d184004009_800489282201b000 : Winning 20 0x312d184004009 0x800489282201b000 :=
  nodePacked 46 1 false
    [(0x600040006, .force 56 11 (.fork 60 22 52)),
    (0x5ff8040059d80ff0, .force 1 2 (.fork 33 17 18))]
    [17, 21, 45, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d184004009_800489282203b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d184004009_800489282221b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d184004009_8004a9282201b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d184004009_a00489282201b000,
     True.intro⟩

public theorem win_312d184004009_8004c9280201b000 : Winning 20 0x312d184004009 0x8004c9280201b000 :=
  nodePacked 29 1 false
    [(0x600060006, .force 56 11 (.fork 60 22 52)),
    (0x7ff8240059f80ff0, .force 1 2 (.fork 33 17 18))]
    [] (by decide +kernel)
    True.intro

public theorem win_31600a8500029_10000002172b1402 : Winning 20 0x31600a8500029 0x10000002172b1402 :=
  nodePacked 18 2 false
    [(0x4004400c00000004, .force 43 40 (.force 11 59 (.force 15 7 (.fork 63 23 47)))),
    (0xaff8a9b14080ebd0, .force 38 35 (.force 34 46 (.fork 2 50 62)))]
    [38] (by decide +kernel)
    ⟨moveForcesPacked 51 50 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_b1600a8540029_10040042172b1402),
     True.intro⟩

public theorem win_380401020078d_80004210a482862 : Winning 20 0x380401020078d 0x80004210a482862 :=
  nodePacked 43 4 false
    [(0x8080008000000010, .force 18 33 (.fork 50 34 51)),
    (0x777c731ee017d000, .force 23 63 (.fork 55 4 39))]
    [23, 24, 26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_388401020078d_80004210ac82862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_388401020078d_80004210b482862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_388401020078d_80004210e482862,
     True.intro⟩

public theorem win_380401020078d_8000c2102482862 : Winning 20 0x380401020078d 0x8000c2102482862 :=
  nodePacked 27 4 false
    [(0x80000000001010, .force 18 33 (.fork 50 34 51)),
    (0xf77c709ee597c000, .fork 4 12 55)]
    [40, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_380401820078d_8000d2102482862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_380401820078d_8000e2102482862,
     True.intro⟩

public theorem win_381e000124508_1800150004b071 : Winning 20 0x381e000124508 0x1800150004b071 :=
  nodePacked 7 1 false
    [(0x77007600ff690002, .force 9 11 (.force 23 55 (.fork 43 35 63))),
    (0x804, .force 50 26 (.force 23 55 (.fork 43 35 63))),
    (0x200, .force 1 33 (.force 35 43 (.force 41 44 (.force 21 61 (.fork 22 23 60))))),
    (0x88e0000200800000, .force 35 43 (.force 41 44 (.force 56 24 (.fork 26 11 50)))),
    (0x80800000000, .force 33 1 (.force 9 11 (.force 23 55 (.force 22 21 (.fork 41 45 60)))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_381e000124588_1c00150004b071,
     True.intro⟩

public theorem win_38200006017c1_4210700a83a : Winning 20 0x38200006017c1 0x4210700a83a :=
  nodePacked 27 2 false
    [(0xff3c6006f00f4004, .force 38 54 (.force 35 44 (.force 39 43 (.fork 23 20 55)))),
    (0x190000900000, .force 14 2 (.force 51 50 (.force 54 38 (.force 57 60 (.force 53 61 (.force 63 58 (.fork 55 52 59))))))),
    (0xc000d800000000, .force 14 2 (.force 20 23 (.force 60 40 (.force 44 28 (.force 46 45 (.force 62 30 (.fork 63 29 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_90120d44a1400_1020040023358021 : Winning 20 0x90120d44a1400 0x1020040023358021 :=
  nodePacked 63 1 false
    [(0x67d6f2d700006ad6, .force 23 27 (.fork 3 35 43)),
    (0x80800000008, .force 23 27 (.force 7 52 (.fork 55 39 59))),
    (0x8800100, .force 59 55 (.force 50 49 (.force 38 14 (.force 3 35 (.fork 6 9 54)))))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_1806401020b624_10000128024840db,
     True.intro⟩

public theorem win_901401468a108_100200284a0110d1 : Winning 20 0x901401468a108 0x100200284a0110d1 :=
  nodePacked 5 1 false
    [(0x2000020000000202, .force 56 24 (.force 23 20 (.force 63 43 (.force 59 55 (.fork 58 53 57))))),
    (0xcef4fc97a0964404, .force 56 24 (.force 1 9 (.fork 41 11 61))),
    (0x100000001000800, .force 1 9 (.force 41 61 (.force 43 42 (.fork 23 20 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_901401468a108_100200384a111011 : Winning 20 0x901401468a108 0x100200384a111011 :=
  nodePacked 52 1 false
    [(0xeee4fc87a0864666, .force 56 24 (.fork 11 7 41)),
    (0x80, .force 56 24 (.force 14 50 (.force 6 54 (.force 10 2 (.fork 11 9 41))))),
    (0x100020001000800, .force 50 14 (.force 54 6 (.force 53 55 (.fork 58 62 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_901401468a108_101200284a111011 : Winning 20 0x901401468a108 0x101200284a111011 :=
  nodePacked 36 1 false
    [(0xeee4fc87a0864666, .force 56 24 (.fork 11 7 41)),
    (0x80, .force 6 54 (.force 14 50 (.force 10 2 (.force 56 24 (.fork 11 9 41))))),
    (0x100020001000800, .force 50 14 (.force 54 6 (.force 62 58 (.force 2 42 (.fork 18 33 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_90208a6804940_8100d88009009208 : Winning 20 0x90208a6804940 0x8100d88009009208 :=
  nodePacked 45 0 false
    [(0x6ef00537407f24b7, .fork 50 38 49),
    (0x1006004000000000, .force 28 30 (.fork 21 16 17))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_92208a6804940_8100d88019009208,
     True.intro⟩

public theorem win_9022048411429_1010240107288204 : Winning 20 0x9022048411429 0x1010240107288204 :=
  nodePacked 63 1 false
    [(0x6766d1de901460d2, .force 43 23 (.fork 59 11 55)),
    (0x100, .force 59 55 (.fork 43 11 23)),
    (0x80080000800800, .force 50 49 (.force 58 53 (.force 54 62 (.force 6 38 (.fork 4 7 8))))),
    (0x20000, .force 29 46 (.force 43 23 (.fork 59 11 55))),
    (0x20000000, .force 17 34 (.force 43 23 (.fork 59 11 55))),
    (0x800000000000000, .force 8 4 (.force 17 34 (.force 23 43 (.force 50 49 (.force 58 53 (.force 46 29 (.fork 62 14 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_9022048411429_1010240907208204 : Winning 20 0x9022048411429 0x1010240907208204 :=
  nodePacked 63 1 false
    [(0x6706d190901c61c2, .force 59 55 (.fork 43 11 23)),
    (0xe0000000020810, .force 29 46 (.force 31 28 (.fork 23 19 43))),
    (0x80020800000, .force 17 34 (.force 33 18 (.force 50 49 (.force 4 8 (.force 59 55 (.force 58 53 (.force 54 62 (.fork 6 7 38)))))))),
    (0x4200000000, .force 34 17 (.force 29 46 (.force 23 43 (.fork 31 19 28)))),
    (0x400000000, .force 33 18 (.force 50 49 (.force 43 23 (.fork 59 11 55)))),
    (0x800000000000000, .force 8 4 (.force 23 43 (.force 19 31 (.fork 17 18 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_9022068401429_1010240007228304 : Winning 20 0x9022068401429 0x1010240007228304 :=
  nodePacked 59 1 false
    [(0x666698de909c68d2, .force 16 32 (.fork 63 46 55)),
    (0x8080400100000000, .force 19 35 (.fork 31 23 28))]
    [16, 40, 56] (by decide +kernel)
    ⟨moveForcesPacked 31 28 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_905401468a302_100200a04211107d),
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_905401468a102_101200a04211101d,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_905401468a102_100200b04211101d,
     True.intro⟩

public theorem win_9022082615c00_80040050240880e9 : Winning 20 0x9022082615c00 0x80040050240880e9 :=
  nodePacked 4 1 false
    [(0x104, .force 1 61 (.force 13 49 (.force 33 45 (.force 57 9 (.force 60 54 (.force 28 44 (.fork 20 23 24))))))),
    (0x7df2f58f59162000, .fork 9 8 57),
    (0x80000000000, .force 23 20 (.fork 9 8 57)),
    (0x200000000000000, .force 1 61 (.force 8 9 (.force 42 59 (.force 45 33 (.force 47 32 (.force 62 2 (.fork 46 30 44)))))))]
    [1, 9, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9022082615c10_80040050240880eb,
     moveForcesPacked 13 49 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9022082617c10_80060050240882e9),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9022082615c10_80040050248880e9,
     True.intro⟩

end TicTacToe.Qubic
