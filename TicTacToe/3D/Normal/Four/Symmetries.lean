module

public import TicTacToe.«3D».Normal.Four.SparseTransport

@[expose] public section

namespace TicTacToe.Qubic

open Ordinary (Symmetry image)

def lookup (table : Nat) (p : Point) : Point :=
  Fin.ofNat 64 ((table >>> (6 * p.val)) &&& 63)

def involution (table : Nat) (inv : ∀ p, lookup table (lookup table p) = p)
    (lines : targets.all (fun l => targets.contains (image (lookup table) l)) = true) :
    Symmetry 4 3 :=
  ⟨⟨lookup table, lookup table, inv, inv⟩,
    Ordinary.preserves_of_check _ (target_geometry.symm ▸ lines),
    Ordinary.preserves_of_check _ (target_geometry.symm ▸ lines)⟩

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def sym0 : Symmetry 4 3 :=
  involution 0xffef7cefae78df6d74cf2c70beeb6caeaa689e69648e28607de75c6da6585d65544d24503ce34c2ca2481c61440c2040 (by decide +kernel) (by decide +kernel)

def swapXY : Symmetry 4 3 :=
  involution 0xffbdf3fbadb2f79d71f38d30beb9e3baa9a2b69961b289207db5d379a5927595517185103cb1c338a182349141308100 (by decide +kernel) (by decide +kernel)

def swapYZ : Symmetry 4 3 :=
  involution 0xffef7cbeeb6c7de75c3ce34cefae78aeaa686da6582ca248df6d749e69645d65541c6144cf2c708e28604d24500c2040 (by decide +kernel) (by decide +kernel)

def flipX : Symmetry 4 3 :=
  involution 0xf3dfbfe39ebbd35db7c31cb3b2dbafa29aab9259a78218a371d79f61969b51559741149330d38f20928b105187001083 (by decide +kernel) (by decide +kernel)

def swapShells : Symmetry 4 3 :=
  involution 0xaaba29bafb2d8a38219a7925ebbe39fbff3dcb3c31db7d3528b20938f30d08300118710569b61979f71d493411597515 (by decide +kernel) (by decide +kernel)

def flipInner : Symmetry 4 3 :=
  involution 0xffdfbcdf5db4ef9eb8cf1cb07dd79c5d55946d96984d1490bedbac9e59a4ae9aa88e18a03cd38c1c51842c92880c1080 (by decide +kernel) (by decide +kernel)

