module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank15

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_242431880818c_4800bc2022482800 : Winning 19 0x242431880818c 0x4800bc2022482800 :=
  nodePacked 61 0 false
    [(0x9775011cc5155673, .fork 39 51 55),
    (0x20000, .force 21 1 (.fork 39 51 55)),
    (0x200000, .force 17 1 (.fork 39 51 55)),
    (0x88008000000000, .force 35 34 (.fork 1 0 17))]
    [] (by decide +kernel)
    True.intro

public theorem win_242431880818c_6800bc2002482800 : Winning 19 0x242431880818c 0x6800bc2002482800 :=
  nodePacked 29 0 false
    [(0x775011cc5375673, .fork 39 51 55),
    (0x88008000000000, .force 35 34 (.fork 1 0 17)),
    (0x1000000000000000, .force 63 12 (.fork 39 51 55))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242433880818c_e800bc2002482800,
     True.intro⟩

public theorem win_2424338808188_2800bc2002482804 : Winning 19 0x2424338808188 0x2800bc2002482804 :=
  nodePacked 62 0 false
    [(0x9775011cc5375673, .fork 39 51 55),
    (0x88008000000000, .force 35 34 (.fork 30 14 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_2424338808188_6800bc2002482800 : Winning 19 0x2424338808188 0x6800bc2002482800 :=
  nodePacked 2 0 false
    [(0x775011cc5375673, .fork 39 51 55),
    (0x88008000000000, .force 35 34 (.fork 1 0 17)),
    (0x1000000000000000, .force 63 12 (.fork 39 51 55))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242433880818c_e800bc2002482800,
     True.intro⟩

public theorem win_2431114201189_10b42203502014 : Winning 19 0x2431114201189 0x10b42203502014 :=
  nodePacked 62 1 false
    [(0x3fed08cc088ece62, .force 29 63 (.fork 31 16 30)),
    (0x80000000e0010000, .force 61 1 (.fork 11 15 56))]
    [] (by decide +kernel)
    True.intro

public theorem win_30084d070060c_10082002288aa023 : Winning 19 0x30084d070060c 0x10082002288aa023 :=
  nodePacked 61 4 false
    [(0xcdb0dd59030109d0, .fork 18 26 50),
    (0x1000, .force 14 6 (.fork 26 16 18)),
    (0x4000, .force 12 6 (.fork 26 16 18)),
    (0x4000000040000, .fork 16 24 26),
    (0x40000004000000, .force 57 53 (.fork 6 12 14))]
    [37, 41, 57] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1208c09030070d_88804200ac828a2,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1208c09030070d_888004200ac828a2,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1208c09030070d_88084200ac828a2,
     True.intro⟩

public theorem win_3008884621684_800200b19a02b : Winning 19 0x3008884621684 0x800200b19a02b :=
  nodePacked 28 4 false
    [(0xeff4fe5700804950, .fork 30 18 29),
    (0x10060040000, .force 60 44 (.fork 42 58 62))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3008894621684_100800200b19a02b,
     True.intro⟩

public theorem win_308404120078d_80004200e4c2862 : Winning 19 0x308404120078d 0x80004200e4c2862 :=
  nodePacked 28 4 false
    [(0xf6fc719e2002d010, .fork 16 20 32),
    (0x80100000, .force 23 63 (.fork 55 4 39)),
    (0x800000, .force 31 29 (.fork 16 20 32)),
    (0x20000000000, .force 56 40 (.fork 16 20 32))]
    [16, 32, 47, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_308405120078d_80004200e4d2862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_308405120078d_80004210e4c2862,
     moveForcesPacked 32 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_308415120078d_80084200e4d2862),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_308405120078d_90004200e4c2862,
     True.intro⟩

public theorem win_308404120078d_80004201e442862 : Winning 19 0x308404120078d 0x80004201e442862 :=
  nodePacked 19 4 false
    [(0x21000011010, .force 56 40 (.fork 51 35 50)),
    (0xf6fcf18ea092c000, .force 32 16 (.fork 12 4 36))]
    [32, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_308404128078d_80004211e442862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_308404128078d_90004201e442862,
     True.intro⟩

public theorem win_308404120078d_80004210e442862 : Winning 19 0x308404120078d 0x80004210e442862 :=
  nodePacked 47 4 false
    [(0x80020000001010, .force 56 40 (.force 35 39 (.fork 51 19 50))),
    (0xf67c719ea093c000, .fork 4 12 55)]
    [19, 28, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_388404120078d_80004210e4c2862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_388404120078d_80004211e442862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_388404120078d_90004210e442862,
     True.intro⟩

public theorem win_308404120078d_90004200e442862 : Winning 19 0x308404120078d 0x90004200e442862 :=
  nodePacked 41 4 false
    [(0x80800000001010, .force 32 16 (.force 35 44 (.fork 51 19 50))),
    (0xf07c719ea093c000, .fork 4 12 55)]
    [19, 28, 32, 57, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30a404120078d_90004200e4c2862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30a404120078d_90004201e442862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30a404120078d_90004210e442862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30a404120078d_b0004200e442862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30a404120078d_d0004200e442862,
     True.intro⟩

public theorem win_308409020078d_80004200ec82862 : Winning 19 0x308409020078d 0x80004200ec82862 :=
  nodePacked 24 4 false
    [(0xf6fc519c6002d010, .force 18 33 (.fork 16 20 32)),
    (0x220200110000, .force 56 40 (.fork 12 4 36)),
    (0x40000, .force 30 29 (.fork 16 20 32)),
    (0x800000000000, .force 32 16 (.fork 12 4 36))]
    [32, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_308409120078d_80004210ec82862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_308409120078d_90004200ec82862,
     True.intro⟩

public theorem win_308409020078d_80004210ac82862 : Winning 19 0x308409020078d 0x80004210ac82862 :=
  nodePacked 47 4 false
    [(0x80000001001010, .force 26 16 (.fork 50 14 51)),
    (0xf77c739e6017c000, .fork 4 12 55)]
    [26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_388409020078d_80004210ec82862,
     True.intro⟩

public theorem win_320849070060c_10480002488aa023 : Winning 19 0x320849070060c 0x10480002488aa023 :=
  nodePacked 57 4 false
    [(0xedb4df79220409d0, .fork 16 24 26),
    (0x1000, .force 14 6 (.fork 16 24 26)),
    (0x4000, .force 12 6 (.fork 24 16 36)),
    (0x5010000, .force 18 50 (.fork 6 12 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_320849070060c_12080002488aa023 : Winning 19 0x320849070060c 0x12080002488aa023 :=
  nodePacked 54 4 false
    [(0xedb4df79220409d0, .fork 16 24 26),
    (0x1000, .force 14 6 (.fork 16 24 26)),
    (0x4000, .force 12 6 (.fork 16 24 26)),
    (0x5010000, .force 18 50 (.fork 6 12 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_321400820078d_8000e2202482862 : Winning 19 0x321400820078d 0x8000e2202482862 :=
  nodePacked 28 4 false
    [(0xe6ec509ce487d010, .force 56 24 (.fork 60 20 52)),
    (0x1010800001100000, .force 32 16 (.fork 4 12 55))]
    [32, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_321401820078d_8000e2302482862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_321401820078d_9000e2202482862,
     True.intro⟩

public theorem win_321400820078d_8000e2212402862 : Winning 19 0x321400820078d 0x8000e2212402862 :=
  nodePacked 19 4 false
    [(0xf6f05094e197d010, .fork 51 35 50),
    (0xc000804000000, .force 56 24 (.fork 60 20 52)),
    (0x800000000000, .force 32 16 (.fork 51 35 50))]
    [32, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_321400828078d_8000e2312402862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_321400828078d_9000e2212402862,
     True.intro⟩

public theorem win_321400820078d_8000e2302402862 : Winning 19 0x321400820078d 0x8000e2302402862 :=
  nodePacked 47 4 false
    [(0x80000004001010, .force 56 24 (.fork 60 20 52)),
    (0xf67c5090e197c000, .fork 4 12 55)]
    [19, 28, 34, 35, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3a1400820078d_8000e2302482862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3a1400820078d_8000e2312402862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3a1400820078d_8000e2702402862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3a1400820078d_8000e2b02402862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3a1400820078d_9000e2302402862,
     True.intro⟩

public theorem win_321400820078d_9000e2202402862 : Winning 19 0x321400820078d 0x9000e2202402862 :=
  nodePacked 26 4 false
    [(0xf0f0509ce1979010, .fork 50 14 51),
    (0xc800000004000, .force 32 16 (.fork 4 12 55))]
    [19, 28, 32, 57, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_321400c20078d_9000e2202482862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_321400c20078d_9000e2212402862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_321400c20078d_9000e2302402862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_321400c20078d_b000e2202402862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_321400c20078d_d000e2202402862,
     True.intro⟩

public theorem win_324442001848b_4402302621a24 : Winning 19 0x324442001848b 0x4402302621a24 :=
  nodePacked 53 4 false
    [(0xddd89998cd044150, .fork 61 13 57),
    (0x2000000000002000, .fork 58 26 63),
    (0x20000000000, .force 57 61 (.fork 58 26 63))]
    [19, 20, 23, 28, 57] (by decide +kernel)
    ⟨transportedSparse sym118 (by decide +kernel) (by decide +kernel) win_362e192004201_a20098160021b008,
     transportedSparse sym118 (by decide +kernel) (by decide +kernel) win_362e192004201_a20090160021b088,
     transportedSparse sym118 (by decide +kernel) (by decide +kernel) win_362e192004201_a20090160021b808,
     transportedSparse sym118 (by decide +kernel) (by decide +kernel) win_362e192004201_a200901600a1b008,
     transportedSparse sym118 (by decide +kernel) (by decide +kernel) win_362e192004201_e20090160021b008,
     True.intro⟩

public theorem win_352d104024009_8004892822213020 : Winning 19 0x352d104024009 0x8004892822213020 :=
  nodePacked 53 1 false
    [(0x200200000004, .force 61 57 (.fork 34 42 51)),
    (0x5fd8040459dc0fd0, .fork 1 2 33)]
    [1, 15, 31, 61] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_1810500860ec41_1141028015101226,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_1810500860ec41_1141028017001226,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_1810500860ec41_1341028015001226,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_1810500860ec41_1141038015001226,
     True.intro⟩

public theorem win_352d104024009_800489282221b000 : Winning 19 0x352d104024009 0x800489282221b000 :=
  nodePacked 31 1 false
    [(0x200040002, .fork 34 42 51),
    (0x5fd8040459d80fd4, .fork 33 1 18)]
    [5, 45, 53, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d184024009_800489282221b020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d184024009_8004a9282221b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d184024009_802489282221b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d184024009_a00489282221b000,
     True.intro⟩

public theorem win_352d104024009_80048928a2213000 : Winning 19 0x352d104024009 0x80048928a2213000 :=
  nodePacked 15 1 false
    [(0x5ff0000209dc0bd6, .force 5 10 (.fork 34 42 51)),
    (0x8040410000400, .force 30 62 (.fork 60 22 45))]
    [5, 30, 45, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d10402c009_80048928a2213020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d10402c009_80048928e2213000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d10402c009_8004a928a2213000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d10402c009_a0048928a2213000,
     True.intro⟩

public theorem win_352d104024009_8004a92822213000 : Winning 19 0x352d104024009 0x8004a92822213000 :=
  nodePacked 61 1 false
    [(0x5fd0000259dc0fd6, .fork 34 42 51),
    (0x8040400000020, .force 53 57 (.fork 33 1 18))]
    [15, 31, 53] (by decide +kernel)
    ⟨transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_708138a621008_800884ec21048006,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_708138a621008_8008c4ac21048006,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_708138a621008_880884ac21048006,
     True.intro⟩

public theorem win_352d104024009_8024892822213000 : Winning 19 0x352d104024009 0x8024892822213000 :=
  nodePacked 5 1 false
    [(0x280040002, .force 15 10 (.fork 11 7 56)),
    (0x5fd8040459d80fd4, .fork 33 1 18)]
    [15, 45, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d104024029_802489282221b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d104024029_8024a92822213000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d104024029_a024892822213000,
     True.intro⟩

public theorem win_352d104024009_a004892822213000 : Winning 19 0x352d104024009 0xa004892822213000 :=
  nodePacked 45 1 false
    [(0x1000000200000006, .force 62 30 (.fork 34 42 51)),
    (0xfd8040459dc0fd0, .fork 1 2 33),
    (0x4000000000000000, .force 60 22 (.fork 56 11 52))]
    [5, 15, 31, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_372d104024009_a004892822213020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_372d104024009_a00489282221b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_372d104024009_a0048928a2213000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_372d104024009_a024892822213000,
     True.intro⟩

public theorem win_352d104204009_800489282203b000 : Winning 19 0x352d104204009 0x800489282203b000 :=
  nodePacked 31 1 false
    [(0x1ff8040419980ff6, .force 18 33 (.fork 30 22 62)),
    (0x4000200240400000, .force 61 1 (.force 4 55 (.force 52 20 (.fork 56 11 60))))]
    [18, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d184204009_800489282207b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d184204009_a00489282203b000,
     True.intro⟩

public theorem win_352d104204009_8004892822073000 : Winning 19 0x352d104204009 0x8004892822073000 :=
  nodePacked 19 1 false
    [(0x100000000000aa6, .force 34 42 (.force 4 55 (.force 22 60 (.fork 20 23 52)))),
    (0x4ee8240259900550, .force 61 1 (.force 60 22 (.fork 56 11 52))),
    (0x1010000400400000, .force 2 1 (.force 10 6 (.force 11 56 (.fork 15 5 7))))]
    [15, 31, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d104284009_800489282207b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d104284009_80048928a2073000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d104284009_a004892822073000,
     True.intro⟩

public theorem win_352d104204009_80048928a2033000 : Winning 19 0x352d104204009 0x80048928a2033000 :=
  nodePacked 15 1 false
    [(0x4ff8040409980ff6, .force 18 33 (.fork 22 30 60)),
    (0x1000200200400000, .force 61 1 (.fork 11 7 56)),
    (0x10000000, .force 30 62 (.fork 22 18 60))]
    [18, 30, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d10420c009_80048928a2073000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d10420c009_80048928e2033000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d10420c009_a0048928a2033000,
     True.intro⟩

public theorem win_352d104204009_a004892822033000 : Winning 19 0x352d104204009 0xa004892822033000 :=
  nodePacked 45 1 false
    [(0xff8040419980ff6, .force 18 33 (.fork 22 30 60)),
    (0x400000, .force 62 30 (.force 2 1 (.force 10 6 (.fork 42 34 58)))),
    (0x4000000240000000, .force 60 22 (.fork 56 11 52)),
    (0x1000000000000000, .force 62 30 (.force 2 1 (.force 10 6 (.fork 42 22 34))))]
    [15, 18, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_372d104204009_a00489282203b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_372d104204009_a004892822073000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_372d104204009_a0048928a2033000,
     True.intro⟩

public theorem win_352d184004009_800489282203b000 : Winning 19 0x352d184004009 0x800489282203b000 :=
  nodePacked 21 1 false
    [(0x1ff8040419980ff6, .force 18 33 (.fork 30 22 62)),
    (0x4000200240400000, .force 61 1 (.force 4 55 (.force 52 20 (.fork 56 11 60))))]
    [18, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d184204009_800489282207b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d184204009_a00489282203b000,
     True.intro⟩

public theorem win_352d184004009_800489282221b000 : Winning 19 0x352d184004009 0x800489282221b000 :=
  nodePacked 17 1 false
    [(0x200040002, .fork 34 42 51),
    (0x5fd8040459d80fd4, .fork 33 1 18)]
    [5, 45, 53, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d184024009_800489282221b020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d184024009_8004a9282221b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d184024009_802489282221b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_352d184024009_a00489282221b000,
     True.intro⟩

public theorem win_352d184004009_8004a9282201b000 : Winning 19 0x352d184004009 0x8004a9282201b000 :=
  nodePacked 61 1 false
    [(0x4440000040000006, .force 60 22 (.fork 56 11 52)),
    (0x1bb8040619dc0ff0, .force 30 62 (.fork 1 2 21)),
    (0x20000, .force 21 1 (.force 30 62 (.fork 18 22 33)))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym60 (by decide +kernel) (by decide +kernel) win_706c421851008_800840128e2a8006,
     True.intro⟩

public theorem win_352d184004009_a00489282201b000 : Winning 19 0x352d184004009 0xa00489282201b000 :=
  nodePacked 45 1 false
    [(0x4ee8040649940776, .force 60 22 (.fork 56 11 52)),
    (0x1110000010480880, .force 62 30 (.force 1 2 (.fork 33 17 18)))]
    [17, 21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_372d184004009_a00489282203b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_372d184004009_a00489282221b000,
     True.intro⟩

public theorem win_380401820078d_8000d2102482862 : Winning 19 0x380401820078d 0x8000d2102482862 :=
  nodePacked 41 4 false
    [(0x80000000001010, .force 18 33 (.fork 50 34 51)),
    (0xf77c608ee597c000, .fork 4 12 55),
    (0x1000000000, .force 44 35 (.fork 12 4 60))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_382401820078d_8001d2102482862,
     True.intro⟩

public theorem win_380401820078d_8000e2102482862 : Winning 19 0x380401820078d 0x8000e2102482862 :=
  nodePacked 40 4 false
    [(0xe6ec509ce487d010, .force 56 24 (.fork 60 20 52)),
    (0x1010200001100000, .force 33 18 (.fork 4 12 55))]
    [33, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_381401820078d_8000e2302482862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_381401820078d_9000e2102482862,
     True.intro⟩

public theorem win_381e00012450c_1c00150004b071 : Winning 19 0x381e00012450c 0x1c00150004b071 :=
  nodePacked 7 1 false
    [(0x77007600ff690002, .force 9 11 (.force 23 55 (.fork 43 35 63))),
    (0xa00, .force 1 33 (.force 35 43 (.force 41 44 (.force 21 61 (.fork 22 23 60))))),
    (0x88e0000200800000, .force 35 43 (.force 41 44 (.force 56 24 (.fork 11 9 26)))),
    (0x80800000000, .force 33 1 (.force 9 11 (.force 23 55 (.force 22 21 (.fork 41 45 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_381e000124588_1c00150004b071 : Winning 19 0x381e000124588 0x1c00150004b071 :=
  nodePacked 2 1 false
    [(0x77007600ff690002, .force 9 11 (.force 23 55 (.fork 43 35 63))),
    (0xa00, .force 1 33 (.force 35 43 (.force 41 44 (.force 21 61 (.fork 22 23 60))))),
    (0x88e0000200800000, .force 35 43 (.force 41 44 (.force 56 24 (.fork 11 9 26)))),
    (0x80800000000, .force 33 1 (.force 9 11 (.force 23 55 (.force 22 21 (.fork 41 45 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_388401020078d_80004210ac82862 : Winning 19 0x388401020078d 0x80004210ac82862 :=
  nodePacked 31 4 false
    [(0x80000001001010, .force 26 16 (.fork 50 14 51)),
    (0xf77c739e6017c000, .fork 4 12 55)]
    [26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_388409020078d_80004210ec82862,
     True.intro⟩

public theorem win_388401020078d_80004210b482862 : Winning 19 0x388401020078d 0x80004210b482862 :=
  nodePacked 26 4 false
    [(0x8080008000800010, .force 31 16 (.fork 50 14 51)),
    (0x777c731ee017d000, .force 23 63 (.fork 55 4 39))]
    [] (by decide +kernel)
    True.intro

public theorem win_388401020078d_80004210e482862 : Winning 19 0x388401020078d 0x80004210e482862 :=
  nodePacked 24 4 false
    [(0x8080008040000010, .force 18 33 (.fork 50 34 51)),
    (0x767c711ea013d000, .force 23 63 (.fork 55 4 39)),
    (0x20000000000, .force 56 40 (.fork 12 4 36))]
    [18, 23, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_388401120078d_80004210e4c2862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_388401120078d_80004210ec82862,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_388401120078d_90004210e482862,
     True.intro⟩

public theorem win_390e240120608_1008211d00048027 : Winning 19 0x390e240120608 0x1008211d00048027 :=
  nodePacked 50 4 false
    [(0xa9b00e00bba92990, .force 14 26 (.force 62 46 (.force 54 58 (.fork 6 12 22)))),
    (0x400400000001040, .force 14 26 (.force 25 13 (.force 57 41 (.force 21 29 (.force 61 53 (.force 23 22 (.fork 55 4 7))))))),
    (0x4000000004404000, .force 8 11 (.force 12 6 (.force 25 13 (.force 29 21 (.force 63 46 (.force 53 58 (.fork 57 41 61)))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_721049e040068_12080002411b8407,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_721049e040068_10480002411b8407,
     True.intro⟩

public theorem win_390e240120608_1008211d00049023 : Winning 19 0x390e240120608 0x1008211d00049023 :=
  nodePacked 21 2 false
    [(0xedb04e009dc900d0, .force 8 11 (.fork 25 13 29)),
    (0x100, .force 4 55 (.fork 25 13 29)),
    (0x22000800, .force 23 22 (.fork 55 4 7)),
    (0x4000, .force 13 25 (.force 23 22 (.fork 55 4 7)))]
    [2, 13, 50, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_390e240320608_1008211d00049027,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_390e240320608_1008211d0004b023,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_390e240320608_100c211d00049023,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_390e240320608_1048211d00049023,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_390e240320608_1208211d00049023,
     True.intro⟩

public theorem win_390e240120608_100c211d00048023 : Winning 19 0x390e240120608 0x100c211d00048023 :=
  nodePacked 2 4 false
    [(0xedb04e00bfe92990, .fork 6 12 14),
    (0x40, .force 8 11 (.force 25 13 (.force 42 59 (.force 22 62 (.fork 21 23 29))))),
    (0x1000, .force 8 11 (.force 14 6 (.force 62 46 (.force 42 22 (.fork 25 13 59))))),
    (0x4000, .force 8 11 (.force 12 6 (.force 25 13 (.force 42 59 (.force 22 62 (.fork 21 23 29))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_390e24012060c_104c211d00048023,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_390e24012060c_120c211d00048023,
     True.intro⟩

public theorem win_390e240120608_1048211d00048023 : Winning 19 0x390e240120608 0x1048211d00048023 :=
  nodePacked 57 2 false
    [(0xedb04c00bde959d0, .fork 25 13 41),
    (0x2000, .force 25 41 (.force 21 29 (.force 61 53 (.force 23 22 (.fork 55 4 7))))),
    (0x2000000, .force 53 61 (.force 63 58 (.force 23 43 (.force 21 22 (.fork 55 4 7))))),
    (0x20000000000, .force 25 13 (.force 21 29 (.force 61 53 (.force 23 22 (.fork 55 4 7)))))]
    [2, 50] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2a480297020061_84010004288d120e,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2a480297020061_84050004288d120a,
     True.intro⟩

public theorem win_390e240120608_1208211d00048023 : Winning 19 0x390e240120608 0x1208211d00048023 :=
  nodePacked 54 2 false
    [(0xedb04e00bfa96990, .fork 6 12 22),
    (0x400040, .force 8 11 (.force 25 13 (.force 29 21 (.force 28 31 (.force 24 16 (.force 26 27 (.fork 42 58 59))))))),
    (0x1000, .force 22 6 (.force 7 52 (.fork 23 21 55)))]
    [2, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2c907420840601_8401488b0002104e,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2c907420840601_8403488b0002104c,
     True.intro⟩

public theorem win_6007840a38108_9048704441015 : Winning 19 0x6007840a38108 0x9048704441015 :=
  nodePacked 62 1 false
    [(0xbbf0fb0099184ae2, .fork 25 13 29),
    (0x22002400, .force 58 54 (.force 60 45 (.fork 63 43 61)))]
    [58] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2008484943b005_88080020b6a84028,
     True.intro⟩

public theorem win_6007840a38108_4009008704441015 : Winning 19 0x6007840a38108 0x4009008704441015 :=
  nodePacked 42 1 false
    [(0xbff0fb0099184ee2, .fork 25 13 29),
    (0x2000, .fork 25 29 59),
    (0x2000000, .force 41 44 (.fork 43 40 63)),
    (0x20000000, .fork 25 13 59)]
    [] (by decide +kernel)
    True.intro

public theorem win_9022082615c04_80040050240880eb : Winning 19 0x9022082615c04 0x80040050240880eb :=
  nodePacked 4 8 false
    [(0x80000000100, .force 23 20 (.force 45 33 (.force 62 42 (.force 46 30 (.force 44 47 (.force 60 28 (.fork 57 9 54))))))),
    (0x200000000000200, .force 13 49 (.force 42 62 (.force 59 8 (.fork 43 27 40)))),
    (0x7df2f58f59162000, .fork 9 8 57)]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9022082615c14_80040050248880eb,
     True.intro⟩

public theorem win_9022082615c10_80040050240880eb : Winning 19 0x9022082615c10 0x80040050240880eb :=
  nodePacked 2 8 false
    [(0x80000000100, .force 23 20 (.force 45 33 (.force 62 42 (.force 46 30 (.force 44 47 (.force 60 28 (.fork 57 9 54))))))),
    (0x200000000000200, .force 13 49 (.force 42 62 (.force 59 8 (.fork 43 27 40)))),
    (0x7df2f58f59162000, .fork 9 8 57)]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9022082615c14_80040050248880eb,
     True.intro⟩

public theorem win_9022082615c10_80040050248880e9 : Winning 19 0x9022082615c10 0x80040050248880e9 :=
  nodePacked 43 1 false
    [(0x200000000000204, .force 1 61 (.force 59 27 (.fork 42 8 40))),
    (0x100, .force 59 27 (.force 57 9 (.force 56 58 (.fork 60 52 54)))),
    (0x7d72f50f59162000, .fork 9 8 57)]
    [1, 39, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_905401468a380_100200a04211107d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_905401468a380_100200b042111079,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_905401468a380_101200a042111079,
     True.intro⟩

public theorem win_9022082617c00_80060050240882a9 : Winning 19 0x9022082617c00 0x80060050240882a9 :=
  nodePacked 42 1 false
    [(0x3ff0f18f59160102, .fork 2 6 62),
    (0x4, .force 1 61 (.force 59 8 (.fork 43 27 40))),
    (0x10, .force 6 2 (.force 1 61 (.force 59 8 (.fork 43 27 40)))),
    (0x4000000000800000, .force 43 40 (.fork 59 8 27)),
    (0x80000000000, .force 23 20 (.fork 2 6 62))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9062082617c00_80060050240882e9,
     True.intro⟩

public theorem win_902e052218014_108400140c561021 : Winning 19 0x902e052218014 0x108400140c561021 :=
  nodePacked 40 1 false
    [(0xef726003a1886fca, .force 35 44 (.fork 43 42 47)),
    (0x9c0800000000, .force 13 49 (.force 29 31 (.fork 45 33 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_902e442218018_8404100c461027 : Winning 19 0x902e442218018 0x8404100c461027 :=
  nodePacked 62 6 false
    [(0xbb72d900b19049c0, .force 33 45 (.fork 35 19 32)),
    (0x200, .force 13 49 (.force 33 45 (.fork 35 19 32))),
    (0x800002000, .force 9 57 (.fork 45 33 60)),
    (0x80000, .force 33 45 (.fork 35 32 44)),
    (0x100000000, .force 33 45 (.fork 35 19 44)),
    (0x200200000000, .force 49 13 (.force 9 57 (.fork 35 19 44)))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_91c60c0201219_b080e20a02008142,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_91c60c0201219_d080e20a02008142,
     True.intro⟩

public theorem win_9035072208120_1130002084523011 : Winning 19 0x9035072208120 0x1130002084523011 :=
  nodePacked 7 1 false
    [(0xee06ec86098d4e4e, .fork 44 32 35),
    (0x100900000000, .fork 42 43 59)]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_90350722081a0_1170002084523011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_90350722081a0_11b0002084523011,
     True.intro⟩

public theorem win_9035072208120_1170000084523011 : Winning 19 0x9035072208120 0x1170000084523011 :=
  nodePacked 55 1 false
    [(0xee06ec86098d4e4e, .fork 44 32 35),
    (0x100900000080, .force 37 39 (.fork 42 43 59))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_9154043488070_1040002114375081,
     True.intro⟩

public theorem win_9035072208120_11b0000084523011 : Winning 19 0x9035072208120 0x11b0000084523011 :=
  nodePacked 54 1 false
    [(0xee06fc0f018d4e4e, .fork 39 27 37),
    (0x8008000000, .fork 44 32 35)]
    [7, 37] (by decide +kernel)
    ⟨moveForcesPacked 37 39 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_9154047428070_10400021983d5081),
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_9154043428070_10400021143d5081,
     True.intro⟩

public theorem win_905401468a102_100200b04211101d : Winning 19 0x905401468a102 0x100200b04211101d :=
  nodePacked 52 5 false
    [(0xcfa4f00fa9864ea0, .force 6 54 (.fork 41 43 61)),
    (0x20400a0000000000, .force 10 58 (.fork 9 5 11))]
    [6] (by decide +kernel)
    ⟨moveForcesPacked 9 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1905401468a302_100200b04211107d),
     True.intro⟩

public theorem win_905401468a102_101200a04211101d : Winning 19 0x905401468a102 0x101200a04211101d :=
  nodePacked 36 5 false
    [(0x400000000000e20, .force 6 54 (.fork 41 43 61)),
    (0xebe4fa0fa9864080, .force 10 58 (.fork 9 5 11))]
    [6] (by decide +kernel)
    ⟨moveForcesPacked 9 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_905501468a302_101200a04211107d),
     True.intro⟩

public theorem win_905401468a300_100200a042111079 : Winning 19 0x905401468a300 0x100200a042111079 :=
  nodePacked 7 1 false
    [(0x400000000000402, .force 2 62 (.force 56 24 (.fork 41 11 43))),
    (0x800, .force 56 24 (.force 58 10 (.force 59 57 (.fork 63 53 55)))),
    (0xebe4fa0fa9864000, .fork 10 11 58)]
    [2, 36, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_905401468a380_100200a04211107d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_905401468a380_100200b042111079,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_905401468a380_101200a042111079,
     True.intro⟩

public theorem win_905401468a300_100200b042111059 : Winning 19 0x905401468a300 0x100200b042111059 :=
  nodePacked 52 1 false
    [(0x2, .force 2 62 (.fork 10 11 58)),
    (0x80, .force 5 1 (.force 2 62 (.fork 10 11 58))),
    (0x400000000000c00, .force 41 43 (.fork 1 5 61)),
    (0xebe4fa0fa9864000, .fork 10 11 58)]
    [2, 5] (by decide +kernel)
    ⟨moveForcesPacked 1 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1905401468a302_100200b04211107d),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1905401468a300_100200b042111079,
     True.intro⟩

public theorem win_905401468a300_101200a042111059 : Winning 19 0x905401468a300 0x101200a042111059 :=
  nodePacked 36 1 false
    [(0x400000000000c02, .force 2 62 (.force 44 32 (.fork 41 35 43))),
    (0x80, .force 5 1 (.force 2 62 (.fork 10 11 58))),
    (0xebe4fa0fa9864000, .fork 10 11 58)]
    [2, 5] (by decide +kernel)
    ⟨moveForcesPacked 1 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_905501468a302_101200a04211107d),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_905501468a300_101200a042111079,
     True.intro⟩

public theorem win_905501468a100_101200a04211101d : Winning 19 0x905501468a100 0x101200a04211101d :=
  nodePacked 1 5 false
    [(0x400000000000e20, .force 6 54 (.fork 41 43 61)),
    (0xebe4fa0fa9864080, .force 10 58 (.fork 9 5 11))]
    [6] (by decide +kernel)
    ⟨moveForcesPacked 9 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_905501468a302_101200a04211107d),
     True.intro⟩

public theorem win_905501468a100_101200a042111059 : Winning 19 0x905501468a100 0x101200a042111059 :=
  nodePacked 9 1 false
    [(0x400000000000c02, .force 2 62 (.force 44 32 (.fork 41 35 43))),
    (0x80, .force 5 1 (.force 2 62 (.fork 10 11 58))),
    (0xebe4fa0fa9864000, .fork 10 11 58)]
    [2, 5] (by decide +kernel)
    ⟨moveForcesPacked 1 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_905501468a302_101200a04211107d),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_905501468a300_101200a042111079,
     True.intro⟩

end TicTacToe.Qubic
