module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1000204811009_160760000 : Winning 25 0x1000204811009 0x160760000 :=
  nodePacked 25 1 false
    [(0xfffeffec0008eff6, .fork 24 27 36),
    (0x1009000000, .force 38 51 (.force 14 50 (.fork 15 13 37)))]
    [28, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000206811009_170760000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000206811009_1e0760000,
     True.intro⟩

public theorem win_1000240200891_1100222004008008 : Winning 25 0x1000240200891 0x1100222004008008 :=
  nodePacked 22 1 false
    [(0xee3edd9dbb9f7706, .force 6 5 (.fork 38 54 55)),
    (0xc0004000000060, .force 20 23 (.force 36 52 (.fork 12 8 24)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000240201821_1100222004008008 : Winning 25 0x1000240201821 0x1100222004008008 :=
  nodePacked 22 1 false
    [(0xee3edc9dba9f6606, .force 4 8 (.force 6 7 (.fork 38 54 55))),
    (0xc00140000001d0, .force 16 32 (.force 20 23 (.fork 24 28 36))),
    (0x1000000, .force 63 42 (.force 29 46 (.force 25 17 (.fork 28 19 31))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000240401481_1000222004008808 : Winning 25 0x1000240401481 0x1000222004008808 :=
  nodePacked 56 1 false
    [(0xeefedccdbabf6266, .force 8 4 (.fork 24 36 40)),
    (0x110, .force 32 16 (.force 34 35 (.force 51 17 (.force 38 25 (.force 6 54 (.force 2 14 (.fork 50 18 49))))))),
    (0x11001000000, .force 4 8 (.force 32 16 (.force 6 5 (.force 34 35 (.force 38 54 (.fork 51 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000242203800_1100222004008008 : Winning 25 0x1000242203800 0x1100222004008008 :=
  nodePacked 22 0 false
    [(0xeefedddd099547f7, .force 29 17 (.fork 28 19 31)),
    (0xb00a0000, .force 20 23 (.force 36 24 (.force 4 52 (.fork 38 51 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000243400081_1000222004008808 : Winning 25 0x1000243400081 0x1000222004008808 :=
  nodePacked 56 1 false
    [(0xeefedc0db8bf6666, .force 12 36 (.fork 8 4 40)),
    (0x1d000001110, .force 16 32 (.fork 28 19 20))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000400601418_18004008048021 : Winning 25 0x1000400601418 0x18004008048021 :=
  nodePacked 39 1 false
    [(0xefe6ed2b66006bc6, .force 20 23 (.force 24 36 (.force 28 16 (.fork 60 41 44)))),
    (0x1210910b0000, .force 6 9 (.force 2 14 (.force 42 62 (.force 23 20 (.force 63 43 (.fork 58 26 53)))))),
    (0x900000, .force 6 9 (.force 2 14 (.force 42 62 (.force 26 58 (.force 41 60 (.force 40 43 (.force 24 36 (.fork 56 8 11)))))))),
    (0x1000000000000000, .force 6 9 (.force 2 14 (.force 20 23 (.force 24 36 (.force 16 28 (.force 42 62 (.fork 26 31 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000400601418_1800c000048021 : Winning 25 0x1000400601418 0x1800c000048021 :=
  nodePacked 27 1 false
    [(0x67e6f60bf70b6086, .force 9 6 (.force 11 8 (.force 23 20 (.fork 43 59 63)))),
    (0x2000000240, .force 36 24 (.force 23 20 (.force 19 31 (.force 28 25 (.fork 60 41 44))))),
    (0x9800090000900900, .force 6 9 (.force 2 14 (.force 42 62 (.force 26 58 (.fork 24 25 36)))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000408601418_1800d000048021,
     True.intro⟩

public theorem win_1000402118009_8000105660000 : Winning 25 0x1000402118009 0x8000105660000 :=
  nodePacked 30 1 false
    [(0xeff6defab8887ff6, .fork 60 40 45),
    (0x1000210000000000, .force 1 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100040220a012_800a000020021101 : Winning 25 0x100040220a012 0x800a000020021101 :=
  nodePacked 46 2 false
    [(0x7774bbbbdddd4eec, .fork 38 42 55),
    (0x44000000000, .force 9 5 (.fork 41 57 61)),
    (0x800000000000000, .force 55 38 (.force 9 5 (.fork 41 57 61)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104402002c104_880c400400001011,
     True.intro⟩

public theorem win_100040220a012_800a400000021101 : Winning 25 0x100040220a012 0x800a400000021101 :=
  nodePacked 29 2 false
    [(0x57749dfbdddd4eec, .fork 61 41 45),
    (0x2800220000000000, .force 55 38 (.force 37 26 (.fork 5 9 53)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100042220a012_808a400000021101,
     True.intro⟩

public theorem win_100040220a012_808a000000021101 : Winning 25 0x100040220a012 0x808a000000021101 :=
  nodePacked 59 2 false
    [(0x7754bfdbd9dd4ccc, .force 37 26 (.fork 5 9 53)),
    (0x220, .force 26 37 (.force 27 24 (.force 11 43 (.fork 41 56 61)))),
    (0x20002004000000, .force 9 5 (.fork 41 57 61))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2028001409060_700e006200,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2028001409060_400700e002200,
     True.intro⟩

public theorem win_100040220a102_800a000020021011 : Winning 25 0x100040220a102 0x800a000020021011 :=
  nodePacked 46 2 false
    [(0x7774bbbbdddd4eec, .fork 42 38 59),
    (0x44000000000, .force 37 26 (.fork 5 9 53)),
    (0x80000000000000, .force 59 42 (.force 9 5 (.fork 41 57 61)))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104402002c014_808c400400001101,
     True.intro⟩

public theorem win_100040220a102_800a400000021011 : Winning 25 0x100040220a102 0x800a400000021011 :=
  nodePacked 29 2 false
    [(0x57749dfbdddd4eec, .fork 61 41 45),
    (0x2080220000000000, .force 59 42 (.force 5 9 (.fork 37 26 53)))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100042220a102_880a400000021011,
     True.intro⟩

public theorem win_100040220a102_880a000000021011 : Winning 25 0x100040220a102 0x880a000000021011 :=
  nodePacked 55 2 false
    [(0x7754bfdbd9dd4ccc, .force 37 26 (.fork 5 9 53)),
    (0x220, .force 26 37 (.force 24 27 (.force 56 40 (.fork 41 11 61)))),
    (0x20002004000000, .force 9 5 (.fork 41 57 61))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2021008409060_e007006200,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2021008409060_400e007002200,
     True.intro⟩

public theorem win_1000402228009_8064820010002 : Winning 25 0x1000402228009 0x8064820010002 :=
  nodePacked 44 2 false
    [(0xfbd6e093d9dc7bd4, .force 5 10 (.fork 37 26 53)),
    (0x420, .force 11 7 (.force 26 37 (.force 27 24 (.force 43 59 (.force 63 23 (.force 47 31 (.force 18 33 (.force 45 46 (.fork 30 22 60))))))))),
    (0x4000000, .force 11 7 (.force 18 33 (.force 10 5 (.force 9 8 (.force 6 12 (.fork 2 14 50)))))),
    (0x420002000000000, .force 11 7 (.force 10 5 (.force 9 8 (.force 6 12 (.force 2 14 (.fork 18 33 50))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1010800709001_1000164400810010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1010800709001_1000564000810010,
     True.intro⟩

public theorem win_1000402228009_8074020010002 : Winning 25 0x1000402228009 0x8074020010002 :=
  nodePacked 43 2 false
    [(0xfbd6e093d9dc7bd4, .force 5 10 (.fork 37 26 53)),
    (0x420002004000420, .force 33 18 (.force 63 23 (.force 35 32 (.fork 47 31 39))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004000429241_4002002220401a,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004000429241_2040020022204018,
     True.intro⟩

public theorem win_1000402228009_80e4020010002 : Winning 25 0x1000402228009 0x80e4020010002 :=
  nodePacked 40 2 false
    [(0xfbd6e093d9dc7bd4, .force 5 10 (.fork 37 26 53)),
    (0x420002004000420, .force 33 18 (.force 60 20 (.force 56 52 (.force 24 8 (.force 36 12 (.fork 32 35 44))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004020409241_4002000222401a,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004020409241_2040020002224018,
     True.intro⟩

public theorem win_1000402228009_8164020010002 : Winning 25 0x1000402228009 0x8164020010002 :=
  nodePacked 35 2 false
    [(0xfff6e0b0ddd87ff4, .fork 33 18 32),
    (0x300040000, .force 5 10 (.fork 37 26 53))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c02228009_8174020010002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c02228009_81e4020010002,
     True.intro⟩

public theorem win_1000404281009_8044002460004 : Winning 25 0x1000404281009 0x8044002460004 :=
  nodePacked 62 1 false
    [(0xb7b6fbba7990eeb2, .fork 16 31 32),
    (0x40000180010000, .force 6 9 (.force 37 15 (.force 5 53 (.fork 4 7 8)))),
    (0x800000000000000, .force 8 4 (.fork 16 31 32))]
    [6, 8] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1014014620008_1008000002191011,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1014014620008_1048000002191001,
     True.intro⟩

public theorem win_1000404281009_8044002460040 : Winning 25 0x1000404281009 0x8044002460040 :=
  nodePacked 54 1 false
    [(0x802000200000002, .force 8 4 (.fork 16 31 32)),
    (0xf7b4fbb87990eeb0, .force 2 1 (.fork 16 31 32)),
    (0x180010000, .force 36 24 (.force 37 15 (.force 53 5 (.force 52 55 (.fork 4 8 20)))))]
    [2, 8] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1004014620108_1008000002191011,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1004014620108_1048000002091011,
     True.intro⟩

public theorem win_1000404281009_8044002460100 : Winning 25 0x1000404281009 0x8044002460100 :=
  nodePacked 59 1 false
    [(0xb7b6fbba7990eeb2, .fork 16 31 32),
    (0x4000000180010000, .force 2 1 (.force 6 9 (.force 10 14 (.fork 15 5 37)))),
    (0x40000000000000, .force 6 9 (.fork 16 31 32))]
    [2, 6] (by decide +kernel)
    ⟨transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_1026008222008_a008002009023,
     transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_1026008222008_a008002009013,
     True.intro⟩

public theorem win_1000404281108_888444002010000 : Winning 25 0x1000404281108 0x888444002010000 :=
  nodePacked 63 0 false
    [(0x7356bb1bf1d66ed7, .force 37 15 (.fork 53 5 58)),
    (0x42000a008008020, .force 18 33 (.force 2 50 (.fork 0 1 4)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000404281108_8808444002010000 : Winning 25 0x1000404281108 0x8808444002010000 :=
  nodePacked 55 0 false
    [(0x4000200040017, .force 15 37 (.force 11 7 (.fork 9 6 10))),
    (0x7772bbb9f9d2eee0, .force 0 4 (.force 2 1 (.fork 18 33 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000405708000_1008002088820001 : Winning 25 0x1000405708000 0x1008002088820001 :=
  nodePacked 19 1 false
    [(0xedb6ffdb60047ffe, .fork 28 16 25),
    (0x2010000, .force 12 36 (.force 18 30 (.force 50 2 (.fork 14 13 38)))),
    (0x10000000, .force 12 36 (.force 14 13 (.force 30 18 (.force 38 50 (.fork 46 42 62)))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000405788000_1048002088820001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000405788000_1208002088820001,
     True.intro⟩

public theorem win_1000405708000_1048002080820001 : Winning 25 0x1000405708000 0x1048002080820001 :=
  nodePacked 57 1 false
    [(0xedb6ffdb60007ffe, .force 28 16 (.fork 25 19 27)),
    (0x2010000, .force 18 30 (.force 50 2 (.force 14 38 (.fork 12 13 36)))),
    (0x10040000, .force 12 36 (.force 14 13 (.force 38 50 (.force 42 46 (.force 58 10 (.force 59 56 (.fork 25 8 27))))))),
    (0x80000, .force 27 25 (.force 18 30 (.force 50 2 (.force 14 38 (.fork 12 13 36)))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_1080066208040_8000002000871208,
     True.intro⟩

public theorem win_1000405708000_1208002080820001 : Winning 25 0x1000405708000 0x1208002080820001 :=
  nodePacked 54 1 false
    [(0xedb6ffdb60007ffe, .force 28 16 (.fork 25 19 27)),
    (0x12050000, .force 38 6 (.force 14 50 (.fork 12 13 36))),
    (0x80000, .force 27 25 (.force 38 6 (.force 14 50 (.fork 12 13 36))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_1004012011803_2108121104200000,
     True.intro⟩

public theorem win_1000406381000_1008000010430009 : Winning 25 0x1000406381000 0x1008000010430009 :=
  nodePacked 41 1 false
    [(0x1009000004, .force 1 61 (.force 15 37 (.force 13 14 (.fork 9 5 57)))),
    (0xedb6fdebe084eff0, .fork 24 27 36),
    (0x40000000000000, .force 57 9 (.fork 24 27 36))]
    [1, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1014014620008_1008000002191011,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1014014620008_1048000002191001,
     True.intro⟩

public theorem win_1000406381000_1008020010430001 : Winning 25 0x1000406381000 0x1008020010430001 :=
  nodePacked 3 1 false
    [(0xedb6fdebe084eff6, .fork 24 27 36),
    (0x1009000000, .force 18 33 (.force 50 2 (.force 14 38 (.fork 15 13 37))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000406381008_1048020010430001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000406381008_1208020010430001,
     True.intro⟩

public theorem win_1000406381000_1048000010430001 : Winning 25 0x1000406381000 0x1048000010430001 :=
  nodePacked 57 1 false
    [(0xedb6fdabe084edbe, .force 41 9 (.fork 24 27 36)),
    (0x1009000200, .force 15 37 (.force 14 13 (.force 38 50 (.force 55 4 (.force 42 46 (.force 58 10 (.fork 59 8 56)))))))]
    [6, 38, 41] (by decide +kernel)
    ⟨transportedSparse sym75 (by decide +kernel) (by decide +kernel) win_1008086420408_28000008298021,
     transportedSparse sym75 (by decide +kernel) (by decide +kernel) win_1008086420408_8002008298021,
     transportedSparse sym75 (by decide +kernel) (by decide +kernel) win_1008086420408_8040008298021,
     True.intro⟩

public theorem win_1000406381000_1048000010830001 : Winning 25 0x1000406381000 0x1048000010830001 :=
  nodePacked 57 1 false
    [(0xedb6ffebe044effe, .fork 24 27 36),
    (0x1009000000, .force 41 9 (.force 61 1 (.force 49 53 (.fork 37 13 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000406381000_1208000010430001 : Winning 25 0x1000406381000 0x1208000010430001 :=
  nodePacked 54 1 false
    [(0xedb6fdebe084eff6, .fork 24 27 36),
    (0x1009000000, .force 15 37 (.force 14 13 (.force 38 50 (.force 55 4 (.force 42 46 (.force 58 10 (.fork 53 52 63)))))))]
    [3, 41] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1006040301480_1010200000408039,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1006040301480_1010220000408031,
     True.intro⟩

public theorem win_1000406381000_1208000010830001 : Winning 25 0x1000406381000 0x1208000010830001 :=
  nodePacked 54 1 false
    [(0xedb6ffebe044effe, .fork 24 27 36),
    (0x1009000000, .force 15 37 (.force 14 13 (.force 38 50 (.force 22 6 (.force 30 18 (.fork 46 42 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000408401038_1800d000008401 : Winning 25 0x1000408401038 0x1800d000008401 :=
  nodePacked 37 1 false
    [(0xffe6ff0bf7bf6906, .fork 6 7 9),
    (0x2c0, .force 33 18 (.fork 41 45 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000408601018_1800c000048021 : Winning 25 0x1000408601018 0x1800c000048021 :=
  nodePacked 10 1 false
    [(0x67e6f60bf70b6086, .force 9 6 (.force 11 8 (.force 23 20 (.fork 43 59 63)))),
    (0x2000000240, .force 36 24 (.force 23 20 (.force 19 31 (.force 28 25 (.fork 60 41 44))))),
    (0x9800090000900900, .force 6 9 (.force 2 14 (.force 42 62 (.force 26 58 (.fork 24 25 36)))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000408601418_1800d000048021,
     True.intro⟩

public theorem win_1000408601018_1800c000048401 : Winning 25 0x1000408601018 0x1800c000048401 :=
  nodePacked 5 1 false
    [(0xffe6ff2bf69b6906, .force 36 24 (.fork 6 7 9)),
    (0x10010002c0, .force 37 53 (.force 23 20 (.force 19 31 (.force 28 25 (.fork 60 41 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000408601018_1800d000048001 : Winning 25 0x1000408601018 0x1800d000048001 :=
  nodePacked 37 1 false
    [(0xff06ff0bf79b6d06, .force 5 53 (.fork 6 7 9)),
    (0xe00000000002c0, .force 23 20 (.force 19 31 (.force 28 25 (.fork 60 41 44))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002408601018_1800d000048021,
     True.intro⟩

public theorem win_100041420000d_40002ca0102 : Winning 25 0x100041420000d 0x40002ca0102 :=
  nodePacked 59 4 false
    [(0xf7fcfbf86114fef0, .fork 16 31 32),
    (0x100010000, .fork 18 33 50),
    (0x8000000, .force 31 16 (.fork 18 33 50)),
    (0x2000000000000, .force 33 18 (.fork 16 31 32))]
    [31, 33] (by decide +kernel)
    ⟨transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_100048e400028_a000201038401,
     transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_100048e400028_a000011038401,
     True.intro⟩

public theorem win_100041420000d_40082ca0002 : Winning 25 0x100041420000d 0x40082ca0002 :=
  nodePacked 27 4 false
    [(0xf7f8fbf96111fef0, .fork 18 33 50),
    (0x4000000040000, .force 16 32 (.force 24 20 (.force 12 36 (.force 6 9 (.force 10 14 (.fork 15 5 37)))))),
    (0x2000000000000, .force 33 18 (.force 16 32 (.force 20 24 (.force 37 15 (.force 41 45 (.force 56 11 (.fork 60 40 52)))))))]
    [8, 33, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100041c20000d_40082ca0102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100041c20000d_40282ca0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100041c20000d_800040082ca0002,
     True.intro⟩

public theorem win_100041420000d_40202ca0002 : Winning 25 0x100041420000d 0x40202ca0002 :=
  nodePacked 49 4 false
    [(0xf7fcfbf86114fef0, .fork 16 31 32),
    (0x10000, .force 18 50 (.force 15 37 (.force 10 5 (.force 6 14 (.force 9 12 (.fork 11 7 8)))))),
    (0x8000000, .force 31 16 (.force 18 50 (.force 15 37 (.force 10 5 (.force 6 14 (.force 9 12 (.fork 11 7 8))))))),
    (0x100000000, .fork 50 18 51)]
    [8, 31, 59] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_100041c700008_10480000808a0003,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_100041c700008_10080002808a0003,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_100041c700008_12080000808a0003,
     True.intro⟩

public theorem win_100041420000d_800040002ca0002 : Winning 25 0x100041420000d 0x800040002ca0002 :=
  nodePacked 8 4 false
    [(0xf7fcfbf86114fef0, .fork 16 31 32),
    (0x100010000, .fork 18 33 50),
    (0x8000000, .force 31 16 (.fork 18 33 50)),
    (0x2000000000000, .force 33 18 (.fork 16 31 32))]
    [31, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100041420010d_800040082ca0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100041420010d_800040202ca0002,
     True.intro⟩

public theorem win_1000416280008_8000801470001 : Winning 25 0x1000416280008 0x8000801470001 :=
  nodePacked 41 1 false
    [(0xfee6fdd3e8907776, .force 15 37 (.fork 11 7 56)),
    (0x110002000008880, .force 9 57 (.force 61 1 (.force 12 6 (.force 60 44 (.force 63 62 (.force 58 53 (.force 43 23 (.fork 42 10 40))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000418700008_10080000808a0003 : Winning 25 0x1000418700008 0x10080000808a0003 :=
  nodePacked 26 2 false
    [(0xedb4fff92301fff4, .fork 18 30 33),
    (0x40000, .force 16 24 (.force 37 15 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54)))))),
    (0x40000000, .fork 24 16 25),
    (0x2000000000000, .force 33 18 (.force 16 24 (.force 37 15 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54)))))))]
    [33, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100041c700008_10080002808a0003,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100041c700008_10480000808a0003,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100041c700008_12080000808a0003,
     True.intro⟩

public theorem win_1000418700008_10080002808a0001 : Winning 25 0x1000418700008 0x10080002808a0001 :=
  nodePacked 2 1 false
    [(0xedb0fff92000fff0, .force 18 50 (.force 24 16 (.fork 26 25 30))),
    (0x1010000, .force 18 50 (.force 26 30 (.force 15 37 (.force 11 7 (.force 41 56 (.force 43 59 (.fork 42 40 62))))))),
    (0x4000004040000, .force 16 24 (.force 42 62 (.force 38 46 (.force 4 55 (.force 52 36 (.force 7 37 (.fork 6 5 54))))))),
    (0x42000000, .force 16 24 (.force 42 62 (.force 50 18 (.force 38 46 (.force 14 26 (.fork 6 10 54))))))]
    [1, 49, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100041870000c_10080002808a0003,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100041870000c_100a0002808a0001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100041870000c_10480002808a0001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100041870000c_12080002808a0001,
     True.intro⟩

public theorem win_1000418700008_10480000808a0001 : Winning 25 0x1000418700008 0x10480000808a0001 :=
  nodePacked 57 1 false
    [(0xedb4fff92000fff4, .force 18 33 (.force 24 16 (.fork 26 25 30))),
    (0x3010000, .force 18 33 (.force 26 30 (.force 15 37 (.force 11 7 (.force 59 43 (.fork 56 41 58)))))),
    (0x4000000, .force 18 33 (.force 24 16 (.force 2 50 (.force 12 36 (.force 6 9 (.force 14 10 (.force 15 13 (.force 11 7 (.force 59 43 (.force 58 56 (.force 63 53 (.force 62 42 (.fork 46 29 30))))))))))))),
    (0x40000000, .force 18 33 (.force 24 16 (.force 12 36 (.force 9 6 (.fork 25 26 41)))))]
    [1, 18, 33, 49] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_100048e100028_a000011038401,
     moveForcesPacked 16 24 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_100048e180028_8000011878401),
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_100048e100028_8000211038401,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_100048e100028_8000011038403,
     True.intro⟩

public theorem win_1000418700008_12080000808a0001 : Winning 25 0x1000418700008 0x12080000808a0001 :=
  nodePacked 54 1 false
    [(0x2000244040002, .force 16 24 (.force 38 6 (.force 42 46 (.force 62 2 (.force 58 50 (.force 53 63 (.fork 55 4 52))))))),
    (0xedb4fff92000fff4, .force 18 33 (.force 24 16 (.fork 26 25 30))),
    (0x3010000, .force 18 33 (.force 50 2 (.force 38 6 (.fork 26 14 30))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100042220a002_800a400000021011 : Winning 25 0x100042220a002 0x800a400000021011 :=
  nodePacked 8 2 false
    [(0x57749dfbdddd4eec, .fork 61 41 45),
    (0x2080220000000000, .force 59 42 (.force 5 9 (.fork 37 26 53)))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100042220a102_880a400000021011,
     True.intro⟩

public theorem win_100042220a002_800a400000021101 : Winning 25 0x100042220a002 0x800a400000021101 :=
  nodePacked 4 2 false
    [(0x57749dfbdddd4eec, .fork 61 41 45),
    (0x2800220000000000, .force 55 38 (.force 37 26 (.fork 5 9 53)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100042220a012_808a400000021101,
     True.intro⟩

public theorem win_100042220a002_808a400000021001 : Winning 25 0x100042220a002 0x808a400000021001 :=
  nodePacked 59 2 false
    [(0x57749dfbdddd4eec, .fork 61 41 45),
    (0x2000220000000010, .force 8 42 (.force 37 26 (.fork 5 9 53)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10004a2288010_8088400000031101,
     True.intro⟩

public theorem win_100042220a002_880a400000021001 : Winning 25 0x100042220a002 0x880a400000021001 :=
  nodePacked 55 2 false
    [(0x57749dfbdddd4eec, .fork 61 41 45),
    (0x2000220000000100, .force 4 38 (.force 5 9 (.fork 37 26 53)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10004a2288100_8808400000031011,
     True.intro⟩

public theorem win_1000482081028_8000008078401 : Winning 25 0x1000482081028 0x8000008078401 :=
  nodePacked 39 1 false
    [(0xedb6fd7b65b02992, .force 9 6 (.force 41 57 (.fork 22 28 60))),
    (0x1240020000004244, .force 36 24 (.force 37 38 (.force 21 53 (.force 22 28 (.force 20 23 (.fork 52 4 7)))))),
    (0x10400000, .force 9 6 (.force 13 1 (.force 41 57 (.force 37 49 (.force 33 45 (.fork 36 24 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000482248010_80000000b1109 : Winning 25 0x1000482248010 0x80000000b1109 :=
  nodePacked 35 1 false
    [(0x8000800000000002, .force 2 50 (.force 33 32 (.force 37 26 (.force 41 45 (.fork 38 44 55))))),
    (0x420002004000020, .force 38 55 (.force 44 41 (.force 46 42 (.fork 47 45 63)))),
    (0x7bd67fd379d06c80, .force 37 26 (.force 53 5 (.fork 63 47 58)))]
    [2, 6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248010_80000000b110d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248010_80000000b1149,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248010_80000000b1309,
     True.intro⟩

public theorem win_1000482248100_80000000b1019 : Winning 25 0x1000482248100 0x80000000b1019 :=
  nodePacked 35 1 false
    [(0x8420800000000022, .force 2 50 (.force 26 37 (.force 22 30 (.fork 42 59 62)))),
    (0x7bd67fd379d06c80, .force 63 47 (.force 37 26 (.fork 53 5 58))),
    (0x2004000000, .force 42 59 (.force 38 46 (.force 41 44 (.force 43 40 (.fork 47 39 63)))))]
    [2, 6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248100_80000000b101d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248100_80000000b1059,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248100_80000000b1219,
     True.intro⟩

public theorem win_1000482288010_8008000020031101 : Winning 25 0x1000482288010 0x8008000020031101 :=
  nodePacked 46 1 false
    [(0x7776bbbb5dd46eee, .fork 38 42 55),
    (0x44000000000, .force 26 37 (.fork 27 23 24)),
    (0x800000000000000, .force 55 38 (.force 23 27 (.fork 22 20 28)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1090090608002_b00000000091000d,
     True.intro⟩

public theorem win_1000482288010_8008400000031101 : Winning 25 0x1000482288010 0x8008400000031101 :=
  nodePacked 29 1 false
    [(0x7776bffb0d946eee, .fork 28 22 30),
    (0x800000050400000, .force 55 38 (.force 26 37 (.fork 27 23 24)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10004a2288010_8088400000031101,
     True.intro⟩

public theorem win_1000482288010_8088000000031101 : Winning 25 0x1000482288010 0x8088000000031101 :=
  nodePacked 59 1 false
    [(0x7776bfdb50546eee, .force 26 37 (.fork 27 23 24)),
    (0x8800000, .force 37 26 (.force 5 53 (.force 7 6 (.fork 22 28 52)))),
    (0x2005000000, .force 23 27 (.fork 22 20 28))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2028001409060_700e006200,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2028001409060_400700e002200,
     True.intro⟩

public theorem win_1000482288100_8008000020031011 : Winning 25 0x1000482288100 0x8008000020031011 :=
  nodePacked 46 1 false
    [(0x7776bbbb5dd46eee, .fork 42 38 59),
    (0x44000000000, .force 23 27 (.fork 22 20 28)),
    (0x80000000000000, .force 59 42 (.force 23 27 (.fork 22 20 28)))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1090090608004_d00000000091000b,
     True.intro⟩

public theorem win_1000482288100_8008400000031011 : Winning 25 0x1000482288100 0x8008400000031011 :=
  nodePacked 29 1 false
    [(0x7776bffb0d946eee, .fork 28 22 30),
    (0x80000050400000, .force 59 42 (.force 27 23 (.fork 26 24 37)))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10004a2288100_8808400000031011,
     True.intro⟩

public theorem win_1000482288100_8808000000031011 : Winning 25 0x1000482288100 0x8808000000031011 :=
  nodePacked 55 1 false
    [(0x7776bfdb50546eee, .force 26 37 (.fork 27 23 24)),
    (0x8800000, .force 37 26 (.force 53 5 (.force 52 54 (.fork 22 7 28)))),
    (0x2005000000, .force 23 27 (.fork 22 20 28))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2021008409060_e007006200,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2021008409060_400e007002200,
     True.intro⟩

public theorem win_100048e000028_8000001138401 : Winning 25 0x100048e000028 0x8000001138401 :=
  nodePacked 28 1 false
    [(0xeff6fefb60247bd6, .fork 19 22 23),
    (0x880000, .force 18 33 (.fork 30 22 29)),
    (0x400000, .force 18 33 (.force 29 30 (.force 50 2 (.force 23 19 (.force 63 43 (.force 46 12 (.fork 38 14 42)))))))]
    [40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100049e000028_8010001138401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100049e000028_1008000001138401,
     True.intro⟩

public theorem win_100048e000028_8000001438401 : Winning 25 0x100048e000028 0x8000001438401 :=
  nodePacked 60 1 false
    [(0x6666f5db60207356, .force 56 52 (.force 11 41 (.force 43 59 (.fork 23 19 63)))),
    (0x990022000000880, .force 23 19 (.force 18 33 (.force 63 43 (.force 58 53 (.force 62 61 (.fork 50 2 54)))))),
    (0x80000040000, .force 19 23 (.force 56 52 (.force 41 11 (.force 9 57 (.force 1 13 (.force 12 6 (.force 28 44 (.force 29 30 (.force 63 46 (.fork 61 21 62)))))))))),
    (0x8000000000880000, .force 18 33 (.force 56 52 (.force 11 41 (.force 59 43 (.force 42 8 (.force 38 46 (.fork 50 2 14)))))))]
    [20, 28] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2048014208088_880000200a482800,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2048014208088_800008200a482800,
     True.intro⟩

public theorem win_100048e000028_8000011038401 : Winning 25 0x100048e000028 0x8000011038401 :=
  nodePacked 20 1 false
    [(0xfff4fff920007bd4, .force 18 33 (.force 23 19 (.fork 22 21 30))),
    (0xa80000, .force 18 33 (.force 22 30 (.force 60 41 (.force 52 56 (.force 4 36 (.fork 7 6 37)))))),
    (0x400000, .force 18 33 (.force 23 19 (.force 50 2 (.force 63 43 (.force 58 53 (.force 62 54 (.force 60 61 (.force 52 56 (.force 4 36 (.force 6 7 (.force 12 9 (.force 14 38 (.fork 46 29 30))))))))))))),
    (0x40000000, .force 18 33 (.force 23 19 (.force 63 43 (.force 53 58 (.fork 21 22 37)))))]
    [1, 18, 33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100048e100028_8000011038403,
     moveForcesPacked 19 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100048e180028_8000011878401),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100048e100028_8000211038401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100048e100028_a000011038401,
     True.intro⟩

public theorem win_100048e000028_8000201038401 : Winning 25 0x100048e000028 0x8000201038401 :=
  nodePacked 50 1 false
    [(0xfff0fff920203b90, .force 19 23 (.force 18 2 (.fork 22 28 30))),
    (0x40000040, .force 19 23 (.force 2 18 (.force 38 14 (.force 42 46 (.force 62 22 (.force 59 8 (.force 11 43 (.force 58 54 (.fork 56 41 57))))))))),
    (0x440000, .force 19 23 (.force 38 14 (.force 42 46 (.force 59 8 (.force 11 43 (.force 56 41 (.force 58 57 (.force 63 53 (.force 62 54 (.fork 60 52 61)))))))))),
    (0x880000, .force 18 2 (.force 22 30 (.force 60 41 (.force 38 14 (.force 6 54 (.force 7 4 (.fork 52 37 56)))))))]
    [1, 2, 14, 20, 28, 49] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1002508202028_2a0080000e8001,
     moveForcesPacked 14 38 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_1048084034408_40c000608288001),
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1002508202028_2a808000068001,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1002508202028_22a008000068001,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1002508202028_202a008000068001,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1002508202028_2a008000078001,
     True.intro⟩

public theorem win_100048e000028_a000001038401 : Winning 25 0x100048e000028 0xa000001038401 :=
  nodePacked 22 1 false
    [(0x2, .force 33 18 (.fork 19 23 28)),
    (0xfff4fff920a87bd4, .fork 18 30 33),
    (0x40040000, .fork 19 23 28),
    (0x100000, .force 28 19 (.fork 18 30 33))]
    [28, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100048e400028_a000011038401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100048e400028_a000201038401,
     True.intro⟩

end TicTacToe.Qubic
