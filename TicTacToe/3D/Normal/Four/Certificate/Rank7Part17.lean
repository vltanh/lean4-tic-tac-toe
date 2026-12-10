module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2000449041_1011020200000408 : Winning 26 0x2000449041 0x1011020200000408 :=
  nodePacked 56 1 false
    [(0xeeaafd9dbbbb0bb6, .force 14 13 (.force 26 30 (.fork 38 50 54))),
    (0x4000044006000, .force 38 54 (.force 51 25 (.fork 39 27 36))),
    (0x40004000000000, .force 8 4 (.force 24 40 (.force 26 30 (.force 25 27 (.fork 13 14 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000449041_1011220200000008 : Winning 26 0x2000449041 0x1011220200000008 :=
  nodePacked 56 1 false
    [(0xeeeeddddffbb6a06, .force 4 8 (.fork 5 7 10)),
    (0x5b0, .force 14 13 (.force 26 30 (.fork 38 50 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000449201_1011220200000008 : Winning 26 0x2000449201 0x1011220200000008 :=
  nodePacked 56 1 false
    [(0xeeeeddddffbb60c6, .force 10 5 (.fork 8 4 11)),
    (0xd30, .force 14 13 (.force 26 30 (.force 38 50 (.force 51 25 (.fork 39 27 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000499400_8ea00020 : Winning 26 0x2000499400 0x8ea00020 :=
  nodePacked 24 0 false
    [(0xffeeffcf00046b4f, .force 20 28 (.force 36 48 (.fork 52 4 7))),
    (0x11001000000090, .force 28 20 (.force 60 44 (.force 45 30 (.fork 41 3 33)))),
    (0x70100000, .force 17 18 (.force 7 52 (.force 3 11 (.force 14 13 (.fork 6 2 9)))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001499400_8ea20020,
     True.intro⟩

public theorem win_2000601222_20020002002019 : Winning 26 0x2000601222 0x20020002002019 :=
  nodePacked 48 2 false
    [(0x7fdef5cf680e4dc4, .force 20 23 (.force 24 36 (.force 16 28 (.fork 26 15 31)))),
    (0x8000080090018000, .force 36 24 (.force 7 52 (.force 39 38 (.fork 23 20 55)))),
    (0x1001900000, .force 26 15 (.force 30 18 (.force 31 16 (.force 28 29 (.force 60 44 (.fork 52 7 56)))))),
    (0x4000000, .force 20 23 (.force 52 7 (.force 24 36 (.force 28 16 (.fork 60 44 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000601222_20020002002051 : Winning 26 0x2000601222 0x20020002002051 :=
  nodePacked 48 2 false
    [(0xffdefdcf680e4d8c, .force 20 23 (.force 24 36 (.force 16 28 (.fork 26 15 31)))),
    (0x90018000, .force 36 24 (.force 7 52 (.force 39 38 (.fork 23 20 55)))),
    (0x1001900000, .force 26 15 (.force 18 30 (.force 33 3 (.force 17 49 (.fork 16 19 31))))),
    (0x4000000, .force 20 23 (.force 52 7 (.force 24 36 (.force 28 16 (.fork 60 44 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000601222_20020002002091 : Winning 26 0x2000601222 0x20020002002091 :=
  nodePacked 48 2 false
    [(0xffdefdddb99b4d04, .force 26 15 (.force 3 6 (.fork 18 30 33))),
    (0x48, .force 20 23 (.force 24 36 (.force 16 28 (.fork 26 15 31)))),
    (0x240048000, .force 36 24 (.force 38 39 (.fork 6 3 54))),
    (0x4000000, .force 6 3 (.force 38 54 (.fork 36 24 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000601222_20020006002011 : Winning 26 0x2000601222 0x20020006002011 :=
  nodePacked 60 2 false
    [(0xee0efd0ff01f4504, .force 52 7 (.force 6 3 (.force 38 54 (.force 36 39 (.fork 48 24 56))))),
    (0xc0008000008048, .force 20 23 (.force 28 44 (.force 24 16 (.force 48 36 (.fork 52 7 56))))),
    (0x800080, .force 44 28 (.force 6 3 (.force 38 54 (.force 36 39 (.force 32 40 (.force 42 47 (.force 46 34 (.force 62 2 (.fork 63 29 61))))))))),
    (0x1005000000000, .force 52 7 (.force 44 28 (.force 3 6 (.force 23 20 (.force 63 43 (.force 46 29 (.force 45 47 (.force 30 15 (.fork 62 14 61)))))))))]
    [11, 24, 27, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2001719000_100020016800011,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2001719000_20016800211,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2001719000_200020016800011,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2001719000_20016800091,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2001719000_20016800811,
     True.intro⟩

public theorem win_2000601222_20020042002011 : Winning 26 0x2000601222 0x20020042002011 :=
  nodePacked 48 2 false
    [(0xff0efd0fbc9fcd84, .force 6 3 (.force 38 54 (.fork 36 24 39))),
    (0xd000c000000048, .force 20 23 (.force 24 36 (.force 16 28 (.fork 26 15 31)))),
    (0x1001000000, .force 20 23 (.force 3 6 (.force 7 52 (.fork 15 11 26))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000601222_20024002002081 : Winning 26 0x2000601222 0x20024002002081 :=
  nodePacked 26 2 false
    [(0xffdeed95b99b4d14, .force 3 6 (.force 18 30 (.fork 48 15 33))),
    (0x8, .force 16 31 (.force 20 23 (.force 24 28 (.fork 48 15 36)))),
    (0x240040040, .force 48 15 (.force 24 36 (.force 16 31 (.fork 20 23 28)))),
    (0x1000000008000, .force 3 6 (.force 23 20 (.force 30 18 (.force 63 43 (.force 29 46 (.fork 31 16 28))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601222_20024802002081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601222_20124002002081,
     True.intro⟩

public theorem win_2000601222_20024802002004 : Winning 26 0x2000601222 0x20024802002004 :=
  nodePacked 44 0 false
    [(0xff0fed97fd9fcd01, .force 7 52 (.fork 6 3 4)),
    (0xd00000000000c8, .force 20 23 (.force 60 28 (.force 0 40 (.force 8 4 (.fork 10 11 15))))),
    (0x10, .force 52 7 (.force 60 28 (.force 48 56 (.force 20 23 (.force 40 0 (.fork 36 24 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000601222_20124002002004 : Winning 26 0x2000601222 0x20124002002004 :=
  nodePacked 35 0 false
    [(0xffcfed97fd9fcd01, .force 6 3 (.fork 7 4 52)),
    (0x8, .force 23 20 (.force 7 52 (.force 4 6 (.force 0 8 (.force 42 63 (.force 47 32 (.fork 39 43 55))))))),
    (0x10000000000090, .force 3 6 (.force 19 51 (.force 23 20 (.force 31 27 (.force 26 16 (.force 15 48 (.fork 63 43 47))))))),
    (0x40, .force 20 23 (.force 52 7 (.force 4 36 (.force 0 8 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000601222_21020002002011 : Winning 26 0x2000601222 0x21020002002011 :=
  nodePacked 63 2 false
    [(0x7fdef5defd0ecd84, .force 3 6 (.fork 23 20 43)),
    (0x80000900000, .force 6 3 (.force 38 54 (.force 46 29 (.force 42 34 (.force 62 2 (.force 30 14 (.force 60 61 (.force 45 15 (.fork 47 32 44)))))))))]
    [3, 6, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym184 (by decide +kernel) (by decide +kernel) win_100400020440d_60404009042,
     transportedSparse sym184 (by decide +kernel) (by decide +kernel) win_100400020440d_4060400009042,
     transportedSparse sym184 (by decide +kernel) (by decide +kernel) win_100400020440d_70400009042,
     transportedSparse sym184 (by decide +kernel) (by decide +kernel) win_100400020440d_e0400009042,
     True.intro⟩

public theorem win_2000601222_30020002002011 : Winning 26 0x2000601222 0x30020002002011 :=
  nodePacked 48 2 false
    [(0xff0efd0ff09fcd84, .force 36 24 (.force 6 3 (.fork 38 39 54))),
    (0x48, .force 20 23 (.force 24 36 (.force 16 28 (.fork 26 15 31)))),
    (0xd009000000, .force 20 23 (.force 26 15 (.force 3 6 (.fork 18 30 33)))),
    (0x4000000, .force 3 6 (.force 33 18 (.force 49 17 (.force 51 50 (.force 19 35 (.force 23 20 (.force 36 24 (.force 27 31 (.fork 39 15 38)))))))))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2001711008_8016800091,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2001711008_80000016800091,
     True.intro⟩

public theorem win_2000601222_60020002002011 : Winning 26 0x2000601222 0x60020002002011 :=
  nodePacked 48 2 false
    [(0xff0efdddb99b4d84, .force 26 15 (.force 3 6 (.fork 18 30 33))),
    (0x244048048, .force 20 23 (.force 52 7 (.force 24 36 (.force 28 16 (.fork 60 44 56))))),
    (0x80000000000000, .force 52 7 (.force 26 15 (.force 3 6 (.fork 18 30 33))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2001711008_8016800091,
     True.intro⟩

public theorem win_2000601222_a0020002002011 : Winning 26 0x2000601222 0xa0020002002011 :=
  nodePacked 48 2 false
    [(0xff0efdddb99b4d84, .force 26 15 (.force 3 6 (.fork 18 30 33))),
    (0x244048048, .force 20 23 (.force 24 36 (.force 28 16 (.force 60 44 (.fork 52 7 56))))),
    (0x40000000000000, .force 52 7 (.force 3 6 (.force 18 33 (.fork 26 15 30))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2001711008_80000016800091,
     True.intro⟩

public theorem win_2000601222_1020024802002000 : Winning 26 0x2000601222 0x1020024802002000 :=
  nodePacked 44 0 false
    [(0xefc7ed97fd97cd05, .force 6 3 (.fork 7 4 52)),
    (0x48, .force 20 23 (.force 52 7 (.force 36 4 (.force 32 40 (.force 48 24 (.force 0 16 (.fork 42 47 63))))))),
    (0x18000000080090, .force 3 6 (.force 0 2 (.force 23 20 (.fork 63 42 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000601222_1020124002002000 : Winning 26 0x2000601222 0x1020124002002000 :=
  nodePacked 35 0 false
    [(0xefcfed97fd9fcd05, .force 6 3 (.fork 7 4 52)),
    (0x48, .force 20 23 (.force 52 7 (.force 4 36 (.force 0 8 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))),
    (0x10000000000090, .force 23 20 (.force 3 6 (.force 63 43 (.fork 0 2 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000602821_20000000009298 : Winning 26 0x2000602821 0x20000000009298 :=
  nodePacked 6 1 false
    [(0x4d00bb13d5954506, .force 25 49 (.force 17 29 (.force 34 51 (.force 38 54 (.fork 42 46 63))))),
    (0x1008000800020000, .force 23 20 (.force 25 49 (.force 42 63 (.force 59 8 (.force 27 43 (.fork 19 28 31)))))),
    (0x2202000022080000, .force 38 54 (.force 39 36 (.force 42 63 (.force 46 34 (.force 47 32 (.force 44 45 (.fork 35 41 43))))))),
    (0x80d544c408000000, .force 25 49 (.force 28 19 (.force 29 17 (.force 31 30 (.force 16 26 (.fork 20 23 24))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000602a04_d0e8 : Winning 26 0x2000602a04 0xd0e8 :=
  nodePacked 4 0 false
    [(0x809008d000900001, .force 10 8 (.force 25 49 (.force 29 17 (.force 41 57 (.fork 61 1 45))))),
    (0x7f6ff70fff0f0102, .force 20 23 (.force 36 52 (.fork 38 39 55)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000602a14_d4e8,
     True.intro⟩

public theorem win_2000604828_124024804000000 : Winning 26 0x2000604828 0x124024804000000 :=
  nodePacked 44 0 false
    [(0xfecbed97fb9f3757, .fork 7 15 52),
    (0x10000000008080, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.force 46 30 (.fork 47 32 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000604828_124124004000000 : Winning 26 0x2000604828 0x124124004000000 :=
  nodePacked 35 0 false
    [(0xfecbed97fb9f3757, .fork 7 15 52),
    (0x10000000008080, .force 19 51 (.force 23 20 (.force 27 31 (.fork 43 59 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000608222_20020002002085 : Winning 26 0x2000608222 0x20020002002085 :=
  nodePacked 63 3 false
    [(0x7fde7ddf799e5d58, .force 31 47 (.fork 26 16 48)),
    (0x1000004010000, .force 31 47 (.force 23 20 (.force 27 19 (.force 51 39 (.force 59 55 (.fork 43 3 11)))))),
    (0x800080000000, .force 23 20 (.force 3 43 (.force 6 12 (.force 38 54 (.force 39 36 (.force 51 27 (.fork 55 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000608222_30020002002005 : Winning 26 0x2000608222 0x30020002002005 :=
  nodePacked 54 3 false
    [(0x100800901988, .force 38 6 (.force 4 55 (.force 39 36 (.force 51 27 (.force 60 57 (.force 30 45 (.fork 26 18 48))))))),
    (0x8000000000010, .force 26 48 (.force 30 18 (.force 60 45 (.force 20 23 (.force 16 31 (.force 28 24 (.force 6 38 (.fork 12 3 44)))))))),
    (0x4000000040, .force 26 48 (.force 30 18 (.force 60 45 (.force 23 20 (.force 51 57 (.force 27 39 (.fork 31 16 19))))))),
    (0xff87ed97fd0f4400, .force 6 38 (.force 7 4 (.force 20 23 (.fork 3 11 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000608222_70020002002004 : Winning 26 0x2000608222 0x70020002002004 :=
  nodePacked 55 0 false
    [(0xff0ffd0ffd0f5d49, .force 23 20 (.force 39 7 (.fork 38 4 36))),
    (0xd000900090, .force 0 10 (.force 42 63 (.force 32 47 (.fork 48 16 26))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000608222_b0020002002004 : Winning 26 0x2000608222 0xb0020002002004 :=
  nodePacked 54 0 false
    [(0xff07ed87fd8f4501, .force 6 38 (.force 7 4 (.fork 3 11 12))),
    (0x81058001018d8, .force 26 48 (.force 31 16 (.force 63 47 (.fork 0 10 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000609202_200024802000021 : Winning 26 0x2000609202 0x200024802000021 :=
  nodePacked 44 2 false
    [(0xfdefed97fd9f6514, .force 3 6 (.fork 7 11 52)),
    (0x100000000008c8, .force 60 28 (.force 30 45 (.fork 26 18 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000609202_200124002000021 : Winning 26 0x2000609202 0x200124002000021 :=
  nodePacked 35 2 false
    [(0xfdefed97fd9f6514, .force 3 6 (.fork 7 11 52)),
    (0x8, .force 20 23 (.force 48 26 (.force 52 7 (.fork 36 4 24)))),
    (0x100000000008c0, .force 14 13 (.force 26 48 (.force 30 18 (.force 46 62 (.force 29 63 (.fork 31 16 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000619002_700002d : Winning 26 0x2000619002 0x700002d :=
  nodePacked 27 4 false
    [(0x98009000800090, .force 14 13 (.force 41 61 (.force 45 33 (.force 30 60 (.force 46 62 (.force 63 29 (.fork 47 31 44))))))),
    (0xef67fe4ff00e6f40, .force 7 52 (.force 23 20 (.fork 39 51 55))),
    (0x1000010000100000, .force 7 52 (.force 39 51 (.force 55 23 (.fork 38 4 36))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000619002_e00002d : Winning 26 0x2000619002 0xe00002d :=
  nodePacked 24 4 false
    [(0xffffffdfe00e6fd0, .fork 20 23 28),
    (0x10900000, .force 41 61 (.force 45 33 (.force 48 36 (.force 60 30 (.fork 52 7 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000668002_1000220010029 : Winning 26 0x2000668002 0x1000220010029 :=
  nodePacked 32 2 false
    [(0xc000840000000004, .force 23 20 (.force 7 52 (.force 39 55 (.force 51 27 (.force 30 26 (.force 60 45 (.force 54 57 (.fork 38 6 36)))))))),
    (0xefe59dc9b9877d0, .force 30 26 (.force 42 47 (.force 62 2 (.force 61 41 (.fork 60 45 63))))),
    (0x3100220044000800, .force 20 23 (.force 52 7 (.force 4 36 (.force 42 47 (.force 2 62 (.force 34 50 (.fork 38 46 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000689008_800d00e000000 : Winning 26 0x2000689008 0x800d00e000000 :=
  nodePacked 24 0 false
    [(0xffe3ff0ff0972777, .fork 7 11 52),
    (0x14000000000880, .force 14 13 (.force 5 53 (.force 6 9 (.fork 10 0 2))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001689008_800d00e004000,
     True.intro⟩

public theorem win_2000708202_1200020002800021 : Winning 26 0x2000708202 0x1200020002800021 :=
  nodePacked 38 2 false
    [(0xed27fd0ffd0f7d4c, .force 4 55 (.fork 36 39 52)),
    (0x90000000000090, .force 39 36 (.force 6 54 (.force 51 27 (.force 12 3 (.force 14 13 (.fork 26 48 50)))))),
    (0x8009000000000, .force 54 6 (.force 26 48 (.force 16 31 (.force 18 30 (.force 50 14 (.force 62 58 (.fork 2 34 42)))))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6000708202_1240020002800021,
     True.intro⟩

public theorem win_2000841409_204700220 : Winning 26 0x2000841409 0x204700220 :=
  nodePacked 13 1 false
    [(0x46, .force 15 14 (.force 7 11 (.force 39 55 (.force 38 36 (.fork 25 49 51))))),
    (0xffffffdd7b0a0990, .force 14 15 (.fork 2 1 6)),
    (0xc000, .force 8 4 (.force 25 49 (.force 59 42 (.force 63 43 (.fork 51 38 55)))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000843409_204710220,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000843409_284700220,
     True.intro⟩

public theorem win_2000841409_204710020 : Winning 26 0x2000841409 0x204710020 :=
  nodePacked 31 1 false
    [(0xffbfff9d6a0ae006, .force 9 6 (.fork 8 4 11)),
    (0x40004000000bd0, .force 19 27 (.force 51 35 (.force 34 17 (.fork 2 1 50))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080841409_205710020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080841409_214710020,
     True.intro⟩

public theorem win_2000841409_284700020 : Winning 26 0x2000841409 0x284700020 :=
  nodePacked 16 1 false
    [(0xffbfff9d7b0ae006, .force 9 6 (.fork 8 4 11)),
    (0x40004000000bd0, .force 17 19 (.force 34 51 (.fork 2 1 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000849011_8001080200004108 : Winning 26 0x2000849011 0x8001080200004108 :=
  nodePacked 38 1 false
    [(0x7b5ef79dff5b2082, .force 5 10 (.fork 21 53 55)),
    (0x80000000200e64, .force 39 36 (.fork 51 25 27))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym118 (by decide +kernel) (by decide +kernel) win_2802201821_120124004024000,
     transportedSparse sym118 (by decide +kernel) (by decide +kernel) win_2802201821_124124004020000,
     True.intro⟩

public theorem win_2000849011_8021080200000108 : Winning 26 0x2000849011 0x8021080200000108 :=
  nodePacked 58 1 false
    [(0x73cef0cdb90b6a46, .force 10 5 (.force 26 42 (.force 22 30 (.force 52 7 (.fork 20 21 36))))),
    (0x100000007004a0, .force 13 14 (.force 25 49 (.force 51 38 (.force 27 39 (.force 19 31 (.fork 17 16 34)))))),
    (0x800071046000000, .force 5 10 (.force 7 6 (.force 55 39 (.force 21 38 (.fork 22 20 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000849011_8401080200000108 : Winning 26 0x2000849011 0x8401080200000108 :=
  nodePacked 53 1 false
    [(0x7bdef7ddff5b6ac6, .fork 5 10 21),
    (0x200420, .force 13 14 (.force 25 49 (.force 51 38 (.force 27 39 (.force 19 31 (.fork 17 16 34))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000c08228_8000d0002000c0 : Winning 26 0x2000c08228 0x8000d0002000c0 :=
  nodePacked 4 0 false
    [(0x2407, .force 41 60 (.force 33 45 (.fork 48 18 26))),
    (0xff7fff0fff1f5900, .force 1 13 (.fork 0 2 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000c09401_8040004210028 : Winning 26 0x2000c09401 0x8040004210028 :=
  nodePacked 31 1 false
    [(0xfff5fbdf60060bd6, .force 19 27 (.force 25 28 (.fork 13 14 49))),
    (0x2000000106000, .force 19 27 (.force 63 47 (.force 29 46 (.fork 28 25 30)))),
    (0x1b000000, .force 14 13 (.force 6 2 (.force 38 54 (.force 39 36 (.fork 7 52 55)))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080c09401_8040004290028,
     True.intro⟩

public theorem win_2000c09401_8040004280028 : Winning 26 0x2000c09401 0x8040004280028 :=
  nodePacked 35 1 false
    [(0x80e0008000006246, .force 4 8 (.force 52 7 (.force 20 36 (.force 60 40 (.force 44 28 (.force 45 30 (.fork 41 33 38))))))),
    (0x7707fb077b160910, .force 7 52 (.force 14 13 (.force 6 2 (.force 39 55 (.fork 38 36 54))))),
    (0x810000000000080, .force 14 13 (.force 6 2 (.force 38 54 (.force 36 39 (.force 44 41 (.force 40 32 (.fork 60 20 28))))))),
    (0x1000000000, .force 7 52 (.force 14 13 (.force 6 2 (.force 38 54 (.force 44 41 (.force 60 28 (.force 45 30 (.force 47 46 (.fork 39 43 55))))))))),
    (0x4000000000, .force 4 8 (.force 14 13 (.force 52 7 (.force 20 36 (.force 60 40 (.force 30 45 (.force 46 62 (.force 29 63 (.fork 28 31 44)))))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2800c09401_8040004290028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2800c09401_8040084280028,
     True.intro⟩

public theorem win_2000c09401_8040084200028 : Winning 26 0x2000c09401 0x8040084200028 :=
  nodePacked 16 1 false
    [(0xecb6eac60a066ac6, .force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x1301110171100110, .force 7 52 (.force 14 13 (.force 6 2 (.force 39 55 (.fork 38 36 54))))),
    (0x40001000000000, .force 13 14 (.force 25 49 (.force 52 7 (.force 4 8 (.force 48 32 (.force 60 56 (.fork 28 19 44)))))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000c19401_8040084280028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000c19401_8040884200028,
     True.intro⟩

public theorem win_2000c09401_8040804200028 : Winning 26 0x2000c09401 0x8040804200028 :=
  nodePacked 19 1 false
    [(0xfff5fbd769160bd6, .force 25 28 (.fork 13 14 49)),
    (0x2000000016000, .force 31 27 (.force 63 47 (.force 29 46 (.fork 28 25 30)))),
    (0x12000000, .force 14 13 (.force 6 2 (.force 38 54 (.force 39 36 (.fork 7 52 55)))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000c89401_8040884200028,
     True.intro⟩

public theorem win_2000e08208_8000d000100090 : Winning 26 0x2000e08208 0x8000d000100090 :=
  nodePacked 52 0 false
    [(0xcf4ffd0fff0f5d45, .force 5 53 (.force 1 13 (.fork 41 60 61))),
    (0x3020020000002022, .force 6 12 (.force 63 43 (.force 47 31 (.fork 42 0 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001404019_400400e001080 : Winning 26 0x2001404019 0x400400e001080 :=
  nodePacked 51 1 false
    [(0x2100050008006, .force 35 19 (.force 34 17 (.force 33 32 (.fork 41 45 60)))),
    (0xeff1cd99a0b92f60, .force 1 2 (.force 41 60 (.force 33 45 (.fork 17 34 49)))),
    (0x1000220600060000, .force 2 1 (.force 10 6 (.force 5 15 (.force 21 53 (.fork 42 62 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001408448_e2100a0 : Winning 26 0x2001408448 0xe2100a0 :=
  nodePacked 31 0 false
    [(0xffffffdf509c0913, .force 14 2 (.fork 12 9 13)),
    (0x7204, .force 38 54 (.force 39 36 (.force 41 60 (.force 47 63 (.fork 35 43 44)))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2081408448_e2300a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2081408448_2e2100a0,
     True.intro⟩

public theorem win_2001408448_e2200a0 : Winning 26 0x2001408448 0xe2200a0 :=
  nodePacked 29 0 false
    [(0xffffffdf509c0913, .force 14 2 (.fork 12 9 13)),
    (0x7204, .force 41 60 (.force 45 33 (.force 38 54 (.force 36 39 (.force 44 35 (.force 32 40 (.fork 47 42 46)))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002849600_44712020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002849600_c4702020,
     True.intro⟩

public theorem win_2001408448_2e2000a0 : Winning 26 0x2001408448 0x2e2000a0 :=
  nodePacked 17 0 false
    [(0xff3eff0f501c6917, .force 38 54 (.force 36 39 (.fork 12 9 48))),
    (0xc100d000801200, .force 41 60 (.force 33 45 (.force 1 49 (.fork 2 0 14))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001428448_2e2100a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001428448_ae2000a0,
     True.intro⟩

public theorem win_2001408448_8e2000a0 : Winning 26 0x2001408448 0x8e2000a0 :=
  nodePacked 16 0 false
    [(0xffffffdf50140913, .force 14 2 (.fork 12 9 13)),
    (0x6204, .force 38 54 (.force 36 39 (.force 41 60 (.force 33 45 (.force 44 35 (.force 32 40 (.fork 48 0 12))))))),
    (0x1000, .force 38 54 (.force 36 39 (.force 41 60 (.force 33 45 (.force 44 35 (.force 32 40 (.fork 48 0 18)))))))]
    [17, 19, 23, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001418448_8e2200a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001418448_8e2800a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001418448_8ea000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001418448_ae2000a0,
     True.intro⟩

public theorem win_200140a280_1002004e000800 : Winning 26 0x200140a280 0x1002004e000800 :=
  nodePacked 56 0 false
    [(0xb6aab50fb0bf0537, .force 12 14 (.force 36 48 (.force 38 39 (.fork 6 3 54)))),
    (0x404540d000005048, .force 40 8 (.force 5 1 (.force 0 10 (.force 20 60 (.fork 21 23 53)))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_10c12401100_764000080040,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_10c12401100_d64000080040,
     True.intro⟩

public theorem win_2001418408_8e220020 : Winning 26 0x2001418408 0x8e220020 :=
  nodePacked 29 0 false
    [(0xffefffdf50147357, .fork 7 11 52),
    (0x10000000000880, .force 41 60 (.force 33 45 (.force 48 18 (.force 12 36 (.force 6 9 (.fork 14 2 13))))))]
    [19, 23] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002859400_d4700020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002859400_e4700020,
     True.intro⟩

public theorem win_2001418408_8e280020 : Winning 26 0x2001418408 0x8e280020 :=
  nodePacked 23 0 false
    [(0xffefffdf50147357, .fork 7 11 52),
    (0x10000000000880, .force 41 60 (.force 33 45 (.force 43 63 (.force 42 40 (.force 48 18 (.fork 32 0 47))))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001c18408_8e2a0020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001c18408_ae280020,
     True.intro⟩

public theorem win_2001418408_8ea00020 : Winning 26 0x2001418408 0x8ea00020 :=
  nodePacked 19 0 false
    [(0xffefffdf50147357, .fork 7 11 52),
    (0x10000000000880, .force 41 60 (.force 33 45 (.fork 18 17 48))),
    (0x20000000, .force 17 18 (.fork 7 11 52))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001498408_8ea20020,
     True.intro⟩

public theorem win_2001418408_ae200020 : Winning 26 0x2001418408 0xae200020 :=
  nodePacked 17 0 false
    [(0xffefffdf40047357, .force 28 20 (.fork 7 11 52)),
    (0x10000000900880, .force 19 18 (.force 35 51 (.force 41 60 (.force 33 45 (.force 1 49 (.force 0 2 (.fork 32 34 48)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001438408_ae280020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001438408_be200020,
     True.intro⟩

public theorem win_2001428408_2e210020 : Winning 26 0x2001428408 0x2e210020 :=
  nodePacked 31 0 false
    [(0xffefffdf509c7357, .fork 7 11 52),
    (0x10000000000880, .force 41 60 (.force 33 45 (.force 1 49 (.force 2 0 (.force 42 62 (.fork 47 32 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001428408_ae200020 : Winning 26 0x2001428408 0xae200020 :=
  nodePacked 16 0 false
    [(0xffefffdf40047357, .force 28 20 (.fork 7 11 52)),
    (0x10000000900880, .force 19 18 (.force 35 51 (.force 41 60 (.force 33 45 (.force 1 49 (.force 0 2 (.fork 32 34 48)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001438408_ae280020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001438408_be200020,
     True.intro⟩

public theorem win_2001601810_100024004004180 : Winning 26 0x2001601810 0x100024004004180 :=
  nodePacked 50 0 false
    [(0xeeeaed87fa0fa66f, .force 36 48 (.fork 20 23 52)),
    (0x1010000000900000, .force 53 5 (.force 48 36 (.force 49 51 (.force 25 13 (.force 29 17 (.fork 63 46 58)))))),
    (0x1000000000, .force 20 23 (.force 53 5 (.force 28 16 (.force 25 19 (.force 49 13 (.force 57 61 (.force 51 48 (.fork 60 44 54))))))))]
    [35, 44, 48] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1001802614000_4124104080800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1001802614000_104124104080000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1001802614000_4124104081000,
     True.intro⟩

public theorem win_2001601810_100024804000180 : Winning 26 0x2001601810 0x100024804000180 :=
  nodePacked 44 0 false
    [(0xee7bed17ea0ea66f, .force 20 23 (.fork 28 16 60)),
    (0x1080008010910000, .force 48 36 (.force 53 5 (.force 63 58 (.force 42 0 (.force 46 29 (.fork 47 32 45))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_280224400a_4124004002804,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_280224400a_104124004002004,
     True.intro⟩

public theorem win_2001601810_100124004000180 : Winning 26 0x2001601810 0x100124004000180 :=
  nodePacked 35 0 false
    [(0xeeeaed87fa0fa66f, .force 36 48 (.fork 20 23 52)),
    (0x1010000000900000, .force 53 5 (.force 48 36 (.force 63 58 (.force 29 46 (.force 25 17 (.force 19 28 (.force 51 3 (.fork 49 13 50)))))))),
    (0x1001000000000, .force 5 53 (.force 20 23 (.force 28 16 (.force 25 19 (.force 13 49 (.force 9 1 (.force 6 3 (.force 14 15 (.force 2 10 (.force 42 62 (.force 32 47 (.force 63 0 (.fork 29 17 46)))))))))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2801601810_100124004004180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2801601810_104124004000180,
     True.intro⟩

public theorem win_2001601810_104024004000180 : Winning 26 0x2001601810 0x104024004000180 :=
  nodePacked 14 0 false
    [(0xfe6aed07fa0fa66f, .force 20 23 (.fork 36 48 52)),
    (0x91009000900000, .force 5 53 (.force 13 15 (.force 9 1 (.force 6 3 (.force 2 10 (.force 42 62 (.force 63 0 (.force 29 46 (.fork 25 17 49)))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001605810_104024804000180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001605810_104124004000180,
     True.intro⟩

public theorem win_2001608041_100d002001020 : Winning 26 0x2001608041 0x100d002001020 :=
  nodePacked 51 1 false
    [(0xeee6fc0ffc0f6716, .force 20 23 (.force 7 52 (.force 3 11 (.fork 60 40 41)))),
    (0x1110030000000888, .force 63 42 (.force 31 47 (.force 16 26 (.fork 20 23 28)))),
    (0x900000, .force 42 63 (.force 2 62 (.force 3 1 (.fork 7 11 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001608041_900d000001020 : Winning 26 0x2001608041 0x900d000001020 :=
  nodePacked 25 1 false
    [(0x81099220a, .force 26 27 (.force 42 63 (.force 2 62 (.fork 10 14 58)))),
    (0xfff4ff07ec064d94, .force 49 13 (.force 28 19 (.fork 20 16 23)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002648201_1011220200000028,
     True.intro⟩

public theorem win_2001619000_680002b : Winning 26 0x2001619000 0x680002b :=
  nodePacked 2 4 false
    [(0x11001200040090, .force 28 20 (.force 60 44 (.force 30 45 (.force 62 42 (.fork 14 13 46))))),
    (0x7feef7cde80a4d40, .force 20 28 (.force 36 48 (.fork 52 4 7))),
    (0x10100200, .force 13 14 (.force 36 48 (.force 38 39 (.force 42 62 (.force 46 34 (.force 63 29 (.fork 47 31 32)))))))]
    [13, 43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001619004_680202b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001619004_8000680002b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001619004_800000000680002b,
     True.intro⟩

end TicTacToe.Qubic
