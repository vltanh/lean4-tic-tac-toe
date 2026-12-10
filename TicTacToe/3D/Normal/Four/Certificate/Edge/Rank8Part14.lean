module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_284a210001_90000044e0008 : Winning 25 0x284a210001 0x90000044e0008 :=
  nodePacked 33 1 false
    [(0x6ff079d0b190fff2, .force 32 34 (.fork 42 47 63)),
    (0x8004840500000004, .force 49 13 (.force 41 45 (.force 53 5 (.fork 57 9 61)))),
    (0x1000000000000000, .force 41 45 (.force 32 34 (.fork 42 47 63)))]
    [41, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a4a210001_90200044e0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a4a210001_b0000044e0008,
     True.intro⟩

public theorem win_284a210001_10080000044e0008 : Winning 25 0x284a210001 0x10080000044e0008 :=
  nodePacked 41 1 false
    [(0x6996f9d6b190ffd6, .force 48 32 (.force 53 5 (.fork 63 42 58))),
    (0x21000000000020, .force 33 45 (.force 42 63 (.fork 32 34 47))),
    (0x8440040100000000, .force 57 9 (.force 49 13 (.fork 53 5 61)))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2284a210001_12080000044e0008,
     True.intro⟩

public theorem win_2882610001_90000440e0008 : Winning 25 0x2882610001 0x90000440e0008 :=
  nodePacked 33 1 false
    [(0x7ff07bd03990fff2, .force 32 34 (.fork 42 47 63)),
    (0x8004840500000004, .force 49 13 (.force 41 45 (.force 53 5 (.fork 57 9 61))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a82610001_b0000440e0008,
     True.intro⟩

public theorem win_28c2210001_80200044e0008 : Winning 25 0x28c2210001 0x80200044e0008 :=
  nodePacked 60 1 false
    [(0x6ef659d5399077f6, .force 15 45 (.fork 63 42 47)),
    (0x8000a40200008000, .force 48 32 (.force 28 29 (.fork 20 24 40)))]
    [11, 48, 56] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1020c40221001_10480000044d0008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1020c40221001_10080000064d0008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1020c40221001_12080000044d0008,
     True.intro⟩

public theorem win_28c2210001_90000044e0008 : Winning 25 0x28c2210001 0x90000044e0008 :=
  nodePacked 33 1 false
    [(0x6ff079d03990fff2, .force 32 34 (.fork 42 47 63)),
    (0x4000000000004, .force 49 13 (.force 42 63 (.fork 32 34 47))),
    (0x9000840500000000, .force 41 45 (.force 49 13 (.force 53 5 (.fork 57 9 61))))]
    [41, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2ac2210001_90200044e0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2ac2210001_b0000044e0008,
     True.intro⟩

public theorem win_28c2210001_10080000044e0008 : Winning 25 0x28c2210001 0x10080000044e0008 :=
  nodePacked 41 1 false
    [(0x6996f9d63990ffd6, .force 48 32 (.force 53 5 (.fork 63 42 58))),
    (0x21000000000020, .force 33 45 (.force 42 63 (.fork 32 34 47))),
    (0x8440040100000000, .force 57 9 (.force 49 13 (.fork 53 5 61)))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228c2210001_12080000044e0008,
     True.intro⟩

public theorem win_2906400048_1175000000800 : Winning 25 0x2906400048 0x1175000000800 :=
  nodePacked 43 0 false
    [(0xfff6a082e0b7f7b7, .force 24 27 (.fork 19 28 51)),
    (0x8000011080000, .force 12 9 (.force 7 52 (.force 39 47 (.fork 23 55 63)))),
    (0x400008000000, .force 34 33 (.fork 19 28 51))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14906200021_88ea200000100,
     True.intro⟩

public theorem win_2980620800_80000080d8088 : Winning 25 0x2980620800 0x80000080d8088 :=
  nodePacked 39 0 false
    [(0xfff6735477907777, .fork 47 42 43),
    (0x18c0000000000, .force 33 34 (.force 38 36 (.fork 41 44 45)))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5910640100_10004010b1011,
     True.intro⟩

public theorem win_2980620800_80002000d8088 : Winning 25 0x2980620800 0x80002000d8088 :=
  nodePacked 48 0 false
    [(0x420000000000427, .force 29 25 (.force 28 30 (.force 47 42 (.force 39 43 (.force 36 38 (.force 12 24 (.fork 44 40 60))))))),
    (0x7bd67b5477907350, .force 42 47 (.force 63 0 (.fork 53 5 58))),
    (0x840000000000, .force 53 5 (.force 63 58 (.force 29 25 (.force 12 46 (.force 36 24 (.force 28 30 (.fork 44 40 60))))))),
    (0x8000000000000000, .force 5 53 (.force 23 20 (.force 25 29 (.force 13 49 (.force 9 1 (.force 8 10 (.fork 42 47 59)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002980620800_80002080d8088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002980620800_80082000d8088,
     True.intro⟩

public theorem win_2980620800_80080000d8088 : Winning 25 0x2980620800 0x80080000d8088 :=
  nodePacked 27 0 false
    [(0xcf71dd5037107771, .force 33 34 (.force 41 45 (.fork 1 49 61))),
    (0x3086220440000006, .force 23 20 (.force 25 29 (.force 42 47 (.fork 59 8 43))))]
    [23, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2988620800_80080008d8088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2988620800_80082000d8088,
     True.intro⟩

public theorem win_2980640800_80000080b8088 : Winning 25 0x2980640800 0x80000080b8088 :=
  nodePacked 39 0 false
    [(0x8c0000000001, .force 34 33 (.force 26 30 (.force 38 36 (.fork 41 44 56)))),
    (0xfff7735277907776, .fork 47 42 43)]
    [34] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5910620100_10002010d1011,
     True.intro⟩

public theorem win_2980640800_80004000b8088 : Winning 25 0x2980640800 0x80004000b8088 :=
  nodePacked 0 1 false
    [(0x7ff77b5277907776, .fork 42 47 63),
    (0x40000000000, .force 20 23 (.force 40 60 (.force 36 44 (.force 4 52 (.fork 38 39 55))))),
    (0x8000800000000000, .force 26 30 (.force 41 56 (.force 44 38 (.force 40 36 (.fork 20 23 60)))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2980640801_80004080b8088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2980640801_80084000b8088,
     True.intro⟩

public theorem win_2980640800_80080000b8088 : Winning 25 0x2980640800 0x80080000b8088 :=
  nodePacked 27 0 false
    [(0xbf717b5077107771, .force 34 33 (.force 42 47 (.fork 2 50 62))),
    (0x4086840000000006, .force 23 20 (.force 26 30 (.force 41 56 (.fork 33 34 45)))),
    (0x200000000, .force 42 47 (.force 43 59 (.force 41 40 (.fork 26 30 56))))]
    [23, 34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2988640800_80080008b8088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2988640800_80084000b8088,
     True.intro⟩

public theorem win_2988600800_80080000b8088 : Winning 25 0x2988600800 0x80080000b8088 :=
  nodePacked 18 0 false
    [(0xbf717b5077107771, .force 34 33 (.force 42 47 (.fork 2 50 62))),
    (0x4086840000000006, .force 23 20 (.force 26 30 (.force 41 56 (.fork 33 34 45)))),
    (0x200000000, .force 42 47 (.force 43 59 (.force 41 40 (.fork 26 30 56))))]
    [23, 34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2988640800_80080008b8088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2988640800_80084000b8088,
     True.intro⟩

public theorem win_2988600800_80080000d8088 : Winning 25 0x2988600800 0x80080000d8088 :=
  nodePacked 17 0 false
    [(0xcf71dd5037107771, .force 33 34 (.force 41 45 (.fork 1 49 61))),
    (0x3086220440000006, .force 23 20 (.force 25 29 (.force 42 47 (.fork 59 8 43))))]
    [23, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2988620800_80080008d8088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2988620800_80082000d8088,
     True.intro⟩

public theorem win_2988600800_8008000898088 : Winning 25 0x2988600800 0x8008000898088 :=
  nodePacked 55 0 false
    [(0x8070004000000471, .force 43 59 (.force 42 47 (.force 41 40 (.fork 33 34 45)))),
    (0x7f07f71677107306, .force 53 5 (.force 54 52 (.fork 38 4 6)))]
    [17, 18, 43] (by decide +kernel)
    ⟨transportedSparse sym184 (by decide +kernel) (by decide +kernel) win_1080058120009_100074d0100,
     transportedSparse sym184 (by decide +kernel) (by decide +kernel) win_1080058120009_1000100074d0000,
     transportedSparse sym184 (by decide +kernel) (by decide +kernel) win_1080058120009_100874d0000,
     True.intro⟩

public theorem win_2a0a210001_90000044e0008 : Winning 25 0x2a0a210001 0x90000044e0008 :=
  nodePacked 30 1 false
    [(0x6ff079d0b190fff2, .force 32 34 (.fork 42 47 63)),
    (0x8004840500000004, .force 49 13 (.force 41 45 (.force 53 5 (.fork 57 9 61)))),
    (0x1000000000000000, .force 41 45 (.force 32 34 (.fork 42 47 63)))]
    [41, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a4a210001_90200044e0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a4a210001_b0000044e0008,
     True.intro⟩

public theorem win_2a0a210001_90000440e0008 : Winning 25 0x2a0a210001 0x90000440e0008 :=
  nodePacked 22 1 false
    [(0x7ff07bd0b190fff2, .force 32 34 (.fork 42 47 63)),
    (0x8004840500000004, .force 49 13 (.force 41 45 (.force 53 5 (.fork 57 9 61))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a0a610001_b0000440e0008,
     True.intro⟩

public theorem win_2a0a210001_b0000040e0008 : Winning 25 0x2a0a210001 0xb0000040e0008 :=
  nodePacked 50 1 false
    [(0x7ff07bd0b190fff6, .force 32 34 (.fork 42 47 63)),
    (0x800500000000, .force 41 45 (.force 42 63 (.force 59 8 (.fork 43 11 40)))),
    (0x8000040000000000, .force 53 5 (.force 41 45 (.force 38 44 (.force 39 36 (.force 55 4 (.force 52 54 (.fork 7 22 23)))))))]
    [22, 30] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5004402588_200020d071,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5004402588_2000200000d071,
     True.intro⟩

public theorem win_2a82210001_90000044e0008 : Winning 25 0x2a82210001 0x90000044e0008 :=
  nodePacked 30 1 false
    [(0x6ff079d03990fff2, .force 32 34 (.fork 42 47 63)),
    (0x4000000000004, .force 49 13 (.force 42 63 (.fork 32 34 47))),
    (0x9000840500000000, .force 41 45 (.force 49 13 (.force 53 5 (.fork 57 9 61))))]
    [41, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2ac2210001_90200044e0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2ac2210001_b0000044e0008,
     True.intro⟩

public theorem win_2a82210001_90000440e0008 : Winning 25 0x2a82210001 0x90000440e0008 :=
  nodePacked 22 1 false
    [(0x7ff07bd03990fff2, .force 32 34 (.fork 42 47 63)),
    (0x8004840500000004, .force 49 13 (.force 41 45 (.force 53 5 (.fork 57 9 61))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a82610001_b0000440e0008,
     True.intro⟩

public theorem win_2a82210001_b0000040e0008 : Winning 25 0x2a82210001 0xb0000040e0008 :=
  nodePacked 50 1 false
    [(0x7bd07bd539907bd6, .force 63 42 (.force 15 47 (.fork 5 10 53))),
    (0x8420000000008420, .force 41 45 (.force 44 38 (.force 32 34 (.force 40 36 (.fork 42 43 47))))),
    (0x40000000000, .force 5 53 (.force 41 45 (.force 38 44 (.force 39 36 (.force 47 43 (.fork 15 10 63)))))),
    (0x800000000000, .force 41 45 (.force 44 38 (.force 32 34 (.force 40 36 (.fork 42 43 63)))))]
    [22, 30] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1000458221001_80000074d0008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1000458221001_80008074d0000,
     True.intro⟩

public theorem win_2c02648000_800000408208d : Winning 25 0x2c02648000 0x800000408208d :=
  nodePacked 1 4 false
    [(0xdff6ddd0f9925f70, .force 33 32 (.fork 41 45 61)),
    (0x1000000010000, .force 17 29 (.fork 33 32 49)),
    (0x100000000, .force 17 29 (.force 33 49 (.fork 41 45 61))),
    (0x200000000, .force 41 61 (.force 38 44 (.force 39 36 (.force 42 46 (.fork 43 40 47))))),
    (0x2000220000000000, .force 33 32 (.fork 17 29 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c02648000_80000040a008d : Winning 25 0x2c02648000 0x80000040a008d :=
  nodePacked 1 4 false
    [(0xdff7ddd0f9917f70, .force 41 61 (.fork 33 32 45)),
    (0x2000220300000000, .force 5 53 (.fork 13 9 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c04601800_8444002080108 : Winning 25 0x2c04601800 0x8444002080108 :=
  nodePacked 59 0 false
    [(0xf6f79990f997e6f7, .force 33 32 (.fork 41 45 56)),
    (0x100220300000000, .force 7 52 (.force 23 20 (.force 43 27 (.fork 39 47 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c04601800_808444002080008 : Winning 25 0x2c04601800 0x808444002080008 :=
  nodePacked 8 0 false
    [(0x76779990f997e6f7, .force 33 32 (.fork 41 45 56)),
    (0x100220300000000, .force 0 4 (.force 5 53 (.fork 10 9 15)))]
    [55, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c04601900_888444002080008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c04601900_8808444002080008,
     True.intro⟩

public theorem win_2c06600800_8444000081048 : Winning 25 0x2c06600800 0x8444000081048 :=
  nodePacked 9 0 false
    [(0x7cf7b993d997e5b7, .fork 41 56 57),
    (0x8300020000000000, .force 29 17 (.force 5 53 (.fork 13 1 49)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c06600a00_8444020081048,
     True.intro⟩

public theorem win_2c06600800_8444000081208 : Winning 25 0x2c06600800 0x8444000081208 :=
  nodePacked 6 0 false
    [(0x7ef79990d997e5b7, .force 33 32 (.fork 41 45 56)),
    (0x8100220300000000, .force 29 17 (.force 5 53 (.fork 7 4 52)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c06600840_8444020081208,
     True.intro⟩

public theorem win_2c06600800_8444020081008 : Winning 25 0x2c06600800 0x8444020081008 :=
  nodePacked 63 0 false
    [(0x7ef79990d997e5b7, .force 33 32 (.fork 41 45 56)),
    (0x100220300000000, .force 53 5 (.fork 48 15 58))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_16004602108_80004e0000801011,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_16004602108_80000e0020801011,
     True.intro⟩

public theorem win_2c06c00004_40080000100e0009 : Winning 25 0x2c06c00004 0x40080000100e0009 :=
  nodePacked 16 1 false
    [(0xbff7ffd06900fff2, .force 33 32 (.fork 21 20 31)),
    (0x380300000, .force 48 15 (.force 7 52 (.force 24 27 (.force 39 55 (.fork 36 12 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_320a208040_1000001043228 : Winning 25 0x320a208040 0x1000001043228 :=
  nodePacked 1 0 false
    [(0xfff6ff0df4db4d95, .fork 39 38 51),
    (0x800c000000000, .fork 41 45 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_320c600200_1080001841048 : Winning 25 0x320c600200 0x1080001841048 :=
  nodePacked 63 0 false
    [(0x5fded5cdf21bcd95, .force 5 53 (.force 41 45 (.fork 1 13 61))),
    (0x2020220000002022, .force 52 7 (.force 4 20 (.fork 38 39 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_320c600200_8001000001841048 : Winning 25 0x320c600200 0x8001000001841048 :=
  nodePacked 43 0 false
    [(0x7f4eb70dc20a6507, .force 53 5 (.force 52 7 (.force 4 20 (.fork 38 39 55)))),
    (0x9000c0101188b0, .force 41 45 (.force 1 61 (.force 17 49 (.fork 25 29 57))))]
    [29, 46, 53] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_12646200400_1208200000128021,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_12646200400_1048200000128021,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_12646200400_1008200008128021,
     True.intro⟩

public theorem win_3812200048_1048124000401000 : Winning 25 0x3812200048 0x1048124000401000 :=
  nodePacked 57 0 false
    [(0xcd95ed87ed9fcf97, .force 53 5 (.fork 49 13 61)),
    (0x20000000000020, .force 29 17 (.force 31 30 (.force 26 16 (.force 27 24 (.force 15 48 (.force 63 47 (.fork 23 19 43))))))),
    (0x2002000000002000, .force 5 53 (.force 29 17 (.force 7 4 (.force 15 11 (.force 31 30 (.fork 26 16 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_3842601000_1000724010008000 : Winning 25 0x3842601000 0x1000724010008000 :=
  nodePacked 47 0 false
    [(0xefef0983ad0f6f6f, .force 20 23 (.fork 52 4 7)),
    (0x10000400900090, .force 42 32 (.force 26 18 (.fork 24 27 48)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_26410a10008_80008064e0001,
     True.intro⟩

public theorem win_3842601000_1000b24010008000 : Winning 25 0x3842601000 0x1000b24010008000 :=
  nodePacked 46 0 false
    [(0x6ffe0d87209b6fff, .force 26 18 (.fork 24 27 48)),
    (0x100008d040000, .force 63 29 (.force 20 23 (.fork 52 4 7)))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_26410a40008_90008024b0001,
     True.intro⟩

public theorem win_5000604418_8000000000b0a3 : Winning 25 0x5000604418 0x8000000000b0a3 :=
  nodePacked 9 2 false
    [(0x4300a006000044, .force 23 20 (.force 43 63 (.force 41 60 (.force 40 42 (.fork 44 32 35))))),
    (0xff3cff0ff99f0900, .force 39 37 (.fork 6 2 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_5000604418_8000000000b2a1 : Winning 25 0x5000604418 0x8000000000b2a1 :=
  nodePacked 1 2 false
    [(0xcf7ffcafff0f0944, .force 23 20 (.fork 41 60 61)),
    (0x3000030000900000, .force 39 37 (.fork 6 2 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_5000609402_80000040dd : Winning 25 0x5000609402 0x80000040dd :=
  nodePacked 5 8 false
    [(0xff5eff0ffa1f2b00, .force 37 53 (.fork 48 24 26)),
    (0xa1002005000000, .force 23 20 (.force 9 13 (.force 41 61 (.fork 25 51 57))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5000609422_80008040dd,
     True.intro⟩

public theorem win_5000621480_8008400008071 : Winning 25 0x5000621480 0x8008400008071 :=
  nodePacked 27 1 false
    [(0xfff6ff2bd09d6b0e, .force 25 29 (.fork 24 26 48)),
    (0x1000005000000, .force 25 29 (.force 19 28 (.fork 23 20 31))),
    (0x2000000, .force 20 23 (.force 24 48 (.force 16 28 (.force 18 19 (.fork 26 30 31))))),
    (0x20000000, .force 20 23 (.force 24 48 (.force 16 28 (.force 18 19 (.fork 26 25 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5000649002_100800401008d : Winning 25 0x5000649002 0x100800401008d :=
  nodePacked 32 4 false
    [(0x80000000000070, .force 23 20 (.force 41 61 (.fork 44 35 40))),
    (0xdf7eec26fb9a6f00, .force 55 4 (.force 41 61 (.fork 44 35 40))),
    (0x2000130800000000, .force 13 14 (.force 5 9 (.force 37 53 (.fork 25 49 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5000649002_100810400008d : Winning 25 0x5000649002 0x100810400008d :=
  nodePacked 16 4 false
    [(0xeff6fe26d9006f70, .force 23 20 (.force 17 19 (.fork 25 29 51))),
    (0x10080108229a0000, .force 55 4 (.force 13 14 (.force 5 9 (.force 53 37 (.fork 54 6 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5000649002_c00840000008d : Winning 25 0x5000649002 0xc00840000008d :=
  nodePacked 17 4 false
    [(0xff72ff03ba116f70, .force 48 24 (.fork 26 30 37)),
    (0x800000, .force 55 4 (.force 48 24 (.fork 26 30 37))),
    (0x2845000000, .force 19 16 (.fork 25 28 29)),
    (0x1000000000000, .force 49 33 (.force 25 29 (.fork 19 16 28))),
    (0x80000000000000, .force 23 20 (.force 25 29 (.fork 19 16 28)))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5000669002_c00840008008d,
     True.intro⟩

public theorem win_5000689004_800800402008b : Winning 25 0x5000689004 0x800800402008b :=
  nodePacked 34 4 false
    [(0xaff5ba29fb056f70, .force 23 20 (.fork 42 46 62)),
    (0x5000450000900000, .force 55 4 (.force 14 13 (.fork 6 10 54)))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5400689004_800820402008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5400689004_a00800402008b,
     True.intro⟩

public theorem win_5000689004_800840400008b : Winning 25 0x5000689004 0x800840400008b :=
  nodePacked 17 4 false
    [(0xeff7fe2bc9056f70, .force 23 20 (.fork 25 28 29)),
    (0x1000010032900000, .force 55 4 (.force 14 13 (.fork 6 10 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5000899001_13720010 : Winning 25 0x5000899001 0x13720010 :=
  nodePacked 29 1 false
    [(0xfff7ff0f44046fee, .force 27 31 (.fork 39 37 51)),
    (0x800a080000000, .force 5 10 (.force 13 14 (.force 1 9 (.force 63 46 (.fork 3 2 43)))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5020899001_1b720010,
     True.intro⟩

public theorem win_5000899001_13720040 : Winning 25 0x5000899001 0x13720040 :=
  nodePacked 29 1 false
    [(0xfff7ff0f44046fbe, .force 27 31 (.fork 39 37 51)),
    (0x80000000, .force 37 39 (.fork 48 26 32)),
    (0x800a000000000, .force 63 46 (.fork 31 27 47))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5020899001_1b720040,
     True.intro⟩

public theorem win_5000899001_1b700010 : Winning 25 0x5000899001 0x1b700010 :=
  nodePacked 26 1 false
    [(0xfffeff8ec0046fee, .fork 48 32 37),
    (0x1002120000000, .force 17 18 (.fork 14 13 50))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004899001_1b720010,
     True.intro⟩

public theorem win_5000899001_1b700040 : Winning 25 0x5000899001 0x1b700040 :=
  nodePacked 26 1 false
    [(0xfffbffafc0040fbe, .fork 14 13 50),
    (0x4000020006000, .force 17 18 (.fork 48 32 37))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004899001_1b720040,
     True.intro⟩

public theorem win_5001e88000_800801010008b : Winning 25 0x5001e88000 0x800801010008b :=
  nodePacked 2 4 false
    [(0xeff6fe0b62046f70, .force 31 27 (.force 26 16 (.fork 48 12 37))),
    (0x1000000001000, .force 27 31 (.force 26 25 (.force 50 14 (.fork 18 30 34)))),
    (0x208c010000, .force 6 54 (.force 14 10 (.fork 12 13 48)))]
    [17, 34, 40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001e88004_800801012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001e88004_800841010008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001e88004_801801010008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001e88004_100800801010008b,
     True.intro⟩

public theorem win_5001e88000_800801010008d : Winning 25 0x5001e88000 0x800801010008d :=
  nodePacked 1 4 false
    [(0xeff6fe0b62046f70, .force 31 27 (.force 26 16 (.fork 48 12 37))),
    (0x1002000011000, .force 4 55 (.force 27 31 (.force 26 25 (.force 41 61 (.force 44 35 (.force 56 11 (.fork 40 8 32))))))),
    (0x8c000000, .force 12 48 (.force 13 14 (.force 5 9 (.force 53 37 (.force 41 61 (.force 55 4 (.fork 54 6 52)))))))]
    [17, 34, 40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001e88002_800801012008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001e88002_800841010008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001e88002_801801010008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001e88002_100800801010008d,
     True.intro⟩

public theorem win_5001e88000_8008010120089 : Winning 25 0x5001e88000 0x8008010120089 :=
  nodePacked 34 1 false
    [(0xeff6fe0b62046f70, .force 31 27 (.force 26 16 (.fork 48 12 37))),
    (0x1002088001000, .force 6 54 (.force 42 46 (.force 2 62 (.force 14 10 (.fork 50 18 26))))),
    (0x4010000, .force 31 27 (.force 46 42 (.force 63 47 (.fork 12 29 48))))]
    [1, 2, 40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5401e88000_800801012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5401e88000_800801012008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5401e88000_8018010120089,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5401e88000_1008008010120089,
     True.intro⟩

public theorem win_5001e88000_8008410100089 : Winning 25 0x5001e88000 0x8008410100089 :=
  nodePacked 17 1 false
    [(0xeff7fe2b62007f70, .force 31 27 (.fork 16 18 26)),
    (0x4050000, .force 29 25 (.force 31 27 (.force 63 47 (.fork 12 46 48)))),
    (0x88000000, .force 18 16 (.force 48 12 (.fork 26 30 37)))]
    [1, 2, 40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001ea8000_800841010008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001ea8000_800841010008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001ea8000_8018410100089,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001ea8000_1008008410100089,
     True.intro⟩

public theorem win_5001e88000_8018010100089 : Winning 25 0x5001e88000 0x8018010100089 :=
  nodePacked 60 1 false
    [(0xeff6de0baa016f70, .force 30 45 (.force 26 18 (.fork 48 12 37))),
    (0x1002000001000, .force 30 45 (.force 27 31 (.fork 26 18 25))),
    (0x200044040000, .force 48 12 (.force 52 56 (.force 31 27 (.force 63 47 (.force 53 58 (.fork 55 4 54))))))]
    [1, 2, 17, 34] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_100c018700008_b010081000881000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_100c018700008_d010081000881000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_100c018700008_9010081020881000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_100c018700008_9010481000881000,
     True.intro⟩

public theorem win_5001e88000_1008008010100089 : Winning 25 0x5001e88000 0x1008008010100089 :=
  nodePacked 40 1 false
    [(0x2000001270, .force 44 32 (.force 27 31 (.force 26 25 (.force 41 35 (.fork 56 8 11))))),
    (0xefb6ee0b62046d00, .force 54 6 (.force 31 27 (.force 26 16 (.fork 48 12 37)))),
    (0x1000000010000, .force 27 31 (.force 26 25 (.force 56 8 (.force 41 11 (.fork 44 32 35))))),
    (0x100004000000, .force 12 48 (.force 4 55 (.force 14 13 (.force 31 27 (.force 63 47 (.force 46 29 (.force 62 30 (.fork 42 2 34)))))))),
    (0x88000000, .force 56 8 (.force 44 32 (.force 41 35 (.force 26 11 (.fork 48 12 37)))))]
    [1, 2, 17, 34, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001e88000_100800801010008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001e88000_100800801010008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001e88000_1008008010120089,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001e88000_1008008410100089,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001e88000_1048008010100089,
     True.intro⟩

public theorem win_500420a044_800000123b : Winning 25 0x500420a044 0x800000123b :=
  nodePacked 8 7 false
    [(0xfffbff2ffbdf0880, .fork 14 10 50),
    (0x4000000004400, .force 22 54 (.force 30 18 (.force 31 16 (.force 29 28 (.fork 45 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_500440810c_20000054d1 : Winning 25 0x500440810c 0x20000054d1 :=
  nodePacked 5 1 false
    [(0xbffbbb8bbbbb2a02, .force 18 30 (.force 34 50 (.fork 42 46 62))),
    (0x4004440440040000, .force 41 60 (.force 44 35 (.force 56 11 (.fork 40 24 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004408128_20000050d5 : Winning 25 0x5004408128 0x20000050d5 :=
  nodePacked 10 1 false
    [(0xefffdd8dbbbb2a02, .force 60 41 (.fork 30 18 45)),
    (0x1000220240040000, .force 42 58 (.force 25 59 (.force 27 24 (.force 51 39 (.fork 19 28 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004408128_20000054d1 : Winning 25 0x5004408128 0x20000054d1 :=
  nodePacked 2 1 false
    [(0xbffbbb8bbbbb2a02, .force 18 30 (.force 34 50 (.fork 42 46 62))),
    (0x4004440440040000, .force 41 60 (.force 44 35 (.force 56 11 (.fork 40 24 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004408128_220000050d1 : Winning 25 0x5004408128 0x220000050d1 :=
  nodePacked 21 1 false
    [(0x6fff508d7b0e2a02, .force 23 20 (.force 63 43 (.fork 31 16 47))),
    (0x10000, .force 23 20 (.force 30 18 (.force 63 43 (.force 31 47 (.force 19 27 (.fork 28 25 29)))))),
    (0x10008d0000100000, .force 30 18 (.force 31 16 (.force 28 29 (.force 19 25 (.force 51 35 (.fork 27 23 39)))))),
    (0x8000000000800000, .force 16 31 (.force 18 30 (.force 19 17 (.force 28 25 (.force 24 20 (.force 33 48 (.force 40 56 (.force 32 44 (.fork 35 34 51)))))))))]
    [2, 10, 31, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608128_220000050d5,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608128_220000054d1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608128_220800050d1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608128_222000050d1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608128_2220000050d1,
     True.intro⟩

public theorem win_5004408128_10000020000050d1 : Winning 25 0x5004408128 0x10000020000050d1 :=
  nodePacked 42 1 false
    [(0xe0ffe88fe0af2006, .force 10 58 (.force 11 9 (.force 25 59 (.force 24 27 (.fork 56 40 41))))),
    (0x700020000000e00, .force 2 62 (.force 25 59 (.force 27 24 (.force 51 39 (.fork 19 28 35))))),
    (0xb000000, .force 10 58 (.force 11 9 (.force 41 56 (.force 44 35 (.fork 40 32 43))))),
    (0x800000000000000, .force 10 58 (.force 11 9 (.force 34 46 (.force 18 30 (.force 62 2 (.force 33 48 (.force 32 35 (.force 56 41 (.fork 40 24 44)))))))))]
    [20, 28, 40, 44] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_6000629204_100020200203b,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_6000629204_100010200203b,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_6000629204_100000204203b,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_6000629204_100000201203b,
     True.intro⟩

public theorem win_5004408188_1000002000005851 : Winning 25 0x5004408188 0x1000002000005851 :=
  nodePacked 42 1 false
    [(0xe0f7ea07e0a72226, .force 10 58 (.force 25 59 (.force 27 24 (.force 51 39 (.fork 19 28 35))))),
    (0x708008800000400, .force 2 62 (.force 30 18 (.force 25 59 (.force 28 19 (.force 31 29 (.force 16 21 (.fork 24 20 27))))))),
    (0x80000000b080000, .force 2 62 (.force 46 34 (.force 18 30 (.force 48 33 (.force 58 10 (.force 63 53 (.force 31 47 (.force 21 16 (.fork 23 20 43)))))))))]
    [20, 28, 40, 44] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_600062b004_100020200403b,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_600062b004_100010200403b,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_600062b004_100000204403b,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_600062b004_100000201403b,
     True.intro⟩

public theorem win_5004408508_20000050d5 : Winning 25 0x5004408508 0x20000050d5 :=
  nodePacked 5 1 false
    [(0xefffdd8dbbbb2a02, .force 60 41 (.fork 30 18 45)),
    (0x1000220240040000, .force 42 58 (.force 25 59 (.force 27 24 (.force 51 39 (.fork 19 28 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004438008_9008740000001 : Winning 25 0x5004438008 0x9008740000001 :=
  nodePacked 35 1 false
    [(0xeff0ed20bbbc7ff6, .fork 41 44 60),
    (0x1002120000000000, .force 50 14 (.force 19 18 (.force 21 31 (.fork 25 28 29))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5804438008_d008740000001,
     True.intro⟩

end TicTacToe.Qubic
