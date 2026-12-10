module
public import TicTacToe.«3D».Normal.Six.Certificate.Geometry

@[expose] public section
namespace SixCube.Certificate

open TicTacToe.Ordinary (Permutation Symmetry image)

def lookup (table : Nat) (p : Point) : Point :=
  Fin.ofNat 216 ((table >>> (8 * p.val)) &&& 255)

theorem preserve_table (P : Permutation 216)
    (checked : targets.toList.all (fun m => targets.toList.contains (image P.forward m)) = true) :
    TicTacToe.Ordinary.Preserves 6 3 P := by
  intro m known
  apply (target_geometry.mem_iff).mp
  simpa using List.all_eq_true.mp checked m ((target_geometry.mem_iff).mpr known)

def involution (table : Nat) (inv : ∀ p, lookup table (lookup table p) = p)
    (checked : targets.toList.all (fun m => targets.toList.contains (image (lookup table) m)) = true) :
    Symmetry 6 3 :=
  ⟨⟨lookup table, lookup table, inv, inv⟩, preserve_table _ checked, preserve_table _ checked⟩

set_option maxRecDepth 16000
set_option maxHeartbeats 0

def sym0 : Symmetry 6 3 :=
  involution 0xd7d6d5d4d3d2d1d0cfcecdcccbcac9c8c7c6c5c4c3c2c1c0bfbebdbcbbbab9b8b7b6b5b4b3b2b1b0afaeadacabaaa9a8a7a6a5a4a3a2a1a09f9e9d9c9b9a999897969594939291908f8e8d8c8b8a898887868584838281807f7e7d7c7b7a797877767574737271706f6e6d6c6b6a696867666564636261605f5e5d5c5b5a595857565554535251504f4e4d4c4b4a494847464544434241403f3e3d3c3b3a393837363534333231302f2e2d2c2b2a292827262524232221201f1e1d1c1b1a191817161514131211100f0e0d0c0b0a09080706050403020100 (by decide +kernel) (by decide +kernel)

def swapXY : Symmetry 6 3 :=
  involution 0xd7d6d5d4d3d2b3b2b1b0afae8f8e8d8c8b8a6b6a69686766474645444342232221201f1ed1d0cfcecdccadacabaaa9a889888786858465646362616041403f3e3d3c1d1c1b1a1918cbcac9c8c7c6a7a6a5a4a3a2838281807f7e5f5e5d5c5b5a3b3a39383736171615141312c5c4c3c2c1c0a1a09f9e9d9c7d7c7b7a797859585756555435343332313011100f0e0d0cbfbebdbcbbba9b9a99989796777675747372535251504f4e2f2e2d2c2b2a0b0a09080706b9b8b7b6b5b495949392919071706f6e6d6c4d4c4b4a4948292827262524050403020100 (by decide +kernel) (by decide +kernel)

def swapYZ : Symmetry 6 3 :=
  involution 0xd7d1cbc5bfb9d6d0cac4beb8d5cfc9c3bdb7d4cec8c2bcb6d3cdc7c1bbb5d2ccc6c0bab4b3ada7a19b95b2aca6a09a94b1aba59f9993b0aaa49e9892afa9a39d9791aea8a29c96908f89837d77718e88827c76708d87817b756f8c86807a746e8b857f79736d8a847e78726c6b655f59534d6a645e58524c69635d57514b68625c56504a67615b554f4966605a544e4847413b352f2946403a342e28453f39332d27443e38322c26433d37312b25423c36302a24231d17110b05221c16100a04211b150f0903201a140e08021f19130d07011e18120c0600 (by decide +kernel) (by decide +kernel)

