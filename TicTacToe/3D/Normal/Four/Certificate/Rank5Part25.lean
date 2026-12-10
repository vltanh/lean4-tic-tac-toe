module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_601088_800000002000111 : Winning 28 0x601088 0x800000002000111 :=
  nodePacked 42 1 false
    [(0x6767f0effd0fee66, .force 23 20 (.force 43 63 (.fork 41 40 60))),
    (0x9098031000900000, .force 15 11 (.force 14 13 (.force 2 62 (.fork 6 9 10)))),
    (0x80000000000, .force 41 60 (.force 37 52 (.force 33 45 (.force 48 18 (.fork 15 11 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601088_800044002008000 : Winning 28 0x601088 0x800044002008000 :=
  nodePacked 8 0 false
    [(0x11, .force 9 6 (.force 37 52 (.force 5 53 (.force 1 13 (.fork 41 60 61))))),
    (0xf7ffbbbbfd9f6806, .force 4 0 (.fork 6 5 9)),
    (0x660, .force 0 4 (.force 1 2 (.fork 41 60 61)))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601188_800044402008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601188_800444002008000,
     True.intro⟩

public theorem win_601088_808004002000100 : Winning 28 0x601088 0x808004002000100 :=
  nodePacked 42 0 false
    [(0x80400920001, .force 37 52 (.force 5 53 (.fork 6 4 9))),
    (0x77f7f3bbfd0dee76, .force 63 0 (.fork 23 20 43))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_200440100c_b004002002000,
     True.intro⟩

public theorem win_601088_808044002000000 : Winning 28 0x601088 0x808044002000000 :=
  nodePacked 8 0 false
    [(0x7777bbbbfd9f6037, .force 9 6 (.fork 11 10 15)),
    (0x8e40, .force 0 4 (.force 20 23 (.fork 60 40 41)))]
    [34, 46, 55, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601188_808044402000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601188_808444002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601188_888044002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601188_8808044002000000,
     True.intro⟩

public theorem win_601088_888004002000000 : Winning 28 0x601088 0x888004002000000 :=
  nodePacked 63 0 false
    [(0x7777f3bffd0fee77, .fork 23 20 43),
    (0x80000900100, .force 42 0 (.force 62 2 (.fork 60 41 61)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002408028_1048004000001040,
     True.intro⟩

public theorem win_601088_1048004002000000 : Winning 28 0x601088 0x1048004002000000 :=
  nodePacked 57 0 false
    [(0xed87ff9ffd9fed07, .force 6 9 (.force 5 4 (.fork 37 52 53))),
    (0x30002000000270, .force 23 20 (.force 15 11 (.force 63 43 (.force 29 46 (.force 31 47 (.force 26 16 (.fork 30 18 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601088_8088004002000000 : Winning 28 0x601088 0x8088004002000000 :=
  nodePacked 59 0 false
    [(0x7547fd9ffd9fed07, .force 6 9 (.force 5 4 (.fork 37 52 53))),
    (0x200020000000010, .force 9 6 (.force 15 11 (.force 13 14 (.force 5 1 (.fork 37 52 53))))),
    (0x30002000000260, .force 23 20 (.force 11 15 (.force 27 43 (.force 31 19 (.force 26 16 (.fork 41 56 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601088_8808004002000000 : Winning 28 0x601088 0x8808004002000000 :=
  nodePacked 55 0 false
    [(0x7777fb3ffd0fee77, .fork 23 20 39),
    (0x8000900000, .force 37 52 (.force 5 53 (.fork 6 4 9)))]
    [8, 42] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204220009_1222040008000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204220009_1001222000008000,
     True.intro⟩

public theorem win_601201_4002000070 : Winning 28 0x601201 0x4002000070 :=
  nodePacked 7 1 false
    [(0xeeecec06ec0ecd0e, .force 52 37 (.force 20 23 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 48 36 56)))))),
    (0x1103102911012000, .force 23 20 (.force 39 55 (.force 63 42 (.force 3 43 (.force 15 11 (.force 27 51 (.fork 31 19 47))))))),
    (0x10039000900000, .force 42 63 (.force 2 62 (.force 3 1 (.force 11 15 (.force 10 8 (.force 26 58 (.force 18 30 (.force 48 33 (.fork 16 31 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_4002100060 : Winning 28 0x601201 0x4002100060 :=
  nodePacked 7 1 false
    [(0x300000000000000e, .force 8 4 (.force 10 11 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 37 15 52))))))),
    (0x510, .force 42 63 (.force 2 62 (.force 3 1 (.force 60 41 (.force 15 11 (.force 30 45 (.force 26 18 (.fork 37 48 52)))))))),
    (0x800, .force 4 8 (.force 42 63 (.force 2 62 (.force 3 1 (.force 37 52 (.force 32 47 (.force 48 16 (.force 18 33 (.fork 26 15 30))))))))),
    (0xfff7bbf7d8f6000, .force 42 63 (.force 2 62 (.force 3 1 (.force 11 15 (.fork 8 4 10))))),
    (0x8000, .force 8 4 (.force 10 11 (.force 42 63 (.force 2 62 (.force 3 1 (.force 26 58 (.force 18 30 (.force 48 33 (.fork 16 31 32))))))))),
    (0xc000840080000000, .force 8 4 (.force 11 10 (.force 3 15 (.force 41 60 (.fork 1 2 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_4002800048 : Winning 28 0x601201 0x4002800048 :=
  nodePacked 26 1 false
    [(0x7bfff3bff91f6006, .force 8 4 (.force 10 11 (.fork 42 58 63))),
    (0x400080000008cb0, .force 63 42 (.force 31 16 (.force 30 18 (.fork 29 28 46)))),
    (0x40000000100, .force 31 16 (.force 30 18 (.force 28 29 (.force 60 44 (.force 15 45 (.force 13 14 (.fork 5 1 10)))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_619008_8000020084000801,
     True.intro⟩

public theorem win_601201_4002800050 : Winning 28 0x601201 0x4002800050 :=
  nodePacked 5 1 false
    [(0x2002, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0xffffffbffd1f098c, .force 13 1 (.fork 15 10 14)),
    (0xc400, .force 1 13 (.force 2 3 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_4040000070 : Winning 28 0x601201 0x4040000070 :=
  nodePacked 7 1 false
    [(0xeeeeec06ae0eed0e, .force 52 37 (.force 20 23 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 48 36 56)))))),
    (0x1101102911010000, .force 23 20 (.force 39 55 (.force 63 42 (.force 3 43 (.force 15 11 (.force 27 51 (.fork 31 19 47))))))),
    (0x10039000900000, .force 42 63 (.force 2 62 (.force 3 1 (.force 11 15 (.force 8 10 (.force 25 59 (.force 17 29 (.force 51 34 (.fork 19 28 35)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_40400000d0 : Winning 28 0x601201 0x40400000d0 :=
  nodePacked 5 1 false
    [(0xe402, .force 20 23 (.force 60 40 (.force 28 44 (.force 25 19 (.fork 41 3 57))))),
    (0xffffffbfbf9f090c, .force 13 1 (.fork 15 10 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_4400000070 : Winning 28 0x601201 0x4400000070 :=
  nodePacked 7 1 false
    [(0xc0000a000000000e, .force 52 37 (.force 20 23 (.force 60 40 (.force 48 56 (.force 16 32 (.fork 24 28 36)))))),
    (0x2ffff0bbff0fed00, .force 42 63 (.force 20 23 (.force 60 40 (.force 2 62 (.fork 3 1 41))))),
    (0x10000900000, .force 42 63 (.force 2 62 (.force 3 1 (.force 11 15 (.force 8 10 (.force 25 59 (.fork 41 57 60))))))),
    (0x1000000000000000, .force 42 63 (.force 37 52 (.force 32 47 (.force 48 16 (.force 15 26 (.force 3 11 (.fork 2 1 62)))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601281_44400000070,
     True.intro⟩

public theorem win_601201_44000000d0 : Winning 28 0x601201 0x44000000d0 :=
  nodePacked 5 1 false
    [(0x300062002000200e, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xcfff99bbdf9fcd00, .force 1 13 (.force 41 61 (.fork 3 2 60)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601221_444000000d0,
     True.intro⟩

public theorem win_601201_24840000040 : Winning 28 0x601201 0x24840000040 :=
  nodePacked 44 1 false
    [(0xefffecb7af0fedbe, .force 20 23 (.fork 60 28 40)),
    (0x10000900000, .force 8 4 (.force 42 63 (.force 25 59 (.fork 28 19 60)))),
    (0x1000000010000000, .force 4 8 (.force 20 23 (.force 36 52 (.force 48 24 (.fork 32 16 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_44400000042 : Winning 28 0x601201 0x44400000042 :=
  nodePacked 46 2 false
    [(0x6dffb0bbdd0dedb4, .force 20 23 (.force 60 40 (.force 41 3 (.force 25 57 (.fork 29 17 63))))),
    (0x82000a0022020008, .force 8 4 (.force 20 23 (.force 40 60 (.force 24 56 (.force 16 28 (.fork 48 32 36)))))),
    (0x1000010000900000, .force 8 4 (.force 11 10 (.force 29 63 (.force 25 17 (.force 28 19 (.force 31 30 (.force 41 57 (.fork 26 16 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_44400000050 : Winning 28 0x601201 0x44400000050 :=
  nodePacked 46 1 false
    [(0x6000010000900002, .force 29 63 (.force 25 17 (.force 28 19 (.force 41 57 (.fork 60 3 44))))),
    (0xfffb8bbdf0fed04, .force 63 29 (.force 20 23 (.force 60 40 (.force 41 3 (.fork 61 1 62))))),
    (0x1000020000000008, .force 29 63 (.force 25 17 (.force 28 19 (.force 31 30 (.force 16 26 (.fork 20 23 24)))))),
    (0x8000000020000000, .force 20 23 (.force 60 40 (.force 28 44 (.force 25 19 (.fork 41 3 57)))))]
    [5, 7] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206008048_222000000e00,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206008048_222000000b00,
     True.intro⟩

public theorem win_601201_444000000c0 : Winning 28 0x601201 0x444000000c0 :=
  nodePacked 46 1 false
    [(0x6dffa9bbcd90ed06, .force 29 63 (.force 25 17 (.force 28 19 (.force 41 57 (.fork 60 3 44))))),
    (0x82000200300e0028, .force 4 8 (.force 20 23 (.force 40 60 (.force 36 52 (.force 48 24 (.fork 32 16 44)))))),
    (0x1000100002010000, .force 63 29 (.force 23 20 (.force 3 43 (.force 1 2 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206008048_222000000b00,
     True.intro⟩

public theorem win_601201_124040000040 : Winning 28 0x601201 0x124040000040 :=
  nodePacked 35 1 false
    [(0xeefecc06aa0e640e, .force 20 23 (.force 8 4 (.force 40 60 (.force 24 56 (.force 48 36 (.fork 16 28 32)))))),
    (0x100001b0, .force 42 63 (.force 2 62 (.force 3 1 (.force 51 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))))),
    (0x110121b105918800, .force 42 63 (.force 62 2 (.force 8 4 (.force 25 59 (.force 17 29 (.force 51 34 (.fork 19 3 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_40004000000070 : Winning 28 0x601201 0x40004000000070 :=
  nodePacked 7 1 false
    [(0xeeaeec06ee0eed0e, .force 52 37 (.force 20 23 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 48 36 56)))))),
    (0x111023100110000, .force 42 63 (.force 2 62 (.force 3 1 (.force 11 15 (.force 8 10 (.force 25 59 (.force 17 29 (.force 19 28 (.fork 51 34 35))))))))),
    (0x1000118811800000, .force 37 52 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 3 11 (.fork 2 1 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_400040000000d0 : Winning 28 0x601201 0x400040000000d0 :=
  nodePacked 5 1 false
    [(0xe402, .force 20 23 (.force 60 40 (.force 28 44 (.force 25 19 (.fork 41 3 57))))),
    (0xffbfffbfff9f090c, .force 13 1 (.fork 15 10 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_40004000100018 : Winning 28 0x601201 0x40004000100018 :=
  nodePacked 5 1 false
    [(0x6002, .force 37 53 (.force 42 63 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0xffafffafff8f09c4, .force 13 1 (.fork 15 10 14)),
    (0x8400, .force 1 13 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601221_40005000100018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601221_50004000100018,
     True.intro⟩

public theorem win_601201_40004000800018 : Winning 28 0x601201 0x40004000800018 :=
  nodePacked 25 1 false
    [(0x7fbfb3bfdd1dede6, .force 29 17 (.fork 63 42 46)),
    (0x80020020000, .force 63 42 (.force 41 57 (.force 61 1 (.force 60 62 (.fork 28 19 44))))),
    (0x440000000000, .force 17 29 (.force 41 57 (.force 1 61 (.force 49 33 (.fork 13 5 37)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_618009_8000820004800800,
     True.intro⟩

public theorem win_601201_40014000000018 : Winning 28 0x601201 0x40014000000018 :=
  nodePacked 15 1 false
    [(0x6422, .force 63 42 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 29 28 46))))),
    (0xffbffebfff9f09c4, .force 5 10 (.fork 13 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_40024000000018 : Winning 28 0x601201 0x40024000000018 :=
  nodePacked 44 1 false
    [(0xefbfecbfef0fede6, .force 60 28 (.fork 20 23 40)),
    (0x10000900000, .force 28 60 (.force 25 19 (.force 29 17 (.fork 63 42 46)))),
    (0x10000000, .force 63 42 (.force 46 29 (.force 47 45 (.force 20 23 (.force 40 60 (.force 32 36 (.force 16 48 (.fork 31 15 26)))))))),
    (0x1000000000000000, .force 63 42 (.force 46 29 (.force 47 45 (.force 15 31 (.force 13 14 (.fork 5 1 10))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_40024800000010 : Winning 28 0x601201 0x40024800000010 :=
  nodePacked 44 1 false
    [(0xefbfecb7ef0fedee, .force 20 23 (.fork 60 28 40)),
    (0x1000010010900000, .force 3 6 (.force 2 1 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_40064000000010 : Winning 28 0x601201 0x40064000000010 :=
  nodePacked 40 1 false
    [(0xefbfa8b3ff0fedee, .fork 20 23 60),
    (0x900000, .force 3 6 (.force 1 2 (.force 5 13 (.force 10 15 (.force 8 11 (.force 37 53 (.force 56 24 (.force 52 7 (.force 48 60 (.force 16 32 (.force 26 31 (.fork 18 30 33)))))))))))),
    (0x1000000000000000, .force 3 6 (.force 1 2 (.force 5 13 (.force 23 20 (.force 53 37 (.force 63 43 (.force 48 58 (.force 36 24 (.fork 32 16 44)))))))))]
    [34, 35, 44, 46] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_204400029_4000e2000000004,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_204400029_400862000000004,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_204400029_400062100000004,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_204400029_400072000000004,
     True.intro⟩

public theorem win_601201_40084000000018 : Winning 28 0x601201 0x40084000000018 :=
  nodePacked 15 1 false
    [(0x10001000906422, .force 63 42 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 29 28 46))))),
    (0xffaff7afff0f09c4, .force 23 20 (.force 5 10 (.fork 13 1 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_40124000000010 : Winning 28 0x601201 0x40124000000010 :=
  nodePacked 35 1 false
    [(0x7fafa0a3ff0feda6, .force 23 20 (.force 63 42 (.fork 3 6 43))),
    (0x400000040, .force 23 20 (.force 63 42 (.force 46 29 (.force 43 3 (.force 47 39 (.force 15 31 (.force 5 10 (.fork 13 1 14)))))))),
    (0x80104d1000900000, .force 3 6 (.force 2 1 (.force 51 19 (.force 34 17 (.force 18 50 (.fork 33 32 48))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100608408_20842000000081,
     True.intro⟩

public theorem win_601201_80044400000040 : Winning 28 0x601201 0x80044400000040 :=
  nodePacked 46 1 false
    [(0xea4802002202000e, .force 8 4 (.force 20 23 (.force 40 60 (.force 24 56 (.force 48 36 (.fork 16 28 32)))))),
    (0x537b9bbdd9dedb0, .force 29 63 (.force 25 17 (.force 41 57 (.force 3 60 (.fork 1 2 61))))),
    (0x1000000000000000, .force 20 23 (.force 29 63 (.force 25 17 (.force 28 19 (.force 16 24 (.fork 31 26 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_d0004000000010 : Winning 28 0x601201 0xd0004000000010 :=
  nodePacked 53 1 false
    [(0xef0ffc3fff0fed26, .force 20 23 (.force 60 40 (.fork 3 6 41))),
    (0x10000380008000c8, .force 63 42 (.force 48 58 (.force 16 32 (.force 26 31 (.force 18 30 (.force 19 17 (.force 28 25 (.fork 24 20 36))))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_100681001_1000111000100010,
     True.intro⟩

public theorem win_601201_d0004000000040 : Winning 28 0x601201 0xd0004000000040 :=
  nodePacked 53 1 false
    [(0xff0eff0ffb9f608e, .force 5 37 (.force 10 15 (.fork 8 4 11))),
    (0x100b004008d30, .force 42 63 (.force 2 62 (.force 3 1 (.force 60 41 (.fork 20 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_e0004000000010 : Winning 28 0x601201 0xe0004000000010 :=
  nodePacked 52 1 false
    [(0x7f0fb3bbff0feda6, .force 23 20 (.force 63 42 (.fork 3 6 43))),
    (0x8000040000000048, .force 20 23 (.force 60 40 (.force 48 56 (.force 24 36 (.fork 16 28 32))))),
    (0x480400900000, .force 3 6 (.force 2 1 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_e0004000000040 : Winning 28 0x601201 0xe0004000000040 :=
  nodePacked 52 1 false
    [(0xff0fffafff0fecae, .force 4 8 (.fork 20 23 36)),
    (0x1000900110, .force 42 63 (.force 2 62 (.force 3 1 (.force 60 41 (.force 48 56 (.force 32 16 (.fork 37 7 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_1000004040008040 : Winning 28 0x601201 0x1000004040008040 :=
  nodePacked 45 1 false
    [(0x2000020000000002, .force 8 4 (.force 10 11 (.force 20 23 (.force 42 63 (.force 62 2 (.force 25 59 (.force 28 19 (.force 24 16 (.fork 26 27 58))))))))),
    (0x57759bf1d9d4c0c, .force 8 4 (.force 42 63 (.force 25 59 (.force 29 17 (.force 61 13 (.fork 41 1 57)))))),
    (0x800000000021b0, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 41 61 (.force 25 57 (.fork 29 17 46))))))),
    (0xca088400a2020000, .force 4 8 (.force 20 23 (.force 52 36 (.force 37 7 (.force 5 53 (.force 1 13 (.fork 41 33 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_1000044000000050 : Winning 28 0x601201 0x1000044000000050 :=
  nodePacked 41 1 false
    [(0xedb7b9bb0004ed0e, .force 20 23 (.force 25 57 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30)))))),
    (0x80000df8b0000, .force 1 61 (.force 5 13 (.force 37 53 (.force 3 2 (.force 7 52 (.fork 15 10 11)))))),
    (0x240000000100000, .force 1 61 (.force 5 13 (.force 10 15 (.force 3 2 (.force 11 8 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))))),
    (0x20000000, .force 20 23 (.force 1 61 (.force 25 57 (.force 28 19 (.force 16 24 (.force 48 32 (.force 3 2 (.force 18 33 (.fork 26 30 31)))))))))]
    [5, 7, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2004240009_60200028002,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2004240009_2060200008002,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2004240009_70200008002,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2004240009_e0200008002,
     True.intro⟩

public theorem win_601201_1000044000000140 : Winning 28 0x601201 0x1000044000000140 :=
  nodePacked 25 1 false
    [(0xefffbbbb0100ecbe, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))),
    (0xdc9d0000, .force 17 29 (.force 41 57 (.force 1 61 (.force 49 33 (.fork 13 5 37))))),
    (0x20020000, .force 28 19 (.force 20 23 (.force 16 24 (.force 48 32 (.force 41 57 (.force 1 61 (.force 13 5 (.force 15 14 (.fork 26 31 37)))))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_618009_d000002080100000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_618009_b000002080100000,
     True.intro⟩

public theorem win_601201_1000044400000040 : Winning 28 0x601201 0x1000044400000040 :=
  nodePacked 46 1 false
    [(0xfffb3bb0004edb6, .force 20 23 (.force 29 63 (.force 25 17 (.force 28 19 (.force 16 24 (.fork 31 26 30)))))),
    (0xe0000800f90b0008, .force 4 8 (.force 20 23 (.force 52 36 (.force 37 7 (.force 5 53 (.force 15 10 (.fork 13 1 14))))))),
    (0x4900000, .force 29 63 (.force 8 4 (.force 10 11 (.force 5 15 (.force 1 13 (.force 25 17 (.fork 41 57 61))))))),
    (0x2000000, .force 8 4 (.force 10 11 (.force 5 15 (.force 1 13 (.force 3 2 (.force 63 29 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_1000204040000040 : Winning 28 0x601201 0x1000204040000040 :=
  nodePacked 15 1 false
    [(0x6426, .force 4 8 (.force 20 23 (.force 36 52 (.force 48 24 (.force 16 32 (.fork 26 31 37)))))),
    (0xefffdfbfbf9f0998, .force 5 10 (.fork 13 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_1000444000000040 : Winning 28 0x601201 0x1000444000000040 :=
  nodePacked 34 1 false
    [(0xedb7bbbb0100edbe, .force 17 51 (.force 23 20 (.force 25 29 (.force 19 28 (.force 16 18 (.fork 31 26 27)))))),
    (0x2480000fc0f0000, .force 4 8 (.force 20 23 (.force 52 36 (.force 37 7 (.force 5 53 (.force 13 1 (.fork 15 10 14))))))),
    (0x2900000, .force 8 4 (.force 10 11 (.force 5 15 (.force 1 13 (.force 17 51 (.force 33 49 (.force 37 53 (.fork 41 45 61))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_1040004000000018 : Winning 28 0x601201 0x1040004000000018 :=
  nodePacked 25 1 false
    [(0x6dbfa9b7dd9dede6, .force 57 41 (.force 29 17 (.fork 63 42 46))),
    (0x20020000, .force 19 28 (.force 23 20 (.force 31 27 (.force 63 42 (.force 15 47 (.force 13 14 (.fork 5 1 10))))))),
    (0x8000560800000000, .force 17 29 (.force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27)))))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_618009_8000802104800000,
     True.intro⟩

public theorem win_601201_4000004000000070 : Winning 28 0x601201 0x4000004000000070 :=
  nodePacked 7 1 false
    [(0x2dffe4bfed07ed06, .force 20 23 (.force 60 40 (.force 41 3 (.force 25 57 (.fork 28 19 44))))),
    (0x82000a0002080008, .force 52 37 (.force 20 23 (.force 60 40 (.force 48 56 (.force 16 32 (.fork 24 28 36)))))),
    (0x10000800000, .force 37 52 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 3 11 (.force 1 2 (.fork 41 60 61)))))))),
    (0x1000100010000000, .force 23 20 (.force 39 55 (.force 63 42 (.force 3 43 (.force 15 11 (.force 27 51 (.fork 31 19 47)))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601281_4000004000100070,
     True.intro⟩

public theorem win_601201_40000040000000d0 : Winning 28 0x601201 0x40000040000000d0 :=
  nodePacked 5 1 false
    [(0xe402, .force 20 23 (.force 60 40 (.force 28 44 (.force 25 19 (.fork 41 3 57))))),
    (0xbfffffbfff9f090c, .force 13 1 (.fork 15 10 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_4000004000100050 : Winning 28 0x601201 0x4000004000100050 :=
  nodePacked 5 1 false
    [(0x2002, .force 63 42 (.force 37 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0xbfefffafff8f098c, .force 13 1 (.fork 15 10 14)),
    (0xc400, .force 1 13 (.force 41 61 (.fork 3 2 60)))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601221_4000005000100050,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601221_4010004000100050,
     True.intro⟩

public theorem win_601201_4000004000800050 : Winning 28 0x601201 0x4000004000800050 :=
  nodePacked 5 1 false
    [(0x2002, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0xbfffffbfff1f098c, .force 13 1 (.fork 15 10 14)),
    (0xc400, .force 1 13 (.force 41 61 (.fork 3 2 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_601201_4000024000000050 : Winning 28 0x601201 0x4000024000000050 :=
  nodePacked 5 1 false
    [(0xe402, .force 20 23 (.force 37 53 (.force 42 63 (.force 52 7 (.force 60 40 (.force 48 56 (.fork 32 16 47))))))),
    (0xbfffedb7ff9f098c, .force 13 1 (.fork 15 10 14))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601221_4000024800000050,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601221_4000124000000050,
     True.intro⟩

public theorem win_601201_8000004002000048 : Winning 28 0x601201 0x8000004002000048 :=
  nodePacked 26 1 false
    [(0x7ffe660e680e6db6, .force 16 31 (.force 48 32 (.force 24 36 (.fork 20 23 28)))),
    (0x180b190018000, .force 8 4 (.force 11 10 (.force 56 41 (.force 40 24 (.fork 20 23 60))))),
    (0x110001100000, .force 16 31 (.force 8 4 (.force 10 11 (.force 48 32 (.fork 15 5 37))))),
    (0x80000000000, .force 23 20 (.force 16 31 (.force 30 18 (.force 8 4 (.force 10 11 (.force 48 32 (.fork 15 5 37)))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_619008_8000020084000801,
     True.intro⟩

public theorem win_601201_8040004000000018 : Winning 28 0x601201 0x8040004000000018 :=
  nodePacked 25 1 false
    [(0x6fb7e4b7ed07ede6, .force 28 19 (.force 60 44 (.fork 20 23 40))),
    (0x10180000, .force 17 29 (.force 41 57 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x10081b0800000000, .force 23 20 (.force 17 29 (.force 19 28 (.force 31 27 (.fork 16 18 26)))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_618009_8000820004800800,
     True.intro⟩

public theorem win_601201_d000004000000040 : Winning 28 0x601201 0xd000004000000040 :=
  nodePacked 61 1 false
    [(0x2, .force 20 23 (.force 4 8 (.force 52 36 (.force 37 7 (.force 5 53 (.force 15 10 (.force 48 26 (.force 16 32 (.force 28 24 (.force 25 19 (.fork 13 14 49))))))))))),
    (0xfffedb7ff9f408c, .force 1 41 (.force 5 13 (.force 8 4 (.fork 10 11 15)))),
    (0x10080000ad30, .force 20 23 (.force 41 1 (.force 25 57 (.force 29 17 (.force 28 19 (.force 16 24 (.fork 31 26 30))))))),
    (0x20000000000, .force 20 23 (.force 4 8 (.force 52 36 (.force 37 7 (.force 5 53 (.force 15 10 (.force 48 26 (.force 16 32 (.force 28 24 (.force 25 19 (.fork 13 1 14)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601401_100020000000b0 : Winning 28 0x601401 0x100020000000b0 :=
  nodePacked 6 1 false
    [(0x3feffbcfff8fab0a, .force 2 14 (.fork 42 62 63)),
    (0xc000041000004004, .force 20 23 (.force 60 40 (.fork 3 9 41)))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601441_100020001000b0,
     True.intro⟩

public theorem win_601401_10002000100090 : Winning 28 0x601401 0x10002000100090 :=
  nodePacked 36 1 false
    [(0x7000000000004246, .force 5 15 (.force 42 63 (.force 26 58 (.force 48 24 (.fork 16 31 32))))),
    (0x8000000000000008, .force 48 24 (.force 16 32 (.force 26 31 (.force 18 30 (.force 17 19 (.force 51 34 (.fork 25 29 38))))))),
    (0xfeffbcfff8fa900, .force 42 63 (.force 2 62 (.force 3 1 (.fork 6 9 14))))]
    [5, 42] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202200409_2002000022022,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202200409_2042000022002,
     True.intro⟩

public theorem win_601401_10002000108010 : Winning 28 0x601401 0x10002000108010 :=
  nodePacked 36 1 false
    [(0x7bee7bce7a8e6bee, .force 42 63 (.force 26 58 (.force 48 24 (.fork 16 31 32)))),
    (0x400000101010000, .force 42 63 (.force 2 62 (.force 3 1 (.fork 6 9 14)))),
    (0x84000000, .force 48 24 (.force 63 42 (.force 29 46 (.force 25 17 (.force 28 19 (.force 44 60 (.fork 32 16 40))))))),
    (0x800000000000, .force 48 24 (.force 16 32 (.force 42 63 (.force 31 26 (.force 2 62 (.force 3 1 (.fork 6 9 14)))))))]
    [42, 48, 63] (by decide +kernel)
    ⟨moveForcesPacked 48 24 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_200820d048_80040040022b0)),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202200409_3002000028002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202200409_8002002000028002,
     True.intro⟩

public theorem win_601401_10002004008010 : Winning 28 0x601401 0x10002004008010 :=
  nodePacked 48 1 false
    [(0xffeeff0eea0e6bee, .force 20 23 (.force 24 36 (.fork 16 28 32))),
    (0xd111010000, .force 20 23 (.force 60 40 (.force 41 3 (.force 61 1 (.fork 63 42 62))))),
    (0x900000, .force 36 24 (.force 42 63 (.force 2 62 (.force 3 1 (.fork 6 9 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601401_11002000008010 : Winning 28 0x601401 0x11002000008010 :=
  nodePacked 26 1 false
    [(0x6aeefbdffb0f6bee, .force 20 23 (.fork 42 58 63)),
    (0x8400040000800000, .force 31 16 (.force 30 18 (.force 28 29 (.force 60 44 (.force 3 41 (.force 2 1 (.fork 6 9 14)))))))]
    [20, 56, 60] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2289008_1000220020402000,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2289008_1000220220400000,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2289008_1000222020400000,
     True.intro⟩

public theorem win_601401_4000042100000020 : Winning 28 0x601401 0x4000042100000020 :=
  nodePacked 47 1 false
    [(0x4e400400000624e, .force 20 23 (.force 4 8 (.force 36 52 (.force 24 48 (.force 28 16 (.fork 60 40 44)))))),
    (0x810000002000110, .force 20 23 (.force 60 40 (.force 41 3 (.force 61 1 (.force 44 28 (.force 45 46 (.force 13 29 (.fork 15 14 30)))))))),
    (0xb30b7b9efd9f8880, .force 4 8 (.force 38 55 (.force 6 54 (.force 3 9 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601401_4000842000000020 : Winning 28 0x601401 0x4000842000000020 :=
  nodePacked 32 1 false
    [(0xaffe6acefe0eebde, .force 48 16 (.force 20 23 (.force 36 24 (.fork 40 44 60)))),
    (0x1001111001910000, .force 4 8 (.force 38 55 (.force 6 54 (.force 3 9 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601401_8010002000100010 : Winning 28 0x601401 0x8010002000100010 :=
  nodePacked 36 1 false
    [(0xbaa7bce7a8e0b0a, .force 15 5 (.force 48 24 (.force 16 32 (.force 26 31 (.force 42 58 (.force 2 62 (.fork 14 6 13))))))),
    (0x74440000000060e4, .force 48 24 (.force 16 32 (.force 26 31 (.force 18 30 (.force 17 19 (.force 51 34 (.fork 25 29 38))))))),
    (0x1840185010000, .force 15 5 (.force 14 13 (.force 6 2 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.fork 3 9 41))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202200409_8002002000028002,
     True.intro⟩

public theorem win_601408_8000007000000020 : Winning 28 0x601408 0x8000007000000020 :=
  nodePacked 39 0 false
    [(0x7f6fff0fff0f6007, .force 9 6 (.force 11 8 (.force 23 20 (.fork 7 15 55)))),
    (0x90000000908990, .force 6 9 (.force 2 14 (.force 1 0 (.fork 41 60 61)))),
    (0x240, .force 23 20 (.force 7 55 (.force 15 11 (.force 51 27 (.force 19 35 (.force 28 25 (.fork 60 41 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601408_800000e000000020 : Winning 28 0x601408 0x800000e000000020 :=
  nodePacked 36 0 false
    [(0x10000000900bd1, .force 48 24 (.force 18 33 (.force 26 30 (.force 16 31 (.force 19 17 (.force 28 25 (.fork 60 41 44))))))),
    (0x7fefff0fff0fe006, .force 9 6 (.force 8 11 (.force 4 0 (.fork 20 23 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601408_8088002000000020 : Winning 28 0x601408 0x8088002000000020 :=
  nodePacked 59 0 false
    [(0x1000020000000001, .force 23 20 (.force 9 6 (.force 8 11 (.force 25 42 (.force 19 28 (.force 31 27 (.force 17 29 (.fork 16 18 26)))))))),
    (0x2000000400026246, .force 20 23 (.force 60 41 (.force 28 44 (.force 25 19 (.force 8 42 (.fork 0 4 40)))))),
    (0x4777fddbff9d8990, .force 6 9 (.force 2 14 (.force 1 0 (.fork 41 60 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601408_8808002000000020 : Winning 28 0x601408 0x8808002000000020 :=
  nodePacked 55 0 false
    [(0x7737ff9fff9fe987, .force 38 4 (.fork 6 9 54)),
    (0x40004000000010, .force 6 9 (.force 2 14 (.force 1 0 (.fork 41 60 61)))),
    (0x240, .force 20 23 (.force 60 41 (.force 0 40 (.fork 4 8 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601410_400042004008000 : Winning 28 0x601410 0x400042004008000 :=
  nodePacked 48 0 false
    [(0xfbee7bcefa0f6bef, .force 20 23 (.fork 36 24 52)),
    (0x10001001900000, .force 8 0 (.force 38 55 (.force 9 11 (.fork 6 3 54))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_2008201088_8004007004000,
     transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_2008201088_c004007000000,
     True.intro⟩

end TicTacToe.Qubic
