module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank3

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_3_100004000 : Winning 31 0x3 0x100004000 :=
  nodePacked 21 2 false
    [(0x4ffff0feff8fbbb0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x440, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100004004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100004008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100104000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100404000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40100004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80100004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000100004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000100004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000100004000,
     True.intro⟩

public theorem win_3_100008000 : Winning 31 0x3 0x100008000 :=
  nodePacked 21 2 false
    [(0xffff0feff8f7ff0, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100008004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100008008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100108000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40100008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80100008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000100008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000100008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000100008000,
     True.intro⟩

public theorem win_3_101000000 : Winning 31 0x3 0x101000000 :=
  nodePacked 21 2 false
    [(0x4ffff0fefe8ffff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_101000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_101000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_101100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_101400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20101000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40101000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80101000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000101000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000101000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000101000000,
     True.intro⟩

public theorem win_3_102000000 : Winning 31 0x3 0x102000000 :=
  nodePacked 21 2 false
    [(0xffff0fefd8ffff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20102000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40102000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80102000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000102000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000102000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000102000000,
     True.intro⟩

public theorem win_3_104000000 : Winning 31 0x3 0x104000000 :=
  nodePacked 21 2 false
    [(0xffff0fefb8ffff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_104000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_104000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_104100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_104400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20104000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40104000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80104000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000104000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000104000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000104000000,
     True.intro⟩

public theorem win_3_108000000 : Winning 31 0x3 0x108000000 :=
  nodePacked 21 2 false
    [(0x4ffff0fef78ffff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_108000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_108000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_108100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_108400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20108000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40108000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80108000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000108000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000108000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000108000000,
     True.intro⟩

public theorem win_3_110000000 : Winning 31 0x3 0x110000000 :=
  nodePacked 21 2 false
    [(0xffff0feef8ffff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_110000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_110000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_110100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_110400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20110000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40110000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80110000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000110000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000110000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000110000000,
     True.intro⟩

public theorem win_3_120000000 : Winning 31 0x3 0x120000000 :=
  nodePacked 21 2 false
    [(0xfffd1fedf0fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x200000002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_120000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_120000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_120100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_120400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20120000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40120000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80120000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000120000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000120000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000120000000,
     True.intro⟩

public theorem win_3_140000000 : Winning 31 0x3 0x140000000 :=
  nodePacked 21 2 false
    [(0xffff0febf8ffff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_140000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_140000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_140100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_140400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20140000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40140000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80140000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000140000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000140000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000140000000,
     True.intro⟩

public theorem win_3_180000000 : Winning 31 0x3 0x180000000 :=
  nodePacked 21 2 false
    [(0xffff1fe7f0ffff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_180000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_180000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_180100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_180400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20180000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40180000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80180000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000180000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000180000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000180000000,
     True.intro⟩

public theorem win_3_200002000 : Winning 31 0x3 0x200002000 :=
  nodePacked 21 2 false
    [(0x4fffd1fddf0fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20200002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40200002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80200002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000200002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000200002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000200002000,
     True.intro⟩

public theorem win_3_202000000 : Winning 31 0x3 0x202000000 :=
  nodePacked 21 2 false
    [(0xffff0fdfd8ffff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200840),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_202000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_202100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_202400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20202000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40202000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80202000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000202000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000202000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000202000000,
     True.intro⟩

public theorem win_3_220000000 : Winning 31 0x3 0x220000000 :=
  nodePacked 21 2 false
    [(0xffff0fddf0ffff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_220000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_220000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_220100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_220400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20220000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40220000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80220000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000220000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000220000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000220000000,
     True.intro⟩

public theorem win_3_400002000 : Winning 31 0x3 0x400002000 :=
  nodePacked 21 2 false
    [(0xfffd0fbdf0fdff0, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40400002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80400002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000400002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000400002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000400002000,
     True.intro⟩

public theorem win_3_402000000 : Winning 31 0x3 0x402000000 :=
  nodePacked 21 2 false
    [(0xffff0fbfd0ffff0, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200c00),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20402000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40402000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80402000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000402000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000402000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000402000000,
     True.intro⟩

public theorem win_3_420000000 : Winning 31 0x3 0x420000000 :=
  nodePacked 21 2 false
    [(0xffbd0fbdf8bdff0, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x200000002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000000040000, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_420000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_420000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_420100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_420400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20420000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40420000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80420000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000420000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000420000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000420000000,
     True.intro⟩

public theorem win_3_800002000 : Winning 31 0x3 0x800002000 :=
  nodePacked 21 2 false
    [(0x4fffd1f7df0fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20800002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40800002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80800002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000800002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000800002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000800002000,
     True.intro⟩

public theorem win_3_802000000 : Winning 31 0x3 0x802000000 :=
  nodePacked 21 2 false
    [(0xffff1f7fd0ffff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200804),
     moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_208021_a000001400),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_802100000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008088_1020000200804)),
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_20802000004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40802000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80802000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000802000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000802000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000802000000,
     True.intro⟩

public theorem win_3_820000000 : Winning 31 0x3 0x820000000 :=
  nodePacked 21 2 false
    [(0x4fffd1f7df0fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x200000002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_820000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_820000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_820100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_820400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20820000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40820000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80820000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000820000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000820000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000820000000,
     True.intro⟩

public theorem win_3_1000002000 : Winning 31 0x3 0x1000002000 :=
  nodePacked 21 2 false
    [(0x4fffd1efdf0fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_21000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_41000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_81000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000001000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000001000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000001000002000,
     True.intro⟩

public theorem win_3_1002000000 : Winning 31 0x3 0x1002000000 :=
  nodePacked 21 2 false
    [(0xffff0effd8ffff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_21002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_41002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_81002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000001002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000001002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000001002000000,
     True.intro⟩

public theorem win_3_1020000000 : Winning 31 0x3 0x1020000000 :=
  nodePacked 21 2 false
    [(0x4fffd1efdf0fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x200000002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_21020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_41020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_81020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000001020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000001020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000001020000000,
     True.intro⟩

public theorem win_3_2000002000 : Winning 31 0x3 0x2000002000 :=
  nodePacked 21 2 false
    [(0xffdd0dfdd8fdff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 25, 41, 42, 43, 49, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_22000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_42000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_82000002000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000002002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000002000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000002000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000002000002000,
     True.intro⟩

public theorem win_3_2000004000 : Winning 31 0x3 0x2000004000 :=
  nodePacked 21 2 false
    [(0xffff0dfff0fbff0, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200900),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000004008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000104000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000404000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_22000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_42000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_82000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000002000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000002000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000002000004000,
     True.intro⟩

public theorem win_3_2002000000 : Winning 31 0x3 0x2002000000 :=
  nodePacked 12 2 false
    [(0xfffdffdffdff4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15, 49] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2000400100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2000401000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2000400002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2000400020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2000400200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2000402000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2000400004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2000400040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2000400400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2000404000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2000400080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2000408000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_10002000400000,
     True.intro⟩

public theorem win_3_2004000000 : Winning 31 0x3 0x2004000000 :=
  nodePacked 25 2 false
    []
    [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_28000000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8002000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000101000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000001010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_18000000001000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208088_4002004800),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000801000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000001080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_88000000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8008000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000401000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000001040,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_48000000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8004000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000021000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000001002,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_a000000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000200001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000011000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208088_4002400800),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_9000000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000100001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000081000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000800001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000041000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000001004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_c000000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000400001000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_208088_4002004800),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000003000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_2008000000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8200000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000010001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_1008000000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8100000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000080001000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_208088_4002400800),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8008000000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8800000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000040001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000005000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_4008000000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8400000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000002001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000001200,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_208000000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8020000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000001001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000001100,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_108000000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8010000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000008001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000001800,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_808000000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8080000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000004001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000001400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_408000000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8040000001000,
     True.intro⟩

public theorem win_3_2008000000 : Winning 31 0x3 0x2008000000 :=
  nodePacked 21 2 false
    [(0xffff1dff70ffff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008080_1000400200800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2008000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2008100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2008400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_22008000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_42008000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_82008000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000002008000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000002008000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000002008000000,
     True.intro⟩

public theorem win_3_2010000000 : Winning 31 0x3 0x2010000000 :=
  nodePacked 21 2 false
    [(0xffff0dfef8ffff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2010000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2010000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2010100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2010400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_22010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_42010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_82010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000002010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000002010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000002010000000,
     True.intro⟩

public theorem win_3_2020000000 : Winning 31 0x3 0x2020000000 :=
  nodePacked 21 2 false
    [(0xfffd1dfdf0fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x200000002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008080_1001000200800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020400000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_22020000004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_42020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_82020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000002020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000002020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000002020000000,
     True.intro⟩

public theorem win_3_2040000000 : Winning 31 0x3 0x2040000000 :=
  nodePacked 21 2 false
    [(0xffff0dfbf8ffff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008080_1010000200800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2040000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2040100000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008080_1030000200000),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_22040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_42040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_82040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000002040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000002040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000002040000000,
     True.intro⟩

public theorem win_3_2080000000 : Winning 31 0x3 0x2080000000 :=
  nodePacked 21 2 false
    [(0xffff1df7f0ffff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2080000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2080000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2080100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2080400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_22080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_42080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_82080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000002080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000002080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000002080000000,
     True.intro⟩

public theorem win_3_4000002000 : Winning 31 0x3 0x4000002000 :=
  nodePacked 21 2 false
    [(0xfffd1bfdf0fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_24000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_44000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_84000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000004000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000004000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000004000002000,
     True.intro⟩

public theorem win_3_4020000000 : Winning 31 0x3 0x4020000000 :=
  nodePacked 21 2 false
    [(0xfffd1bfdf0fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x200000002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_24020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_44020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_84020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000004020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000004020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000004020000000,
     True.intro⟩

public theorem win_3_8000002000 : Winning 31 0x3 0x8000002000 :=
  nodePacked 21 2 false
    [(0x4fffd17fdf0fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_28000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_48000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_88000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000008000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000008000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000008000002000,
     True.intro⟩

public theorem win_3_8020000000 : Winning 31 0x3 0x8020000000 :=
  nodePacked 21 2 false
    [(0x4fffd17fdf0fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x200000002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_28020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_48020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_88020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000008020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000008020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000008020000000,
     True.intro⟩

public theorem win_3_10000000100 : Winning 31 0x3 0x10000000100 :=
  nodePacked 21 2 false
    [(0xefff0fffe0ffef0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 23, 24, 41, 42, 43, 56, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000800100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10001000100,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008080_1000040404000),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_50000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_90000000100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_110100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000010000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000010000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000010000000100,
     True.intro⟩

public theorem win_3_10000002000 : Winning 31 0x3 0x10000002000 :=
  nodePacked 21 2 false
    [(0x4fffd0ffdf0fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 23, 29, 41, 42, 43, 45, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000802000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10020002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_30000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_50000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_90000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_210000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000010000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000010000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000010000002000,
     True.intro⟩

public theorem win_3_10002000000 : Winning 31 0x3 0x10002000000 :=
  nodePacked 21 2 false
    [(0xffff0fffd0ffff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 23, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10002000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10002000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10002100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10002400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10002800000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1000040600000),
     moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_208021_8000000080000408),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_90002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000010002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000010002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000010002000000,
     True.intro⟩

public theorem win_3_10020000000 : Winning 31 0x3 0x10020000000 :=
  nodePacked 21 2 false
    [(0x4fffd0ffdf0fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 13, 20, 22, 23, 41, 42, 43, 45, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10020002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10020800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_30020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_50020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_90020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_210020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000010020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000010020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000010020000000,
     True.intro⟩

public theorem win_3_40000000100 : Winning 31 0x3 0x40000000100 :=
  nodePacked 25 2 false
    []
    [2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8020000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000002000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000900000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000800010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8010000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000001000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000800080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8080000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000008000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000c00000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000800040,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8040000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000004000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000820000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000800002,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8002000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000200800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000810000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000800001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8001000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000100800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000880000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8008000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000800800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000840000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000800004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8004000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000400800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000020800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000802000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_a000000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000200000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000010800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000801000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_9000000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000100000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000080800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000808000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000800000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000040800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000804000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_c000000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000400000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000002800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000800200,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8200000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000020000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000001800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000800100,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8100000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000010000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000008800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000800800,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8800000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000080000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000004800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000800400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8400000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000040000800000,
     True.intro⟩

public theorem win_3_40000002000 : Winning 31 0x3 0x40000002000 :=
  nodePacked 48 2 false
    [(0xbff4fbf0ffb0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [2, 3, 16, 17, 18, 22, 32, 33, 34, 35, 49, 51, 62] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10040000000100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10040000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10040000000002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10040000000020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10040000000200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10040002000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10040000000004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10040000000040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10040000000400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10040000004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10040000000080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10040000008000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_810040000000000,
     True.intro⟩

public theorem win_3_40000200000 : Winning 31 0x3 0x40000200000 :=
  nodePacked 12 2 false
    [(0xbffffbffff9f0080, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))),
    (0x4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 15, 22, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_40000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_40000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_40000200002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_40000200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_40000200200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_40000200004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_40000200040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_40000200400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_40000204000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_40000200080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_40000208000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_40002200000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_4000040000200004),
     True.intro⟩

public theorem win_3_40002000000 : Winning 31 0x3 0x40002000000 :=
  nodePacked 48 2 false
    [(0xb7f4fbf0fdb0fef0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [2, 3, 8, 16, 17, 18, 22, 32, 33, 34, 35, 49, 51, 59, 62] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_42000000100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_42000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_42100000000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_42000000014),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_42000000020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_42000000200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_42002000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_42000000004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_42000000040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_42000000400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_42000004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_42000000080,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_42000008004),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_842000000000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_4000042000000004),
     True.intro⟩

public theorem win_3_40020000000 : Winning 31 0x3 0x40020000000 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020040000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40021000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40022000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40024000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40028000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40030000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40060000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400a0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40120000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40220000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40420000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40820000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_41020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_42020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_44020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_48020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_50020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_60020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_c0020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_140020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_240020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_440020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_840020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1040020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2040020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4040020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8040020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10040020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20040020000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20040040000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20040080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20140000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20240000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20440000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20840000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000040020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000040020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000040020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000040020000000,
     True.intro⟩

public theorem win_3_80000000100 : Winning 31 0x3 0x80000000100 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000000110,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000000120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000000140,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000000180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000000300,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000000500,
     moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_208021_808000800400),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000001100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000004100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000008100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000010100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000020100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000040100,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_80000080104),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000800100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80001000100,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 60 22 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 40 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80004000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80008000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80010000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80040000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80080000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80100000100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_80100000200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_80100000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_80100000800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_80101000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_80102000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_80104000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_80108000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_90000000100,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008080_1000000444000),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_c0000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_180000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_280000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_480000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_880000000100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_80100001000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_80100002000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_80100004000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_80100008000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_80110000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_80120000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_80140000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_80180000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_180100000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_280100000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_480100000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_880100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000080000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000080000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000080000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000080000000100,
     True.intro⟩

public theorem win_3_80000002000 : Winning 31 0x3 0x80000002000 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000003000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000006000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000a000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000012000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000022000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000042000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000082000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000802000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80001002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80002002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80004002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80008002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80010002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80040002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80080002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80100002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80200002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80400002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80800002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_81000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_82000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_84000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_88000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_90000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a0000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_c0000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_180000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_280000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_480000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_880000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1080000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2080000002000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2080000004000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2080000008000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2080010000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2080020000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2080040000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2080080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2180000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2280000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2480000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2880000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000080000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000080000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000080000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000080000002000,
     True.intro⟩

public theorem win_3_80000200000 : Winning 31 0x3 0x80000200000 :=
  nodePacked 12 2 false
    [(0xfffff7ffffdf0080, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))),
    (0x4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_400000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_400000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_400000200002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_400000200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_400000200200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_400000200004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_400000200040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_400000200400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_400000204000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_400000200080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_400000208000,
     True.intro⟩

public theorem win_3_80002000000 : Winning 31 0x3 0x80002000000 :=
  nodePacked 48 2 false
    [(0xfff0f7d0fdf8dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x4002000002000, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [2, 3, 16, 17, 18, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_402000000100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_402000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_402000000002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_402000000020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_402000000200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_402000000004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_402000000040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_402000000400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_402000004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_402000000080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_402000008000,
     True.intro⟩

public theorem win_3_80020000000 : Winning 31 0x3 0x80020000000 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000800,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008020_1004000014000),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020004000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_80020008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020040000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80021000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80022000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80024000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80028000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80030000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80060000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800a0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80120000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80220000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80420000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80820000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_81020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_82020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_84020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_88020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_90020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a0020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_c0020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_180020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_280020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_480020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_880020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1080020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2080020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4080020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8080020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10080020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20080020000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20080040000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20080080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20180000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20280000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20480000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20880000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000080020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000080020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000080020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000080020000000,
     True.intro⟩

public theorem win_3_100000000100 : Winning 31 0x3 0x100000000100 :=
  nodePacked 21 2 false
    [(0x4fffe0ffff8ffef0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_120000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_140000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_180000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000100000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000100000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000100000000100,
     True.intro⟩

public theorem win_3_100000002000 : Winning 31 0x3 0x100000002000 :=
  nodePacked 21 2 false
    [(0x4fffc0ffdf8fdff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x10000000000, .force 63 42 (.force 3 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_120000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_140000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_180000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000100000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000100000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000100000002000,
     True.intro⟩

public theorem win_3_100000200000 : Winning 31 0x3 0x100000200000 :=
  nodePacked 48 2 false
    [(0xfff0eff0ffd8fff0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x4000000000000, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [2, 3, 16, 17, 18, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000201000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000200400,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_100000000200804),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000200080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000208000,
     True.intro⟩

public theorem win_3_100002000000 : Winning 31 0x3 0x100002000000 :=
  nodePacked 21 2 false
    [(0xfffe0fffd8ffff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100002000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100002000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100002100000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008088_1024010000800)),
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008088_1004010400800)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_140002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_180002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000100002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000100002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000100002000000,
     True.intro⟩

public theorem win_3_100020000000 : Winning 31 0x3 0x100020000000 :=
  nodePacked 21 2 false
    [(0xfffe0ffdf0ffff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 63 42 (.force 3 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_120020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_140020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_180020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000100020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000100020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000100020000000,
     True.intro⟩

public theorem win_3_100100000000 : Winning 31 0x3 0x100100000000 :=
  nodePacked 21 2 false
    [(0x4fffe0eeff8ffff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 36, 40, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100100000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100100000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100100100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100100400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_101100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_110100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_120100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_140100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_180100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000100100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000100100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000100100000000,
     True.intro⟩

public theorem win_3_102000000000 : Winning 31 0x3 0x102000000000 :=
  nodePacked 12 2 false
    [(0x80, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15))))),
    (0xffffefdfffff4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2800000100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2800001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2800000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2800000020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2800000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2800000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2800000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2800000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2800004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2800000080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2800008000,
     True.intro⟩

public theorem win_3_200000000100 : Winning 31 0x3 0x200000000100 :=
  nodePacked 21 2 false
    [(0x4fffd0ffdf8fdef0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x20002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x10000000000, .force 63 42 (.force 3 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_220000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_240000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_280000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000200000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000200000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000200000000100,
     True.intro⟩

public theorem win_3_200000002000 : Winning 31 0x3 0x200000002000 :=
  nodePacked 21 2 false
    [(0xfffd0ffdf0fdff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 23, 29, 40, 41, 42, 43, 60, 61, 62, 63] (by decide +kernel)
    ⟨moveForcesPacked 61 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200421_20000000008a00),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000802000,
     moveForcesPacked 61 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200421_8b00),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_210000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_220000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_240000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_280000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000200000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000200000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000200000002000,
     moveForcesPacked 61 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200421_40000008a00),
     True.intro⟩

public theorem win_3_200002000000 : Winning 31 0x3 0x200002000000 :=
  nodePacked 21 2 false
    [(0xfffd0ffdd8fdff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x20002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200002000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200002000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200002100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200002400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_220002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_240002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_280002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000200002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000200002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000200002000000,
     True.intro⟩

public theorem win_3_200020000000 : Winning 31 0x3 0x200020000000 :=
  nodePacked 21 2 false
    [(0xfffd0ffdf0fdff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 13, 20, 22, 23, 40, 41, 42, 43, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200020000008,
     moveForcesPacked 61 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200421_8b00),
     moveForcesPacked 61 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200421_18900),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200020800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_210020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_220020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_240020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_280020000000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004008020_1040000000900),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000200020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000200020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000200020000000,
     True.intro⟩

public theorem win_3_200100000000 : Winning 31 0x3 0x200100000000 :=
  nodePacked 21 2 false
    [(0x4fffd0fedf8fdff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x20002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200100000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200100000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200100100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200100400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_220100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_240100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_280100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000200100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000200100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000200100000000,
     True.intro⟩

public theorem win_3_202000000000 : Winning 31 0x3 0x202000000000 :=
  nodePacked 41 2 false
    [(0xfffd0dfdf8fdff0, .force 3 2 (.force 21 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x20002000, .force 3 2 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 21 61 63))))),
    (0x4000010000000000, .force 3 2 (.force 21 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 21, 22, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000a_22000004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000a_22000001,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000a_80022000000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000b_20022000004),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000a_40022000000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000a_22400000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000a_22100000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000a_8000000022000000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000b_2000000022000004),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000a_1000000022000000,
     True.intro⟩

public theorem win_3_400000000100 : Winning 31 0x3 0x400000000100 :=
  nodePacked 21 2 false
    [(0xfffb1ffff0ffef0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400000000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400000000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400000400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_420000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_440000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_480000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000400000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000400000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000400000000100,
     True.intro⟩

public theorem win_3_400000002000 : Winning 31 0x3 0x400000002000 :=
  nodePacked 21 2 false
    [(0x4fff90ffdf8fcff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020001000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_420000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_440000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_480000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000400000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000400000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000400000002000,
     True.intro⟩

end TicTacToe.Qubic