def flipX : Symmetry 6 3 :=
  involution 0x232221201f1e1d1c1b1a191817161514131211100f0e0d0c0b0a0908070605040302010047464544434241403f3e3d3c3b3a393837363534333231302f2e2d2c2b2a2928272625246b6a696867666564636261605f5e5d5c5b5a595857565554535251504f4e4d4c4b4a49488f8e8d8c8b8a898887868584838281807f7e7d7c7b7a797877767574737271706f6e6d6cb3b2b1b0afaeadacabaaa9a8a7a6a5a4a3a2a1a09f9e9d9c9b9a99989796959493929190d7d6d5d4d3d2d1d0cfcecdcccbcac9c8c7c6c5c4c3c2c1c0bfbebdbcbbbab9b8b7b6b5b4 (by decide +kernel) (by decide +kernel)

def swapReversal01 : Symmetry 6 3 :=
  involution 0xacadabaaa8a9b2b3b1b0aeafa6a7a5a4a2a3a0a19f9e9c9d9495939290919a9b99989697d0d1cfcecccdd6d7d5d4d2d3cacbc9c8c6c7c4c5c3c2c0c1b8b9b7b6b4b5bebfbdbcbabb8889878684858e8f8d8c8a8b828381807e7f7c7d7b7a787970716f6e6c6d7677757472736465636260616a6b696866675e5f5d5c5a5b5859575654554c4d4b4a4849525351504e4f1c1d1b1a1819222321201e1f16171514121310110f0e0c0d0405030200010a0b0908060740413f3e3c3d4647454442433a3b393836373435333230312829272624252e2f2d2c2a2b (by decide +kernel) (by decide +kernel)

def swapReversal12 : Symmetry 6 3 :=
  involution 0xd7d5d6d3d4d2cbc9cac7c8c6d1cfd0cdceccbfbdbebbbcbac5c3c4c1c2c0b9b7b8b5b6b48f8d8e8b8c8a8381827f807e8987888586847775767374727d7b7c797a78716f706d6e6cb3b1b2afb0aea7a5a6a3a4a2adabaca9aaa89b999a979896a19fa09d9e9c9593949192904745464344423b393a373836413f403d3e3c2f2d2e2b2c2a3533343132302927282526246b696a6768665f5d5e5b5c5a6563646162605351524f504e5957585556544d4b4c494a482321221f201e1715161314121d1b1c191a180b090a070806110f100d0e0c050304010200 (by decide +kernel) (by decide +kernel)

