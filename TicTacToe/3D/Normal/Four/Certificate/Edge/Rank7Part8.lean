module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_224008228_2020002220802 : Winning 26 0x224008228 0x2020002220802 :=
  nodePacked 61 0 false
    [(0xdffcfdddd9d955d5, .fork 48 18 37),
    (0x2000, .force 37 48 (.force 10 0 (.force 12 6 (.force 63 46 (.force 47 31 (.fork 42 32 58)))))),
    (0x1002000040000, .force 13 45 (.fork 12 6 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008228_2002000002220802 : Winning 26 0x224008228 0x2002000002220802 :=
  nodePacked 41 0 false
    [(0xdddcddddd9dd75d5, .fork 37 45 48),
    (0x1200000000000, .force 22 60 (.force 30 18 (.force 31 28 (.force 63 47 (.fork 12 6 46)))))]
    [37, 53, 57] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2028c48008_162b0080,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2028c48008_132b0080,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2028c48008_123b0080,
     True.intro⟩

public theorem win_226203000_2024800024002 : Winning 26 0x226203000 0x2024800024002 :=
  nodePacked 44 0 false
    [(0x5ffd0db5d9dd8ffd, .force 46 63 (.fork 45 47 61)),
    (0xa000e00000000000, .force 31 16 (.fork 28 30 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_226203000_2124000024002 : Winning 26 0x226203000 0x2124000024002 :=
  nodePacked 35 0 false
    [(0xfffdedb500048ffd, .force 27 24 (.force 31 16 (.force 19 23 (.fork 28 22 30)))),
    (0x80010000, .force 24 27 (.force 48 36 (.force 37 15 (.force 53 5 (.fork 63 46 58))))),
    (0x59d80000, .force 16 31 (.force 32 34 (.force 0 48 (.fork 63 42 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_226203000_8002024800020002 : Winning 26 0x226203000 0x8002024800020002 :=
  nodePacked 44 0 false
    [(0x6ffdedb509d0cffd, .force 31 16 (.fork 28 30 60)),
    (0x10000000d00d0000, .force 15 14 (.force 24 27 (.fork 48 36 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_226203000_8002124000020002 : Winning 26 0x226203000 0x8002124000020002 :=
  nodePacked 35 0 false
    [(0x7ffdedb50010cffd, .force 27 24 (.force 31 16 (.force 28 30 (.fork 19 22 23)))),
    (0xd9cd0000, .force 15 14 (.force 32 34 (.force 37 48 (.force 42 47 (.force 8 59 (.force 0 4 (.fork 5 10 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_230018009_27e0000 : Winning 26 0x230018009 0x27e0000 :=
  nodePacked 23 1 false
    [(0x7fff77fd09007ff6, .force 63 43 (.fork 31 30 47)),
    (0x800004000000, .force 30 31 (.force 60 45 (.force 63 43 (.fork 12 44 46)))),
    (0x8000080080000000, .force 1 2 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_230818009_427e0000,
     True.intro⟩

public theorem win_230018009_426e0000 : Winning 26 0x230018009 0x426e0000 :=
  nodePacked 26 1 false
    [(0xfffeffdc89007ff6, .fork 48 32 37),
    (0x1002100800000, .force 20 24 (.force 1 2 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234018009_427e0000,
     True.intro⟩

public theorem win_240201809_1001222000008020 : Winning 26 0x240201809 0x1001222000008020 :=
  nodePacked 26 1 false
    [(0xeeeeddddbbdf6006, .force 8 4 (.fork 9 6 10)),
    (0x7d0, .force 22 18 (.force 23 20 (.fork 63 42 43)))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244201809_1011222000008020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244201809_1101222000008020,
     True.intro⟩

public theorem win_240203009_1001222000008002 : Winning 26 0x240203009 0x1001222000008002 :=
  nodePacked 26 2 false
    [(0x6eee10dc0bde4ff4, .force 31 16 (.force 63 42 (.fork 29 28 46))),
    (0x8000cd01b0010000, .force 4 8 (.force 22 18 (.force 38 55 (.fork 6 9 54))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244203009_1011222000008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244203009_1101222000008002,
     True.intro⟩

public theorem win_240203009_1001222000008020 : Winning 26 0x240203009 0x1001222000008020 :=
  nodePacked 26 1 false
    [(0x6eeed1ddbb0b4fd6, .force 22 18 (.force 23 20 (.fork 63 42 43))),
    (0x80000c0000d40000, .force 1 2 (.force 17 49 (.force 25 29 (.fork 51 34 38))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244203009_1011222000008020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244203009_1101222000008020,
     True.intro⟩

public theorem win_240209801_1001000004440028 : Winning 26 0x240209801 0x1001000004440028 :=
  nodePacked 41 1 false
    [(0x2004206020006002, .force 8 4 (.force 9 10 (.force 25 57 (.fork 42 59 63)))),
    (0xceeadd9d9b9b07d4, .force 13 14 (.force 61 1 (.fork 45 29 37)))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2422008109_8088444000001020,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2422008109_8808444000001020,
     True.intro⟩

public theorem win_242001029_1001222000008100 : Winning 26 0x242001029 0x1001222000008100 :=
  nodePacked 26 1 false
    [(0x2246, .force 22 18 (.force 19 28 (.fork 51 35 38))),
    (0xeeeeddddb9ff4c90, .force 1 2 (.fork 9 6 13))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001029_1011222000008100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001029_1101222000008100,
     True.intro⟩

public theorem win_242001809_1001222000008200 : Winning 26 0x242001809 0x1001222000008200 :=
  nodePacked 26 1 false
    [(0xeee6dd95a9b365f6, .force 22 18 (.force 19 28 (.fork 51 35 38))),
    (0x80048104c0000, .force 8 4 (.force 27 24 (.fork 59 42 43)))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001809_1011222000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001809_1101222000008200,
     True.intro⟩

public theorem win_242003009_1001222000008100 : Winning 26 0x242003009 0x1001222000008100 :=
  nodePacked 26 1 false
    [(0x266, .force 22 18 (.force 19 28 (.fork 51 35 38))),
    (0xeeeeddddb9ff4c90, .force 1 2 (.fork 9 5 6))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246003009_1011222000008100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246003009_1101222000008100,
     True.intro⟩

public theorem win_242003009_1001222000008200 : Winning 26 0x242003009 0x1001222000008200 :=
  nodePacked 26 1 false
    [(0xeee6dd00b9f54df6, .force 51 38 (.force 35 19 (.fork 34 17 32))),
    (0x800dd000a0000, .force 8 4 (.force 22 18 (.force 42 59 (.fork 2 1 62))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246003009_1011222000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246003009_1101222000008200,
     True.intro⟩

public theorem win_242610040_1000001061208 : Winning 26 0x242610040 0x1000001061208 :=
  nodePacked 36 0 false
    [(0xfff6ffe50890edb7, .force 28 19 (.fork 31 26 29)),
    (0x80008b4080000, .force 38 54 (.force 4 55 (.fork 20 23 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_242610040_1001000061208 : Winning 26 0x242610040 0x1001000061208 :=
  nodePacked 24 0 false
    [(0xfffeffed3098edb7, .fork 26 27 31),
    (0x8c000000, .fork 20 23 28)]
    [] (by decide +kernel)
    True.intro

public theorem win_242610200_1000001061048 : Winning 26 0x242610200 0x1000001061048 :=
  nodePacked 36 0 false
    [(0xfff6ffe50890edb7, .force 28 19 (.fork 31 26 29)),
    (0x80008b4080000, .force 41 57 (.force 1 61 (.force 37 45 (.fork 13 5 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_242610200_1001000061048 : Winning 26 0x242610200 0x1001000061048 :=
  nodePacked 24 0 false
    [(0xfffeffed3098edb7, .fork 26 27 31),
    (0x8c000000, .fork 28 19 20)]
    [] (by decide +kernel)
    True.intro

public theorem win_242e10000_8001000010160008 : Winning 26 0x242e10000 0x8001000010160008 :=
  nodePacked 37 0 false
    [(0x5ddcddddad08ddd5, .force 53 5 (.force 41 45 (.force 49 13 (.fork 61 1 57)))),
    (0x2202220000002222, .force 7 52 (.force 31 26 (.force 27 19 (.force 39 55 (.force 51 15 (.fork 38 12 36))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2242e10000_8021000010160008,
     True.intro⟩

public theorem win_243600040_1400020041208 : Winning 26 0x243600040 0x1400020041208 :=
  nodePacked 63 0 false
    [(0x7ffebffd8c02edb7, .force 20 23 (.fork 28 16 19)),
    (0x10990000, .force 26 27 (.force 38 54 (.force 14 50 (.force 2 10 (.fork 42 0 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_243600040_8001000020041208 : Winning 26 0x243600040 0x8001000020041208 :=
  nodePacked 46 0 false
    [(0x6bdeaffd0003edb7, .force 23 20 (.force 19 28 (.fork 27 26 31))),
    (0x100010009c180000, .force 38 54 (.force 42 34 (.fork 62 2 14)))]
    [23, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_15408600020_1048008000128001,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_15408600020_1008008040128001,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_15408600020_1008208000128001,
     True.intro⟩

public theorem win_243600200_1400020041048 : Winning 26 0x243600200 0x1400020041048 :=
  nodePacked 63 0 false
    [(0x7ffebffd8c02edb7, .force 20 23 (.fork 28 16 19)),
    (0x10990000, .force 41 57 (.force 61 1 (.force 60 62 (.fork 45 15 37))))]
    [] (by decide +kernel)
    True.intro

public theorem win_243600200_8001000020041048 : Winning 26 0x243600200 0x8001000020041048 :=
  nodePacked 46 0 false
    [(0x6bdeaffd0003edb7, .force 23 20 (.force 19 28 (.fork 27 26 31))),
    (0x100010009c180000, .force 41 57 (.force 37 45 (.force 13 49 (.fork 5 1 53))))]
    [23, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_15008620020_1048008400108001,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_15008620020_1008008440108001,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_15008620020_1008208400108001,
     True.intro⟩

public theorem win_243610000_1001000061048 : Winning 26 0x243610000 0x1001000061048 :=
  nodePacked 9 0 false
    [(0xfffeffed3098edb7, .fork 26 27 31),
    (0x8c000000, .fork 28 19 20)]
    [] (by decide +kernel)
    True.intro

public theorem win_243610000_1001000061208 : Winning 26 0x243610000 0x1001000061208 :=
  nodePacked 6 0 false
    [(0xfffeffed3098edb7, .fork 26 27 31),
    (0x8c000000, .fork 20 23 28)]
    [] (by decide +kernel)
    True.intro

public theorem win_244001809_1011222000008000 : Winning 26 0x244001809 0x1011222000008000 :=
  nodePacked 56 1 false
    [(0xeeeeddddbbbf6026, .force 9 6 (.fork 8 4 10)),
    (0x750, .force 1 2 (.force 17 49 (.force 51 34 (.force 19 35 (.fork 18 16 22))))),
    (0x80, .force 22 18 (.force 9 6 (.fork 8 4 10)))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym116 (by decide +kernel) (by decide +kernel) win_2812200248_1048124000401000,
     True.intro⟩

public theorem win_244001809_1101222000008000 : Winning 26 0x244001809 0x1101222000008000 :=
  nodePacked 52 1 false
    [(0xeeeeddddbbff60a6, .force 9 6 (.fork 8 4 10)),
    (0x750, .force 18 22 (.force 2 1 (.force 34 50 (.force 51 17 (.fork 35 19 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_244003009_1011222000008000 : Winning 26 0x244003009 0x1011222000008000 :=
  nodePacked 56 1 false
    [(0x2e6, .force 22 18 (.force 8 4 (.force 24 40 (.force 25 27 (.force 19 28 (.fork 51 35 38)))))),
    (0xeeeeddddbbbf4d10, .force 9 6 (.fork 1 2 5))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_22810221040_1048004002480008,
     True.intro⟩

public theorem win_244003009_1101222000008000 : Winning 26 0x244003009 0x1101222000008000 :=
  nodePacked 52 1 false
    [(0x266, .force 4 8 (.force 20 36 (.force 22 18 (.force 21 23 (.force 31 16 (.force 29 28 (.fork 63 42 46))))))),
    (0xeeeeddddbbff4d90, .force 1 2 (.fork 9 5 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_244228001_94000000d0008 : Winning 26 0x244228001 0x94000000d0008 :=
  nodePacked 35 1 false
    [(0x7bf0bbf5bbd07bd6, .force 10 5 (.fork 42 58 63)),
    (0x8400040000000420, .force 45 60 (.force 41 37 (.fork 1 49 61))),
    (0x4000000000000, .force 49 1 (.force 10 5 (.fork 42 58 63)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_522441008_d2000000b0001,
     True.intro⟩

public theorem win_244608800_70222000040000 : Winning 26 0x244608800 0x70222000040000 :=
  nodePacked 55 0 false
    [(0xff0fdd5dbb0b7777, .force 7 3 (.fork 23 20 39)),
    (0x8000000088, .force 23 20 (.force 31 16 (.force 19 27 (.fork 28 25 29)))),
    (0x900000, .force 7 3 (.force 31 16 (.force 63 47 (.force 4 38 (.force 5 6 (.fork 0 10 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_244608800_b0222000040000 : Winning 26 0x244608800 0xb0222000040000 :=
  nodePacked 54 0 false
    [(0xff0fddcd000277ef, .force 23 20 (.force 31 16 (.force 19 27 (.fork 28 25 29)))),
    (0x1080910010, .force 38 6 (.force 14 50 (.force 46 62 (.force 12 13 (.force 25 51 (.fork 29 17 63)))))),
    (0x3b080000, .force 3 7 (.force 23 20 (.force 63 43 (.fork 31 16 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_245001009_1000222000408080 : Winning 26 0x245001009 0x1000222000408080 :=
  nodePacked 52 1 false
    [(0xefeeddcdbabb6f76, .fork 48 18 36),
    (0x1001000040000, .force 1 2 (.force 17 49 (.force 25 27 (.fork 51 34 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_245001009_1010222000408000 : Winning 26 0x245001009 0x1010222000408000 :=
  nodePacked 7 1 false
    [(0xefeeddcdbabb6f76, .fork 48 18 36),
    (0x1000040000, .force 4 8 (.fork 6 5 9))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_245001089_1011222000408000,
     True.intro⟩

public theorem win_246200081_1000000078808 : Winning 26 0x246200081 0x1000000078808 :=
  nodePacked 19 1 false
    [(0xeffefdfd00107776, .force 28 22 (.force 31 29 (.fork 27 23 24))),
    (0x10400000, .force 42 63 (.force 8 59 (.force 4 12 (.force 55 38 (.force 23 39 (.fork 27 24 31)))))),
    (0x800000, .force 22 28 (.force 37 52 (.force 5 53 (.force 4 6 (.force 12 8 (.fork 38 51 55)))))),
    (0x10000200a9000000, .force 22 28 (.force 20 23 (.force 52 37 (.force 4 36 (.force 12 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246200208_1000222000408080 : Winning 26 0x246200208 0x1000222000408080 :=
  nodePacked 52 0 false
    [(0xefefdddd099c7d77, .force 29 17 (.fork 31 16 28)),
    (0xb0030000, .force 24 27 (.force 48 18 (.fork 12 6 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_246200208_1010222000408000 : Winning 26 0x246200208 0x1010222000408000 :=
  nodePacked 7 0 false
    [(0xeeeedddd099c7d77, .force 29 17 (.fork 31 16 28)),
    (0x1000000b0030000, .force 48 18 (.force 12 6 (.fork 24 27 36)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246200288_1011222000408000,
     True.intro⟩

public theorem win_246200408_1000222000408080 : Winning 26 0x246200408 0x1000222000408080 :=
  nodePacked 52 0 false
    [(0xefefdddd099c7b77, .force 29 17 (.fork 31 16 28)),
    (0xb0030000, .force 42 58 (.force 8 59 (.force 9 11 (.force 12 6 (.fork 0 4 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246200408_1010222000408000 : Winning 26 0x246200408 0x1010222000408000 :=
  nodePacked 7 0 false
    [(0xefeedddd09907b77, .force 48 18 (.force 29 17 (.fork 31 16 28))),
    (0xb00f0000, .force 27 24 (.force 42 58 (.force 59 8 (.force 43 11 (.fork 63 0 23)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246200488_1011222000408000,
     True.intro⟩

public theorem win_246200801_1000000078088 : Winning 26 0x246200801 0x1000000078088 :=
  nodePacked 19 1 false
    [(0x7ffe7fed20006776, .force 27 24 (.force 23 31 (.fork 22 20 28))),
    (0x8000801099d01000, .force 41 56 (.force 1 61 (.force 9 57 (.force 13 5 (.fork 37 45 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246208040_1000008061208 : Winning 26 0x246208040 0x1000008061208 :=
  nodePacked 22 0 false
    [(0x6acecdcda0906d07, .force 45 60 (.force 37 41 (.force 5 53 (.fork 7 4 52)))),
    (0x5302220000100b0, .force 19 28 (.force 38 54 (.force 14 50 (.force 62 46 (.fork 2 10 42))))),
    (0x9000100010080000, .force 16 31 (.force 23 20 (.force 38 54 (.force 14 50 (.force 2 10 (.fork 62 42 46))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246608040_1000009061208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246608040_1001008061208,
     True.intro⟩

public theorem win_246208040_1000009041208 : Winning 26 0x246208040 0x1000009041208 :=
  nodePacked 36 0 false
    [(0xfffeffed00d06db7, .force 29 17 (.fork 31 16 28)),
    (0x90090000, .force 17 29 (.force 1 49 (.force 41 61 (.fork 45 37 60)))),
    (0x20000000, .force 31 16 (.force 63 47 (.force 0 42 (.force 5 10 (.force 37 53 (.fork 45 41 60))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_120c608200_1000041141048,
     True.intro⟩

public theorem win_246208040_1001008041208 : Winning 26 0x246208040 0x1001008041208 :=
  nodePacked 24 0 false
    [(0xfffeffed00d06db7, .force 29 17 (.fork 31 16 28)),
    (0x90090000, .force 17 29 (.force 1 49 (.force 41 61 (.fork 45 37 60)))),
    (0x20020000, .force 16 31 (.force 20 28 (.force 60 45 (.force 0 40 (.force 10 5 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246208200_1000009041048 : Winning 26 0x246208200 0x1000009041048 :=
  nodePacked 36 0 false
    [(0xedfeddcdb0db6db7, .force 41 57 (.fork 45 37 60)),
    (0x1200222000000000, .force 29 17 (.fork 31 16 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_246208200_1001008041048 : Winning 26 0x246208200 0x1001008041048 :=
  nodePacked 24 0 false
    [(0xedfeddcdb0db6db7, .force 41 57 (.fork 45 37 60)),
    (0x1200222000000000, .force 29 17 (.fork 31 16 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_246280001_1000000078088 : Winning 26 0x246280001 0x1000000078088 :=
  nodePacked 11 1 false
    [(0x7ffe7fed20006776, .force 27 24 (.force 23 31 (.fork 22 20 28))),
    (0x8000801099d01000, .force 41 56 (.force 1 61 (.force 9 57 (.force 13 5 (.fork 37 45 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246280001_1000000078808 : Winning 26 0x246280001 0x1000000078808 :=
  nodePacked 7 1 false
    [(0xeffefdfd00107776, .force 28 22 (.force 31 29 (.fork 27 23 24))),
    (0x10400000, .force 42 63 (.force 8 59 (.force 4 12 (.force 55 38 (.force 23 39 (.fork 27 24 31)))))),
    (0x800000, .force 22 28 (.force 37 52 (.force 5 53 (.force 4 6 (.force 12 8 (.fork 38 51 55)))))),
    (0x10000200a9000000, .force 22 28 (.force 20 23 (.force 52 37 (.force 4 36 (.force 12 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246280040_1000001061208 : Winning 26 0x246280040 0x1000001061208 :=
  nodePacked 36 0 false
    [(0x1a0010001, .force 22 28 (.force 20 23 (.force 38 54 (.fork 4 52 55)))),
    (0xfffeffec0890edb6, .force 31 16 (.fork 28 22 29))]
    [22, 28] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_121c600200_1000003141048,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_121c600200_10000011c1048,
     True.intro⟩

public theorem win_246280200_1000001061048 : Winning 26 0x246280200 0x1000001061048 :=
  nodePacked 36 0 false
    [(0x1b0410001, .force 41 57 (.force 1 61 (.force 37 45 (.fork 13 5 49)))),
    (0xfffeffec0890edb6, .force 31 16 (.fork 28 22 29))]
    [] (by decide +kernel)
    True.intro

public theorem win_246288000_8001000080860008 : Winning 26 0x246288000 0x8001000080860008 :=
  nodePacked 43 0 false
    [(0xaced0dd305176f7, .force 24 27 (.force 45 60 (.force 41 37 (.force 56 11 (.fork 40 8 42))))),
    (0x4110072009000900, .force 28 22 (.force 60 45 (.force 12 44 (.force 14 13 (.fork 38 50 51))))),
    (0x3000200000000000, .force 27 24 (.force 51 39 (.force 12 38 (.force 14 13 (.force 62 46 (.force 59 11 (.force 22 28 (.fork 42 2 8))))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_5008601480_8008000828031,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_5008601480_8008400808031,
     True.intro⟩

public theorem win_246288000_8001080080060008 : Winning 26 0x246288000 0x8001080080060008 :=
  nodePacked 23 0 false
    [(0x7bdef7fd29017ff7, .fork 22 20 28),
    (0x10500000, .force 27 24 (.force 51 39 (.force 12 38 (.force 13 14 (.force 37 49 (.fork 45 41 60))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246a88000_8021080080060008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246a88000_8401080080060008,
     True.intro⟩

public theorem win_246288000_8021000080060008 : Winning 26 0x246288000 0x8021000080060008 :=
  nodePacked 58 0 false
    [(0xced5dd395175f7, .force 45 60 (.force 41 37 (.force 56 11 (.fork 57 9 59)))),
    (0x3b10222000000a00, .force 22 28 (.force 42 10 (.force 62 2 (.force 14 46 (.fork 50 38 54))))),
    (0x4000000000000000, .force 10 42 (.force 22 28 (.force 60 45 (.force 0 5 (.fork 20 23 40)))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_5408601080_8008000828031,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_5408601080_8008000828411,
     True.intro⟩

public theorem win_246288000_8401000080060008 : Winning 26 0x246288000 0x8401000080060008 :=
  nodePacked 53 0 false
    [(0x6bded5dd39517fd7, .force 37 5 (.fork 45 41 60)),
    (0x22000000020, .force 27 24 (.force 51 39 (.force 60 45 (.force 28 22 (.fork 12 38 44))))),
    (0x1000200000000000, .force 27 24 (.force 51 39 (.force 12 38 (.force 13 14 (.fork 37 5 49)))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_5008621080_8008400808031,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_5008621080_8008400808411,
     True.intro⟩

public theorem win_246a00008_1000222000408080 : Winning 26 0x246a00008 0x1000222000408080 :=
  nodePacked 52 0 false
    [(0xefefdddd091c7f77, .force 31 16 (.fork 29 17 28)),
    (0xb0030000, .force 48 18 (.force 63 43 (.force 58 53 (.fork 42 0 10))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246a00008_1010222000408000 : Winning 26 0x246a00008 0x1010222000408000 :=
  nodePacked 7 0 false
    [(0xeeeedddd30167f77, .force 27 24 (.fork 31 16 19)),
    (0x100000089090000, .force 48 18 (.force 63 43 (.force 58 53 (.fork 42 0 10))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246a00088_1011222000408000,
     True.intro⟩

public theorem win_246a01000_8001000028140008 : Winning 26 0x246a01000 0x8001000028140008 :=
  nodePacked 37 0 false
    [(0x5ddcdddd914bcdd5, .force 53 5 (.force 41 45 (.force 49 13 (.fork 61 1 57)))),
    (0x2202220000002222, .force 38 51 (.force 50 14 (.force 39 36 (.fork 55 4 7))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2246a01000_8021000028140008,
     True.intro⟩

public theorem win_246a01000_8021000028040008 : Winning 26 0x246a01000 0x8021000028040008 :=
  nodePacked 58 0 false
    [(0x3312ff3591032fb7, .force 22 20 (.force 38 51 (.force 50 14 (.fork 54 6 62)))),
    (0x4044008800584040, .force 42 10 (.force 8 59 (.force 4 0 (.fork 38 51 55)))),
    (0x888000000008000, .force 22 20 (.force 42 10 (.force 62 2 (.force 14 46 (.fork 50 38 54))))),
    (0x4000000000, .force 20 22 (.force 16 31 (.force 28 24 (.force 60 44 (.force 42 10 (.force 8 59 (.fork 0 4 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246a01000_8021400020040008 : Winning 26 0x246a01000 0x8021400020040008 :=
  nodePacked 58 0 false
    [(0x7bdebffd1052eff7, .force 27 24 (.fork 31 16 19)),
    (0x89090000, .force 22 20 (.force 42 10 (.force 62 2 (.force 50 54 (.fork 38 14 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246a01000_8401000028040008 : Winning 26 0x246a01000 0x8401000028040008 :=
  nodePacked 53 0 false
    [(0x59dcdddd915bcdd5, .force 37 5 (.force 41 45 (.force 57 9 (.fork 61 1 49)))),
    (0x2202222000002222, .force 38 51 (.force 50 14 (.force 55 4 (.force 22 20 (.fork 54 6 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246a01000_8401400020040008 : Winning 26 0x246a01000 0x8401400020040008 :=
  nodePacked 53 0 false
    [(0x7bdebffd1052eff7, .force 27 24 (.fork 31 16 19)),
    (0x89090000, .force 37 5 (.force 13 49 (.force 15 14 (.fork 45 41 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246a08000_80010000a0041008 : Winning 26 0x246a08000 0x80010000a0041008 :=
  nodePacked 46 0 false
    [(0xc20004080001b5, .force 45 60 (.force 41 37 (.force 44 47 (.force 38 35 (.fork 14 50 62))))),
    (0xb10bf29105b2c02, .force 14 62 (.force 38 50 (.force 55 4 (.force 39 7 (.fork 27 24 51))))),
    (0x4000000000004000, .force 60 45 (.force 20 22 (.force 24 27 (.force 16 28 (.force 40 0 (.force 8 56 (.force 42 59 (.force 43 41 (.force 38 34 (.force 55 4 (.force 39 7 (.force 47 35 (.fork 37 32 36))))))))))))),
    (0x200800d000000000, .force 24 27 (.force 22 20 (.force 62 14 (.force 42 2 (.force 45 60 (.force 37 41 (.fork 47 32 44))))))),
    (0x1004000000000000, .force 62 14 (.force 22 20 (.force 42 2 (.force 34 38 (.force 32 35 (.force 37 47 (.force 49 13 (.force 1 17 (.fork 41 45 61)))))))))]
    [6, 9, 24, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_15008601020_1008208000108011,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_15008601020_1008008040108011,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_15008601020_1048008000108011,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_15008601020_1008008000128011,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_15008601020_1008008400108011,
     True.intro⟩

public theorem win_246a08000_80014000a0040008 : Winning 26 0x246a08000 0x80014000a0040008 :=
  nodePacked 12 0 false
    [(0x7bd6bf3d105b6ff7, .force 27 24 (.fork 51 38 39)),
    (0x800c009000000, .force 22 20 (.force 60 45 (.fork 28 19 44)))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246a09000_80214000a0040008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246a09000_84014000a0040008,
     True.intro⟩

end TicTacToe.Qubic
