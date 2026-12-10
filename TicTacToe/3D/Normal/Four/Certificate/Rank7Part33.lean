module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1006180000802_2100028004210000 : Winning 26 0x1006180000802 0x2100028004210000 :=
  nodePacked 3 0 false
    [(0x5e7e791e7b5e7775, .force 15 7 (.fork 47 42 63)),
    (0x8080840000808080, .force 33 18 (.force 17 49 (.force 0 2 (.fork 34 35 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1007108002000_8048000409004 : Winning 26 0x1007108002000 0x8048000409004 :=
  nodePacked 62 0 false
    [(0xa220000020200421, .force 44 40 (.force 41 35 (.force 45 33 (.force 25 49 (.force 26 24 (.force 14 50 (.fork 46 30 47))))))),
    (0x3b0a000a000a, .force 25 49 (.force 26 24 (.force 50 14 (.force 58 54 (.force 53 63 (.force 21 5 (.fork 16 0 31))))))),
    (0x1dd40004d5954bd0, .force 44 40 (.force 41 35 (.force 45 33 (.force 61 29 (.force 21 1 (.force 53 5 (.fork 49 25 57))))))),
    (0x2c00002000000, .force 40 44 (.force 0 16 (.force 60 20 (.force 63 61 (.force 52 56 (.force 53 58 (.force 55 54 (.fork 21 4 5))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1007108002000_4008048000409000 : Winning 26 0x1007108002000 0x4008048000409000 :=
  nodePacked 2 0 false
    [(0x10001, .force 25 49 (.force 26 24 (.force 50 14 (.force 34 18 (.force 35 33 (.fork 44 40 41)))))),
    (0xaa0a0004000a, .force 40 44 (.force 0 16 (.force 25 49 (.force 60 20 (.force 56 52 (.fork 24 8 26)))))),
    (0xbff64004f7ba4ff0, .force 0 16 (.force 3 1 (.force 44 40 (.force 41 35 (.fork 33 18 45))))),
    (0x110000000000, .force 25 49 (.force 26 24 (.force 50 14 (.force 18 34 (.force 3 33 (.fork 0 1 16))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008082001408_8000008038021 : Winning 26 0x1008082001408 0x8000008038021 :=
  nodePacked 34 1 false
    [(0x6000200004246, .force 36 24 (.force 38 37 (.force 46 42 (.force 63 29 (.force 23 43 (.force 53 58 (.force 55 7 (.force 4 21 (.fork 52 20 54))))))))),
    (0xfff0ff7975f82990, .force 18 33 (.force 2 50 (.fork 6 9 14)))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008482001408_8000008078021,
     True.intro⟩

public theorem win_1008082001408_8000408018021 : Winning 26 0x1008082001408 0x8000408018021 :=
  nodePacked 17 1 false
    [(0x6447211142006, .force 9 6 (.force 11 8 (.force 41 57 (.force 56 26 (.fork 60 22 52))))),
    (0xfff0bb0964e84bd0, .force 33 18 (.force 36 24 (.force 37 38 (.fork 49 1 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1020804301000_1008000003480008 : Winning 26 0x1020804301000 0x1008000003480008 :=
  nodePacked 28 0 false
    [(0xedb2ed97e8870ff7, .force 38 44 (.force 14 50 (.fork 15 13 37))),
    (0x410600000e000, .force 1 61 (.force 11 56 (.force 16 31 (.force 0 32 (.force 8 4 (.force 10 9 (.fork 42 58 63)))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020814301000_1048000003480008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020814301000_1208000003480008,
     True.intro⟩

public theorem win_1020804301000_1008000011480008 : Winning 26 0x1020804301000 0x1008000011480008 :=
  nodePacked 25 0 false
    [(0xedf2ed97e8870df7, .force 57 9 (.force 38 44 (.force 14 50 (.fork 15 13 37)))),
    (0x410600000e200, .force 29 17 (.force 16 31 (.force 0 32 (.fork 63 42 46))))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020806301000_1208000011480008,
     True.intro⟩

public theorem win_1020804301000_1048000001480008 : Winning 26 0x1020804301000 0x1048000001480008 :=
  nodePacked 57 0 false
    [(0xeda2ed97e8870f77, .force 38 44 (.force 15 37 (.fork 14 13 50))),
    (0x1410201000e080, .force 25 9 (.force 16 31 (.force 29 17 (.force 63 46 (.fork 0 32 42)))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_1024480200028_8000842200008401,
     transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_1024480200028_8000840204008401,
     True.intro⟩

public theorem win_1020804301000_1208000001480008 : Winning 26 0x1020804301000 0x1208000001480008 :=
  nodePacked 54 0 false
    [(0xedb2ed97e8870ff7, .force 38 44 (.force 14 50 (.fork 15 13 37))),
    (0x410600000e000, .force 11 56 (.force 16 31 (.force 0 32 (.force 8 4 (.force 10 9 (.fork 42 58 63))))))]
    [25, 28] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1024008224008_800a20200b000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1024008224008_a00820200b000,
     True.intro⟩

public theorem win_102400820a000_8001007001002 : Winning 26 0x102400820a000 0x8001007001002 :=
  nodePacked 63 0 false
    [(0x420042000000421, .force 31 47 (.force 23 19 (.force 3 43 (.fork 22 20 60)))),
    (0x7bd6f98ff0df4bdc, .force 53 58 (.force 5 37 (.fork 0 10 42)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024480000028_8000840200008401 : Winning 26 0x1024480000028 0x8000840200008401 :=
  nodePacked 21 1 false
    [(0x2eee79987b9e73d2, .force 26 16 (.force 60 22 (.fork 56 11 52))),
    (0x5110000100410804, .force 37 53 (.force 35 44 (.force 36 39 (.force 12 24 (.fork 51 19 25)))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024480200028_8000840204008401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024480200028_8000842200008401,
     True.intro⟩

public theorem win_1080022208040_8000000004821208 : Winning 26 0x1080022208040 0x8000000004821208 :=
  nodePacked 37 0 false
    [(0x30000000000091, .force 49 13 (.force 51 50 (.force 39 27 (.force 35 47 (.force 38 36 (.force 41 44 (.force 45 33 (.force 54 22 (.fork 60 30 57))))))))),
    (0x3302220240442902, .force 5 53 (.force 4 7 (.force 38 55 (.force 39 36 (.force 47 35 (.force 32 42 (.fork 0 10 16))))))),
    (0x4cccd5dd99194404, .force 5 53 (.force 7 4 (.force 13 49 (.force 52 22 (.force 60 56 (.fork 45 30 61)))))),
    (0x20, .force 13 49 (.force 45 61 (.force 60 30 (.force 52 56 (.force 22 7 (.force 38 54 (.force 39 36 (.force 35 47 (.fork 41 33 44)))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