def sym64 : Symmetry 4 3 := swapXY.compose sym0
def sym32 : Symmetry 4 3 := swapYZ.compose sym0
def sym15 : Symmetry 4 3 := flipX.compose sym0
def sym16 : Symmetry 4 3 := swapShells.compose sym0
def sym8 : Symmetry 4 3 := flipInner.compose sym0
def sym96 : Symmetry 4 3 := swapYZ.compose sym64
def sym79 : Symmetry 4 3 := flipX.compose sym64
def sym80 : Symmetry 4 3 := swapShells.compose sym64
def sym72 : Symmetry 4 3 := flipInner.compose sym64
def sym128 : Symmetry 4 3 := swapXY.compose sym32
def sym47 : Symmetry 4 3 := flipX.compose sym32
def sym48 : Symmetry 4 3 := swapShells.compose sym32
def sym40 : Symmetry 4 3 := flipInner.compose sym32
def sym66 : Symmetry 4 3 := swapXY.compose sym15
def sym31 : Symmetry 4 3 := swapShells.compose sym15
def sym7 : Symmetry 4 3 := flipInner.compose sym15
def sym20 : Symmetry 4 3 := flipInner.compose sym16
def sym24 : Symmetry 4 3 := swapShells.compose sym8
def sym160 : Symmetry 4 3 := swapXY.compose sym96
def sym111 : Symmetry 4 3 := flipX.compose sym96
def sym112 : Symmetry 4 3 := swapShells.compose sym96
def sym104 : Symmetry 4 3 := flipInner.compose sym96
def sym2 : Symmetry 4 3 := swapXY.compose sym79
def sym95 : Symmetry 4 3 := swapShells.compose sym79
def sym71 : Symmetry 4 3 := flipInner.compose sym79
def sym84 : Symmetry 4 3 := flipInner.compose sym80
def sym88 : Symmetry 4 3 := swapShells.compose sym72
def sym143 : Symmetry 4 3 := flipX.compose sym128
def sym144 : Symmetry 4 3 := swapShells.compose sym128
def sym136 : Symmetry 4 3 := flipInner.compose sym128
def sym130 : Symmetry 4 3 := swapXY.compose sym47
def sym63 : Symmetry 4 3 := swapShells.compose sym47
def sym39 : Symmetry 4 3 := flipInner.compose sym47
def sym52 : Symmetry 4 3 := flipInner.compose sym48
def sym56 : Symmetry 4 3 := swapShells.compose sym40
def sym97 : Symmetry 4 3 := swapYZ.compose sym66
def sym77 : Symmetry 4 3 := flipX.compose sym66
def sym82 : Symmetry 4 3 := swapShells.compose sym66
def sym74 : Symmetry 4 3 := flipInner.compose sym66
def sym27 : Symmetry 4 3 := flipInner.compose sym31
def sym23 : Symmetry 4 3 := swapShells.compose sym7
def sym4 : Symmetry 4 3 := swapShells.compose sym20
def sym28 : Symmetry 4 3 := flipInner.compose sym24
def sym175 : Symmetry 4 3 := flipX.compose sym160
def sym176 : Symmetry 4 3 := swapShells.compose sym160
def sym168 : Symmetry 4 3 := flipInner.compose sym160
def sym162 : Symmetry 4 3 := swapXY.compose sym111
def sym127 : Symmetry 4 3 := swapShells.compose sym111
def sym103 : Symmetry 4 3 := flipInner.compose sym111
def sym116 : Symmetry 4 3 := flipInner.compose sym112
def sym120 : Symmetry 4 3 := swapShells.compose sym104
def sym33 : Symmetry 4 3 := swapYZ.compose sym2
def sym13 : Symmetry 4 3 := flipX.compose sym2
def sym18 : Symmetry 4 3 := swapShells.compose sym2
def sym10 : Symmetry 4 3 := flipInner.compose sym2
def sym91 : Symmetry 4 3 := flipInner.compose sym95
def sym87 : Symmetry 4 3 := swapShells.compose sym71
def sym68 : Symmetry 4 3 := swapShells.compose sym84
def sym92 : Symmetry 4 3 := flipInner.compose sym88
def sym34 : Symmetry 4 3 := swapXY.compose sym143
def sym159 : Symmetry 4 3 := swapShells.compose sym143
def sym135 : Symmetry 4 3 := flipInner.compose sym143
def sym148 : Symmetry 4 3 := flipInner.compose sym144
def sym152 : Symmetry 4 3 := swapShells.compose sym136
def sym161 : Symmetry 4 3 := swapYZ.compose sym130
def sym141 : Symmetry 4 3 := flipX.compose sym130
def sym146 : Symmetry 4 3 := swapShells.compose sym130
def sym138 : Symmetry 4 3 := flipInner.compose sym130
def sym59 : Symmetry 4 3 := flipInner.compose sym63
def sym55 : Symmetry 4 3 := swapShells.compose sym39
def sym36 : Symmetry 4 3 := swapShells.compose sym52
def sym60 : Symmetry 4 3 := flipInner.compose sym56
def sym110 : Symmetry 4 3 := flipX.compose sym97
def sym113 : Symmetry 4 3 := swapShells.compose sym97
def sym105 : Symmetry 4 3 := flipInner.compose sym97
def sym93 : Symmetry 4 3 := swapShells.compose sym77
def sym69 : Symmetry 4 3 := flipInner.compose sym77
def sym86 : Symmetry 4 3 := flipInner.compose sym82
def sym90 : Symmetry 4 3 := swapShells.compose sym74
def sym11 : Symmetry 4 3 := swapShells.compose sym27
def sym19 : Symmetry 4 3 := flipInner.compose sym23
def sym12 : Symmetry 4 3 := flipInner.compose sym4
def sym98 : Symmetry 4 3 := swapXY.compose sym175
def sym191 : Symmetry 4 3 := swapShells.compose sym175
def sym167 : Symmetry 4 3 := flipInner.compose sym175
def sym180 : Symmetry 4 3 := flipInner.compose sym176
def sym184 : Symmetry 4 3 := swapShells.compose sym168
def sym129 : Symmetry 4 3 := swapYZ.compose sym162
def sym173 : Symmetry 4 3 := flipX.compose sym162
def sym178 : Symmetry 4 3 := swapShells.compose sym162
def sym170 : Symmetry 4 3 := flipInner.compose sym162
def sym123 : Symmetry 4 3 := flipInner.compose sym127
def sym119 : Symmetry 4 3 := swapShells.compose sym103
def sym100 : Symmetry 4 3 := swapShells.compose sym116
def sym124 : Symmetry 4 3 := flipInner.compose sym120
def sym46 : Symmetry 4 3 := flipX.compose sym33
def sym49 : Symmetry 4 3 := swapShells.compose sym33
def sym41 : Symmetry 4 3 := flipInner.compose sym33
def sym29 : Symmetry 4 3 := swapShells.compose sym13
def sym5 : Symmetry 4 3 := flipInner.compose sym13
def sym22 : Symmetry 4 3 := flipInner.compose sym18
def sym26 : Symmetry 4 3 := swapShells.compose sym10
def sym75 : Symmetry 4 3 := swapShells.compose sym91
def sym83 : Symmetry 4 3 := flipInner.compose sym87
def sym76 : Symmetry 4 3 := flipInner.compose sym68
def sym1 : Symmetry 4 3 := swapYZ.compose sym34
def sym45 : Symmetry 4 3 := flipX.compose sym34
def sym50 : Symmetry 4 3 := swapShells.compose sym34
def sym42 : Symmetry 4 3 := flipInner.compose sym34
def sym155 : Symmetry 4 3 := flipInner.compose sym159
def sym151 : Symmetry 4 3 := swapShells.compose sym135
def sym132 : Symmetry 4 3 := swapShells.compose sym148
def sym156 : Symmetry 4 3 := flipInner.compose sym152
def sym174 : Symmetry 4 3 := flipX.compose sym161
def sym177 : Symmetry 4 3 := swapShells.compose sym161
def sym169 : Symmetry 4 3 := flipInner.compose sym161
def sym157 : Symmetry 4 3 := swapShells.compose sym141
def sym133 : Symmetry 4 3 := flipInner.compose sym141
def sym150 : Symmetry 4 3 := flipInner.compose sym146
def sym154 : Symmetry 4 3 := swapShells.compose sym138
def sym43 : Symmetry 4 3 := swapShells.compose sym59
def sym51 : Symmetry 4 3 := flipInner.compose sym55
def sym44 : Symmetry 4 3 := flipInner.compose sym36
def sym163 : Symmetry 4 3 := swapXY.compose sym110
def sym126 : Symmetry 4 3 := swapShells.compose sym110
def sym102 : Symmetry 4 3 := flipInner.compose sym110
def sym117 : Symmetry 4 3 := flipInner.compose sym113
def sym121 : Symmetry 4 3 := swapShells.compose sym105
def sym89 : Symmetry 4 3 := flipInner.compose sym93
def sym85 : Symmetry 4 3 := swapShells.compose sym69
def sym70 : Symmetry 4 3 := swapShells.compose sym86
def sym94 : Symmetry 4 3 := flipInner.compose sym90
def sym3 : Symmetry 4 3 := flipInner.compose sym11
def sym65 : Symmetry 4 3 := swapYZ.compose sym98
def sym109 : Symmetry 4 3 := flipX.compose sym98
def sym114 : Symmetry 4 3 := swapShells.compose sym98
def sym106 : Symmetry 4 3 := flipInner.compose sym98
def sym187 : Symmetry 4 3 := flipInner.compose sym191
def sym183 : Symmetry 4 3 := swapShells.compose sym167
def sym164 : Symmetry 4 3 := swapShells.compose sym180
def sym188 : Symmetry 4 3 := flipInner.compose sym184
def sym142 : Symmetry 4 3 := flipX.compose sym129
def sym145 : Symmetry 4 3 := swapShells.compose sym129
def sym137 : Symmetry 4 3 := flipInner.compose sym129
def sym189 : Symmetry 4 3 := swapShells.compose sym173
def sym165 : Symmetry 4 3 := flipInner.compose sym173
def sym182 : Symmetry 4 3 := flipInner.compose sym178
def sym186 : Symmetry 4 3 := swapShells.compose sym170
def sym107 : Symmetry 4 3 := swapShells.compose sym123
def sym115 : Symmetry 4 3 := flipInner.compose sym119
def sym108 : Symmetry 4 3 := flipInner.compose sym100
def sym131 : Symmetry 4 3 := swapXY.compose sym46
def sym62 : Symmetry 4 3 := swapShells.compose sym46
def sym38 : Symmetry 4 3 := flipInner.compose sym46
def sym53 : Symmetry 4 3 := flipInner.compose sym49
def sym57 : Symmetry 4 3 := swapShells.compose sym41
def sym25 : Symmetry 4 3 := flipInner.compose sym29
def sym21 : Symmetry 4 3 := swapShells.compose sym5
def sym6 : Symmetry 4 3 := swapShells.compose sym22
def sym30 : Symmetry 4 3 := flipInner.compose sym26
def sym67 : Symmetry 4 3 := flipInner.compose sym75
def sym14 : Symmetry 4 3 := flipX.compose sym1
def sym17 : Symmetry 4 3 := swapShells.compose sym1
def sym9 : Symmetry 4 3 := flipInner.compose sym1
def sym61 : Symmetry 4 3 := swapShells.compose sym45
def sym37 : Symmetry 4 3 := flipInner.compose sym45
def sym54 : Symmetry 4 3 := flipInner.compose sym50
def sym58 : Symmetry 4 3 := swapShells.compose sym42
def sym139 : Symmetry 4 3 := swapShells.compose sym155
def sym147 : Symmetry 4 3 := flipInner.compose sym151
def sym140 : Symmetry 4 3 := flipInner.compose sym132
def sym99 : Symmetry 4 3 := swapXY.compose sym174
def sym190 : Symmetry 4 3 := swapShells.compose sym174
def sym166 : Symmetry 4 3 := flipInner.compose sym174
def sym181 : Symmetry 4 3 := flipInner.compose sym177
def sym185 : Symmetry 4 3 := swapShells.compose sym169
def sym153 : Symmetry 4 3 := flipInner.compose sym157
def sym149 : Symmetry 4 3 := swapShells.compose sym133
def sym134 : Symmetry 4 3 := swapShells.compose sym150
def sym158 : Symmetry 4 3 := flipInner.compose sym154
def sym35 : Symmetry 4 3 := flipInner.compose sym43
def sym172 : Symmetry 4 3 := flipX.compose sym163
def sym179 : Symmetry 4 3 := swapShells.compose sym163
def sym171 : Symmetry 4 3 := flipInner.compose sym163
def sym122 : Symmetry 4 3 := flipInner.compose sym126
def sym118 : Symmetry 4 3 := swapShells.compose sym102
def sym101 : Symmetry 4 3 := swapShells.compose sym117
def sym125 : Symmetry 4 3 := flipInner.compose sym121
def sym73 : Symmetry 4 3 := swapShells.compose sym89
def sym81 : Symmetry 4 3 := flipInner.compose sym85
def sym78 : Symmetry 4 3 := flipInner.compose sym70

end TicTacToe.Qubic
