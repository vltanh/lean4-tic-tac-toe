module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_500401009_4040000070004 : Winning 27 0x500401009 0x4040000070004 :=
  nodePacked 19 1 false
    [(0xfff3fbf0ffb0eff2, .fork 35 33 51),
    (0x8000a00000000, .force 60 41 (.fork 28 25 44))]
    [] (by decide +kernel)
    True.intro

public theorem win_500401009_8064000010004 : Winning 27 0x500401009 0x8064000010004 :=
  nodePacked 40 1 false
    [(0xeff7e80aefaeeff2, .force 44 36 (.fork 60 20 28)),
    (0x100000a010100000, .force 8 4 (.force 24 56 (.fork 36 44 48))),
    (0x101000000000, .force 35 33 (.force 6 9 (.force 20 60 (.force 23 21 (.force 43 63 (.force 39 47 (.force 4 8 (.fork 7 5 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_500401009_d040000040004 : Winning 27 0x500401009 0xd040000040004 :=
  nodePacked 49 1 false
    [(0xeff0e8eaefabeff2, .force 60 41 (.force 40 20 (.fork 44 28 36))),
    (0x1000131010100000, .force 9 6 (.force 33 35 (.force 8 4 (.force 1 17 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_500401009_800044200010100 : Winning 27 0x500401009 0x800044200010100 :=
  nodePacked 25 1 false
    [(0xe5fff9b8fdbeecb6, .force 9 6 (.fork 41 57 60)),
    (0x1200020000000240, .force 19 28 (.fork 51 17 35))]
    [] (by decide +kernel)
    True.intro

public theorem win_500408009_4040000070004 : Winning 27 0x500408009 0x4040000070004 :=
  nodePacked 19 1 false
    [(0xfff3fbf0ffb07ff2, .fork 35 33 51),
    (0x8000a00000000, .force 60 41 (.force 40 20 (.force 44 36 (.fork 28 12 25))))]
    [] (by decide +kernel)
    True.intro

public theorem win_502001009_44000070100 : Winning 27 0x502001009 0x44000070100 :=
  nodePacked 19 1 false
    [(0xfff7fbb0fdf0eef6, .fork 35 33 51),
    (0x8000a00000000, .force 9 6 (.force 41 57 (.fork 22 28 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_502001009_440000b0100 : Winning 27 0x502001009 0x440000b0100 :=
  nodePacked 18 1 false
    [(0x4000000000006, .fork 33 35 48),
    (0xfffbfbbafdf0eef0, .fork 2 1 50)]
    [] (by decide +kernel)
    True.intro

public theorem win_502001009_44800010102 : Winning 27 0x502001009 0x44800010102 :=
  nodePacked 41 2 false
    [(0xfdfff9b2fdfeecb4, .fork 9 6 57),
    (0x40, .force 51 17 (.force 57 9 (.fork 60 22 54))),
    (0x200000000000200, .force 60 22 (.force 44 28 (.fork 40 20 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_502001009_144800010100 : Winning 27 0x502001009 0x144800010100 :=
  nodePacked 41 1 false
    [(0xfdffe9b2fdfeecb6, .fork 9 6 57),
    (0x200000000000240, .force 17 51 (.force 21 29 (.fork 1 2 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_502c00008_90000000b0001 : Winning 27 0x502c00008 0x90000000b0001 :=
  nodePacked 18 1 false
    [(0xa0020c0000200002, .force 50 2 (.force 26 30 (.force 38 14 (.force 41 60 (.fork 35 33 44))))),
    (0x5000030000000004, .force 26 30 (.force 27 24 (.force 35 33 (.force 43 63 (.force 47 39 (.force 59 11 (.fork 42 8 37))))))),
    (0xff0f0fafd10fff0, .force 60 41 (.force 63 43 (.force 62 61 (.fork 2 42 50))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_502c40008_d0000000b0001,
     True.intro⟩

public theorem win_502c00008_b000000030001 : Winning 27 0x502c00008 0xb000000030001 :=
  nodePacked 50 1 false
    [(0xf2200f0000200002, .force 33 35 (.force 18 2 (.force 19 28 (.force 26 30 (.fork 27 24 31))))),
    (0x40004, .force 19 28 (.force 33 35 (.force 41 60 (.force 37 45 (.force 42 47 (.fork 43 40 63)))))),
    (0xdd0f0f8fd10fff0, .force 60 41 (.force 63 43 (.force 62 61 (.fork 2 18 42)))),
    (0x80000, .force 18 2 (.force 26 30 (.force 38 14 (.force 41 60 (.fork 35 33 44)))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000c04508_b231,
     True.intro⟩

public theorem win_502c00008_d000000030001 : Winning 27 0x502c00008 0xd000000030001 :=
  nodePacked 49 1 false
    [(0xeff0ddd0fd30dff6, .force 33 35 (.force 37 13 (.fork 41 45 60))),
    (0x2a00042000, .force 19 28 (.force 41 60 (.force 57 9 (.force 61 53 (.fork 21 1 20))))),
    (0x1000220000000000, .force 35 33 (.force 37 13 (.force 47 42 (.fork 43 39 63))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000c02508_d0b1,
     True.intro⟩

public theorem win_504008009_1044000200410 : Winning 27 0x504008009 0x1044000200410 :=
  nodePacked 55 1 false
    [(0xff76fbb0fbd57be6, .force 35 33 (.fork 51 17 19)),
    (0x8000000020000, .force 11 7 (.force 33 35 (.force 41 56 (.force 45 37 (.fork 60 22 30))))),
    (0xa00080000, .force 51 17 (.force 39 27 (.fork 7 11 23)))]
    [] (by decide +kernel)
    True.intro

public theorem win_504008009_81044000200400 : Winning 27 0x504008009 0x81044000200400 :=
  nodePacked 4 1 false
    [(0xff76fbb0fbd57be6, .force 35 33 (.fork 51 17 19)),
    (0x8000a000a0000, .force 7 11 (.force 6 5 (.fork 12 8 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_50a400008_90000000b0001 : Winning 27 0x50a400008 0x90000000b0001 :=
  nodePacked 18 1 false
    [(0xfff0fffab0b0fff6, .fork 26 24 30),
    (0x45000000, .force 35 33 (.force 41 60 (.force 38 44 (.force 42 46 (.fork 2 50 62))))),
    (0x2000000000000, .force 50 2 (.fork 26 24 30))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50a440008_d0000000b0001,
     True.intro⟩

public theorem win_50a400008_b000000030001 : Winning 27 0x50a400008 0xb000000030001 :=
  nodePacked 50 1 false
    [(0x5000002, .force 33 35 (.force 41 60 (.force 37 45 (.force 42 47 (.fork 2 18 62))))),
    (0x40000004, .force 26 24 (.force 41 60 (.force 38 14 (.fork 35 33 44)))),
    (0xfff0fff8b0b8fff0, .force 18 2 (.fork 26 24 30)),
    (0x40000, .force 19 28 (.force 23 31 (.force 43 63 (.force 59 11 (.force 42 8 (.fork 41 40 60))))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_2000c08302_145d,
     True.intro⟩

public theorem win_50a400008_d000000030001 : Winning 27 0x50a400008 0xd000000030001 :=
  nodePacked 49 1 false
    [(0xeff0ddd0f5b0dff6, .force 33 35 (.force 37 13 (.fork 41 45 60))),
    (0x2800042000, .force 19 28 (.force 23 31 (.force 43 63 (.force 59 11 (.force 42 8 (.fork 41 40 60)))))),
    (0x1000220200000000, .force 37 13 (.force 42 47 (.force 59 8 (.force 11 43 (.fork 7 15 52)))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_2000c08304_10db,
     True.intro⟩

public theorem win_602001009_2002800002202 : Winning 27 0x602001009 0x2002800002202 :=
  nodePacked 5 2 false
    [(0xfff5ff91fdfdcdd4, .fork 51 17 38),
    (0x8004000020000, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_602003008_b000000020003 : Winning 27 0x602003008 0xb000000020003 :=
  nodePacked 50 2 false
    [(0xcc404, .force 9 6 (.force 41 57 (.force 60 22 (.force 44 28 (.fork 35 32 38))))),
    (0xfff0fff8fdf009b0, .force 2 18 (.force 6 9 (.fork 14 10 15))),
    (0x10240, .force 32 35 (.force 18 2 (.force 14 15 (.force 26 38 (.force 22 30 (.force 28 19 (.fork 60 41 44)))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_5008291000_17540000,
     True.intro⟩

public theorem win_602200009_2002000022022 : Winning 27 0x602200009 0x2002000022022 :=
  nodePacked 9 2 false
    [(0xfffcffd0fdd8ddd4, .force 32 35 (.fork 48 16 18)),
    (0x1000900050000, .force 12 6 (.force 4 8 (.fork 38 51 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_602200009_2002000022202 : Winning 27 0x602200009 0x2002000022202 :=
  nodePacked 5 2 false
    [(0xfffcffd0fdd8ddd4, .force 32 35 (.fork 48 16 18)),
    (0x1000900050000, .force 42 63 (.force 8 59 (.force 12 4 (.fork 38 46 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1200208003_2e800000020 : Winning 27 0x1200208003 0x2e800000020 :=
  nodePacked 44 2 false
    [(0x100010005000c, .force 17 49 (.force 63 42 (.force 47 31 (.force 46 45 (.fork 29 12 25))))),
    (0xfffe6004ffda7fd0, .force 3 2 (.force 32 40 (.fork 48 16 18))),
    (0x50000000000, .force 17 49 (.force 25 29 (.force 3 2 (.force 48 18 (.force 24 12 (.force 26 27 (.fork 16 31 32)))))))]
    [43, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1a00208011_726000000020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1a00208011_b26000000020,
     True.intro⟩

public theorem win_1200208003_2e800000400 : Winning 27 0x1200208003 0x2e800000400 :=
  nodePacked 44 2 false
    [(0x100010005000c, .force 17 49 (.force 63 42 (.force 47 31 (.force 46 45 (.fork 29 12 25))))),
    (0xfffe6004ffda7bf0, .force 32 40 (.force 48 16 (.fork 3 2 18))),
    (0x50000000000, .force 17 49 (.force 25 29 (.force 3 2 (.force 48 18 (.force 24 12 (.force 26 27 (.fork 16 31 32)))))))]
    [43, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1a00208011_726000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1a00208011_b26000000400,
     True.intro⟩

public theorem win_1200208003_12e000000020 : Winning 27 0x1200208003 0x12e000000020 :=
  nodePacked 35 2 false
    [(0xfff56900ffdd7fdc, .force 34 32 (.fork 17 49 51)),
    (0xa840000020000, .force 3 2 (.force 48 18 (.fork 32 16 34))),
    (0x500000000, .force 3 2 (.force 18 48 (.force 19 51 (.fork 17 16 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1200208003_12e000000400 : Winning 27 0x1200208003 0x12e000000400 :=
  nodePacked 35 2 false
    [(0xfff5ed00fddd5bfc, .force 17 49 (.fork 34 32 51)),
    (0xa000002022000, .force 32 34 (.force 48 16 (.fork 3 2 18))),
    (0x500000000, .force 3 2 (.force 17 49 (.force 18 48 (.fork 19 16 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1204400048_2e800000800 : Winning 27 0x1204400048 0x2e800000800 :=
  nodePacked 44 0 false
    [(0xfffe6505bbbbf7b7, .fork 18 30 48),
    (0x1000040040000, .force 12 9 (.force 40 32 (.force 60 28 (.force 0 20 (.force 2 1 (.force 10 14 (.fork 42 58 62)))))))]
    [43, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1a06001200_726000004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1a06001200_b26000004000,
     True.intro⟩

public theorem win_1204400048_12e000000800 : Winning 27 0x1204400048 0x12e000000800 :=
  nodePacked 35 0 false
    [(0xfffeed05bbbbf7b7, .fork 18 30 48),
    (0x40040000, .force 19 51 (.force 12 9 (.force 25 28 (.fork 24 27 48)))),
    (0x1000000000000, .force 34 32 (.force 51 19 (.force 0 17 (.force 2 1 (.fork 18 30 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1204400048_102e000000800 : Winning 27 0x1204400048 0x102e000000800 :=
  nodePacked 35 0 false
    [(0x440500000401, .force 18 30 (.force 19 51 (.force 25 28 (.force 27 24 (.force 31 23 (.fork 16 17 21)))))),
    (0xbbf03900bbbab3b2, .force 18 30 (.force 34 32 (.force 2 50 (.force 10 14 (.fork 42 58 62))))),
    (0x4406800040054004, .force 12 9 (.force 32 34 (.force 44 40 (.force 28 60 (.fork 19 25 51))))),
    (0x8000000000000, .force 12 9 (.force 30 18 (.force 32 34 (.force 44 40 (.force 28 60 (.force 31 29 (.force 16 21 (.force 25 19 (.fork 24 20 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1206420000_1000001041048 : Winning 27 0x1206420000 0x1000001041048 :=
  nodePacked 9 0 false
    [(0xfdfcddcdf8b9cdb5, .force 41 57 (.force 37 45 (.fork 49 1 13))),
    (0x2000000000002, .force 21 29 (.force 20 23 (.force 41 57 (.force 37 45 (.fork 52 4 7))))),
    (0x202000002000, .force 21 29 (.force 41 57 (.fork 1 49 61))),
    (0x200020000000000, .force 21 29 (.force 20 23 (.force 52 4 (.force 49 1 (.fork 37 7 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1206420000_1000001041208 : Winning 27 0x1206420000 0x1000001041208 :=
  nodePacked 6 0 false
    [(0xffbcff0df8b9cdb5, .force 38 54 (.force 37 39 (.fork 49 1 13))),
    (0x200a000002002, .force 21 29 (.force 20 23 (.force 38 54 (.fork 4 52 55)))),
    (0x40004000000000, .force 21 29 (.force 20 23 (.force 49 1 (.force 52 4 (.fork 37 7 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_120a600000_1000001041048 : Winning 27 0x120a600000 0x1000001041048 :=
  nodePacked 9 0 false
    [(0xfffeffed6402edb7, .force 23 20 (.fork 19 28 31)),
    (0x90990000, .force 41 57 (.force 1 61 (.fork 17 29 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_120a600000_1000001041208 : Winning 27 0x120a600000 0x1000001041208 :=
  nodePacked 6 0 false
    [(0xfffeffed6402edb7, .force 23 20 (.fork 19 28 31)),
    (0x90990000, .force 17 29 (.force 38 54 (.force 37 39 (.fork 49 1 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_120c600000_1000001041048 : Winning 27 0x120c600000 0x1000001041048 :=
  nodePacked 9 0 false
    [(0xfffeffed6202edb7, .force 23 20 (.fork 31 16 19)),
    (0x90090000, .force 20 23 (.force 52 4 (.force 37 7 (.force 5 53 (.force 41 45 (.fork 1 13 61))))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120c600200_1000001141048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120c600200_1000001841048,
     True.intro⟩

public theorem win_120c600000_1000001041208 : Winning 27 0x120c600000 0x1000001041208 :=
  nodePacked 6 0 false
    [(0xfffeffed6202edb7, .force 23 20 (.fork 31 16 19)),
    (0x90990000, .force 38 54 (.force 4 55 (.force 37 39 (.fork 7 5 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_120c600000_1000001141008 : Winning 27 0x120c600000 0x1000001141008 :=
  nodePacked 28 0 false
    [(0xfff6ffad6002edb7, .force 19 25 (.fork 31 16 23)),
    (0x80810000, .force 25 19 (.force 17 29 (.force 49 1 (.force 37 13 (.force 5 53 (.force 7 52 (.force 38 39 (.fork 4 6 55)))))))),
    (0x8004000000000, .force 31 16 (.fork 19 23 25))]
    [6, 9, 19, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_121c600000_1000001141048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_121c600000_1000001141208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_121c600000_10000011c1008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_121c600000_1000003141008,
     True.intro⟩

public theorem win_120c600000_1000001841008 : Winning 27 0x120c600000 0x1000001841008 :=
  nodePacked 37 0 false
    [(0x7f6ef70de20a6527, .force 52 7 (.force 4 20 (.fork 38 39 55))),
    (0x9000c000000090, .force 5 53 (.force 41 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x10118800, .force 5 53 (.force 38 39 (.force 6 54 (.fork 7 4 52))))]
    [6, 9, 43, 63] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2246200400_1000200000128021,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2246200400_1000210000028021,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2246200400_1000200400028021,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2246200400_1008200000028021,
     True.intro⟩

public theorem win_1402005001_446100002000 : Winning 27 0x1402005001 0x446100002000 :=
  nodePacked 47 1 false
    [(0xeeee2a8ae8ae0e6e, .force 4 8 (.force 24 48 (.force 20 52 (.force 28 16 (.fork 60 40 44))))),
    (0x1110110010508190, .force 48 24 (.force 51 17 (.force 50 49 (.force 2 18 (.force 6 10 (.fork 3 1 9)))))),
    (0x1000005010000, .force 4 8 (.force 17 51 (.force 21 29 (.force 20 52 (.force 22 23 (.force 28 19 (.fork 60 40 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1402005001_c46000002000 : Winning 27 0x1402005001 0xc46000002000 :=
  nodePacked 32 1 false
    [(0xfffe0b8afcfe8ffe, .fork 48 16 24),
    (0x1200001010000, .force 44 40 (.force 28 60 (.force 19 22 (.force 51 17 (.fork 35 3 33)))))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1502005001_d46000002000,
     True.intro⟩

public theorem win_1800201009_800e000008010 : Winning 27 0x1800201009 0x800e000008010 :=
  nodePacked 27 1 false
    [(0xfff6ff00f6da6fe6, .force 48 24 (.force 33 18 (.fork 32 16 34))),
    (0x701050000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1808201009_900e000008010,
     True.intro⟩

public theorem win_1800201009_800e000008020 : Winning 27 0x1800201009 0x800e000008020 :=
  nodePacked 27 1 false
    [(0xfff6ff00f6da6fd6, .force 48 24 (.force 33 18 (.fork 32 16 34))),
    (0x701050000, .force 4 8 (.force 20 52 (.force 22 23 (.fork 60 40 41))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1808201009_900e000008020,
     True.intro⟩

public theorem win_1800201009_800e008000010 : Winning 27 0x1800201009 0x800e008000010 :=
  nodePacked 15 1 false
    [(0x6666, .force 48 24 (.force 33 18 (.fork 32 16 34))),
    (0xfff7ff07f7df0980, .force 1 2 (.force 5 10 (.fork 9 6 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1800201009_800e008000020 : Winning 27 0x1800201009 0x800e008000020 :=
  nodePacked 15 1 false
    [(0xfff6ff00f0da6fd6, .force 48 24 (.force 33 18 (.fork 32 16 34))),
    (0x1000707050000, .force 4 8 (.force 20 52 (.force 22 23 (.fork 60 40 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1800201009_1048006000000020 : Winning 27 0x1800201009 0x1048006000000020 :=
  nodePacked 57 1 false
    [(0xedb6ff80fe9aef96, .force 48 24 (.force 33 18 (.fork 32 16 34))),
    (0x1000701050000, .force 1 2 (.force 41 61 (.fork 9 6 25))),
    (0x400000, .force 6 9 (.force 48 24 (.force 33 18 (.fork 32 16 34))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym177 (by decide +kernel) (by decide +kernel) win_5004412008_7002002000005,
     True.intro⟩

public theorem win_1800201009_1208006000000020 : Winning 27 0x1800201009 0x1208006000000020 :=
  nodePacked 54 1 false
    [(0xedb6ff80fedaefd6, .force 48 24 (.force 33 18 (.fork 32 16 34))),
    (0x1000201050000, .force 4 8 (.force 63 42 (.force 23 43 (.fork 20 22 52)))),
    (0x500000000, .force 4 8 (.force 20 52 (.force 22 23 (.force 2 1 (.fork 42 62 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1800401009_800e000008040 : Winning 27 0x1800401009 0x800e000008040 :=
  nodePacked 27 1 false
    [(0xfff6ff00f6ba6fb6, .force 48 24 (.force 33 18 (.fork 32 16 34))),
    (0x701050000, .force 4 8 (.force 20 52 (.fork 60 40 41)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1808401009_900e000008040,
     True.intro⟩

public theorem win_1800401009_800e008000040 : Winning 27 0x1800401009 0x800e008000040 :=
  nodePacked 15 1 false
    [(0xefe7fc07f7af6ea6, .force 4 8 (.force 20 52 (.fork 60 40 41))),
    (0x1010030000100110, .force 48 24 (.force 33 18 (.fork 32 16 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1800401009_1048006000000040 : Winning 27 0x1800401009 0x1048006000000040 :=
  nodePacked 57 1 false
    [(0xedb6ff80febaefb6, .force 48 24 (.force 33 18 (.fork 32 16 34))),
    (0x1000701050000, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 41 9 (.force 43 40 (.fork 63 21 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1800401009_1208006000000040 : Winning 27 0x1800401009 0x1208006000000040 :=
  nodePacked 54 1 false
    [(0xedb6ff80febaefb6, .force 48 24 (.force 33 18 (.fork 32 16 34))),
    (0x701050000, .force 4 8 (.force 20 52 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x1000000000000, .force 2 1 (.force 42 62 (.force 63 21 (.force 46 29 (.force 43 23 (.force 47 39 (.force 44 45 (.fork 40 32 41))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1800408009_1101000d0000 : Winning 27 0x1800408009 0x1101000d0000 :=
  nodePacked 17 1 false
    [(0xffafee06ffb07006, .force 5 10 (.force 7 11 (.force 6 4 (.force 38 54 (.fork 37 39 52))))),
    (0x5000e000000ff0, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1800408009_1101000e0000 : Winning 27 0x1800408009 0x1101000e0000 :=
  nodePacked 16 1 false
    [(0xffafee06ffb07006, .force 5 10 (.force 7 11 (.force 6 4 (.force 37 52 (.fork 38 39 54))))),
    (0x5000e000000ff0, .force 1 2 (.force 41 60 (.force 21 61 (.force 31 26 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1800409008_1000110100080001 : Winning 27 0x1800409008 0x1000110100080001 :=
  nodePacked 20 1 false
    [(0xefeeeec6ffa66766, .force 7 11 (.fork 52 4 37)),
    (0x10000000010890, .force 48 24 (.force 18 33 (.fork 26 30 37))),
    (0x2000000000, .force 4 52 (.force 6 9 (.fork 7 5 11)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1800509008_1001110100080001,
     True.intro⟩

public theorem win_1800409008_1000110100180000 : Winning 27 0x1800409008 0x1000110100180000 :=
  nodePacked 0 1 false
    [(0xefeeeec6faa76776, .force 7 11 (.force 37 52 (.fork 48 24 26))),
    (0x11002005000880, .force 1 2 (.force 5 10 (.fork 9 6 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1806001200_126200004000 : Winning 27 0x1806001200 0x126200004000 :=
  nodePacked 45 0 false
    [(0xfffecd85f0ffadff, .fork 24 27 48),
    (0x1000009000000, .force 3 6 (.force 19 51 (.force 22 28 (.force 30 18 (.force 15 60 (.force 11 7 (.force 10 8 (.force 42 58 (.force 2 62 (.fork 0 1 5))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1806001200_326000004000 : Winning 27 0x1806001200 0x326000004000 :=
  nodePacked 33 0 false
    [(0xfffe0d85f0ffadff, .fork 24 27 48),
    (0x1000009000000, .force 3 6 (.force 34 32 (.force 51 19 (.force 0 17 (.force 8 4 (.force 10 11 (.fork 42 58 59)))))))]
    [46, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a06001200_726000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a06001200_b26000004000,
     True.intro⟩

public theorem win_2000188009_8800e00080 : Winning 27 0x2000188009 0x8800e00080 :=
  nodePacked 55 1 false
    [(0xff7e77507b007f76, .force 48 26 (.force 18 33 (.fork 16 17 32))),
    (0x580030000, .force 60 40 (.force 45 30 (.force 33 41 (.fork 48 18 26)))),
    (0x1000004040000, .force 5 10 (.force 1 2 (.force 13 9 (.force 49 25 (.force 17 33 (.force 14 12 (.force 60 40 (.force 30 45 (.force 62 46 (.force 63 61 (.fork 51 34 59))))))))))),
    (0x200000000, .force 5 10 (.force 48 26 (.force 60 40 (.force 52 56 (.force 36 4 (.force 24 12 (.fork 16 28 32)))))))]
    [43, 47] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2000628204_200000002000202b,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2000628204_20002000202b,
     True.intro⟩

public theorem win_2000188009_80000800e00080 : Winning 27 0x2000188009 0x80000800e00080 :=
  nodePacked 39 1 false
    [(0xff7eff10bb007f66, .force 48 26 (.force 16 32 (.fork 18 17 33))),
    (0x1000744070010, .force 38 36 (.force 5 10 (.force 1 2 (.force 51 27 (.force 13 9 (.fork 12 14 25))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200062a004_2000122b,
     True.intro⟩

public theorem win_2000189008_8008000e00080 : Winning 27 0x2000189008 0x8008000e00080 :=
  nodePacked 55 0 false
    [(0xff76ff4d6a006f77, .force 48 26 (.force 18 33 (.force 24 36 (.fork 16 17 28)))),
    (0x1091030000, .force 13 14 (.force 9 6 (.force 25 49 (.force 41 57 (.force 33 45 (.fork 48 18 26)))))),
    (0x200040000, .force 9 6 (.force 26 48 (.force 13 14 (.force 5 1 (.force 10 0 (.force 8 11 (.force 42 58 (.fork 25 49 59))))))))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_280a240001_80080000040b0008,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_280a240001_80400040b0008,
     True.intro⟩

public theorem win_2000189008_88000000e00080 : Winning 27 0x2000189008 0x88000000e00080 :=
  nodePacked 39 0 false
    [(0x7776ff0f3a026f67, .force 48 26 (.fork 36 24 38)),
    (0xc1050010, .force 38 36 (.force 14 13 (.fork 26 48 50))),
    (0x1000004000000, .force 14 13 (.force 36 38 (.force 4 52 (.force 0 8 (.force 6 9 (.fork 2 1 10)))))),
    (0x1000000000, .force 13 14 (.force 9 6 (.force 25 49 (.force 41 57 (.force 33 45 (.fork 48 18 26))))))]
    [38, 59, 63] (by decide +kernel)
    ⟨transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_280a210001_90000040e0008,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_280a210001_80000440e0008,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_280a210001_80000044e0008,
     True.intro⟩

public theorem win_2000201089_1000004448020 : Winning 27 0x2000201089 0x1000004448020 :=
  nodePacked 30 1 false
    [(0x8000000020002006, .force 4 8 (.force 38 55 (.force 36 39 (.force 20 52 (.force 60 40 (.force 44 28 (.force 35 41 (.fork 51 19 25)))))))),
    (0x3bfebbdf9b9b0910, .force 2 1 (.force 63 42 (.force 46 29 (.force 14 62 (.fork 6 9 10))))),
    (0x4400440000004640, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 13 (.fork 1 2 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000201089_1000044408020 : Winning 27 0x2000201089 0x1000044408020 :=
  nodePacked 18 1 false
    [(0x6f32d31fb31b2e06, .force 4 8 (.force 55 38 (.force 23 39 (.fork 63 42 43)))),
    (0x8c004000000110, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.fork 32 36 47))))))),
    (0x80400c8008804040, .force 2 1 (.force 4 8 (.force 38 55 (.force 34 50 (.fork 51 17 25)))))]
    [45, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000241089_1200044408020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000241089_1001000044408020,
     True.intro⟩

public theorem win_2000201089_100400400c010 : Winning 27 0x2000201089 0x100400400c010 :=
  nodePacked 50 1 false
    [(0xeeeafc9ffb0f2f66, .force 22 52 (.force 20 23 (.fork 60 40 41))),
    (0x1110030000d00000, .force 5 53 (.force 1 2 (.fork 9 6 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000201089_5004004008010 : Winning 27 0x2000201089 0x5004004008010 :=
  nodePacked 14 1 false
    [(0x646, .force 22 52 (.force 20 23 (.fork 60 40 41))),
    (0xfff0ff9ffbdf2920, .force 2 1 (.fork 6 9 10))]
    [49, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2000203809_111020004008002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2000203809_1101020004008002,
     True.intro⟩

public theorem win_2000201089_8004008008012 : Winning 27 0x2000201089 0x8004008008012 :=
  nodePacked 39 2 false
    [(0x7f77f31ff75f6f64, .force 23 55 (.fork 63 42 43)),
    (0x800000, .force 42 63 (.force 47 32 (.force 22 52 (.force 43 35 (.fork 41 40 60))))),
    (0x80800c0000000000, .force 22 52 (.force 20 23 (.fork 60 40 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000201089_800c000008012 : Winning 27 0x2000201089 0x800c000008012 :=
  nodePacked 27 2 false
    [(0xefe7fc1ff70f6f64, .force 22 52 (.force 20 23 (.fork 60 40 41))),
    (0x1010030000d00000, .force 53 5 (.force 63 42 (.force 46 29 (.force 48 58 (.force 16 32 (.force 26 31 (.fork 24 25 36)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