def sym1 : Symmetry 6 3 := swapXY.compose sym0
def sym2 : Symmetry 6 3 := swapYZ.compose sym0
def sym3 : Symmetry 6 3 := flipX.compose sym0
def sym4 : Symmetry 6 3 := swapReversal01.compose sym0
def sym5 : Symmetry 6 3 := swapReversal12.compose sym0
def sym6 : Symmetry 6 3 := swapYZ.compose sym1
def sym7 : Symmetry 6 3 := flipX.compose sym1
def sym8 : Symmetry 6 3 := swapReversal01.compose sym1
def sym9 : Symmetry 6 3 := swapReversal12.compose sym1
def sym10 : Symmetry 6 3 := swapXY.compose sym2
def sym11 : Symmetry 6 3 := flipX.compose sym2
def sym12 : Symmetry 6 3 := swapReversal01.compose sym2
def sym13 : Symmetry 6 3 := swapReversal12.compose sym2
def sym14 : Symmetry 6 3 := swapXY.compose sym3
def sym15 : Symmetry 6 3 := swapReversal01.compose sym3
def sym16 : Symmetry 6 3 := swapReversal12.compose sym3
def sym17 : Symmetry 6 3 := swapReversal12.compose sym4
def sym18 : Symmetry 6 3 := swapReversal01.compose sym5
def sym19 : Symmetry 6 3 := swapXY.compose sym6
def sym20 : Symmetry 6 3 := flipX.compose sym6
def sym21 : Symmetry 6 3 := swapReversal01.compose sym6
def sym22 : Symmetry 6 3 := swapReversal12.compose sym6
def sym23 : Symmetry 6 3 := swapXY.compose sym7
def sym24 : Symmetry 6 3 := swapReversal01.compose sym7
def sym25 : Symmetry 6 3 := swapReversal12.compose sym7
def sym26 : Symmetry 6 3 := swapReversal12.compose sym8
def sym27 : Symmetry 6 3 := swapReversal01.compose sym9
def sym28 : Symmetry 6 3 := flipX.compose sym10
def sym29 : Symmetry 6 3 := swapReversal01.compose sym10
def sym30 : Symmetry 6 3 := swapReversal12.compose sym10
def sym31 : Symmetry 6 3 := swapXY.compose sym11
def sym32 : Symmetry 6 3 := swapReversal01.compose sym11
def sym33 : Symmetry 6 3 := swapReversal12.compose sym11
def sym34 : Symmetry 6 3 := swapReversal12.compose sym12
def sym35 : Symmetry 6 3 := swapReversal01.compose sym13
def sym36 : Symmetry 6 3 := swapYZ.compose sym14
def sym37 : Symmetry 6 3 := flipX.compose sym14
def sym38 : Symmetry 6 3 := swapReversal01.compose sym14
def sym39 : Symmetry 6 3 := swapReversal12.compose sym14
def sym40 : Symmetry 6 3 := swapReversal12.compose sym15
def sym41 : Symmetry 6 3 := swapReversal01.compose sym16
def sym42 : Symmetry 6 3 := swapReversal01.compose sym17
def sym43 : Symmetry 6 3 := flipX.compose sym19
def sym44 : Symmetry 6 3 := swapReversal01.compose sym19
def sym45 : Symmetry 6 3 := swapReversal12.compose sym19
def sym46 : Symmetry 6 3 := swapXY.compose sym20
def sym47 : Symmetry 6 3 := swapReversal01.compose sym20
def sym48 : Symmetry 6 3 := swapReversal12.compose sym20
def sym49 : Symmetry 6 3 := swapReversal12.compose sym21
def sym50 : Symmetry 6 3 := swapReversal01.compose sym22
def sym51 : Symmetry 6 3 := swapYZ.compose sym23
def sym52 : Symmetry 6 3 := flipX.compose sym23
def sym53 : Symmetry 6 3 := swapReversal01.compose sym23
def sym54 : Symmetry 6 3 := swapReversal12.compose sym23
def sym55 : Symmetry 6 3 := swapReversal12.compose sym24
def sym56 : Symmetry 6 3 := swapReversal01.compose sym25
def sym57 : Symmetry 6 3 := swapReversal01.compose sym26
def sym58 : Symmetry 6 3 := swapXY.compose sym28
def sym59 : Symmetry 6 3 := swapReversal01.compose sym28
def sym60 : Symmetry 6 3 := swapReversal12.compose sym28
def sym61 : Symmetry 6 3 := swapReversal12.compose sym29
def sym62 : Symmetry 6 3 := swapReversal01.compose sym30
def sym63 : Symmetry 6 3 := swapYZ.compose sym31
def sym64 : Symmetry 6 3 := flipX.compose sym31
def sym65 : Symmetry 6 3 := swapReversal01.compose sym31
def sym66 : Symmetry 6 3 := swapReversal12.compose sym31
def sym67 : Symmetry 6 3 := swapReversal12.compose sym32
def sym68 : Symmetry 6 3 := swapReversal01.compose sym33
def sym69 : Symmetry 6 3 := swapReversal01.compose sym34
def sym70 : Symmetry 6 3 := flipX.compose sym36
def sym71 : Symmetry 6 3 := swapReversal01.compose sym36
def sym72 : Symmetry 6 3 := swapReversal12.compose sym36
def sym73 : Symmetry 6 3 := swapReversal01.compose sym37
def sym74 : Symmetry 6 3 := swapReversal12.compose sym37
def sym75 : Symmetry 6 3 := swapReversal12.compose sym38
def sym76 : Symmetry 6 3 := swapReversal01.compose sym39
def sym77 : Symmetry 6 3 := swapReversal01.compose sym40
def sym78 : Symmetry 6 3 := swapXY.compose sym43
def sym79 : Symmetry 6 3 := swapReversal01.compose sym43
def sym80 : Symmetry 6 3 := swapReversal12.compose sym43
def sym81 : Symmetry 6 3 := swapReversal12.compose sym44
def sym82 : Symmetry 6 3 := swapReversal01.compose sym45
def sym83 : Symmetry 6 3 := swapYZ.compose sym46
def sym84 : Symmetry 6 3 := flipX.compose sym46
def sym85 : Symmetry 6 3 := swapReversal01.compose sym46
def sym86 : Symmetry 6 3 := swapReversal12.compose sym46
def sym87 : Symmetry 6 3 := swapReversal12.compose sym47
def sym88 : Symmetry 6 3 := swapReversal01.compose sym48
def sym89 : Symmetry 6 3 := swapReversal01.compose sym49
def sym90 : Symmetry 6 3 := flipX.compose sym51
def sym91 : Symmetry 6 3 := swapReversal01.compose sym51
def sym92 : Symmetry 6 3 := swapReversal12.compose sym51
def sym93 : Symmetry 6 3 := swapReversal01.compose sym52
def sym94 : Symmetry 6 3 := swapReversal12.compose sym52
def sym95 : Symmetry 6 3 := swapReversal12.compose sym53
def sym96 : Symmetry 6 3 := swapReversal01.compose sym54
def sym97 : Symmetry 6 3 := swapReversal01.compose sym55
def sym98 : Symmetry 6 3 := swapYZ.compose sym58
def sym99 : Symmetry 6 3 := flipX.compose sym58
def sym100 : Symmetry 6 3 := swapReversal01.compose sym58
def sym101 : Symmetry 6 3 := swapReversal12.compose sym58
def sym102 : Symmetry 6 3 := swapReversal12.compose sym59
def sym103 : Symmetry 6 3 := swapReversal01.compose sym60
def sym104 : Symmetry 6 3 := swapReversal01.compose sym61
def sym105 : Symmetry 6 3 := flipX.compose sym63
def sym106 : Symmetry 6 3 := swapReversal01.compose sym63
def sym107 : Symmetry 6 3 := swapReversal12.compose sym63
def sym108 : Symmetry 6 3 := swapReversal01.compose sym64
def sym109 : Symmetry 6 3 := swapReversal12.compose sym64
def sym110 : Symmetry 6 3 := swapReversal12.compose sym65
def sym111 : Symmetry 6 3 := swapReversal01.compose sym66
def sym112 : Symmetry 6 3 := swapReversal01.compose sym67
def sym113 : Symmetry 6 3 := swapXY.compose sym70
def sym114 : Symmetry 6 3 := swapReversal01.compose sym70
def sym115 : Symmetry 6 3 := swapReversal12.compose sym70
def sym116 : Symmetry 6 3 := swapReversal12.compose sym71
def sym117 : Symmetry 6 3 := swapReversal01.compose sym72
def sym118 : Symmetry 6 3 := swapReversal12.compose sym73
def sym119 : Symmetry 6 3 := swapReversal01.compose sym74
def sym120 : Symmetry 6 3 := swapReversal01.compose sym75
def sym121 : Symmetry 6 3 := swapYZ.compose sym78
def sym122 : Symmetry 6 3 := flipX.compose sym78
def sym123 : Symmetry 6 3 := swapReversal01.compose sym78
def sym124 : Symmetry 6 3 := swapReversal12.compose sym78
def sym125 : Symmetry 6 3 := swapReversal12.compose sym79
def sym126 : Symmetry 6 3 := swapReversal01.compose sym80
def sym127 : Symmetry 6 3 := swapReversal01.compose sym81
def sym128 : Symmetry 6 3 := flipX.compose sym83
def sym129 : Symmetry 6 3 := swapReversal01.compose sym83
def sym130 : Symmetry 6 3 := swapReversal12.compose sym83
def sym131 : Symmetry 6 3 := swapReversal01.compose sym84
def sym132 : Symmetry 6 3 := swapReversal12.compose sym84
def sym133 : Symmetry 6 3 := swapReversal12.compose sym85
def sym134 : Symmetry 6 3 := swapReversal01.compose sym86
def sym135 : Symmetry 6 3 := swapReversal01.compose sym87
def sym136 : Symmetry 6 3 := swapXY.compose sym90
def sym137 : Symmetry 6 3 := swapReversal01.compose sym90
def sym138 : Symmetry 6 3 := swapReversal12.compose sym90
def sym139 : Symmetry 6 3 := swapReversal12.compose sym91
def sym140 : Symmetry 6 3 := swapReversal01.compose sym92
def sym141 : Symmetry 6 3 := swapReversal12.compose sym93
def sym142 : Symmetry 6 3 := swapReversal01.compose sym94
def sym143 : Symmetry 6 3 := swapReversal01.compose sym95
def sym144 : Symmetry 6 3 := flipX.compose sym98
def sym145 : Symmetry 6 3 := swapReversal01.compose sym98
def sym146 : Symmetry 6 3 := swapReversal12.compose sym98
def sym147 : Symmetry 6 3 := swapReversal01.compose sym99
def sym148 : Symmetry 6 3 := swapReversal12.compose sym99
def sym149 : Symmetry 6 3 := swapReversal12.compose sym100
def sym150 : Symmetry 6 3 := swapReversal01.compose sym101
def sym151 : Symmetry 6 3 := swapReversal01.compose sym102
def sym152 : Symmetry 6 3 := swapXY.compose sym105
def sym153 : Symmetry 6 3 := swapReversal01.compose sym105
def sym154 : Symmetry 6 3 := swapReversal12.compose sym105
def sym155 : Symmetry 6 3 := swapReversal12.compose sym106
def sym156 : Symmetry 6 3 := swapReversal01.compose sym107
def sym157 : Symmetry 6 3 := swapReversal12.compose sym108
def sym158 : Symmetry 6 3 := swapReversal01.compose sym109
def sym159 : Symmetry 6 3 := swapReversal01.compose sym110
def sym160 : Symmetry 6 3 := flipX.compose sym113
def sym161 : Symmetry 6 3 := swapReversal01.compose sym113
def sym162 : Symmetry 6 3 := swapReversal12.compose sym113
def sym163 : Symmetry 6 3 := swapReversal12.compose sym114
def sym164 : Symmetry 6 3 := swapReversal01.compose sym115
def sym165 : Symmetry 6 3 := swapReversal01.compose sym116
def sym166 : Symmetry 6 3 := swapReversal01.compose sym118
def sym167 : Symmetry 6 3 := flipX.compose sym121
def sym168 : Symmetry 6 3 := swapReversal01.compose sym121
def sym169 : Symmetry 6 3 := swapReversal12.compose sym121
def sym170 : Symmetry 6 3 := swapReversal01.compose sym122
def sym171 : Symmetry 6 3 := swapReversal12.compose sym122
def sym172 : Symmetry 6 3 := swapReversal12.compose sym123
def sym173 : Symmetry 6 3 := swapReversal01.compose sym124
def sym174 : Symmetry 6 3 := swapReversal01.compose sym125
def sym175 : Symmetry 6 3 := swapXY.compose sym128
def sym176 : Symmetry 6 3 := swapReversal01.compose sym128
def sym177 : Symmetry 6 3 := swapReversal12.compose sym128
def sym178 : Symmetry 6 3 := swapReversal12.compose sym129
def sym179 : Symmetry 6 3 := swapReversal01.compose sym130
def sym180 : Symmetry 6 3 := swapReversal12.compose sym131
def sym181 : Symmetry 6 3 := swapReversal01.compose sym132
def sym182 : Symmetry 6 3 := swapReversal01.compose sym133
def sym183 : Symmetry 6 3 := flipX.compose sym136
def sym184 : Symmetry 6 3 := swapReversal01.compose sym136
def sym185 : Symmetry 6 3 := swapReversal12.compose sym136
def sym186 : Symmetry 6 3 := swapReversal12.compose sym137
def sym187 : Symmetry 6 3 := swapReversal01.compose sym138
def sym188 : Symmetry 6 3 := swapReversal01.compose sym139
def sym189 : Symmetry 6 3 := swapReversal01.compose sym141
def sym190 : Symmetry 6 3 := swapXY.compose sym144
def sym191 : Symmetry 6 3 := swapReversal01.compose sym144
def sym192 : Symmetry 6 3 := swapReversal12.compose sym144
def sym193 : Symmetry 6 3 := swapReversal12.compose sym145
def sym194 : Symmetry 6 3 := swapReversal01.compose sym146
def sym195 : Symmetry 6 3 := swapReversal12.compose sym147
def sym196 : Symmetry 6 3 := swapReversal01.compose sym148
def sym197 : Symmetry 6 3 := swapReversal01.compose sym149
def sym198 : Symmetry 6 3 := flipX.compose sym152
def sym199 : Symmetry 6 3 := swapReversal01.compose sym152
def sym200 : Symmetry 6 3 := swapReversal12.compose sym152
def sym201 : Symmetry 6 3 := swapReversal12.compose sym153
def sym202 : Symmetry 6 3 := swapReversal01.compose sym154
def sym203 : Symmetry 6 3 := swapReversal01.compose sym155
def sym204 : Symmetry 6 3 := swapReversal01.compose sym157
def sym205 : Symmetry 6 3 := swapReversal01.compose sym160
def sym206 : Symmetry 6 3 := swapReversal12.compose sym160
def sym207 : Symmetry 6 3 := swapReversal12.compose sym161
def sym208 : Symmetry 6 3 := swapReversal01.compose sym162
def sym209 : Symmetry 6 3 := swapReversal01.compose sym163
def sym210 : Symmetry 6 3 := swapXY.compose sym167
def sym211 : Symmetry 6 3 := swapReversal01.compose sym167
def sym212 : Symmetry 6 3 := swapReversal12.compose sym167
def sym213 : Symmetry 6 3 := swapReversal12.compose sym168
def sym214 : Symmetry 6 3 := swapReversal01.compose sym169
def sym215 : Symmetry 6 3 := swapReversal12.compose sym170
def sym216 : Symmetry 6 3 := swapReversal01.compose sym171
def sym217 : Symmetry 6 3 := swapReversal01.compose sym172
def sym218 : Symmetry 6 3 := flipX.compose sym175
def sym219 : Symmetry 6 3 := swapReversal01.compose sym175
def sym220 : Symmetry 6 3 := swapReversal12.compose sym175
def sym221 : Symmetry 6 3 := swapReversal12.compose sym176
def sym222 : Symmetry 6 3 := swapReversal01.compose sym177
def sym223 : Symmetry 6 3 := swapReversal01.compose sym178
def sym224 : Symmetry 6 3 := swapReversal01.compose sym180
def sym225 : Symmetry 6 3 := swapReversal01.compose sym183
def sym226 : Symmetry 6 3 := swapReversal12.compose sym183
def sym227 : Symmetry 6 3 := swapReversal12.compose sym184
def sym228 : Symmetry 6 3 := swapReversal01.compose sym185
def sym229 : Symmetry 6 3 := swapReversal01.compose sym186
def sym230 : Symmetry 6 3 := flipX.compose sym190
def sym231 : Symmetry 6 3 := swapReversal01.compose sym190
def sym232 : Symmetry 6 3 := swapReversal12.compose sym190
def sym233 : Symmetry 6 3 := swapReversal12.compose sym191
def sym234 : Symmetry 6 3 := swapReversal01.compose sym192
def sym235 : Symmetry 6 3 := swapReversal01.compose sym193
def sym236 : Symmetry 6 3 := swapReversal01.compose sym195
def sym237 : Symmetry 6 3 := swapReversal01.compose sym198
def sym238 : Symmetry 6 3 := swapReversal12.compose sym198
def sym239 : Symmetry 6 3 := swapReversal12.compose sym199
def sym240 : Symmetry 6 3 := swapReversal01.compose sym200
def sym241 : Symmetry 6 3 := swapReversal01.compose sym201
def sym242 : Symmetry 6 3 := swapReversal12.compose sym205
def sym243 : Symmetry 6 3 := swapReversal01.compose sym206
def sym244 : Symmetry 6 3 := swapReversal01.compose sym207
def sym245 : Symmetry 6 3 := flipX.compose sym210
def sym246 : Symmetry 6 3 := swapReversal01.compose sym210
def sym247 : Symmetry 6 3 := swapReversal12.compose sym210
def sym248 : Symmetry 6 3 := swapReversal12.compose sym211
def sym249 : Symmetry 6 3 := swapReversal01.compose sym212
def sym250 : Symmetry 6 3 := swapReversal01.compose sym213
def sym251 : Symmetry 6 3 := swapReversal01.compose sym215
def sym252 : Symmetry 6 3 := swapReversal01.compose sym218
def sym253 : Symmetry 6 3 := swapReversal12.compose sym218
def sym254 : Symmetry 6 3 := swapReversal12.compose sym219
def sym255 : Symmetry 6 3 := swapReversal01.compose sym220
def sym256 : Symmetry 6 3 := swapReversal01.compose sym221
def sym257 : Symmetry 6 3 := swapReversal12.compose sym225
def sym258 : Symmetry 6 3 := swapReversal01.compose sym226
def sym259 : Symmetry 6 3 := swapReversal01.compose sym227
def sym260 : Symmetry 6 3 := swapReversal01.compose sym230
def sym261 : Symmetry 6 3 := swapReversal12.compose sym230
def sym262 : Symmetry 6 3 := swapReversal12.compose sym231
def sym263 : Symmetry 6 3 := swapReversal01.compose sym232
def sym264 : Symmetry 6 3 := swapReversal01.compose sym233
def sym265 : Symmetry 6 3 := swapReversal12.compose sym237
def sym266 : Symmetry 6 3 := swapReversal01.compose sym238
def sym267 : Symmetry 6 3 := swapReversal01.compose sym239
def sym268 : Symmetry 6 3 := swapReversal01.compose sym242
def sym269 : Symmetry 6 3 := swapReversal01.compose sym245
def sym270 : Symmetry 6 3 := swapReversal12.compose sym245
def sym271 : Symmetry 6 3 := swapReversal12.compose sym246
def sym272 : Symmetry 6 3 := swapReversal01.compose sym247
def sym273 : Symmetry 6 3 := swapReversal01.compose sym248
def sym274 : Symmetry 6 3 := swapReversal12.compose sym252
def sym275 : Symmetry 6 3 := swapReversal01.compose sym253
def sym276 : Symmetry 6 3 := swapReversal01.compose sym254
def sym277 : Symmetry 6 3 := swapReversal01.compose sym257
def sym278 : Symmetry 6 3 := swapReversal12.compose sym260
def sym279 : Symmetry 6 3 := swapReversal01.compose sym261
def sym280 : Symmetry 6 3 := swapReversal01.compose sym262
def sym281 : Symmetry 6 3 := swapReversal01.compose sym265
def sym282 : Symmetry 6 3 := swapReversal12.compose sym269
def sym283 : Symmetry 6 3 := swapReversal01.compose sym270
def sym284 : Symmetry 6 3 := swapReversal01.compose sym271
def sym285 : Symmetry 6 3 := swapReversal01.compose sym274
def sym286 : Symmetry 6 3 := swapReversal01.compose sym278
def sym287 : Symmetry 6 3 := swapReversal01.compose sym282

end SixCube.Certificate
