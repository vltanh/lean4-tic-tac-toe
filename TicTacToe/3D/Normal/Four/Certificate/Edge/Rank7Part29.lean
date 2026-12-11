module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_6002304001_100800840b000 : Winning 26 0x6002304001 0x100800840b000 :=
  nodePacked 51 1 false
    [(0xfff6ff0bd48d0ffe, .fork 17 29 34),
    (0x420020000, .force 55 4 (.fork 63 42 59))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1006004c02008_800100920d000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1006004c02008_800900120d000,
     True.intro⟩

public theorem win_6002304001_100900040b000 : Winning 26 0x6002304001 0x100900040b000 :=
  nodePacked 24 1 false
    [(0xfff2ff0ff08f0ffe, .fork 26 27 50),
    (0x4000004000000, .force 42 63 (.force 8 59 (.fork 40 56 60))),
    (0x8000000000000, .force 27 26 (.force 40 60 (.force 42 63 (.fork 8 56 59))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6003304001_100900840b000,
     True.intro⟩

public theorem win_6002304001_900800040b000 : Winning 26 0x6002304001 0x900800040b000 :=
  nodePacked 27 1 false
    [(0xfff0ff0ff08f0ffe, .fork 26 24 50),
    (0x4000000, .force 42 63 (.force 59 8 (.force 43 11 (.fork 40 41 60)))),
    (0x1000000000, .force 24 26 (.force 42 63 (.force 40 60 (.fork 8 56 59)))),
    (0x2000000000000, .force 50 26 (.force 42 63 (.force 59 8 (.force 43 11 (.fork 40 41 60)))))]
    [24, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6005c02008_900100820d000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6005c02008_b00100020d000,
     True.intro⟩

public theorem win_6002304008_800467 : Winning 26 0x6002304008 0x800467 :=
  nodePacked 15 4 false
    [(0x2000000001010, .force 7 11 (.fork 26 48 50)),
    (0x80, .force 4 55 (.force 39 36 (.fork 13 12 49))),
    (0xfffdff9ffd4f0b00, .fork 13 12 49)]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600230c008_802467,
     True.intro⟩

public theorem win_6002308001_1008001407000 : Winning 26 0x6002308001 0x1008001407000 :=
  nodePacked 36 1 false
    [(0xff6eff0ffc8f0fee, .fork 4 52 55),
    (0x90000000000010, .fork 5 10 53)]
    [] (by decide +kernel)
    True.intro

public theorem win_6002308001_1009000407000 : Winning 26 0x6002308001 0x1009000407000 :=
  nodePacked 24 1 false
    [(0xffdeff0ffc8f0bde, .fork 5 10 53),
    (0x20000000000420, .force 26 27 (.fork 16 28 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002318000_1000008403011 : Winning 26 0x6002318000 0x1000008403011 :=
  nodePacked 8 1 false
    [(0xfff6ff8b00884eee, .force 29 17 (.force 31 26 (.fork 28 24 30))),
    (0x8000471060000, .force 36 39 (.force 42 59 (.force 47 32 (.fork 31 26 63)))),
    (0x84000000, .force 36 39 (.force 24 28 (.force 42 59 (.force 32 47 (.fork 40 44 56))))),
    (0x1000000000, .force 24 28 (.force 42 59 (.force 47 32 (.fork 31 26 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002402104_204000000d011 : Winning 26 0x6002402104 0x204000000d011 :=
  nodePacked 21 1 false
    [(0x222822040000024a, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))),
    (0xddd5d99bdd9d0c80, .force 5 53 (.force 1 9 (.force 29 17 (.fork 61 41 45)))),
    (0x20000, .force 7 52 (.force 28 19 (.force 5 53 (.force 1 9 (.force 61 41 (.force 20 23 (.force 16 24 (.force 29 45 (.fork 31 26 30))))))))),
    (0x20000000, .force 5 53 (.force 9 1 (.force 57 41 (.force 54 6 (.force 52 7 (.force 20 23 (.force 60 51 (.force 28 19 (.force 24 16 (.fork 56 40 48))))))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6002602104_204000000d031,
     True.intro⟩

public theorem win_6002404003_7000000b010 : Winning 26 0x6002404003 0x7000000b010 :=
  nodePacked 43 2 false
    [(0x4000000000044c, .force 26 50 (.force 18 30 (.force 27 24 (.force 19 28 (.force 31 23 (.fork 16 17 21)))))),
    (0xffbff09ffdbf0ba0, .force 6 54 (.fork 2 3 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002404003_e000000b010 : Winning 26 0x6002404003 0xe000000b010 :=
  nodePacked 40 2 false
    [(0x4000000000044c, .force 26 50 (.force 20 60 (.force 28 19 (.fork 24 16 27)))),
    (0xffbff09ffdbf0ba0, .force 6 54 (.fork 2 3 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002408003_70000003014 : Winning 26 0x6002408003 0x70000003014 :=
  nodePacked 43 3 false
    [(0xfb0ff09ff99f0b08, .force 5 10 (.force 53 21 (.force 52 7 (.fork 54 6 55)))),
    (0x4e00000042044e0, .force 19 28 (.force 39 36 (.force 35 47 (.fork 51 3 27)))),
    (0x10000000000000, .force 5 10 (.force 21 53 (.force 17 29 (.force 51 34 (.fork 39 27 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002408003_70000007010 : Winning 26 0x6002408003 0x70000007010 :=
  nodePacked 43 2 false
    [(0x10000000000ccc, .force 19 28 (.force 26 48 (.force 18 30 (.force 17 16 (.force 29 21 (.force 51 34 (.fork 27 24 39))))))),
    (0xffeff09ffdbf0320, .force 3 2 (.fork 7 11 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002408003_e0000003014 : Winning 26 0x6002408003 0xe0000003014 :=
  nodePacked 40 3 false
    [(0xffe6f00ff0af4fe8, .force 39 36 (.force 27 51 (.fork 26 24 48))),
    (0x100000, .force 36 39 (.force 32 44 (.fork 48 16 26))),
    (0x1900900d000000, .force 20 60 (.force 21 23 (.fork 5 10 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002408003_e0000007010 : Winning 26 0x6002408003 0xe0000007010 :=
  nodePacked 40 2 false
    [(0x10000000000ccc, .force 36 39 (.force 32 44 (.fork 48 16 26))),
    (0xffeff09ffdbf0320, .force 3 2 (.fork 7 11 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002408082_2018020004200800 : Winning 26 0x6002408082 0x2018020004200800 :=
  nodePacked 56 0 false
    [(0xcc05fd8f798e550d, .force 6 54 (.force 5 4 (.fork 13 9 49))),
    (0x270, .force 36 39 (.force 13 49 (.force 12 14 (.force 28 19 (.force 44 60 (.force 40 32 (.fork 24 8 48))))))),
    (0x2000000002000, .force 6 54 (.force 5 4 (.force 0 10 (.force 2 3 (.force 42 62 (.force 32 47 (.force 8 59 (.force 40 24 (.fork 36 39 44))))))))),
    (0x10c0001000100000, .force 13 49 (.force 5 9 (.force 10 0 (.force 14 12 (.fork 6 2 4)))))]
    [16, 31, 53, 57] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_1046182000002_2000820004211800,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_1046182000002_2100820004211000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_1046182000002_2000a20004211000,
     moveForcesPacked 49 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_1046182002002_2002820024211000),
     True.intro⟩

public theorem win_6002408082_2018020004210000 : Winning 26 0x6002408082 0x2018020004210000 :=
  nodePacked 31 0 false
    [(0xdc80fd9f799e550d, .force 13 49 (.force 5 9 (.fork 6 4 54))),
    (0x367000000002270, .force 11 3 (.force 19 28 (.force 23 27 (.fork 39 36 55))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_6014200015_4080040002488100,
     True.intro⟩

public theorem win_6002408082_2018020084200000 : Winning 26 0x6002408082 0x2018020084200000 :=
  nodePacked 16 0 false
    [(0xdee5fd9d0990577d, .force 19 28 (.force 17 18 (.fork 49 13 33))),
    (0x20002700e2000, .force 6 54 (.force 5 4 (.force 0 10 (.fork 3 2 11)))),
    (0x100000000000000, .force 11 3 (.force 19 28 (.force 17 18 (.fork 49 13 33))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6002418082_2018020084200800,
     True.intro⟩

public theorem win_6002418080_18020084200002 : Winning 26 0x6002418080 0x18020084200002 :=
  nodePacked 61 0 false
    [(0xdee0fd0560040775, .force 36 39 (.force 28 19 (.force 13 49 (.force 12 14 (.fork 24 20 48))))),
    (0x8819880008, .force 6 54 (.force 5 4 (.force 13 49 (.force 14 12 (.fork 10 0 2))))),
    (0x1000, .force 6 54 (.force 5 4 (.force 19 28 (.force 18 17 (.force 0 10 (.force 48 32 (.fork 3 11 33))))))),
    (0x6000200026000, .force 6 54 (.force 5 4 (.force 36 39 (.force 28 19 (.force 0 10 (.force 48 32 (.fork 24 12 20))))))),
    (0x100001000100000, .force 11 3 (.force 54 6 (.force 13 49 (.force 12 14 (.force 45 29 (.force 60 30 (.fork 28 19 44))))))),
    (0x1000000000000, .force 49 13 (.force 19 28 (.force 6 54 (.force 5 4 (.force 11 3 (.force 10 0 (.force 2 14 (.force 8 9 (.fork 42 59 62)))))))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_1000402109208_1208012000020041,
     True.intro⟩

public theorem win_6002418080_18020084200800 : Winning 26 0x6002418080 0x18020084200800 :=
  nodePacked 56 0 false
    [(0xcc00fd9779960505, .force 6 54 (.force 13 49 (.force 12 14 (.force 9 3 (.fork 5 1 4))))),
    (0x1008, .force 6 54 (.force 5 4 (.force 0 10 (.force 32 48 (.force 42 47 (.force 8 59 (.force 40 24 (.fork 36 39 44)))))))),
    (0x12e2000000006070, .force 36 39 (.force 28 19 (.force 24 20 (.force 40 8 (.force 32 44 (.fork 48 0 12)))))),
    (0x5000800080200, .force 6 54 (.force 5 4 (.force 10 0 (.force 14 2 (.fork 13 12 49)))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_1046182000800_100820004211002,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_1046182000800_2100820004211000,
     True.intro⟩

public theorem win_6002418080_2018020084200000 : Winning 26 0x6002418080 0x2018020084200000 :=
  nodePacked 1 0 false
    [(0xdee5fd9d0990577d, .force 19 28 (.force 17 18 (.fork 49 13 33))),
    (0x20002700e2000, .force 6 54 (.force 5 4 (.force 0 10 (.fork 3 2 11)))),
    (0x100000000000000, .force 11 3 (.force 19 28 (.force 17 18 (.fork 49 13 33))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6002418082_2018020084200800,
     True.intro⟩

public theorem win_6002448002_800480008d : Winning 26 0x6002448002 0x800480008d :=
  nodePacked 55 4 false
    [(0x7f75f71ff93b0f70, .force 13 49 (.fork 12 14 51)),
    (0xa000000007000, .force 19 28 (.force 17 16 (.fork 21 4 29)))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_24100621080_1000002010471,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_24100621080_1000002018071,
     True.intro⟩

public theorem win_6002448002_8000800400008d : Winning 26 0x6002448002 0x8000800400008d :=
  nodePacked 23 4 false
    [(0xff75ff1ff93b0f70, .force 13 49 (.fork 12 14 51)),
    (0xa000000007000, .force 21 20 (.force 17 29 (.fork 19 16 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002448004_800480008b : Winning 26 0x6002448004 0x800480008b :=
  nodePacked 55 4 false
    [(0x3f7bb31bf93b7f70, .force 34 50 (.fork 42 46 62)),
    (0x4004440400000000, .force 13 49 (.fork 12 14 51))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_24000631080_1000102000471,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_24000631080_1000102008071,
     True.intro⟩

public theorem win_6002448004_8004802089 : Winning 26 0x6002448004 0x8004802089 :=
  nodePacked 55 1 false
    [(0x3f7bb31bf93b5f72, .force 34 50 (.fork 42 46 62)),
    (0x4004440400000000, .force 54 6 (.force 53 52 (.fork 21 4 5)))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_24000631080_1100002000471,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_24000631080_1100002008071,
     True.intro⟩

public theorem win_6002448004_8000800400008b : Winning 26 0x6002448004 0x8000800400008b :=
  nodePacked 23 4 false
    [(0xbf7bbb1bf93b7f70, .force 34 50 (.fork 42 46 62)),
    (0x4004440400000000, .force 13 49 (.fork 12 14 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002448004_80008004002089 : Winning 26 0x6002448004 0x80008004002089 :=
  nodePacked 23 1 false
    [(0xbf7bbb1bf93b5f72, .force 34 50 (.fork 42 46 62)),
    (0x4004440400000000, .force 19 28 (.force 17 16 (.fork 21 20 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002a08001_b000018000100020 : Winning 26 0x6002a08001 0xb000018000100020 :=
  nodePacked 62 1 false
    [(0x777fe1ffd4f6ece, .force 4 55 (.fork 12 8 51)),
    (0x888000000001110, .force 26 48 (.force 31 16 (.fork 27 19 24)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002a08001_d000018000100020 : Winning 26 0x6002a08001 0xd000018000100020 :=
  nodePacked 61 1 false
    [(0xffdde1fdd4d5fde, .force 13 49 (.fork 29 17 45)),
    (0x2200020022000, .force 4 55 (.fork 12 8 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002c02002_200800010102c : Winning 26 0x6002c02002 0x200800010102c :=
  nodePacked 41 0 false
    [(0xddfddd1ddd0fcdd1, .force 9 57 (.force 61 21 (.fork 45 29 33))),
    (0x200000000000200, .force 6 54 (.force 61 21 (.fork 45 29 33))),
    (0x200000, .force 7 52 (.force 45 33 (.force 29 61 (.force 28 19 (.force 30 31 (.force 15 60 (.fork 26 18 48))))))),
    (0x200200000000, .force 19 28 (.force 31 27 (.force 21 61 (.force 17 29 (.fork 16 18 26)))))]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_6016210040_41100080141020,
     moveForcesPacked 19 28 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 44 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 57 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 6 54 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_200701e214040_45108081183020)))),
     True.intro⟩

public theorem win_6002c48000_8000800400008b : Winning 26 0x6002c48000 0x8000800400008b :=
  nodePacked 2 4 false
    [(0xbf7bbb1bf93b7f70, .force 34 50 (.fork 42 46 62)),
    (0x4004440400000000, .force 13 49 (.fork 12 14 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002c48000_8000800400008d : Winning 26 0x6002c48000 0x8000800400008d :=
  nodePacked 1 4 false
    [(0xff75ff1ff93b0f70, .force 13 49 (.fork 12 14 51)),
    (0xa000000007000, .force 21 20 (.force 17 29 (.fork 19 16 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6003208400_1400040014003000 : Winning 26 0x6003208400 0x1400040014003000 :=
  nodePacked 44 0 false
    [(0x20000000000021, .force 36 39 (.force 40 32 (.force 8 56 (.force 9 11 (.fork 41 35 57))))),
    (0xebdfeb9fe8df4bde, .fork 5 0 53)]
    [] (by decide +kernel)
    True.intro

public theorem win_6003208400_1400140004003000 : Winning 26 0x6003208400 0x1400140004003000 :=
  nodePacked 28 0 false
    [(0x20000000000021, .force 20 16 (.fork 22 19 23)),
    (0xebdfeb9fe8df4bde, .fork 5 0 53)]
    [] (by decide +kernel)
    True.intro

public theorem win_6006200014_84070010001000 : Winning 26 0x6006200014 0x84070010001000 :=
  nodePacked 43 0 false
    [(0x6f7a600668ce6feb, .force 31 16 (.force 39 36 (.force 47 35 (.fork 15 48 63)))),
    (0x8001800981018000, .force 5 53 (.force 7 6 (.force 36 39 (.fork 52 20 22)))),
    (0x9000100000, .force 5 53 (.force 7 6 (.force 15 48 (.force 24 27 (.force 3 11 (.fork 0 1 10))))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006400082_128e0080008000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006400082_80120e0080008000,
     True.intro⟩

public theorem win_6006200014_840e0010001000 : Winning 26 0x6006200014 0x840e0010001000 :=
  nodePacked 40 0 false
    [(0xef0be00fe98fed03, .force 5 53 (.force 7 6 (.force 52 22 (.fork 36 20 39)))),
    (0x70000000500268, .force 16 31 (.force 36 39 (.force 48 15 (.fork 32 0 44)))),
    (0x9000000080, .force 5 53 (.force 13 49 (.force 1 9 (.force 3 0 (.force 16 31 (.force 48 15 (.force 18 33 (.fork 17 19 29))))))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16006200014_841e0010001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16006200014_10840e0010001000,
     True.intro⟩

public theorem win_6006200014_84160010001000 : Winning 26 0x6006200014 0x84160010001000 :=
  nodePacked 60 0 false
    [(0xee6ae00fe9cf0feb, .force 48 15 (.force 52 56 (.fork 36 20 39))),
    (0x100000000a000, .force 36 39 (.force 52 20 (.force 5 53 (.fork 7 6 22)))),
    (0x110009000104000, .force 13 49 (.force 29 17 (.force 45 61 (.fork 15 30 48))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_24102608002_2000140004000c88,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_24102608002_2400140004000888,
     True.intro⟩

public theorem win_6006200014_1084060010001000 : Winning 26 0x6006200014 0x1084060010001000 :=
  nodePacked 44 0 false
    [(0xef0be00fe98fed03, .force 5 53 (.force 7 6 (.force 36 39 (.fork 52 20 22)))),
    (0x700090001002e0, .force 13 49 (.force 16 31 (.force 48 15 (.force 0 32 (.force 3 1 (.force 18 33 (.fork 17 19 29)))))))]
    [3, 22, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22804600102_2108044000081008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22804600102_2108044002080008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22804600102_2108044400080008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22804600102_2108444000080008,
     True.intro⟩

public theorem win_6006200208_1000220200408040 : Winning 26 0x6006200208 0x1000220200408040 :=
  nodePacked 30 0 false
    [(0xefffdd9d099c7db7, .force 31 16 (.fork 29 17 28)),
    (0xb0030000, .force 5 53 (.fork 13 1 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006200404_4000041001409000 : Winning 26 0x6006200404 0x4000041001409000 :=
  nodePacked 48 0 false
    [(0xbffafb8ff89f2bbb, .fork 14 6 50),
    (0x4000000004040, .force 13 49 (.force 16 31 (.force 0 32 (.force 5 53 (.fork 1 3 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006200404_4008048001408000 : Winning 26 0x6006200404 0x4008048001408000 :=
  nodePacked 27 0 false
    [(0xbff3fb1ff09f3bbb, .fork 14 6 50),
    (0x4040, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x4000000000000, .force 6 14 (.force 5 53 (.fork 4 7 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006200408_8060000418004 : Winning 26 0x6006200408 0x8060000418004 :=
  nodePacked 62 0 false
    [(0x3705f01ff11e4901, .force 5 53 (.force 4 55 (.force 6 7 (.force 9 12 (.fork 13 1 49))))),
    (0x8802008000803202, .force 27 24 (.force 55 4 (.force 53 5 (.force 54 52 (.fork 50 14 58))))),
    (0x90000000000090, .force 14 50 (.force 46 30 (.force 29 17 (.force 63 12 (.force 49 13 (.force 53 5 (.fork 61 57 60))))))),
    (0x60000008000060, .force 39 36 (.force 55 4 (.force 14 50 (.force 46 30 (.force 29 17 (.force 63 12 (.fork 23 7 43)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_26082440001_410040004211008,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_26082440001_10040004211408,
     True.intro⟩

public theorem win_6006200408_8060000418040 : Winning 26 0x6006200408 0x8060000418040 :=
  nodePacked 43 0 false
    [(0x3f77710f791e7b23, .force 39 36 (.force 23 63 (.fork 55 4 7))),
    (0x8080809080800090, .force 27 24 (.force 5 53 (.force 13 49 (.force 9 1 (.fork 11 8 59)))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006400201_1060000281022,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006400201_2001060000281020,
     True.intro⟩

public theorem win_6006200408_8070000418000 : Winning 26 0x6006200408 0x8070000418000 :=
  nodePacked 43 0 false
    [(0x3f67e00ef90e7b63, .force 39 36 (.force 55 4 (.fork 23 7 63))),
    (0x8090101100900090, .force 5 53 (.force 13 49 (.force 9 1 (.force 6 12 (.fork 14 2 50))))),
    (0x8000000000, .force 27 24 (.force 5 53 (.force 4 55 (.force 14 50 (.fork 6 2 7)))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006400201_10e0000281002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006400201_20010e0000281000,
     True.intro⟩

public theorem win_6006200408_80e0000418000 : Winning 26 0x6006200408 0x80e0000418000 :=
  nodePacked 40 0 false
    [(0x2004200220024001, .force 4 55 (.force 5 53 (.force 6 7 (.force 9 12 (.fork 13 1 49))))),
    (0x2000008002002, .force 39 36 (.force 4 55 (.force 5 53 (.force 6 7 (.fork 14 2 50))))),
    (0x9ff1d01dd19c1bb0, .force 17 29 (.force 49 13 (.force 14 50 (.force 1 33 (.fork 2 0 6))))),
    (0x40, .force 5 53 (.force 13 49 (.force 9 1 (.force 8 11 (.fork 24 27 56))))),
    (0x8000000000, .force 27 24 (.force 4 55 (.force 5 53 (.force 14 50 (.fork 6 2 7)))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16006200408_80e0000418004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16006200408_40080e0000418000,
     True.intro⟩

public theorem win_6006200408_9060000408004 : Winning 26 0x6006200408 0x9060000408004 :=
  nodePacked 62 0 false
    [(0xbb02f01ff19f0bc3, .force 50 14 (.force 55 4 (.force 54 58 (.fork 53 5 52)))),
    (0x4f0000000003030, .force 31 16 (.force 29 17 (.force 30 28 (.fork 14 46 50)))),
    (0x4000, .force 31 16 (.force 39 36 (.force 55 4 (.force 23 7 (.fork 27 19 24))))),
    (0x8000000, .force 39 36 (.force 50 14 (.force 53 5 (.force 54 58 (.fork 55 4 52))))),
    (0x8000000000, .force 27 24 (.force 55 4 (.force 50 14 (.force 54 58 (.fork 53 5 52))))),
    (0x4000000000000, .force 49 13 (.force 31 16 (.force 39 36 (.force 55 4 (.force 23 7 (.fork 27 19 24))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_26082440001_1400040004211008,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_26082440001_1000040004211408,
     True.intro⟩

public theorem win_6006200408_9070000408000 : Winning 26 0x6006200408 0x9070000408000 :=
  nodePacked 43 0 false
    [(0x3f60e00ef80f6b63, .force 39 36 (.force 55 4 (.fork 23 7 63))),
    (0x90108000000090, .force 27 24 (.force 31 16 (.fork 23 19 63))),
    (0x8000001001801000, .force 14 50 (.force 49 13 (.force 2 6 (.force 1 0 (.fork 17 29 33))))),
    (0x4000100100000, .force 49 13 (.force 27 24 (.force 23 63 (.fork 31 16 19)))),
    (0x2000000000000, .force 50 14 (.force 55 4 (.force 39 36 (.fork 23 7 63))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006400201_90e0000201002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006400201_20090e0000201000,
     True.intro⟩

public theorem win_6006200408_90e0000408000 : Winning 26 0x6006200408 0x90e0000408000 :=
  nodePacked 40 0 false
    [(0x328032003, .force 39 36 (.force 4 55 (.force 5 53 (.force 6 7 (.fork 14 2 50))))),
    (0xbff0f01cd19c1bb0, .force 14 50 (.force 49 13 (.force 2 6 (.force 1 0 (.fork 17 29 33))))),
    (0x4040, .force 27 24 (.force 31 16 (.force 23 19 (.force 55 4 (.fork 39 7 36))))),
    (0x8000000000, .force 27 24 (.force 4 55 (.force 5 53 (.force 16 31 (.force 14 50 (.force 49 13 (.fork 6 2 7))))))),
    (0x2000000000000, .force 50 14 (.force 4 55 (.force 5 53 (.force 6 7 (.force 12 9 (.force 8 0 (.fork 24 27 56))))))),
    (0x4000000000000, .force 49 13 (.force 4 55 (.force 5 53 (.force 6 7 (.force 2 14 (.force 12 9 (.fork 0 1 8)))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16006200408_90e0000408004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16006200408_40090e0000408000,
     True.intro⟩

public theorem win_6006200408_4008060000418000 : Winning 26 0x6006200408 0x4008060000418000 :=
  nodePacked 2 0 false
    [(0xbff3f09fe08e3bb3, .force 27 24 (.fork 14 6 50)),
    (0x4000019104040, .force 39 36 (.force 1 0 (.force 5 53 (.fork 13 9 49))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600620040c_4008070000418000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600620040c_40080e0000418000,
     True.intro⟩

public theorem win_6006200408_4009060000408000 : Winning 26 0x6006200408 0x4009060000408000 :=
  nodePacked 2 0 false
    [(0xbff0f01ff19f3bb3, .fork 14 6 50),
    (0x4000000000040, .force 49 13 (.force 17 29 (.fork 1 0 33))),
    (0x8004000, .force 39 36 (.force 1 0 (.force 17 29 (.fork 49 13 33)))),
    (0x8000000000, .force 27 24 (.fork 14 6 50)),
    (0x2000000000000, .force 50 14 (.force 17 29 (.force 18 34 (.fork 16 19 31))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600620040c_4009070000408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600620040c_40090e0000408000,
     True.intro⟩

public theorem win_6006300004_100080101b : Winning 26 0x6006300004 0x100080101b :=
  nodePacked 8 5 false
    [(0x7ffff78f6046eca0, .force 24 27 (.fork 16 28 31)),
    (0x99090000, .force 48 15 (.force 14 50 (.force 42 59 (.fork 10 6 58))))]
    [6, 9, 43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300104_100080105b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300104_100080121b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300104_8100080101b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300104_800000100080101b,
     True.intro⟩

public theorem win_6006300004_100080104b : Winning 26 0x6006300004 0x100080104b :=
  nodePacked 9 4 false
    [(0x7ffff78f6046eca0, .force 24 27 (.fork 16 28 31)),
    (0x100, .force 4 55 (.force 16 31 (.fork 24 27 28))),
    (0x99090000, .force 48 15 (.force 14 50 (.force 49 13 (.force 57 41 (.fork 53 5 61)))))]
    [4, 43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300204_100080105b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300204_8100080104b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300204_800000100080104b,
     True.intro⟩

public theorem win_6006300004_100080120b : Winning 26 0x6006300004 0x100080120b :=
  nodePacked 6 4 false
    [(0x20, .force 13 49 (.fork 14 10 50)),
    (0xa1000000000080, .force 24 27 (.fork 16 28 31)),
    (0x100, .force 4 55 (.fork 5 7 53)),
    (0x7f5ef78ff84fec00, .force 5 53 (.fork 4 7 55)),
    (0x1000000, .force 48 15 (.fork 14 10 50))]
    [4, 43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300044_100080121b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300044_8100080120b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300044_800000100080120b,
     True.intro⟩

public theorem win_6006300004_2104040000b : Winning 26 0x6006300004 0x2104040000b :=
  nodePacked 60 4 false
    [(0xeffffd8f208efff0, .force 24 27 (.fork 16 28 31)),
    (0x99010000, .force 12 51 (.force 14 50 (.fork 13 15 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006300004_8100080100b : Winning 26 0x6006300004 0x8100080100b :=
  nodePacked 63 4 false
    [(0x77fff78f6046e4a0, .force 24 27 (.fork 16 28 31)),
    (0x900, .force 4 55 (.force 16 31 (.fork 24 27 28))),
    (0x800000099090000, .force 48 15 (.fork 53 5 58))]
    [4, 6, 9] (by decide +kernel)
    ⟨transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_1026082400020_84208000000080c8,
     transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_1026082400020_8420800000808048,
     transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_1026082400020_8420880000008048,
     True.intro⟩

public theorem win_6006300004_100000104040000b : Winning 26 0x6006300004 0x100000104040000b :=
  nodePacked 41 4 false
    [(0xefffdd8f208e7ff0, .force 24 27 (.fork 16 28 31)),
    (0x99018000, .force 45 33 (.force 4 55 (.force 5 53 (.force 14 50 (.fork 6 7 10))))),
    (0x200000000000, .force 15 48 (.force 24 27 (.fork 16 28 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006300004_800000100080100b : Winning 26 0x6006300004 0x800000100080100b :=
  nodePacked 43 4 false
    [(0x7fffb78f4046eca0, .force 24 27 (.fork 16 28 31)),
    (0x98090100, .force 4 55 (.force 5 53 (.force 14 50 (.fork 6 7 10)))),
    (0x1000000, .force 48 15 (.force 5 53 (.force 14 50 (.force 6 10 (.fork 4 7 55))))),
    (0x400000000000, .force 29 17 (.force 24 27 (.fork 16 28 31)))]
    [4, 6, 9, 29] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006c00002_100000800010808d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006c00002_100000800010802d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006c00002_100000800010840d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006c00002_100000804010800d,
     True.intro⟩

public theorem win_6006300008_41040400007 : Winning 26 0x6006300008 0x41040400007 :=
  nodePacked 62 4 false
    [(0xbffffb8f208efff0, .force 24 27 (.fork 16 28 31)),
    (0x99010000, .force 14 50 (.force 12 51 (.fork 15 13 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006300008_4000001040400007 : Winning 26 0x6006300008 0x4000001040400007 :=
  nodePacked 42 4 false
    [(0xbfffbb8f208ebff0, .force 24 27 (.fork 16 28 31)),
    (0x4000, .force 46 34 (.force 24 27 (.fork 16 28 31))),
    (0x400099010000, .force 14 50 (.force 13 49 (.fork 15 12 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006300200_40020000411048 : Winning 26 0x6006300200 0x40020000411048 :=
  nodePacked 60 0 false
    [(0xef2ffd0ff98eeda7, .force 36 39 (.fork 4 52 55)),
    (0x90009000000010, .force 13 49 (.fork 5 1 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006600200_2000028008009002 : Winning 26 0x6006600200 0x2000028008009002 :=
  nodePacked 51 0 false
    [(0xcff7cd1f01900dfd, .force 18 30 (.force 19 28 (.fork 16 17 31))),
    (0x10003000f00f2000, .force 14 50 (.force 7 52 (.force 4 55 (.fork 5 6 53)))),
    (0x4000, .force 13 49 (.force 6 54 (.force 7 52 (.fork 4 5 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6007400200_1021008201002 : Winning 26 0x6007400200 0x1021008201002 :=
  nodePacked 61 0 false
    [(0xdd0cfd0ff01fcd0d, .force 54 6 (.force 52 7 (.force 53 55 (.fork 49 13 57)))),
    (0x2920080008000b0, .force 54 6 (.force 50 14 (.force 62 58 (.force 18 30 (.fork 2 34 42))))),
    (0x60000000002040, .force 30 18 (.force 14 50 (.force 62 46 (.force 63 60 (.force 28 19 (.force 31 29 (.force 47 15 (.fork 42 2 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6007400200_1021008201040 : Winning 26 0x6007400200 0x1021008201040 :=
  nodePacked 42 0 false
    [(0xd3fef18ff09fe0bd, .force 8 59 (.fork 10 11 58)),
    (0xc00080000000d00, .force 2 62 (.force 18 30 (.fork 34 46 50)))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym136 (by decide +kernel) (by decide +kernel) win_24206600200_200042100041048,
     transportedSparse sym136 (by decide +kernel) (by decide +kernel) win_24206600200_200842000041048,
     True.intro⟩

public theorem win_6007400200_7020048001000 : Winning 26 0x6007400200 0x7020048001000 :=
  nodePacked 51 0 false
    [(0xff00fd0fb00fed2f, .force 54 6 (.force 36 39 (.force 52 7 (.force 4 20 (.fork 55 21 53))))),
    (0x900000003000d0, .force 19 28 (.force 35 3 (.force 39 36 (.force 47 43 (.force 42 32 (.force 10 58 (.fork 8 11 59))))))),
    (0x60009000800000, .force 19 28 (.force 3 35 (.force 7 52 (.force 11 15 (.force 8 10 (.force 42 59 (.force 34 46 (.force 0 17 (.fork 2 1 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6007400200_9028048001000 : Winning 26 0x6007400200 0x9028048001000 :=
  nodePacked 15 0 false
    [(0x90001900b30099, .force 6 54 (.force 19 28 (.force 14 50 (.force 49 13 (.force 10 2 (.force 8 11 (.fork 42 58 59))))))),
    (0xff60fd0620006d66, .force 28 19 (.force 20 16 (.force 52 7 (.force 4 36 (.fork 21 23 55))))),
    (0x20000900c0000, .force 50 14 (.force 6 54 (.force 7 52 (.force 3 11 (.force 5 4 (.force 0 10 (.fork 1 2 13))))))),
    (0x4000000000000, .force 49 13 (.force 6 54 (.force 7 52 (.force 4 5 (.force 28 19 (.force 16 20 (.fork 21 31 55)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
