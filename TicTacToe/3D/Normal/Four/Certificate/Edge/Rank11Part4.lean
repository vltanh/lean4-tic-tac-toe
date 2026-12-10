module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank12

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2a426404410_820000802b321 : Winning 22 0x2a426404410 0x820000802b321 :=
  nodePacked 1 2 false
    [(0x1000004000000004, .force 30 18 (.fork 28 19 31)),
    (0xeff3dd0b91bd0888, .force 6 2 (.fork 38 36 50)),
    (0x40, .force 3 60 (.force 30 18 (.fork 28 19 31))),
    (0x40000000, .force 60 3 (.force 6 2 (.fork 38 36 50))),
    (0x1000000000, .force 6 2 (.fork 38 50 54)),
    (0x4000000000000, .force 6 2 (.fork 38 36 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a524240808_21080008080b8021 : Winning 22 0x2a524240808 0x21080008080b8021 :=
  nodePacked 10 1 false
    [(0xdef6dd50535073d6, .fork 33 45 48),
    (0x1200200000000, .fork 42 47 58)]
    [23, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a524240c08_21080008088b8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a524240c08_21080008880b8021,
     True.intro⟩

public theorem win_2a524240808_21080008088b8001 : Winning 22 0x2a524240808 0x21080008088b8001 :=
  nodePacked 31 1 false
    [(0xdef6dd50535073d6, .fork 33 45 48),
    (0x1200200000400, .force 5 53 (.fork 30 22 28))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a5a4240808_21080008088b8021,
     True.intro⟩

public theorem win_2a524240808_21080008880b8001 : Winning 22 0x2a524240808 0x21080008880b8001 :=
  nodePacked 23 1 false
    [(0xdef77952130073d6, .force 47 42 (.fork 22 20 30)),
    (0x400, .force 5 53 (.fork 22 20 30)),
    (0x100000, .force 47 42 (.fork 22 30 60)),
    (0x840000400000, .force 63 43 (.fork 33 45 48)),
    (0x40000000, .force 47 42 (.fork 22 20 60))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a524a40808_21080008880b8021,
     True.intro⟩

public theorem win_2a524240c00_21080000088b8021 : Winning 22 0x2a524240c00 0x21080000088b8021 :=
  nodePacked 31 1 false
    [(0xdef7fd52031073d6, .fork 30 22 28),
    (0x50400008, .force 35 33 (.fork 47 42 43))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a5a4240c00_21080008088b8021,
     True.intro⟩

public theorem win_2a524240c00_21080000880b8021 : Winning 22 0x2a524240c00 0x21080000880b8021 :=
  nodePacked 23 1 false
    [(0xdef77952130073d6, .force 47 42 (.fork 22 20 30)),
    (0x40040500008, .force 35 33 (.fork 38 36 44))]
    [35, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a524a40c00_21080008880b8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a524a40c00_21088000880b8021,
     True.intro⟩

public theorem win_2a524240c00_21080008080b8021 : Winning 22 0x2a524240c00 0x21080008080b8021 :=
  nodePacked 3 1 false
    [(0xdef6dd50535073d6, .fork 33 45 48),
    (0x1200200000000, .fork 42 47 58)]
    [23, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a524240c08_21080008088b8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a524240c08_21080008880b8021,
     True.intro⟩

public theorem win_2a524a40800_21080000880b8021 : Winning 22 0x2a524a40800 0x21080000880b8021 :=
  nodePacked 10 1 false
    [(0xdef77952130073d6, .force 47 42 (.fork 22 20 30)),
    (0x40040500008, .force 35 33 (.fork 38 36 44))]
    [35, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a524a40c00_21080008880b8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a524a40c00_21088000880b8021,
     True.intro⟩

public theorem win_2a524a40800_21080008880b8001 : Winning 22 0x2a524a40800 0x21080008880b8001 :=
  nodePacked 3 1 false
    [(0xdef77952130073d6, .force 47 42 (.fork 22 20 30)),
    (0x400, .force 5 53 (.fork 22 20 30)),
    (0x100000, .force 47 42 (.fork 22 30 60)),
    (0x840000400000, .force 63 43 (.fork 33 45 48)),
    (0x40000000, .force 47 42 (.fork 22 20 60))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a524a40808_21080008880b8021,
     True.intro⟩

public theorem win_2a524a40800_21088000880b8001 : Winning 22 0x2a524a40800 0x21088000880b8001 :=
  nodePacked 63 1 false
    [(0x5ef7755a130073d6, .force 3 43 (.fork 22 20 30)),
    (0x8, .force 35 33 (.fork 38 36 44)),
    (0x80000400400, .force 5 53 (.fork 33 35 45)),
    (0x100000, .force 3 43 (.fork 22 30 60)),
    (0x40000000, .force 3 43 (.fork 22 20 60))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_10c3288620004_4018808d00018021,
     True.intro⟩

public theorem win_2a5a4240800_21080000088b8021 : Winning 22 0x2a5a4240800 0x21080000088b8021 :=
  nodePacked 10 1 false
    [(0xdef7fd52031073d6, .fork 30 22 28),
    (0x50400008, .force 35 33 (.fork 47 42 43))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a5a4240c00_21080008088b8021,
     True.intro⟩

public theorem win_2a5a4240800_21080008088b8001 : Winning 22 0x2a5a4240800 0x21080008088b8001 :=
  nodePacked 3 1 false
    [(0xdef6dd50535073d6, .fork 33 45 48),
    (0x1200200000400, .force 5 53 (.fork 30 22 28))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a5a4240808_21080008088b8021,
     True.intro⟩

public theorem win_2d004e02082_208100200014d808 : Winning 22 0x2d004e02082 0x208100200014d808 :=
  nodePacked 33 0 false
    [(0xdf3efd0dfb0b0005, .force 5 9 (.fork 6 4 54)),
    (0x40000000000150, .force 9 5 (.force 25 57 (.fork 17 29 49))),
    (0x620, .force 6 54 (.force 17 49 (.force 25 29 (.force 27 24 (.fork 19 28 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2d204e02002_208100200014d808 : Winning 22 0x2d204e02002 0x208100200014d808 :=
  nodePacked 7 0 false
    [(0xdf3efd0dfb0b0005, .force 5 9 (.fork 6 4 54)),
    (0x40000000000150, .force 9 5 (.force 25 57 (.fork 17 29 49))),
    (0x620, .force 6 54 (.force 17 49 (.force 25 29 (.force 27 24 (.fork 19 28 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_30c16a48000_12080000015b0009 : Winning 22 0x30c16a48000 0x12080000015b0009 :=
  nodePacked 54 1 false
    [(0x1200000002, .force 2 50 (.force 42 43 (.fork 38 44 46))),
    (0x4, .force 1 61 (.force 32 33 (.fork 44 36 38))),
    (0xedb5eca0e8007ff0, .force 32 33 (.fork 44 36 38)),
    (0x2104100000000, .force 48 37 (.force 56 11 (.force 42 43 (.force 58 10 (.fork 50 2 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5081e421001_8000281bd0008 : Winning 22 0x5081e421001 0x8000281bd0008 :=
  nodePacked 48 1 false
    [(0x77f6f2f56000eee6, .fork 8 4 59),
    (0x8800000000000110, .force 43 41 (.force 10 58 (.fork 15 5 37)))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_1005018601189_1110010087110810,
     True.intro⟩

public theorem win_5081e421001_8080081bd0008 : Winning 22 0x5081e421001 0x8080081bd0008 :=
  nodePacked 63 1 false
    [(0x77f6f2f56000eee6, .fork 8 4 59),
    (0x800000000000110, .force 60 44 (.fork 62 2 61))]
    [33, 48] (by decide +kernel)
    ⟨transportedSparse sym53 (by decide +kernel) (by decide +kernel) win_102424208300d_e000484474002,
     transportedSparse sym53 (by decide +kernel) (by decide +kernel) win_102424208300d_e000404674002,
     True.intro⟩

public theorem win_5081e421001_9000081bd0008 : Winning 22 0x5081e421001 0x9000081bd0008 :=
  nodePacked 33 1 false
    [(0x77f0f2f56000eee6, .fork 8 4 59),
    (0x8800000000000110, .force 43 41 (.force 32 34 (.fork 44 36 60))),
    (0x4000000000000, .force 49 1 (.fork 8 4 59))]
    [43, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50a1e421001_9080081bd0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50a1e421001_b000081bd0008,
     True.intro⟩

public theorem win_50c06e08002_10480200081a000d : Winning 22 0x50c06e08002 0x10480200081a000d :=
  nodePacked 57 4 false
    [(0xedb678d0b1017ff0, .force 18 30 (.force 32 33 (.fork 37 47 48))),
    (0x1802340040000, .force 16 31 (.force 59 8 (.fork 58 10 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_50c06e08002_12080200081a000d : Winning 22 0x50c06e08002 0x12080200081a000d :=
  nodePacked 54 4 false
    [(0xedb7b8b371047fb0, .force 16 31 (.fork 38 6 46)),
    (0x404080010040, .force 18 30 (.force 32 33 (.fork 37 47 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_54806c21002_1080002012c010d : Winning 22 0x54806c21002 0x1080002012c010d :=
  nodePacked 48 4 false
    [(0xfef6a0b1f811eef0, .force 34 46 (.fork 41 43 44)),
    (0x5a0400000000, .force 50 14 (.force 37 15 (.force 7 52 (.fork 39 36 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_54806c21002_10e00000128010d : Winning 22 0x54806c21002 0x10e00000128010d :=
  nodePacked 48 4 false
    [(0xfef0e0b7b811eef0, .force 18 30 (.fork 41 43 44)),
    (0x1a0040040000, .force 34 46 (.force 32 33 (.fork 37 15 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_61806602840_210800e008081208 : Winning 22 0x61806602840 0x210800e008081208 :=
  nodePacked 15 0 false
    [(0x8000800080070001, .force 23 20 (.force 10 58 (.fork 2 14 62))),
    (0x5ef77907719045b6, .force 31 16 (.fork 63 0 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_6180660a800_210800e008081208 : Winning 22 0x6180660a800 0x210800e008081208 :=
  nodePacked 6 0 false
    [(0x8000800080070001, .force 23 20 (.force 10 58 (.fork 2 14 62))),
    (0x5ef77907719045b6, .force 31 16 (.fork 63 0 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_61a1a420001_8010001011d1208 : Winning 22 0x61a1a420001 0x8010001011d1208 :=
  nodePacked 6 1 false
    [(0xf7bee9a4e4a0edb6, .fork 38 44 54),
    (0x40104000000000, .fork 21 29 63)]
    [] (by decide +kernel)
    True.intro

public theorem win_61a1a420040_8010001011d1208 : Winning 22 0x61a1a420040 0x8010001011d1208 :=
  nodePacked 0 1 false
    [(0xf7bee9a4e4a0edb6, .fork 38 44 54),
    (0x40104000000000, .fork 21 29 63)]
    [] (by decide +kernel)
    True.intro

public theorem win_6284a118008_8000888084e40080 : Winning 22 0x6284a118008 0x8000888084e40080 :=
  nodePacked 55 0 false
    [(0x6f7f5155310a7f77, .fork 45 33 60),
    (0x1000200200000000, .force 51 19 (.fork 38 12 44))]
    [] (by decide +kernel)
    True.intro

public theorem win_63883020009_1001110704211000 : Winning 22 0x63883020009 0x1001110704211000 :=
  nodePacked 28 1 false
    [(0xeee6e8c06894eff6, .fork 19 22 51),
    (0x480000, .force 1 2 (.force 13 49 (.fork 9 5 57))),
    (0x8000000000000, .force 2 1 (.fork 22 19 62))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_63893020009_1011110704211000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_63893020009_1101110704211000,
     True.intro⟩

public theorem win_1000402c09c11_88844c0000001e0 : Winning 22 0x1000402c09c11 0x88844c0000001e0 :=
  nodePacked 63 1 false
    [(0x7770bb1bf93f020e, .force 37 26 (.fork 13 14 49)),
    (0x6002004006000, .force 36 24 (.fork 20 21 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000418605409_1004004047048044 : Winning 22 0x1000418605409 0x1004004047048044 :=
  nodePacked 45 1 false
    [(0x6ffad3bba00b2bb2, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 32 16 (.force 35 33 (.fork 51 17 19)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000418605409_1004204007048044 : Winning 22 0x1000418605409 0x1004204007048044 :=
  nodePacked 30 1 false
    [(0x6ffad3bba00b2bb2, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 32 16 (.force 35 33 (.fork 51 17 19)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000426404861_402000024b20e : Winning 22 0x1000426404861 0x402000024b20e :=
  nodePacked 61 4 false
    [(0xdff2fd7ac0820590, .force 24 27 (.force 16 32 (.fork 28 19 20))),
    (0x8008119190000, .force 38 54 (.force 42 46 (.force 58 10 (.force 53 63 (.force 57 49 (.fork 59 8 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000458601409_100420000704c044 : Winning 22 0x1000458601409 0x100420000704c044 :=
  nodePacked 38 1 false
    [(0x6ffa9bbba09b2bb2, .fork 42 46 63),
    (0x8000440000000000, .fork 4 8 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_1000458601409_1004204007048044 : Winning 22 0x1000458601409 0x1004204007048044 :=
  nodePacked 14 1 false
    [(0x6ffad3bba00b2bb2, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 32 16 (.force 35 33 (.fork 51 17 19)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100080268480d_10c064414040002 : Winning 22 0x100080268480d 0x10c064414040002 :=
  nodePacked 46 4 false
    [(0xfef2b0b3e9933310, .force 10 6 (.fork 15 5 7)),
    (0x80e0, .force 23 20 (.force 43 63 (.fork 27 31 59)))]
    [10, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_106482008208b_1a102202620024,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_106482008208b_1a102202720004,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_106482008208b_1a102202e20004,
     True.intro⟩

public theorem win_1000818629201_80040071d4008 : Winning 22 0x1000818629201 0x80040071d4008 :=
  nodePacked 50 1 false
    [(0xfff2ffb7e08020c6, .force 10 5 (.fork 8 4 11)),
    (0xd30, .force 60 44 (.force 30 45 (.force 29 31 (.fork 63 42 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100081e840803_80200017b8008 : Winning 22 0x100081e840803 0x80200017b8008 :=
  nodePacked 60 2 false
    [(0xe7f6e0f7e00066e4, .force 59 43 (.force 12 44 (.fork 8 4 42))),
    (0x100000001010, .force 59 43 (.force 42 8 (.force 58 10 (.fork 56 52 57)))),
    (0x100, .force 59 43 (.force 56 52 (.force 58 57 (.force 42 10 (.force 63 53 (.force 12 44 (.force 46 29 (.force 34 38 (.force 50 2 (.fork 62 54 61)))))))))),
    (0x90000000000, .force 12 44 (.force 8 4 (.force 10 9 (.fork 42 58 59)))),
    (0x800000000000000, .force 12 44 (.force 8 4 (.force 10 9 (.force 58 42 (.force 63 53 (.force 62 61 (.force 50 54 (.force 2 34 (.fork 14 6 38)))))))))]
    [42] (by decide +kernel)
    ⟨moveForcesPacked 43 59 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_200442548220b_d020002279024),
     True.intro⟩

public theorem win_1000a34111009_201036e8002 : Winning 22 0x1000a34111009 0x201036e8002 :=
  nodePacked 61 2 false
    [(0xcdfeecf4c8806df4, .fork 60 40 44),
    (0x1200110000000000, .force 9 6 (.force 63 46 (.force 8 4 (.force 10 11 (.fork 58 42 53)))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym154 (by decide +kernel) (by decide +kernel) win_1062e22002044_a20010402130b,
     True.intro⟩

public theorem win_1000a34111009_201036e8200 : Winning 22 0x1000a34111009 0x201036e8200 :=
  nodePacked 57 1 false
    [(0x4004040400000004, .force 63 46 (.force 53 58 (.force 61 49 (.fork 60 40 44)))),
    (0xadfae8f0c8806df0, .force 1 2 (.fork 60 40 44)),
    (0x10000000000, .force 63 46 (.force 53 58 (.force 61 49 (.fork 60 44 62)))),
    (0x100000000000, .force 63 46 (.force 53 58 (.force 61 49 (.fork 60 40 62)))),
    (0x1000000000000000, .force 63 46 (.force 53 58 (.force 49 61 (.force 1 2 (.force 4 8 (.force 52 36 (.force 55 54 (.fork 51 50 59))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym154 (by decide +kernel) (by decide +kernel) win_1062e22002014_a20010402130b,
     True.intro⟩

public theorem win_1000a34810209_2000201027e0002 : Winning 22 0x1000a34810209 0x2000201027e0002 :=
  nodePacked 61 2 false
    [(0x5dfeb0f4c900edb4, .force 63 43 (.fork 12 6 46)),
    (0x80004d0000001040, .force 45 13 (.force 30 31 (.fork 15 37 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000a86111009_20108ee8002 : Winning 22 0x1000a86111009 0x20108ee8002 :=
  nodePacked 61 2 false
    [(0xdff6fd6460006ff4, .fork 24 28 36),
    (0x9011000000, .force 51 38 (.force 49 50 (.force 57 53 (.fork 60 40 54))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym154 (by decide +kernel) (by decide +kernel) win_1062a22042041_a2000042b120a,
     True.intro⟩

public theorem win_1000a86111009_8020108ee8000 : Winning 22 0x1000a86111009 0x8020108ee8000 :=
  nodePacked 39 1 false
    [(0xdff6fd6460006ff4, .fork 24 28 36),
    (0x2000001011000000, .force 1 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 42 58 59)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008a86111009_8020108ee8002,
     True.intro⟩

public theorem win_1000c08407809_4124007048204 : Winning 22 0x1000c08407809 0x4124007048204 :=
  nodePacked 57 1 false
    [(0xfdf2edb3f0b105f2, .fork 51 17 19),
    (0x80000000a0000, .fork 32 16 33)]
    [] (by decide +kernel)
    True.intro

public theorem win_1001380620809_6a0088d0082 : Winning 22 0x1001380620809 0x6a0088d0082 :=
  nodePacked 55 2 false
    [(0xff76f04077107774, .fork 34 35 51),
    (0x800008000, .force 51 34 (.force 25 29 (.fork 38 4 12))),
    (0x80400000000, .force 40 44 (.force 20 60 (.fork 4 38 52)))]
    [40, 51] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_101a432202003_8002101b80029020,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_101a432202003_8002121b00029020,
     True.intro⟩

public theorem win_1001380620809_720088d0082 : Winning 22 0x1001380620809 0x720088d0082 :=
  nodePacked 43 2 false
    [(0xff76f0407710f774, .fork 34 35 51),
    (0x8000c00000000, .force 12 24 (.force 8 4 (.fork 9 6 10)))]
    [39, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1081380620809_7a0088d0082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1081380620809_800720088d0082,
     True.intro⟩

public theorem win_1001380620809_800620088d0082 : Winning 22 0x1001380620809 0x800620088d0082 :=
  nodePacked 39 2 false
    [(0xff76e8007710f774, .force 40 44 (.fork 34 35 51)),
    (0x8104c00000000, .force 12 24 (.force 8 4 (.fork 9 6 10)))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1009380620809_800720088d0082,
     True.intro⟩

public theorem win_100180ae04808_10c02e204108000 : Winning 22 0x100180ae04808 0x10c02e204108000 :=
  nodePacked 45 0 false
    [(0xfef2dd05610737f7, .fork 19 28 31),
    (0x90080000, .fork 43 59 63)]
    [] (by decide +kernel)
    True.intro

public theorem win_10020022e1809_108020225410120 : Winning 22 0x10020022e1809 0x108020225410120 :=
  nodePacked 40 1 false
    [(0xecb4fcddd8800656, .force 20 60 (.force 13 49 (.fork 15 7 14))),
    (0x8080, .force 63 42 (.force 2 1 (.force 50 34 (.force 58 53 (.force 62 54 (.fork 60 20 61)))))),
    (0x1242000000006000, .force 63 42 (.force 23 43 (.force 31 27 (.fork 15 7 47))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1002411705009_1004005006870024,
     True.intro⟩

public theorem win_10020022e1809_10802022c418020 : Winning 22 0x10020022e1809 0x10802022c418020 :=
  nodePacked 39 1 false
    [(0xfef6fd0dd09067d6, .fork 36 24 38),
    (0x5001000000, .force 8 4 (.fork 9 6 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_10020022e1809_108028224418020 : Winning 22 0x10020022e1809 0x108028224418020 :=
  nodePacked 27 1 false
    [(0xfef6fd5dd1906006, .force 8 4 (.fork 9 6 10)),
    (0x7d0, .force 43 59 (.fork 63 23 42))]
    [] (by decide +kernel)
    True.intro

public theorem win_10020022e1809_8188020224410020 : Winning 22 0x10020022e1809 0x8188020224410020 :=
  nodePacked 59 1 false
    [(0x7676f9ddd990e6c6, .fork 8 4 42),
    (0x40000000110, .force 13 49 (.fork 15 7 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_10020022e1809_8908020224410020 : Winning 22 0x10020022e1809 0x8908020224410020 :=
  nodePacked 55 1 false
    [(0x7076fd9dd990e6c6, .fork 4 8 38),
    (0x4000000110, .force 13 49 (.fork 15 7 14))]
    [57, 58] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_10024426010d1_1010744000018128,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_10024426010d1_1010e44000018128,
     True.intro⟩

public theorem win_10020022e3009_a020224418820 : Winning 22 0x10020022e3009 0xa020224418820 :=
  nodePacked 56 1 false
    [(0xfef4fc4dd09046c6, .force 24 36 (.fork 8 4 40)),
    (0x110, .force 2 1 (.force 36 24 (.force 34 50 (.force 42 63 (.fork 38 39 46))))),
    (0x11001000000, .force 8 4 (.fork 42 59 63))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_100a00264220b_a02020c019824,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_100a00264220b_10a02020c019024,
     True.intro⟩

public theorem win_10020022e3009_a02022c418020 : Winning 22 0x10020022e3009 0xa02022c418020 :=
  nodePacked 39 1 false
    [(0xfef4fd0dd09047d6, .fork 36 24 38),
    (0x5001000000, .force 8 4 (.fork 42 59 63))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_1002213610809_13080201041c1002,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_1002213610809_11480201041c1002,
     True.intro⟩

public theorem win_10020022e3009_a028224410820 : Winning 22 0x10020022e3009 0xa028224410820 :=
  nodePacked 56 1 false
    [(0xfef4fc4dd09046c6, .force 24 36 (.fork 8 4 40)),
    (0x11009000110, .force 15 14 (.force 1 2 (.force 60 52 (.force 45 30 (.force 42 63 (.force 47 32 (.fork 44 28 46)))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_100a00264220b_10a02020c019024,
     True.intro⟩

public theorem win_10020022e3009_a028224418020 : Winning 22 0x10020022e3009 0xa028224418020 :=
  nodePacked 27 1 false
    [(0x76f4f95dd1904606, .force 8 4 (.fork 42 59 63)),
    (0x8000000000001d0, .force 23 31 (.fork 63 42 43)),
    (0x8000000000000000, .force 24 36 (.force 31 23 (.force 8 4 (.force 59 42 (.force 11 43 (.force 40 56 (.fork 9 6 10)))))))]
    [11, 42, 56] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1002002642a0b_10a02020c019024,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100200a2e314d_a068224418232))),
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1002002642a0b_10a028204019024,
     True.intro⟩

public theorem win_10020022e3009_10a020224418020 : Winning 22 0x10020022e3009 0x10a020224418020 :=
  nodePacked 11 1 false
    [(0xfef4fd5dd1904006, .force 8 4 (.fork 9 6 10)),
    (0x7d0, .force 2 1 (.force 42 63 (.force 34 50 (.force 38 46 (.fork 36 24 39)))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020022e3809_10a02022c418020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020022e3809_10a028224418020,
     True.intro⟩

public theorem win_10020022e3009_10a028224410020 : Winning 22 0x10020022e3009 0x10a028224410020 :=
  nodePacked 11 1 false
    [(0xfef4fd5dd9900756, .fork 15 7 14),
    (0x4080, .force 42 63 (.fork 8 4 59))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020022e3809_10a028224418020,
     True.intro⟩

public theorem win_10020026d1401_1448040114020018 : Winning 22 0x10020026d1401 0x1448040114020018 :=
  nodePacked 57 1 false
    [(0xa992fbdee9906bc6, .fork 5 15 53),
    (0x20000000008020, .force 23 20 (.force 36 24 (.force 39 38 (.fork 7 52 55))))]
    [50, 62] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1002880603229_8020b24002108042,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1002880603229_8020d24002108042,
     True.intro⟩

public theorem win_10020026d1401_1608040114020018 : Winning 22 0x10020026d1401 0x1608040114020018 :=
  nodePacked 54 1 false
    [(0xe096fbdee9906bc6, .fork 5 15 53),
    (0x20000000008020, .force 36 24 (.fork 38 6 39))]
    [56, 59] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_10024426010d1_1010744000018128,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_10024426010d1_1010e44000018128,
     True.intro⟩

public theorem win_1002800603229_20125102108042 : Winning 22 0x1002800603229 0x20125102108042 :=
  nodePacked 40 2 false
    [(0xeeceec86fc8f4c04, .force 52 7 (.force 8 4 (.fork 56 24 60))),
    (0x100000001000110, .force 52 7 (.force 19 51 (.force 18 33 (.force 26 30 (.fork 16 17 31))))),
    (0x10000000000080, .force 4 8 (.force 19 51 (.force 18 33 (.force 26 30 (.fork 16 17 31))))),
    (0x1000000000000000, .force 51 19 (.force 63 42 (.force 8 4 (.force 52 7 (.force 11 10 (.force 59 55 (.fork 43 23 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002800603229_8020124082108042 : Winning 22 0x1002800603229 0x8020124082108042 :=
  nodePacked 47 2 false
    [(0x7fde69967d8e4d94, .fork 32 16 42),
    (0x40100010000, .force 8 4 (.force 52 7 (.force 56 60 (.fork 24 36 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002800603229_8020924002108042 : Winning 22 0x1002800603229 0x8020924002108042 :=
  nodePacked 31 2 false
    [(0x7fde0d96798e4d94, .fork 16 26 32),
    (0x104010000, .force 8 4 (.force 52 7 (.force 56 60 (.fork 24 36 40))))]
    [45, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002880603229_8020b24002108042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002880603229_8020d24002108042,
     True.intro⟩

public theorem win_1002840603228_1020724002008042 : Winning 22 0x1002840603228 0x1020724002008042 :=
  nodePacked 47 0 false
    [(0xefde0991b99b4d95, .fork 18 26 33),
    (0x604040000, .force 42 32 (.force 43 39 (.fork 23 20 63)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_104c094001e08_40802000ae88140,
     True.intro⟩

end TicTacToe.Qubic
