import Init

-- These independent kernel reductions can be checked one at a time.
set_option Elab.async false

namespace FiveCube.SliceCapacity

/-- Forced-line attack. Positions are lists of the free-cell masks on Maker's
    surviving targets. One remaining cell wins on Maker's move. On a two-cell
    target, choosing either cell forces the other as Breaker's reply. -/
def low (v : Nat) : Nat := v &&& (33554432 - v)
def small (v : Nat) : Bool := (v &&& (v-1)) == 0

def forceWin : Nat → List Nat → Bool
  | 0, es => es.any small
  | k+1, es =>
    es.any small || es.any fun e =>
      let a := low e
      let b := e ^^^ a
      b != 0 && small b && [a,b].any fun x =>
        let y := e ^^^ x
        forceWin k (es.filterMap fun g =>
          if g &&& y == 0 then some (g ^^^ (g &&& x)) else none)

def sizes : Array Nat := #[0,1,1,2,1,2,2,3,1,2,2,3,2,3,3,4,
  1,2,2,3,2,3,3,4,2,3,3,4,3,4,4,5]

def targets (r c : Nat) : List Nat :=
  ((List.range r).map fun i => 31 <<< (5*i)) ++
  ((List.range c).map fun j => 1082401 <<< j)

/-- Rows are sorted within each of their two groups. Adjacent columns that
    belong to the same group and still have equal prefixes must acquire
    increasing prefixes. Inactive/inactive intersections are omitted. -/
def scan (r c limit : Nat) (ls : List Nat) : Nat → Nat → Nat → Nat → Nat → Bool
  | 0, _, _, _, m => forceWin 14 (ls.map (· &&& m))
  | d+1, prev, tie, used, m =>
    let row := 4-d
    let start := if row == r then 0 else prev
    let bound := if row < r then 32 else 1 <<< c
    ((List.range (bound-start)).all fun k =>
      let a := start+k
      let n := sizes[a]!
      let total := used + n
      if total + 2 * (r-(row+1)) >= limit || (row < r && n < 2) ||
          ((a >>> 1) &&& (31 ^^^ a) &&& tie != 0) then true
      else scan r c limit ls d a (tie &&& (31 ^^^ (a ^^^ (a >>> 1))))
        total (m ||| (a <<< (5*row))))

set_option maxRecDepth 16000
set_option maxHeartbeats 0
abbrev Prefix := Nat × Nat × Nat × Nat

def children (r row : Nat) (s : Prefix) : List Prefix :=
  let (prev,tie,used,m) := s
  let start := if row == r then 0 else prev
  let bound := if row < r then 32 else 1 <<< r
  (List.range (bound-start)).filterMap fun k =>
    let a := start+k
    let n := sizes[a]!
    let total := used+n
    if total+2*(r-(row+1)) >= 3*r || (row < r && n < 2) ||
        ((a >>> 1) &&& (31 ^^^ a) &&& tie != 0) then none
    else some (a,tie &&& (31 ^^^ (a ^^^ (a >>> 1))),total,m ||| (a <<< (5*row)))

def firstThree (r : Nat) : List Prefix :=
  let start : Prefix := (0,15 &&& (31 ^^^ (1 <<< (r-1))),0,0)
  ((children r 0 start).flatMap (children r 1)).flatMap (children r 2)

def finish (r : Nat) (s : Prefix) : Bool :=
  scan r r (3*r) (targets r r) 2 s.1 s.2.1 s.2.2.1 s.2.2.2


private theorem c1_0 : finish 1 (0,12,2,3) = true := by decide +kernel
private theorem c1_1 : finish 1 (0,10,2,6) = true := by decide +kernel

private def prefixList1 : List Prefix := [
  (0,12,2,3), (0,10,2,6)]
private theorem prefixes1 : firstThree 1 = prefixList1 := by decide +kernel
theorem cap1 : (firstThree 1).all (finish 1) = true := by
  rw [prefixes1]
  simp only [prefixList1, List.all_cons, List.all_nil, Bool.and_true,
    c1_0, c1_1]

private theorem c2_0 : finish 2 (0,13,4,99) = true := by decide +kernel
private theorem c2_1 : finish 2 (1,12,5,1123) = true := by decide +kernel
private theorem c2_2 : finish 2 (0,8,4,163) = true := by decide +kernel
private theorem c2_3 : finish 2 (1,8,5,1187) = true := by decide +kernel
private theorem c2_4 : finish 2 (2,8,5,2211) = true := by decide +kernel
private theorem c2_5 : finish 2 (0,9,5,227) = true := by decide +kernel
private theorem c2_6 : finish 2 (0,5,4,387) = true := by decide +kernel
private theorem c2_7 : finish 2 (1,4,5,1411) = true := by decide +kernel
private theorem c2_8 : finish 2 (0,4,5,419) = true := by decide +kernel
private theorem c2_9 : finish 2 (0,13,5,899) = true := by decide +kernel
private theorem c2_10 : finish 2 (0,8,4,165) = true := by decide +kernel
private theorem c2_11 : finish 2 (1,8,5,1189) = true := by decide +kernel
private theorem c2_12 : finish 2 (2,8,5,2213) = true := by decide +kernel
private theorem c2_13 : finish 2 (0,8,4,197) = true := by decide +kernel
private theorem c2_14 : finish 2 (1,8,5,1221) = true := by decide +kernel
private theorem c2_15 : finish 2 (2,8,5,2245) = true := by decide +kernel
private theorem c2_16 : finish 2 (0,8,5,229) = true := by decide +kernel
private theorem c2_17 : finish 2 (0,0,4,293) = true := by decide +kernel
private theorem c2_18 : finish 2 (1,0,5,1317) = true := by decide +kernel
private theorem c2_19 : finish 2 (2,0,5,2341) = true := by decide +kernel
private theorem c2_20 : finish 2 (0,0,4,325) = true := by decide +kernel
private theorem c2_21 : finish 2 (1,0,5,1349) = true := by decide +kernel
private theorem c2_22 : finish 2 (2,0,5,2373) = true := by decide +kernel
private theorem c2_23 : finish 2 (0,0,5,357) = true := by decide +kernel
private theorem c2_24 : finish 2 (0,0,4,389) = true := by decide +kernel
private theorem c2_25 : finish 2 (1,0,5,1413) = true := by decide +kernel
private theorem c2_26 : finish 2 (2,0,5,2437) = true := by decide +kernel
private theorem c2_27 : finish 2 (0,0,5,421) = true := by decide +kernel
private theorem c2_28 : finish 2 (0,0,5,453) = true := by decide +kernel
private theorem c2_29 : finish 2 (0,8,4,773) = true := by decide +kernel
private theorem c2_30 : finish 2 (1,8,5,1797) = true := by decide +kernel
private theorem c2_31 : finish 2 (2,8,5,2821) = true := by decide +kernel
private theorem c2_32 : finish 2 (0,8,5,805) = true := by decide +kernel
private theorem c2_33 : finish 2 (0,8,5,837) = true := by decide +kernel
private theorem c2_34 : finish 2 (0,8,5,901) = true := by decide +kernel
private theorem c2_35 : finish 2 (0,0,5,295) = true := by decide +kernel
private theorem c2_36 : finish 2 (0,1,5,391) = true := by decide +kernel
private theorem c2_37 : finish 2 (0,9,5,775) = true := by decide +kernel
private theorem c2_38 : finish 2 (0,5,4,396) = true := by decide +kernel
private theorem c2_39 : finish 2 (1,4,5,1420) = true := by decide +kernel
private theorem c2_40 : finish 2 (0,4,5,428) = true := by decide +kernel
private theorem c2_41 : finish 2 (0,4,4,556) = true := by decide +kernel
private theorem c2_42 : finish 2 (1,4,5,1580) = true := by decide +kernel
private theorem c2_43 : finish 2 (2,4,5,2604) = true := by decide +kernel
private theorem c2_44 : finish 2 (0,5,5,620) = true := by decide +kernel
private theorem c2_45 : finish 2 (0,1,4,652) = true := by decide +kernel
private theorem c2_46 : finish 2 (1,0,5,1676) = true := by decide +kernel
private theorem c2_47 : finish 2 (0,0,5,684) = true := by decide +kernel
private theorem c2_48 : finish 2 (0,5,5,908) = true := by decide +kernel
private theorem c2_49 : finish 2 (0,4,5,557) = true := by decide +kernel
private theorem c2_50 : finish 2 (0,4,5,589) = true := by decide +kernel
private theorem c2_51 : finish 2 (0,0,5,653) = true := by decide +kernel

private def prefixList2 : List Prefix := [
  (0,13,4,99), (1,12,5,1123), (0,8,4,163), (1,8,5,1187), (2,8,5,2211),
  (0,9,5,227), (0,5,4,387), (1,4,5,1411), (0,4,5,419), (0,13,5,899),
  (0,8,4,165), (1,8,5,1189), (2,8,5,2213), (0,8,4,197), (1,8,5,1221),
  (2,8,5,2245), (0,8,5,229), (0,0,4,293), (1,0,5,1317), (2,0,5,2341),
  (0,0,4,325), (1,0,5,1349), (2,0,5,2373), (0,0,5,357), (0,0,4,389),
  (1,0,5,1413), (2,0,5,2437), (0,0,5,421), (0,0,5,453), (0,8,4,773),
  (1,8,5,1797), (2,8,5,2821), (0,8,5,805), (0,8,5,837), (0,8,5,901),
  (0,0,5,295), (0,1,5,391), (0,9,5,775), (0,5,4,396), (1,4,5,1420),
  (0,4,5,428), (0,4,4,556), (1,4,5,1580), (2,4,5,2604), (0,5,5,620),
  (0,1,4,652), (1,0,5,1676), (0,0,5,684), (0,5,5,908), (0,4,5,557),
  (0,4,5,589), (0,0,5,653)]
private theorem prefixes2 : firstThree 2 = prefixList2 := by decide +kernel
theorem cap2 : (firstThree 2).all (finish 2) = true := by
  rw [prefixes2]
  simp only [prefixList2, List.all_cons, List.all_nil, Bool.and_true,
    c2_0, c2_1, c2_2, c2_3, c2_4, c2_5, c2_6, c2_7, c2_8, c2_9, c2_10, c2_11,
    c2_12, c2_13, c2_14, c2_15, c2_16, c2_17, c2_18, c2_19, c2_20, c2_21, c2_22, c2_23,
    c2_24, c2_25, c2_26, c2_27, c2_28, c2_29, c2_30, c2_31, c2_32, c2_33, c2_34, c2_35,
    c2_36, c2_37, c2_38, c2_39, c2_40, c2_41, c2_42, c2_43, c2_44, c2_45, c2_46, c2_47,
    c2_48, c2_49, c2_50, c2_51]

private theorem c3_0 : finish 3 (3,9,6,3171) = true := by decide +kernel
private theorem c3_1 : finish 3 (5,8,6,5219) = true := by decide +kernel
private theorem c3_2 : finish 3 (7,9,7,7267) = true := by decide +kernel
private theorem c3_3 : finish 3 (9,0,6,9315) = true := by decide +kernel
private theorem c3_4 : finish 3 (11,1,7,11363) = true := by decide +kernel
private theorem c3_5 : finish 3 (12,1,6,12387) = true := by decide +kernel
private theorem c3_6 : finish 3 (13,0,7,13411) = true := by decide +kernel
private theorem c3_7 : finish 3 (15,1,8,15459) = true := by decide +kernel
private theorem c3_8 : finish 3 (24,9,6,24675) = true := by decide +kernel
private theorem c3_9 : finish 3 (25,8,7,25699) = true := by decide +kernel
private theorem c3_10 : finish 3 (27,9,8,27747) = true := by decide +kernel
private theorem c3_11 : finish 3 (28,9,7,28771) = true := by decide +kernel
private theorem c3_12 : finish 3 (29,8,8,29795) = true := by decide +kernel
private theorem c3_13 : finish 3 (5,8,6,5283) = true := by decide +kernel
private theorem c3_14 : finish 3 (6,8,6,6307) = true := by decide +kernel
private theorem c3_15 : finish 3 (7,8,7,7331) = true := by decide +kernel
private theorem c3_16 : finish 3 (9,0,6,9379) = true := by decide +kernel
private theorem c3_17 : finish 3 (10,0,6,10403) = true := by decide +kernel
private theorem c3_18 : finish 3 (11,0,7,11427) = true := by decide +kernel
private theorem c3_19 : finish 3 (12,0,6,12451) = true := by decide +kernel
private theorem c3_20 : finish 3 (13,0,7,13475) = true := by decide +kernel
private theorem c3_21 : finish 3 (14,0,7,14499) = true := by decide +kernel
private theorem c3_22 : finish 3 (15,0,8,15523) = true := by decide +kernel
private theorem c3_23 : finish 3 (24,8,6,24739) = true := by decide +kernel
private theorem c3_24 : finish 3 (25,8,7,25763) = true := by decide +kernel
private theorem c3_25 : finish 3 (26,8,7,26787) = true := by decide +kernel
private theorem c3_26 : finish 3 (27,8,8,27811) = true := by decide +kernel
private theorem c3_27 : finish 3 (28,8,7,28835) = true := by decide +kernel
private theorem c3_28 : finish 3 (29,8,8,29859) = true := by decide +kernel
private theorem c3_29 : finish 3 (30,8,8,30883) = true := by decide +kernel
private theorem c3_30 : finish 3 (7,9,8,7395) = true := by decide +kernel
private theorem c3_31 : finish 3 (9,0,7,9443) = true := by decide +kernel
private theorem c3_32 : finish 3 (11,1,8,11491) = true := by decide +kernel
private theorem c3_33 : finish 3 (12,1,7,12515) = true := by decide +kernel
private theorem c3_34 : finish 3 (13,0,8,13539) = true := by decide +kernel
private theorem c3_35 : finish 3 (24,9,7,24803) = true := by decide +kernel
private theorem c3_36 : finish 3 (25,8,8,25827) = true := by decide +kernel
private theorem c3_37 : finish 3 (28,9,8,28899) = true := by decide +kernel
private theorem c3_38 : finish 3 (9,0,6,9507) = true := by decide +kernel
private theorem c3_39 : finish 3 (10,0,6,10531) = true := by decide +kernel
private theorem c3_40 : finish 3 (11,0,7,11555) = true := by decide +kernel
private theorem c3_41 : finish 3 (12,0,6,12579) = true := by decide +kernel
private theorem c3_42 : finish 3 (13,0,7,13603) = true := by decide +kernel
private theorem c3_43 : finish 3 (14,0,7,14627) = true := by decide +kernel
private theorem c3_44 : finish 3 (15,0,8,15651) = true := by decide +kernel
private theorem c3_45 : finish 3 (17,0,6,17699) = true := by decide +kernel
private theorem c3_46 : finish 3 (18,0,6,18723) = true := by decide +kernel
private theorem c3_47 : finish 3 (19,0,7,19747) = true := by decide +kernel
private theorem c3_48 : finish 3 (20,0,6,20771) = true := by decide +kernel
private theorem c3_49 : finish 3 (21,0,7,21795) = true := by decide +kernel
private theorem c3_50 : finish 3 (22,0,7,22819) = true := by decide +kernel
private theorem c3_51 : finish 3 (23,0,8,23843) = true := by decide +kernel
private theorem c3_52 : finish 3 (24,0,6,24867) = true := by decide +kernel
private theorem c3_53 : finish 3 (25,0,7,25891) = true := by decide +kernel
private theorem c3_54 : finish 3 (26,0,7,26915) = true := by decide +kernel
private theorem c3_55 : finish 3 (27,0,8,27939) = true := by decide +kernel
private theorem c3_56 : finish 3 (28,0,7,28963) = true := by decide +kernel
private theorem c3_57 : finish 3 (29,0,8,29987) = true := by decide +kernel
private theorem c3_58 : finish 3 (30,0,8,31011) = true := by decide +kernel
private theorem c3_59 : finish 3 (11,1,8,11619) = true := by decide +kernel
private theorem c3_60 : finish 3 (12,1,7,12643) = true := by decide +kernel
private theorem c3_61 : finish 3 (13,0,8,13667) = true := by decide +kernel
private theorem c3_62 : finish 3 (17,0,7,17763) = true := by decide +kernel
private theorem c3_63 : finish 3 (19,1,8,19811) = true := by decide +kernel
private theorem c3_64 : finish 3 (20,1,7,20835) = true := by decide +kernel
private theorem c3_65 : finish 3 (21,0,8,21859) = true := by decide +kernel
private theorem c3_66 : finish 3 (24,1,7,24931) = true := by decide +kernel
private theorem c3_67 : finish 3 (25,0,8,25955) = true := by decide +kernel
private theorem c3_68 : finish 3 (28,1,8,29027) = true := by decide +kernel
private theorem c3_69 : finish 3 (12,1,6,12675) = true := by decide +kernel
private theorem c3_70 : finish 3 (13,0,7,13699) = true := by decide +kernel
private theorem c3_71 : finish 3 (15,1,8,15747) = true := by decide +kernel
private theorem c3_72 : finish 3 (17,0,6,17795) = true := by decide +kernel
private theorem c3_73 : finish 3 (19,1,7,19843) = true := by decide +kernel
private theorem c3_74 : finish 3 (20,1,6,20867) = true := by decide +kernel
private theorem c3_75 : finish 3 (21,0,7,21891) = true := by decide +kernel
private theorem c3_76 : finish 3 (23,1,8,23939) = true := by decide +kernel
private theorem c3_77 : finish 3 (24,1,6,24963) = true := by decide +kernel
private theorem c3_78 : finish 3 (25,0,7,25987) = true := by decide +kernel
private theorem c3_79 : finish 3 (27,1,8,28035) = true := by decide +kernel
private theorem c3_80 : finish 3 (28,1,7,29059) = true := by decide +kernel
private theorem c3_81 : finish 3 (29,0,8,30083) = true := by decide +kernel
private theorem c3_82 : finish 3 (13,0,8,13731) = true := by decide +kernel
private theorem c3_83 : finish 3 (14,0,8,14755) = true := by decide +kernel
private theorem c3_84 : finish 3 (17,0,7,17827) = true := by decide +kernel
private theorem c3_85 : finish 3 (18,0,7,18851) = true := by decide +kernel
private theorem c3_86 : finish 3 (19,0,8,19875) = true := by decide +kernel
private theorem c3_87 : finish 3 (20,0,7,20899) = true := by decide +kernel
private theorem c3_88 : finish 3 (21,0,8,21923) = true := by decide +kernel
private theorem c3_89 : finish 3 (22,0,8,22947) = true := by decide +kernel
private theorem c3_90 : finish 3 (24,0,7,24995) = true := by decide +kernel
private theorem c3_91 : finish 3 (25,0,8,26019) = true := by decide +kernel
private theorem c3_92 : finish 3 (26,0,8,27043) = true := by decide +kernel
private theorem c3_93 : finish 3 (28,0,8,29091) = true := by decide +kernel
private theorem c3_94 : finish 3 (17,0,8,17891) = true := by decide +kernel
private theorem c3_95 : finish 3 (20,1,8,20963) = true := by decide +kernel
private theorem c3_96 : finish 3 (24,1,8,25059) = true := by decide +kernel
private theorem c3_97 : finish 3 (24,9,6,25347) = true := by decide +kernel
private theorem c3_98 : finish 3 (25,8,7,26371) = true := by decide +kernel
private theorem c3_99 : finish 3 (27,9,8,28419) = true := by decide +kernel
private theorem c3_100 : finish 3 (28,9,7,29443) = true := by decide +kernel
private theorem c3_101 : finish 3 (29,8,8,30467) = true := by decide +kernel
private theorem c3_102 : finish 3 (25,8,8,26403) = true := by decide +kernel
private theorem c3_103 : finish 3 (26,8,8,27427) = true := by decide +kernel
private theorem c3_104 : finish 3 (28,8,8,29475) = true := by decide +kernel
private theorem c3_105 : finish 3 (28,9,8,29571) = true := by decide +kernel
private theorem c3_106 : finish 3 (9,2,8,9447) = true := by decide +kernel
private theorem c3_107 : finish 3 (24,11,8,24807) = true := by decide +kernel
private theorem c3_108 : finish 3 (9,2,7,9511) = true := by decide +kernel
private theorem c3_109 : finish 3 (10,0,7,10535) = true := by decide +kernel
private theorem c3_110 : finish 3 (11,0,8,11559) = true := by decide +kernel
private theorem c3_111 : finish 3 (14,2,8,14631) = true := by decide +kernel
private theorem c3_112 : finish 3 (17,2,7,17703) = true := by decide +kernel
private theorem c3_113 : finish 3 (18,0,7,18727) = true := by decide +kernel
private theorem c3_114 : finish 3 (19,0,8,19751) = true := by decide +kernel
private theorem c3_115 : finish 3 (22,2,8,22823) = true := by decide +kernel
private theorem c3_116 : finish 3 (24,2,7,24871) = true := by decide +kernel
private theorem c3_117 : finish 3 (25,2,8,25895) = true := by decide +kernel
private theorem c3_118 : finish 3 (26,0,8,26919) = true := by decide +kernel
private theorem c3_119 : finish 3 (12,1,8,12647) = true := by decide +kernel
private theorem c3_120 : finish 3 (17,0,8,17767) = true := by decide +kernel
private theorem c3_121 : finish 3 (20,1,8,20839) = true := by decide +kernel
private theorem c3_122 : finish 3 (24,1,8,24935) = true := by decide +kernel
private theorem c3_123 : finish 3 (24,11,7,25351) = true := by decide +kernel
private theorem c3_124 : finish 3 (25,10,8,26375) = true := by decide +kernel
private theorem c3_125 : finish 3 (9,2,6,9513) = true := by decide +kernel
private theorem c3_126 : finish 3 (10,0,6,10537) = true := by decide +kernel
private theorem c3_127 : finish 3 (11,0,7,11561) = true := by decide +kernel
private theorem c3_128 : finish 3 (14,2,7,14633) = true := by decide +kernel
private theorem c3_129 : finish 3 (15,2,8,15657) = true := by decide +kernel
private theorem c3_130 : finish 3 (17,2,6,17705) = true := by decide +kernel
private theorem c3_131 : finish 3 (18,0,6,18729) = true := by decide +kernel
private theorem c3_132 : finish 3 (19,0,7,19753) = true := by decide +kernel
private theorem c3_133 : finish 3 (22,2,7,22825) = true := by decide +kernel
private theorem c3_134 : finish 3 (23,2,8,23849) = true := by decide +kernel
private theorem c3_135 : finish 3 (24,2,6,24873) = true := by decide +kernel
private theorem c3_136 : finish 3 (25,2,7,25897) = true := by decide +kernel
private theorem c3_137 : finish 3 (26,0,7,26921) = true := by decide +kernel
private theorem c3_138 : finish 3 (27,0,8,27945) = true := by decide +kernel
private theorem c3_139 : finish 3 (30,2,8,31017) = true := by decide +kernel
private theorem c3_140 : finish 3 (10,0,6,10569) = true := by decide +kernel
private theorem c3_141 : finish 3 (11,0,7,11593) = true := by decide +kernel
private theorem c3_142 : finish 3 (12,0,6,12617) = true := by decide +kernel
private theorem c3_143 : finish 3 (13,0,7,13641) = true := by decide +kernel
private theorem c3_144 : finish 3 (14,0,7,14665) = true := by decide +kernel
private theorem c3_145 : finish 3 (15,0,8,15689) = true := by decide +kernel
private theorem c3_146 : finish 3 (17,0,6,17737) = true := by decide +kernel
private theorem c3_147 : finish 3 (18,0,6,18761) = true := by decide +kernel
private theorem c3_148 : finish 3 (19,0,7,19785) = true := by decide +kernel
private theorem c3_149 : finish 3 (20,0,6,20809) = true := by decide +kernel
private theorem c3_150 : finish 3 (21,0,7,21833) = true := by decide +kernel
private theorem c3_151 : finish 3 (22,0,7,22857) = true := by decide +kernel
private theorem c3_152 : finish 3 (23,0,8,23881) = true := by decide +kernel
private theorem c3_153 : finish 3 (24,0,6,24905) = true := by decide +kernel
private theorem c3_154 : finish 3 (25,0,7,25929) = true := by decide +kernel
private theorem c3_155 : finish 3 (26,0,7,26953) = true := by decide +kernel
private theorem c3_156 : finish 3 (27,0,8,27977) = true := by decide +kernel
private theorem c3_157 : finish 3 (28,0,7,29001) = true := by decide +kernel
private theorem c3_158 : finish 3 (29,0,8,30025) = true := by decide +kernel
private theorem c3_159 : finish 3 (30,0,8,31049) = true := by decide +kernel
private theorem c3_160 : finish 3 (11,0,8,11625) = true := by decide +kernel
private theorem c3_161 : finish 3 (12,0,7,12649) = true := by decide +kernel
private theorem c3_162 : finish 3 (13,0,8,13673) = true := by decide +kernel
private theorem c3_163 : finish 3 (14,0,8,14697) = true := by decide +kernel
private theorem c3_164 : finish 3 (17,0,7,17769) = true := by decide +kernel
private theorem c3_165 : finish 3 (18,0,7,18793) = true := by decide +kernel
private theorem c3_166 : finish 3 (19,0,8,19817) = true := by decide +kernel
private theorem c3_167 : finish 3 (20,0,7,20841) = true := by decide +kernel
private theorem c3_168 : finish 3 (21,0,8,21865) = true := by decide +kernel
private theorem c3_169 : finish 3 (22,0,8,22889) = true := by decide +kernel
private theorem c3_170 : finish 3 (24,0,7,24937) = true := by decide +kernel
private theorem c3_171 : finish 3 (25,0,8,25961) = true := by decide +kernel
private theorem c3_172 : finish 3 (26,0,8,26985) = true := by decide +kernel
private theorem c3_173 : finish 3 (28,0,8,29033) = true := by decide +kernel
private theorem c3_174 : finish 3 (14,2,8,14793) = true := by decide +kernel
private theorem c3_175 : finish 3 (17,2,7,17865) = true := by decide +kernel
private theorem c3_176 : finish 3 (18,0,7,18889) = true := by decide +kernel
private theorem c3_177 : finish 3 (19,0,8,19913) = true := by decide +kernel
private theorem c3_178 : finish 3 (22,2,8,22985) = true := by decide +kernel
private theorem c3_179 : finish 3 (24,2,7,25033) = true := by decide +kernel
private theorem c3_180 : finish 3 (25,2,8,26057) = true := by decide +kernel
private theorem c3_181 : finish 3 (26,0,8,27081) = true := by decide +kernel
private theorem c3_182 : finish 3 (17,2,8,17897) = true := by decide +kernel
private theorem c3_183 : finish 3 (18,0,8,18921) = true := by decide +kernel
private theorem c3_184 : finish 3 (24,2,8,25065) = true := by decide +kernel
private theorem c3_185 : finish 3 (17,2,6,17961) = true := by decide +kernel
private theorem c3_186 : finish 3 (18,0,6,18985) = true := by decide +kernel
private theorem c3_187 : finish 3 (19,0,7,20009) = true := by decide +kernel
private theorem c3_188 : finish 3 (22,2,7,23081) = true := by decide +kernel
private theorem c3_189 : finish 3 (23,2,8,24105) = true := by decide +kernel
private theorem c3_190 : finish 3 (24,2,6,25129) = true := by decide +kernel
private theorem c3_191 : finish 3 (25,2,7,26153) = true := by decide +kernel
private theorem c3_192 : finish 3 (26,0,7,27177) = true := by decide +kernel
private theorem c3_193 : finish 3 (27,0,8,28201) = true := by decide +kernel
private theorem c3_194 : finish 3 (30,2,8,31273) = true := by decide +kernel
private theorem c3_195 : finish 3 (18,0,6,19017) = true := by decide +kernel
private theorem c3_196 : finish 3 (19,0,7,20041) = true := by decide +kernel
private theorem c3_197 : finish 3 (20,0,6,21065) = true := by decide +kernel
private theorem c3_198 : finish 3 (21,0,7,22089) = true := by decide +kernel
private theorem c3_199 : finish 3 (22,0,7,23113) = true := by decide +kernel
private theorem c3_200 : finish 3 (23,0,8,24137) = true := by decide +kernel
private theorem c3_201 : finish 3 (24,0,6,25161) = true := by decide +kernel
private theorem c3_202 : finish 3 (25,0,7,26185) = true := by decide +kernel
private theorem c3_203 : finish 3 (26,0,7,27209) = true := by decide +kernel
private theorem c3_204 : finish 3 (27,0,8,28233) = true := by decide +kernel
private theorem c3_205 : finish 3 (28,0,7,29257) = true := by decide +kernel
private theorem c3_206 : finish 3 (29,0,8,30281) = true := by decide +kernel
private theorem c3_207 : finish 3 (30,0,8,31305) = true := by decide +kernel
private theorem c3_208 : finish 3 (19,0,8,20073) = true := by decide +kernel
private theorem c3_209 : finish 3 (20,0,7,21097) = true := by decide +kernel
private theorem c3_210 : finish 3 (21,0,8,22121) = true := by decide +kernel
private theorem c3_211 : finish 3 (22,0,8,23145) = true := by decide +kernel
private theorem c3_212 : finish 3 (24,0,7,25193) = true := by decide +kernel
private theorem c3_213 : finish 3 (25,0,8,26217) = true := by decide +kernel
private theorem c3_214 : finish 3 (26,0,8,27241) = true := by decide +kernel
private theorem c3_215 : finish 3 (28,0,8,29289) = true := by decide +kernel
private theorem c3_216 : finish 3 (22,2,8,23241) = true := by decide +kernel
private theorem c3_217 : finish 3 (24,2,7,25289) = true := by decide +kernel
private theorem c3_218 : finish 3 (25,2,8,26313) = true := by decide +kernel
private theorem c3_219 : finish 3 (26,0,8,27337) = true := by decide +kernel
private theorem c3_220 : finish 3 (24,2,8,25321) = true := by decide +kernel
private theorem c3_221 : finish 3 (24,2,6,25353) = true := by decide +kernel
private theorem c3_222 : finish 3 (25,2,7,26377) = true := by decide +kernel
private theorem c3_223 : finish 3 (26,0,7,27401) = true := by decide +kernel
private theorem c3_224 : finish 3 (27,0,8,28425) = true := by decide +kernel
private theorem c3_225 : finish 3 (30,2,8,31497) = true := by decide +kernel
private theorem c3_226 : finish 3 (25,2,8,26409) = true := by decide +kernel
private theorem c3_227 : finish 3 (26,0,8,27433) = true := by decide +kernel
private theorem c3_228 : finish 3 (26,0,8,27465) = true := by decide +kernel
private theorem c3_229 : finish 3 (28,0,8,29513) = true := by decide +kernel
private theorem c3_230 : finish 3 (12,1,8,12651) = true := by decide +kernel
private theorem c3_231 : finish 3 (17,0,8,17771) = true := by decide +kernel
private theorem c3_232 : finish 3 (20,1,8,20843) = true := by decide +kernel
private theorem c3_233 : finish 3 (24,1,8,24939) = true := by decide +kernel
private theorem c3_234 : finish 3 (12,1,7,12683) = true := by decide +kernel
private theorem c3_235 : finish 3 (13,0,8,13707) = true := by decide +kernel
private theorem c3_236 : finish 3 (17,0,7,17803) = true := by decide +kernel
private theorem c3_237 : finish 3 (19,1,8,19851) = true := by decide +kernel
private theorem c3_238 : finish 3 (20,1,7,20875) = true := by decide +kernel
private theorem c3_239 : finish 3 (21,0,8,21899) = true := by decide +kernel
private theorem c3_240 : finish 3 (24,1,7,24971) = true := by decide +kernel
private theorem c3_241 : finish 3 (25,0,8,25995) = true := by decide +kernel
private theorem c3_242 : finish 3 (28,1,8,29067) = true := by decide +kernel
private theorem c3_243 : finish 3 (17,0,8,17835) = true := by decide +kernel
private theorem c3_244 : finish 3 (18,0,8,18859) = true := by decide +kernel
private theorem c3_245 : finish 3 (20,0,8,20907) = true := by decide +kernel
private theorem c3_246 : finish 3 (24,0,8,25003) = true := by decide +kernel
private theorem c3_247 : finish 3 (17,0,7,17963) = true := by decide +kernel
private theorem c3_248 : finish 3 (18,0,7,18987) = true := by decide +kernel
private theorem c3_249 : finish 3 (19,0,8,20011) = true := by decide +kernel
private theorem c3_250 : finish 3 (20,0,7,21035) = true := by decide +kernel
private theorem c3_251 : finish 3 (21,0,8,22059) = true := by decide +kernel
private theorem c3_252 : finish 3 (22,0,8,23083) = true := by decide +kernel
private theorem c3_253 : finish 3 (24,0,7,25131) = true := by decide +kernel
private theorem c3_254 : finish 3 (25,0,8,26155) = true := by decide +kernel
private theorem c3_255 : finish 3 (26,0,8,27179) = true := by decide +kernel
private theorem c3_256 : finish 3 (28,0,8,29227) = true := by decide +kernel
private theorem c3_257 : finish 3 (20,1,8,21099) = true := by decide +kernel
private theorem c3_258 : finish 3 (24,1,8,25195) = true := by decide +kernel
private theorem c3_259 : finish 3 (20,1,7,21131) = true := by decide +kernel
private theorem c3_260 : finish 3 (21,0,8,22155) = true := by decide +kernel
private theorem c3_261 : finish 3 (24,1,7,25227) = true := by decide +kernel
private theorem c3_262 : finish 3 (25,0,8,26251) = true := by decide +kernel
private theorem c3_263 : finish 3 (28,1,8,29323) = true := by decide +kernel
private theorem c3_264 : finish 3 (24,0,8,25259) = true := by decide +kernel
private theorem c3_265 : finish 3 (24,1,7,25355) = true := by decide +kernel
private theorem c3_266 : finish 3 (25,0,8,26379) = true := by decide +kernel
private theorem c3_267 : finish 3 (28,1,8,29451) = true := by decide +kernel
private theorem c3_268 : finish 3 (17,2,8,17967) = true := by decide +kernel
private theorem c3_269 : finish 3 (18,0,8,18991) = true := by decide +kernel
private theorem c3_270 : finish 3 (24,2,8,25135) = true := by decide +kernel
private theorem c3_271 : finish 3 (24,3,8,25359) = true := by decide +kernel
private theorem c3_272 : finish 3 (24,11,6,25368) = true := by decide +kernel
private theorem c3_273 : finish 3 (25,10,7,26392) = true := by decide +kernel
private theorem c3_274 : finish 3 (27,9,8,28440) = true := by decide +kernel
private theorem c3_275 : finish 3 (25,10,8,26424) = true := by decide +kernel
private theorem c3_276 : finish 3 (26,8,8,27448) = true := by decide +kernel

private def prefixList3 : List Prefix := [
  (3,9,6,3171), (5,8,6,5219), (7,9,7,7267), (9,0,6,9315), (11,1,7,11363),
  (12,1,6,12387), (13,0,7,13411), (15,1,8,15459), (24,9,6,24675), (25,8,7,25699),
  (27,9,8,27747), (28,9,7,28771), (29,8,8,29795), (5,8,6,5283), (6,8,6,6307),
  (7,8,7,7331), (9,0,6,9379), (10,0,6,10403), (11,0,7,11427), (12,0,6,12451),
  (13,0,7,13475), (14,0,7,14499), (15,0,8,15523), (24,8,6,24739), (25,8,7,25763),
  (26,8,7,26787), (27,8,8,27811), (28,8,7,28835), (29,8,8,29859), (30,8,8,30883),
  (7,9,8,7395), (9,0,7,9443), (11,1,8,11491), (12,1,7,12515), (13,0,8,13539),
  (24,9,7,24803), (25,8,8,25827), (28,9,8,28899), (9,0,6,9507), (10,0,6,10531),
  (11,0,7,11555), (12,0,6,12579), (13,0,7,13603), (14,0,7,14627), (15,0,8,15651),
  (17,0,6,17699), (18,0,6,18723), (19,0,7,19747), (20,0,6,20771), (21,0,7,21795),
  (22,0,7,22819), (23,0,8,23843), (24,0,6,24867), (25,0,7,25891), (26,0,7,26915),
  (27,0,8,27939), (28,0,7,28963), (29,0,8,29987), (30,0,8,31011), (11,1,8,11619),
  (12,1,7,12643), (13,0,8,13667), (17,0,7,17763), (19,1,8,19811), (20,1,7,20835),
  (21,0,8,21859), (24,1,7,24931), (25,0,8,25955), (28,1,8,29027), (12,1,6,12675),
  (13,0,7,13699), (15,1,8,15747), (17,0,6,17795), (19,1,7,19843), (20,1,6,20867),
  (21,0,7,21891), (23,1,8,23939), (24,1,6,24963), (25,0,7,25987), (27,1,8,28035),
  (28,1,7,29059), (29,0,8,30083), (13,0,8,13731), (14,0,8,14755), (17,0,7,17827),
  (18,0,7,18851), (19,0,8,19875), (20,0,7,20899), (21,0,8,21923), (22,0,8,22947),
  (24,0,7,24995), (25,0,8,26019), (26,0,8,27043), (28,0,8,29091), (17,0,8,17891),
  (20,1,8,20963), (24,1,8,25059), (24,9,6,25347), (25,8,7,26371), (27,9,8,28419),
  (28,9,7,29443), (29,8,8,30467), (25,8,8,26403), (26,8,8,27427), (28,8,8,29475),
  (28,9,8,29571), (9,2,8,9447), (24,11,8,24807), (9,2,7,9511), (10,0,7,10535),
  (11,0,8,11559), (14,2,8,14631), (17,2,7,17703), (18,0,7,18727), (19,0,8,19751),
  (22,2,8,22823), (24,2,7,24871), (25,2,8,25895), (26,0,8,26919), (12,1,8,12647),
  (17,0,8,17767), (20,1,8,20839), (24,1,8,24935), (24,11,7,25351), (25,10,8,26375),
  (9,2,6,9513), (10,0,6,10537), (11,0,7,11561), (14,2,7,14633), (15,2,8,15657),
  (17,2,6,17705), (18,0,6,18729), (19,0,7,19753), (22,2,7,22825), (23,2,8,23849),
  (24,2,6,24873), (25,2,7,25897), (26,0,7,26921), (27,0,8,27945), (30,2,8,31017),
  (10,0,6,10569), (11,0,7,11593), (12,0,6,12617), (13,0,7,13641), (14,0,7,14665),
  (15,0,8,15689), (17,0,6,17737), (18,0,6,18761), (19,0,7,19785), (20,0,6,20809),
  (21,0,7,21833), (22,0,7,22857), (23,0,8,23881), (24,0,6,24905), (25,0,7,25929),
  (26,0,7,26953), (27,0,8,27977), (28,0,7,29001), (29,0,8,30025), (30,0,8,31049),
  (11,0,8,11625), (12,0,7,12649), (13,0,8,13673), (14,0,8,14697), (17,0,7,17769),
  (18,0,7,18793), (19,0,8,19817), (20,0,7,20841), (21,0,8,21865), (22,0,8,22889),
  (24,0,7,24937), (25,0,8,25961), (26,0,8,26985), (28,0,8,29033), (14,2,8,14793),
  (17,2,7,17865), (18,0,7,18889), (19,0,8,19913), (22,2,8,22985), (24,2,7,25033),
  (25,2,8,26057), (26,0,8,27081), (17,2,8,17897), (18,0,8,18921), (24,2,8,25065),
  (17,2,6,17961), (18,0,6,18985), (19,0,7,20009), (22,2,7,23081), (23,2,8,24105),
  (24,2,6,25129), (25,2,7,26153), (26,0,7,27177), (27,0,8,28201), (30,2,8,31273),
  (18,0,6,19017), (19,0,7,20041), (20,0,6,21065), (21,0,7,22089), (22,0,7,23113),
  (23,0,8,24137), (24,0,6,25161), (25,0,7,26185), (26,0,7,27209), (27,0,8,28233),
  (28,0,7,29257), (29,0,8,30281), (30,0,8,31305), (19,0,8,20073), (20,0,7,21097),
  (21,0,8,22121), (22,0,8,23145), (24,0,7,25193), (25,0,8,26217), (26,0,8,27241),
  (28,0,8,29289), (22,2,8,23241), (24,2,7,25289), (25,2,8,26313), (26,0,8,27337),
  (24,2,8,25321), (24,2,6,25353), (25,2,7,26377), (26,0,7,27401), (27,0,8,28425),
  (30,2,8,31497), (25,2,8,26409), (26,0,8,27433), (26,0,8,27465), (28,0,8,29513),
  (12,1,8,12651), (17,0,8,17771), (20,1,8,20843), (24,1,8,24939), (12,1,7,12683),
  (13,0,8,13707), (17,0,7,17803), (19,1,8,19851), (20,1,7,20875), (21,0,8,21899),
  (24,1,7,24971), (25,0,8,25995), (28,1,8,29067), (17,0,8,17835), (18,0,8,18859),
  (20,0,8,20907), (24,0,8,25003), (17,0,7,17963), (18,0,7,18987), (19,0,8,20011),
  (20,0,7,21035), (21,0,8,22059), (22,0,8,23083), (24,0,7,25131), (25,0,8,26155),
  (26,0,8,27179), (28,0,8,29227), (20,1,8,21099), (24,1,8,25195), (20,1,7,21131),
  (21,0,8,22155), (24,1,7,25227), (25,0,8,26251), (28,1,8,29323), (24,0,8,25259),
  (24,1,7,25355), (25,0,8,26379), (28,1,8,29451), (17,2,8,17967), (18,0,8,18991),
  (24,2,8,25135), (24,3,8,25359), (24,11,6,25368), (25,10,7,26392), (27,9,8,28440),
  (25,10,8,26424), (26,8,8,27448)]
private theorem prefixes3 : firstThree 3 = prefixList3 := by decide +kernel
theorem cap3 : (firstThree 3).all (finish 3) = true := by
  rw [prefixes3]
  simp only [prefixList3, List.all_cons, List.all_nil, Bool.and_true,
    c3_0, c3_1, c3_2, c3_3, c3_4, c3_5, c3_6, c3_7, c3_8, c3_9, c3_10, c3_11,
    c3_12, c3_13, c3_14, c3_15, c3_16, c3_17, c3_18, c3_19, c3_20, c3_21, c3_22, c3_23,
    c3_24, c3_25, c3_26, c3_27, c3_28, c3_29, c3_30, c3_31, c3_32, c3_33, c3_34, c3_35,
    c3_36, c3_37, c3_38, c3_39, c3_40, c3_41, c3_42, c3_43, c3_44, c3_45, c3_46, c3_47,
    c3_48, c3_49, c3_50, c3_51, c3_52, c3_53, c3_54, c3_55, c3_56, c3_57, c3_58, c3_59,
    c3_60, c3_61, c3_62, c3_63, c3_64, c3_65, c3_66, c3_67, c3_68, c3_69, c3_70, c3_71,
    c3_72, c3_73, c3_74, c3_75, c3_76, c3_77, c3_78, c3_79, c3_80, c3_81, c3_82, c3_83,
    c3_84, c3_85, c3_86, c3_87, c3_88, c3_89, c3_90, c3_91, c3_92, c3_93, c3_94, c3_95,
    c3_96, c3_97, c3_98, c3_99, c3_100, c3_101, c3_102, c3_103, c3_104, c3_105, c3_106, c3_107,
    c3_108, c3_109, c3_110, c3_111, c3_112, c3_113, c3_114, c3_115, c3_116, c3_117, c3_118, c3_119,
    c3_120, c3_121, c3_122, c3_123, c3_124, c3_125, c3_126, c3_127, c3_128, c3_129, c3_130, c3_131,
    c3_132, c3_133, c3_134, c3_135, c3_136, c3_137, c3_138, c3_139, c3_140, c3_141, c3_142, c3_143,
    c3_144, c3_145, c3_146, c3_147, c3_148, c3_149, c3_150, c3_151, c3_152, c3_153, c3_154, c3_155,
    c3_156, c3_157, c3_158, c3_159, c3_160, c3_161, c3_162, c3_163, c3_164, c3_165, c3_166, c3_167,
    c3_168, c3_169, c3_170, c3_171, c3_172, c3_173, c3_174, c3_175, c3_176, c3_177, c3_178, c3_179,
    c3_180, c3_181, c3_182, c3_183, c3_184, c3_185, c3_186, c3_187, c3_188, c3_189, c3_190, c3_191,
    c3_192, c3_193, c3_194, c3_195, c3_196, c3_197, c3_198, c3_199, c3_200, c3_201, c3_202, c3_203,
    c3_204, c3_205, c3_206, c3_207, c3_208, c3_209, c3_210, c3_211, c3_212, c3_213, c3_214, c3_215,
    c3_216, c3_217, c3_218, c3_219, c3_220, c3_221, c3_222, c3_223, c3_224, c3_225, c3_226, c3_227,
    c3_228, c3_229, c3_230, c3_231, c3_232, c3_233, c3_234, c3_235, c3_236, c3_237, c3_238, c3_239,
    c3_240, c3_241, c3_242, c3_243, c3_244, c3_245, c3_246, c3_247, c3_248, c3_249, c3_250, c3_251,
    c3_252, c3_253, c3_254, c3_255, c3_256, c3_257, c3_258, c3_259, c3_260, c3_261, c3_262, c3_263,
    c3_264, c3_265, c3_266, c3_267, c3_268, c3_269, c3_270, c3_271, c3_272, c3_273, c3_274, c3_275,
    c3_276]

private theorem c4_0 : finish 4 (3,5,6,3171) = true := by decide +kernel
private theorem c4_1 : finish 4 (5,0,6,5219) = true := by decide +kernel
private theorem c4_2 : finish 4 (7,1,7,7267) = true := by decide +kernel
private theorem c4_3 : finish 4 (12,5,6,12387) = true := by decide +kernel
private theorem c4_4 : finish 4 (13,4,7,13411) = true := by decide +kernel
private theorem c4_5 : finish 4 (15,5,8,15459) = true := by decide +kernel
private theorem c4_6 : finish 4 (17,4,6,17507) = true := by decide +kernel
private theorem c4_7 : finish 4 (19,5,7,19555) = true := by decide +kernel
private theorem c4_8 : finish 4 (20,1,6,20579) = true := by decide +kernel
private theorem c4_9 : finish 4 (21,0,7,21603) = true := by decide +kernel
private theorem c4_10 : finish 4 (23,1,8,23651) = true := by decide +kernel
private theorem c4_11 : finish 4 (28,5,7,28771) = true := by decide +kernel
private theorem c4_12 : finish 4 (29,4,8,29795) = true := by decide +kernel
private theorem c4_13 : finish 4 (31,5,9,31843) = true := by decide +kernel
private theorem c4_14 : finish 4 (5,0,6,5283) = true := by decide +kernel
private theorem c4_15 : finish 4 (6,0,6,6307) = true := by decide +kernel
private theorem c4_16 : finish 4 (7,0,7,7331) = true := by decide +kernel
private theorem c4_17 : finish 4 (9,0,6,9379) = true := by decide +kernel
private theorem c4_18 : finish 4 (10,0,6,10403) = true := by decide +kernel
private theorem c4_19 : finish 4 (11,0,7,11427) = true := by decide +kernel
private theorem c4_20 : finish 4 (12,0,6,12451) = true := by decide +kernel
private theorem c4_21 : finish 4 (13,0,7,13475) = true := by decide +kernel
private theorem c4_22 : finish 4 (14,0,7,14499) = true := by decide +kernel
private theorem c4_23 : finish 4 (15,0,8,15523) = true := by decide +kernel
private theorem c4_24 : finish 4 (17,0,6,17571) = true := by decide +kernel
private theorem c4_25 : finish 4 (18,0,6,18595) = true := by decide +kernel
private theorem c4_26 : finish 4 (19,0,7,19619) = true := by decide +kernel
private theorem c4_27 : finish 4 (20,0,6,20643) = true := by decide +kernel
private theorem c4_28 : finish 4 (21,0,7,21667) = true := by decide +kernel
private theorem c4_29 : finish 4 (22,0,7,22691) = true := by decide +kernel
private theorem c4_30 : finish 4 (23,0,8,23715) = true := by decide +kernel
private theorem c4_31 : finish 4 (24,0,6,24739) = true := by decide +kernel
private theorem c4_32 : finish 4 (25,0,7,25763) = true := by decide +kernel
private theorem c4_33 : finish 4 (26,0,7,26787) = true := by decide +kernel
private theorem c4_34 : finish 4 (27,0,8,27811) = true := by decide +kernel
private theorem c4_35 : finish 4 (28,0,7,28835) = true := by decide +kernel
private theorem c4_36 : finish 4 (29,0,8,29859) = true := by decide +kernel
private theorem c4_37 : finish 4 (30,0,8,30883) = true := by decide +kernel
private theorem c4_38 : finish 4 (31,0,9,31907) = true := by decide +kernel
private theorem c4_39 : finish 4 (7,1,8,7395) = true := by decide +kernel
private theorem c4_40 : finish 4 (9,0,7,9443) = true := by decide +kernel
private theorem c4_41 : finish 4 (11,1,8,11491) = true := by decide +kernel
private theorem c4_42 : finish 4 (12,1,7,12515) = true := by decide +kernel
private theorem c4_43 : finish 4 (13,0,8,13539) = true := by decide +kernel
private theorem c4_44 : finish 4 (15,1,9,15587) = true := by decide +kernel
private theorem c4_45 : finish 4 (17,0,7,17635) = true := by decide +kernel
private theorem c4_46 : finish 4 (19,1,8,19683) = true := by decide +kernel
private theorem c4_47 : finish 4 (20,1,7,20707) = true := by decide +kernel
private theorem c4_48 : finish 4 (21,0,8,21731) = true := by decide +kernel
private theorem c4_49 : finish 4 (23,1,9,23779) = true := by decide +kernel
private theorem c4_50 : finish 4 (24,1,7,24803) = true := by decide +kernel
private theorem c4_51 : finish 4 (25,0,8,25827) = true := by decide +kernel
private theorem c4_52 : finish 4 (27,1,9,27875) = true := by decide +kernel
private theorem c4_53 : finish 4 (28,1,8,28899) = true := by decide +kernel
private theorem c4_54 : finish 4 (29,0,9,29923) = true := by decide +kernel
private theorem c4_55 : finish 4 (12,5,6,12675) = true := by decide +kernel
private theorem c4_56 : finish 4 (13,4,7,13699) = true := by decide +kernel
private theorem c4_57 : finish 4 (15,5,8,15747) = true := by decide +kernel
private theorem c4_58 : finish 4 (17,4,6,17795) = true := by decide +kernel
private theorem c4_59 : finish 4 (19,5,7,19843) = true := by decide +kernel
private theorem c4_60 : finish 4 (20,1,6,20867) = true := by decide +kernel
private theorem c4_61 : finish 4 (21,0,7,21891) = true := by decide +kernel
private theorem c4_62 : finish 4 (23,1,8,23939) = true := by decide +kernel
private theorem c4_63 : finish 4 (28,5,7,29059) = true := by decide +kernel
private theorem c4_64 : finish 4 (29,4,8,30083) = true := by decide +kernel
private theorem c4_65 : finish 4 (31,5,9,32131) = true := by decide +kernel
private theorem c4_66 : finish 4 (13,4,8,13731) = true := by decide +kernel
private theorem c4_67 : finish 4 (14,4,8,14755) = true := by decide +kernel
private theorem c4_68 : finish 4 (15,4,9,15779) = true := by decide +kernel
private theorem c4_69 : finish 4 (17,4,7,17827) = true := by decide +kernel
private theorem c4_70 : finish 4 (18,4,7,18851) = true := by decide +kernel
private theorem c4_71 : finish 4 (19,4,8,19875) = true := by decide +kernel
private theorem c4_72 : finish 4 (20,0,7,20899) = true := by decide +kernel
private theorem c4_73 : finish 4 (21,0,8,21923) = true := by decide +kernel
private theorem c4_74 : finish 4 (22,0,8,22947) = true := by decide +kernel
private theorem c4_75 : finish 4 (23,0,9,23971) = true := by decide +kernel
private theorem c4_76 : finish 4 (28,4,8,29091) = true := by decide +kernel
private theorem c4_77 : finish 4 (29,4,9,30115) = true := by decide +kernel
private theorem c4_78 : finish 4 (30,4,9,31139) = true := by decide +kernel
private theorem c4_79 : finish 4 (17,4,8,17891) = true := by decide +kernel
private theorem c4_80 : finish 4 (19,5,9,19939) = true := by decide +kernel
private theorem c4_81 : finish 4 (20,1,8,20963) = true := by decide +kernel
private theorem c4_82 : finish 4 (21,0,9,21987) = true := by decide +kernel
private theorem c4_83 : finish 4 (28,5,9,29155) = true := by decide +kernel
private theorem c4_84 : finish 4 (17,4,6,17955) = true := by decide +kernel
private theorem c4_85 : finish 4 (18,4,6,18979) = true := by decide +kernel
private theorem c4_86 : finish 4 (19,4,7,20003) = true := by decide +kernel
private theorem c4_87 : finish 4 (20,0,6,21027) = true := by decide +kernel
private theorem c4_88 : finish 4 (21,0,7,22051) = true := by decide +kernel
private theorem c4_89 : finish 4 (22,0,7,23075) = true := by decide +kernel
private theorem c4_90 : finish 4 (23,0,8,24099) = true := by decide +kernel
private theorem c4_91 : finish 4 (28,4,7,29219) = true := by decide +kernel
private theorem c4_92 : finish 4 (29,4,8,30243) = true := by decide +kernel
private theorem c4_93 : finish 4 (30,4,8,31267) = true := by decide +kernel
private theorem c4_94 : finish 4 (31,4,9,32291) = true := by decide +kernel
private theorem c4_95 : finish 4 (19,5,8,20067) = true := by decide +kernel
private theorem c4_96 : finish 4 (20,1,7,21091) = true := by decide +kernel
private theorem c4_97 : finish 4 (21,0,8,22115) = true := by decide +kernel
private theorem c4_98 : finish 4 (23,1,9,24163) = true := by decide +kernel
private theorem c4_99 : finish 4 (28,5,8,29283) = true := by decide +kernel
private theorem c4_100 : finish 4 (29,4,9,30307) = true := by decide +kernel
private theorem c4_101 : finish 4 (20,1,6,21123) = true := by decide +kernel
private theorem c4_102 : finish 4 (21,0,7,22147) = true := by decide +kernel
private theorem c4_103 : finish 4 (23,1,8,24195) = true := by decide +kernel
private theorem c4_104 : finish 4 (24,1,6,25219) = true := by decide +kernel
private theorem c4_105 : finish 4 (25,0,7,26243) = true := by decide +kernel
private theorem c4_106 : finish 4 (27,1,8,28291) = true := by decide +kernel
private theorem c4_107 : finish 4 (28,1,7,29315) = true := by decide +kernel
private theorem c4_108 : finish 4 (29,0,8,30339) = true := by decide +kernel
private theorem c4_109 : finish 4 (31,1,9,32387) = true := by decide +kernel
private theorem c4_110 : finish 4 (21,0,8,22179) = true := by decide +kernel
private theorem c4_111 : finish 4 (22,0,8,23203) = true := by decide +kernel
private theorem c4_112 : finish 4 (23,0,9,24227) = true := by decide +kernel
private theorem c4_113 : finish 4 (24,0,7,25251) = true := by decide +kernel
private theorem c4_114 : finish 4 (25,0,8,26275) = true := by decide +kernel
private theorem c4_115 : finish 4 (26,0,8,27299) = true := by decide +kernel
private theorem c4_116 : finish 4 (27,0,9,28323) = true := by decide +kernel
private theorem c4_117 : finish 4 (28,0,8,29347) = true := by decide +kernel
private theorem c4_118 : finish 4 (29,0,9,30371) = true := by decide +kernel
private theorem c4_119 : finish 4 (30,0,9,31395) = true := by decide +kernel
private theorem c4_120 : finish 4 (24,1,8,25315) = true := by decide +kernel
private theorem c4_121 : finish 4 (25,0,9,26339) = true := by decide +kernel
private theorem c4_122 : finish 4 (28,1,9,29411) = true := by decide +kernel
private theorem c4_123 : finish 4 (28,5,8,29571) = true := by decide +kernel
private theorem c4_124 : finish 4 (29,4,9,30595) = true := by decide +kernel
private theorem c4_125 : finish 4 (7,3,9,7399) = true := by decide +kernel
private theorem c4_126 : finish 4 (9,2,8,9447) = true := by decide +kernel
private theorem c4_127 : finish 4 (11,1,9,11495) = true := by decide +kernel
private theorem c4_128 : finish 4 (17,2,8,17639) = true := by decide +kernel
private theorem c4_129 : finish 4 (19,1,9,19687) = true := by decide +kernel
private theorem c4_130 : finish 4 (24,3,8,24807) = true := by decide +kernel
private theorem c4_131 : finish 4 (25,2,9,25831) = true := by decide +kernel
private theorem c4_132 : finish 4 (9,2,7,9511) = true := by decide +kernel
private theorem c4_133 : finish 4 (10,0,7,10535) = true := by decide +kernel
private theorem c4_134 : finish 4 (11,0,8,11559) = true := by decide +kernel
private theorem c4_135 : finish 4 (14,2,8,14631) = true := by decide +kernel
private theorem c4_136 : finish 4 (15,2,9,15655) = true := by decide +kernel
private theorem c4_137 : finish 4 (17,2,7,17703) = true := by decide +kernel
private theorem c4_138 : finish 4 (18,0,7,18727) = true := by decide +kernel
private theorem c4_139 : finish 4 (19,0,8,19751) = true := by decide +kernel
private theorem c4_140 : finish 4 (22,2,8,22823) = true := by decide +kernel
private theorem c4_141 : finish 4 (23,2,9,23847) = true := by decide +kernel
private theorem c4_142 : finish 4 (24,2,7,24871) = true := by decide +kernel
private theorem c4_143 : finish 4 (25,2,8,25895) = true := by decide +kernel
private theorem c4_144 : finish 4 (26,0,8,26919) = true := by decide +kernel
private theorem c4_145 : finish 4 (27,0,9,27943) = true := by decide +kernel
private theorem c4_146 : finish 4 (30,2,9,31015) = true := by decide +kernel
private theorem c4_147 : finish 4 (11,1,9,11623) = true := by decide +kernel
private theorem c4_148 : finish 4 (12,1,8,12647) = true := by decide +kernel
private theorem c4_149 : finish 4 (13,0,9,13671) = true := by decide +kernel
private theorem c4_150 : finish 4 (17,0,8,17767) = true := by decide +kernel
private theorem c4_151 : finish 4 (19,1,9,19815) = true := by decide +kernel
private theorem c4_152 : finish 4 (20,1,8,20839) = true := by decide +kernel
private theorem c4_153 : finish 4 (21,0,9,21863) = true := by decide +kernel
private theorem c4_154 : finish 4 (24,1,8,24935) = true := by decide +kernel
private theorem c4_155 : finish 4 (25,0,9,25959) = true := by decide +kernel
private theorem c4_156 : finish 4 (28,1,9,29031) = true := by decide +kernel
private theorem c4_157 : finish 4 (17,2,9,17895) = true := by decide +kernel
private theorem c4_158 : finish 4 (24,3,9,25063) = true := by decide +kernel
private theorem c4_159 : finish 4 (17,2,7,17959) = true := by decide +kernel
private theorem c4_160 : finish 4 (18,0,7,18983) = true := by decide +kernel
private theorem c4_161 : finish 4 (19,0,8,20007) = true := by decide +kernel
private theorem c4_162 : finish 4 (22,2,8,23079) = true := by decide +kernel
private theorem c4_163 : finish 4 (23,2,9,24103) = true := by decide +kernel
private theorem c4_164 : finish 4 (24,2,7,25127) = true := by decide +kernel
private theorem c4_165 : finish 4 (25,2,8,26151) = true := by decide +kernel
private theorem c4_166 : finish 4 (26,0,8,27175) = true := by decide +kernel
private theorem c4_167 : finish 4 (27,0,9,28199) = true := by decide +kernel
private theorem c4_168 : finish 4 (30,2,9,31271) = true := by decide +kernel
private theorem c4_169 : finish 4 (19,1,9,20071) = true := by decide +kernel
private theorem c4_170 : finish 4 (20,1,8,21095) = true := by decide +kernel
private theorem c4_171 : finish 4 (21,0,9,22119) = true := by decide +kernel
private theorem c4_172 : finish 4 (24,1,8,25191) = true := by decide +kernel
private theorem c4_173 : finish 4 (25,0,9,26215) = true := by decide +kernel
private theorem c4_174 : finish 4 (28,1,9,29287) = true := by decide +kernel
private theorem c4_175 : finish 4 (24,3,9,25319) = true := by decide +kernel
private theorem c4_176 : finish 4 (24,3,7,25351) = true := by decide +kernel
private theorem c4_177 : finish 4 (25,2,8,26375) = true := by decide +kernel
private theorem c4_178 : finish 4 (27,1,9,28423) = true := by decide +kernel
private theorem c4_179 : finish 4 (25,2,9,26407) = true := by decide +kernel
private theorem c4_180 : finish 4 (26,0,9,27431) = true := by decide +kernel
private theorem c4_181 : finish 4 (17,6,8,17967) = true := by decide +kernel
private theorem c4_182 : finish 4 (18,4,8,18991) = true := by decide +kernel
private theorem c4_183 : finish 4 (19,4,9,20015) = true := by decide +kernel
private theorem c4_184 : finish 4 (22,2,9,23087) = true := by decide +kernel
private theorem c4_185 : finish 4 (20,1,9,21103) = true := by decide +kernel
private theorem c4_186 : finish 4 (17,6,6,17969) = true := by decide +kernel
private theorem c4_187 : finish 4 (18,4,6,18993) = true := by decide +kernel
private theorem c4_188 : finish 4 (19,4,7,20017) = true := by decide +kernel
private theorem c4_189 : finish 4 (22,2,7,23089) = true := by decide +kernel
private theorem c4_190 : finish 4 (23,2,8,24113) = true := by decide +kernel
private theorem c4_191 : finish 4 (30,6,8,31281) = true := by decide +kernel
private theorem c4_192 : finish 4 (31,6,9,32305) = true := by decide +kernel
private theorem c4_193 : finish 4 (18,4,6,19025) = true := by decide +kernel
private theorem c4_194 : finish 4 (19,4,7,20049) = true := by decide +kernel
private theorem c4_195 : finish 4 (20,0,6,21073) = true := by decide +kernel
private theorem c4_196 : finish 4 (21,0,7,22097) = true := by decide +kernel
private theorem c4_197 : finish 4 (22,0,7,23121) = true := by decide +kernel
private theorem c4_198 : finish 4 (23,0,8,24145) = true := by decide +kernel
private theorem c4_199 : finish 4 (28,4,7,29265) = true := by decide +kernel
private theorem c4_200 : finish 4 (29,4,8,30289) = true := by decide +kernel
private theorem c4_201 : finish 4 (30,4,8,31313) = true := by decide +kernel
private theorem c4_202 : finish 4 (31,4,9,32337) = true := by decide +kernel
private theorem c4_203 : finish 4 (19,4,8,20081) = true := by decide +kernel
private theorem c4_204 : finish 4 (20,0,7,21105) = true := by decide +kernel
private theorem c4_205 : finish 4 (21,0,8,22129) = true := by decide +kernel
private theorem c4_206 : finish 4 (22,0,8,23153) = true := by decide +kernel
private theorem c4_207 : finish 4 (23,0,9,24177) = true := by decide +kernel
private theorem c4_208 : finish 4 (28,4,8,29297) = true := by decide +kernel
private theorem c4_209 : finish 4 (29,4,9,30321) = true := by decide +kernel
private theorem c4_210 : finish 4 (30,4,9,31345) = true := by decide +kernel
private theorem c4_211 : finish 4 (22,2,8,23249) = true := by decide +kernel
private theorem c4_212 : finish 4 (23,2,9,24273) = true := by decide +kernel
private theorem c4_213 : finish 4 (24,2,7,25297) = true := by decide +kernel
private theorem c4_214 : finish 4 (25,2,8,26321) = true := by decide +kernel
private theorem c4_215 : finish 4 (26,0,8,27345) = true := by decide +kernel
private theorem c4_216 : finish 4 (27,0,9,28369) = true := by decide +kernel
private theorem c4_217 : finish 4 (30,2,9,31441) = true := by decide +kernel
private theorem c4_218 : finish 4 (24,2,8,25329) = true := by decide +kernel
private theorem c4_219 : finish 4 (25,2,9,26353) = true := by decide +kernel
private theorem c4_220 : finish 4 (26,0,9,27377) = true := by decide +kernel
private theorem c4_221 : finish 4 (19,5,9,20083) = true := by decide +kernel
private theorem c4_222 : finish 4 (20,1,8,21107) = true := by decide +kernel
private theorem c4_223 : finish 4 (21,0,9,22131) = true := by decide +kernel
private theorem c4_224 : finish 4 (28,5,9,29299) = true := by decide +kernel
private theorem c4_225 : finish 4 (20,1,7,21139) = true := by decide +kernel
private theorem c4_226 : finish 4 (21,0,8,22163) = true := by decide +kernel
private theorem c4_227 : finish 4 (23,1,9,24211) = true := by decide +kernel
private theorem c4_228 : finish 4 (24,1,7,25235) = true := by decide +kernel
private theorem c4_229 : finish 4 (25,0,8,26259) = true := by decide +kernel
private theorem c4_230 : finish 4 (27,1,9,28307) = true := by decide +kernel
private theorem c4_231 : finish 4 (28,1,8,29331) = true := by decide +kernel
private theorem c4_232 : finish 4 (29,0,9,30355) = true := by decide +kernel
private theorem c4_233 : finish 4 (21,0,9,22195) = true := by decide +kernel
private theorem c4_234 : finish 4 (22,0,9,23219) = true := by decide +kernel
private theorem c4_235 : finish 4 (24,0,8,25267) = true := by decide +kernel
private theorem c4_236 : finish 4 (25,0,9,26291) = true := by decide +kernel
private theorem c4_237 : finish 4 (26,0,9,27315) = true := by decide +kernel
private theorem c4_238 : finish 4 (28,0,9,29363) = true := by decide +kernel
private theorem c4_239 : finish 4 (24,1,9,25331) = true := by decide +kernel
private theorem c4_240 : finish 4 (28,5,9,29587) = true := by decide +kernel
private theorem c4_241 : finish 4 (24,3,8,25367) = true := by decide +kernel
private theorem c4_242 : finish 4 (25,2,9,26391) = true := by decide +kernel

private def prefixList4 : List Prefix := [
  (3,5,6,3171), (5,0,6,5219), (7,1,7,7267), (12,5,6,12387), (13,4,7,13411),
  (15,5,8,15459), (17,4,6,17507), (19,5,7,19555), (20,1,6,20579), (21,0,7,21603),
  (23,1,8,23651), (28,5,7,28771), (29,4,8,29795), (31,5,9,31843), (5,0,6,5283),
  (6,0,6,6307), (7,0,7,7331), (9,0,6,9379), (10,0,6,10403), (11,0,7,11427),
  (12,0,6,12451), (13,0,7,13475), (14,0,7,14499), (15,0,8,15523), (17,0,6,17571),
  (18,0,6,18595), (19,0,7,19619), (20,0,6,20643), (21,0,7,21667), (22,0,7,22691),
  (23,0,8,23715), (24,0,6,24739), (25,0,7,25763), (26,0,7,26787), (27,0,8,27811),
  (28,0,7,28835), (29,0,8,29859), (30,0,8,30883), (31,0,9,31907), (7,1,8,7395),
  (9,0,7,9443), (11,1,8,11491), (12,1,7,12515), (13,0,8,13539), (15,1,9,15587),
  (17,0,7,17635), (19,1,8,19683), (20,1,7,20707), (21,0,8,21731), (23,1,9,23779),
  (24,1,7,24803), (25,0,8,25827), (27,1,9,27875), (28,1,8,28899), (29,0,9,29923),
  (12,5,6,12675), (13,4,7,13699), (15,5,8,15747), (17,4,6,17795), (19,5,7,19843),
  (20,1,6,20867), (21,0,7,21891), (23,1,8,23939), (28,5,7,29059), (29,4,8,30083),
  (31,5,9,32131), (13,4,8,13731), (14,4,8,14755), (15,4,9,15779), (17,4,7,17827),
  (18,4,7,18851), (19,4,8,19875), (20,0,7,20899), (21,0,8,21923), (22,0,8,22947),
  (23,0,9,23971), (28,4,8,29091), (29,4,9,30115), (30,4,9,31139), (17,4,8,17891),
  (19,5,9,19939), (20,1,8,20963), (21,0,9,21987), (28,5,9,29155), (17,4,6,17955),
  (18,4,6,18979), (19,4,7,20003), (20,0,6,21027), (21,0,7,22051), (22,0,7,23075),
  (23,0,8,24099), (28,4,7,29219), (29,4,8,30243), (30,4,8,31267), (31,4,9,32291),
  (19,5,8,20067), (20,1,7,21091), (21,0,8,22115), (23,1,9,24163), (28,5,8,29283),
  (29,4,9,30307), (20,1,6,21123), (21,0,7,22147), (23,1,8,24195), (24,1,6,25219),
  (25,0,7,26243), (27,1,8,28291), (28,1,7,29315), (29,0,8,30339), (31,1,9,32387),
  (21,0,8,22179), (22,0,8,23203), (23,0,9,24227), (24,0,7,25251), (25,0,8,26275),
  (26,0,8,27299), (27,0,9,28323), (28,0,8,29347), (29,0,9,30371), (30,0,9,31395),
  (24,1,8,25315), (25,0,9,26339), (28,1,9,29411), (28,5,8,29571), (29,4,9,30595),
  (7,3,9,7399), (9,2,8,9447), (11,1,9,11495), (17,2,8,17639), (19,1,9,19687),
  (24,3,8,24807), (25,2,9,25831), (9,2,7,9511), (10,0,7,10535), (11,0,8,11559),
  (14,2,8,14631), (15,2,9,15655), (17,2,7,17703), (18,0,7,18727), (19,0,8,19751),
  (22,2,8,22823), (23,2,9,23847), (24,2,7,24871), (25,2,8,25895), (26,0,8,26919),
  (27,0,9,27943), (30,2,9,31015), (11,1,9,11623), (12,1,8,12647), (13,0,9,13671),
  (17,0,8,17767), (19,1,9,19815), (20,1,8,20839), (21,0,9,21863), (24,1,8,24935),
  (25,0,9,25959), (28,1,9,29031), (17,2,9,17895), (24,3,9,25063), (17,2,7,17959),
  (18,0,7,18983), (19,0,8,20007), (22,2,8,23079), (23,2,9,24103), (24,2,7,25127),
  (25,2,8,26151), (26,0,8,27175), (27,0,9,28199), (30,2,9,31271), (19,1,9,20071),
  (20,1,8,21095), (21,0,9,22119), (24,1,8,25191), (25,0,9,26215), (28,1,9,29287),
  (24,3,9,25319), (24,3,7,25351), (25,2,8,26375), (27,1,9,28423), (25,2,9,26407),
  (26,0,9,27431), (17,6,8,17967), (18,4,8,18991), (19,4,9,20015), (22,2,9,23087),
  (20,1,9,21103), (17,6,6,17969), (18,4,6,18993), (19,4,7,20017), (22,2,7,23089),
  (23,2,8,24113), (30,6,8,31281), (31,6,9,32305), (18,4,6,19025), (19,4,7,20049),
  (20,0,6,21073), (21,0,7,22097), (22,0,7,23121), (23,0,8,24145), (28,4,7,29265),
  (29,4,8,30289), (30,4,8,31313), (31,4,9,32337), (19,4,8,20081), (20,0,7,21105),
  (21,0,8,22129), (22,0,8,23153), (23,0,9,24177), (28,4,8,29297), (29,4,9,30321),
  (30,4,9,31345), (22,2,8,23249), (23,2,9,24273), (24,2,7,25297), (25,2,8,26321),
  (26,0,8,27345), (27,0,9,28369), (30,2,9,31441), (24,2,8,25329), (25,2,9,26353),
  (26,0,9,27377), (19,5,9,20083), (20,1,8,21107), (21,0,9,22131), (28,5,9,29299),
  (20,1,7,21139), (21,0,8,22163), (23,1,9,24211), (24,1,7,25235), (25,0,8,26259),
  (27,1,9,28307), (28,1,8,29331), (29,0,9,30355), (21,0,9,22195), (22,0,9,23219),
  (24,0,8,25267), (25,0,9,26291), (26,0,9,27315), (28,0,9,29363), (24,1,9,25331),
  (28,5,9,29587), (24,3,8,25367), (25,2,9,26391)]
private theorem prefixes4 : firstThree 4 = prefixList4 := by decide +kernel
theorem cap4 : (firstThree 4).all (finish 4) = true := by
  rw [prefixes4]
  simp only [prefixList4, List.all_cons, List.all_nil, Bool.and_true,
    c4_0, c4_1, c4_2, c4_3, c4_4, c4_5, c4_6, c4_7, c4_8, c4_9, c4_10, c4_11,
    c4_12, c4_13, c4_14, c4_15, c4_16, c4_17, c4_18, c4_19, c4_20, c4_21, c4_22, c4_23,
    c4_24, c4_25, c4_26, c4_27, c4_28, c4_29, c4_30, c4_31, c4_32, c4_33, c4_34, c4_35,
    c4_36, c4_37, c4_38, c4_39, c4_40, c4_41, c4_42, c4_43, c4_44, c4_45, c4_46, c4_47,
    c4_48, c4_49, c4_50, c4_51, c4_52, c4_53, c4_54, c4_55, c4_56, c4_57, c4_58, c4_59,
    c4_60, c4_61, c4_62, c4_63, c4_64, c4_65, c4_66, c4_67, c4_68, c4_69, c4_70, c4_71,
    c4_72, c4_73, c4_74, c4_75, c4_76, c4_77, c4_78, c4_79, c4_80, c4_81, c4_82, c4_83,
    c4_84, c4_85, c4_86, c4_87, c4_88, c4_89, c4_90, c4_91, c4_92, c4_93, c4_94, c4_95,
    c4_96, c4_97, c4_98, c4_99, c4_100, c4_101, c4_102, c4_103, c4_104, c4_105, c4_106, c4_107,
    c4_108, c4_109, c4_110, c4_111, c4_112, c4_113, c4_114, c4_115, c4_116, c4_117, c4_118, c4_119,
    c4_120, c4_121, c4_122, c4_123, c4_124, c4_125, c4_126, c4_127, c4_128, c4_129, c4_130, c4_131,
    c4_132, c4_133, c4_134, c4_135, c4_136, c4_137, c4_138, c4_139, c4_140, c4_141, c4_142, c4_143,
    c4_144, c4_145, c4_146, c4_147, c4_148, c4_149, c4_150, c4_151, c4_152, c4_153, c4_154, c4_155,
    c4_156, c4_157, c4_158, c4_159, c4_160, c4_161, c4_162, c4_163, c4_164, c4_165, c4_166, c4_167,
    c4_168, c4_169, c4_170, c4_171, c4_172, c4_173, c4_174, c4_175, c4_176, c4_177, c4_178, c4_179,
    c4_180, c4_181, c4_182, c4_183, c4_184, c4_185, c4_186, c4_187, c4_188, c4_189, c4_190, c4_191,
    c4_192, c4_193, c4_194, c4_195, c4_196, c4_197, c4_198, c4_199, c4_200, c4_201, c4_202, c4_203,
    c4_204, c4_205, c4_206, c4_207, c4_208, c4_209, c4_210, c4_211, c4_212, c4_213, c4_214, c4_215,
    c4_216, c4_217, c4_218, c4_219, c4_220, c4_221, c4_222, c4_223, c4_224, c4_225, c4_226, c4_227,
    c4_228, c4_229, c4_230, c4_231, c4_232, c4_233, c4_234, c4_235, c4_236, c4_237, c4_238, c4_239,
    c4_240, c4_241, c4_242]

private theorem c5_0 : finish 5 (3,13,6,3171) = true := by decide +kernel
private theorem c5_1 : finish 5 (5,8,6,5219) = true := by decide +kernel
private theorem c5_2 : finish 5 (7,9,7,7267) = true := by decide +kernel
private theorem c5_3 : finish 5 (12,5,6,12387) = true := by decide +kernel
private theorem c5_4 : finish 5 (13,4,7,13411) = true := by decide +kernel
private theorem c5_5 : finish 5 (15,5,8,15459) = true := by decide +kernel
private theorem c5_6 : finish 5 (28,13,7,28771) = true := by decide +kernel
private theorem c5_7 : finish 5 (29,12,8,29795) = true := by decide +kernel
private theorem c5_8 : finish 5 (31,13,9,31843) = true := by decide +kernel
private theorem c5_9 : finish 5 (5,8,6,5283) = true := by decide +kernel
private theorem c5_10 : finish 5 (6,8,6,6307) = true := by decide +kernel
private theorem c5_11 : finish 5 (7,8,7,7331) = true := by decide +kernel
private theorem c5_12 : finish 5 (9,0,6,9379) = true := by decide +kernel
private theorem c5_13 : finish 5 (10,0,6,10403) = true := by decide +kernel
private theorem c5_14 : finish 5 (11,0,7,11427) = true := by decide +kernel
private theorem c5_15 : finish 5 (12,0,6,12451) = true := by decide +kernel
private theorem c5_16 : finish 5 (13,0,7,13475) = true := by decide +kernel
private theorem c5_17 : finish 5 (14,0,7,14499) = true := by decide +kernel
private theorem c5_18 : finish 5 (15,0,8,15523) = true := by decide +kernel
private theorem c5_19 : finish 5 (24,8,6,24739) = true := by decide +kernel
private theorem c5_20 : finish 5 (25,8,7,25763) = true := by decide +kernel
private theorem c5_21 : finish 5 (26,8,7,26787) = true := by decide +kernel
private theorem c5_22 : finish 5 (27,8,8,27811) = true := by decide +kernel
private theorem c5_23 : finish 5 (28,8,7,28835) = true := by decide +kernel
private theorem c5_24 : finish 5 (29,8,8,29859) = true := by decide +kernel
private theorem c5_25 : finish 5 (30,8,8,30883) = true := by decide +kernel
private theorem c5_26 : finish 5 (31,8,9,31907) = true := by decide +kernel
private theorem c5_27 : finish 5 (7,9,8,7395) = true := by decide +kernel
private theorem c5_28 : finish 5 (9,0,7,9443) = true := by decide +kernel
private theorem c5_29 : finish 5 (11,1,8,11491) = true := by decide +kernel
private theorem c5_30 : finish 5 (12,1,7,12515) = true := by decide +kernel
private theorem c5_31 : finish 5 (13,0,8,13539) = true := by decide +kernel
private theorem c5_32 : finish 5 (15,1,9,15587) = true := by decide +kernel
private theorem c5_33 : finish 5 (24,9,7,24803) = true := by decide +kernel
private theorem c5_34 : finish 5 (25,8,8,25827) = true := by decide +kernel
private theorem c5_35 : finish 5 (27,9,9,27875) = true := by decide +kernel
private theorem c5_36 : finish 5 (28,9,8,28899) = true := by decide +kernel
private theorem c5_37 : finish 5 (29,8,9,29923) = true := by decide +kernel
private theorem c5_38 : finish 5 (31,9,10,31971) = true := by decide +kernel
private theorem c5_39 : finish 5 (12,5,6,12675) = true := by decide +kernel
private theorem c5_40 : finish 5 (13,4,7,13699) = true := by decide +kernel
private theorem c5_41 : finish 5 (15,5,8,15747) = true := by decide +kernel
private theorem c5_42 : finish 5 (17,4,6,17795) = true := by decide +kernel
private theorem c5_43 : finish 5 (19,5,7,19843) = true := by decide +kernel
private theorem c5_44 : finish 5 (20,1,6,20867) = true := by decide +kernel
private theorem c5_45 : finish 5 (21,0,7,21891) = true := by decide +kernel
private theorem c5_46 : finish 5 (23,1,8,23939) = true := by decide +kernel
private theorem c5_47 : finish 5 (28,5,7,29059) = true := by decide +kernel
private theorem c5_48 : finish 5 (29,4,8,30083) = true := by decide +kernel
private theorem c5_49 : finish 5 (31,5,9,32131) = true := by decide +kernel
private theorem c5_50 : finish 5 (13,4,8,13731) = true := by decide +kernel
private theorem c5_51 : finish 5 (14,4,8,14755) = true := by decide +kernel
private theorem c5_52 : finish 5 (15,4,9,15779) = true := by decide +kernel
private theorem c5_53 : finish 5 (17,4,7,17827) = true := by decide +kernel
private theorem c5_54 : finish 5 (18,4,7,18851) = true := by decide +kernel
private theorem c5_55 : finish 5 (19,4,8,19875) = true := by decide +kernel
private theorem c5_56 : finish 5 (20,0,7,20899) = true := by decide +kernel
private theorem c5_57 : finish 5 (21,0,8,21923) = true := by decide +kernel
private theorem c5_58 : finish 5 (22,0,8,22947) = true := by decide +kernel
private theorem c5_59 : finish 5 (23,0,9,23971) = true := by decide +kernel
private theorem c5_60 : finish 5 (28,4,8,29091) = true := by decide +kernel
private theorem c5_61 : finish 5 (29,4,9,30115) = true := by decide +kernel
private theorem c5_62 : finish 5 (30,4,9,31139) = true := by decide +kernel
private theorem c5_63 : finish 5 (31,4,10,32163) = true := by decide +kernel
private theorem c5_64 : finish 5 (15,5,10,15843) = true := by decide +kernel
private theorem c5_65 : finish 5 (17,4,8,17891) = true := by decide +kernel
private theorem c5_66 : finish 5 (19,5,9,19939) = true := by decide +kernel
private theorem c5_67 : finish 5 (20,1,8,20963) = true := by decide +kernel
private theorem c5_68 : finish 5 (21,0,9,21987) = true := by decide +kernel
private theorem c5_69 : finish 5 (23,1,10,24035) = true := by decide +kernel
private theorem c5_70 : finish 5 (28,5,9,29155) = true := by decide +kernel
private theorem c5_71 : finish 5 (29,4,10,30179) = true := by decide +kernel
private theorem c5_72 : finish 5 (28,13,8,29571) = true := by decide +kernel
private theorem c5_73 : finish 5 (29,12,9,30595) = true := by decide +kernel
private theorem c5_74 : finish 5 (31,13,10,32643) = true := by decide +kernel
private theorem c5_75 : finish 5 (29,12,10,30627) = true := by decide +kernel
private theorem c5_76 : finish 5 (30,12,10,31651) = true := by decide +kernel
private theorem c5_77 : finish 5 (7,11,9,7399) = true := by decide +kernel
private theorem c5_78 : finish 5 (9,2,8,9447) = true := by decide +kernel
private theorem c5_79 : finish 5 (11,1,9,11495) = true := by decide +kernel
private theorem c5_80 : finish 5 (15,3,10,15591) = true := by decide +kernel
private theorem c5_81 : finish 5 (24,11,8,24807) = true := by decide +kernel
private theorem c5_82 : finish 5 (25,10,9,25831) = true := by decide +kernel
private theorem c5_83 : finish 5 (27,9,10,27879) = true := by decide +kernel
private theorem c5_84 : finish 5 (9,2,7,9511) = true := by decide +kernel
private theorem c5_85 : finish 5 (10,0,7,10535) = true := by decide +kernel
private theorem c5_86 : finish 5 (11,0,8,11559) = true := by decide +kernel
private theorem c5_87 : finish 5 (14,2,8,14631) = true := by decide +kernel
private theorem c5_88 : finish 5 (15,2,9,15655) = true := by decide +kernel
private theorem c5_89 : finish 5 (17,2,7,17703) = true := by decide +kernel
private theorem c5_90 : finish 5 (18,0,7,18727) = true := by decide +kernel
private theorem c5_91 : finish 5 (19,0,8,19751) = true := by decide +kernel
private theorem c5_92 : finish 5 (22,2,8,22823) = true := by decide +kernel
private theorem c5_93 : finish 5 (23,2,9,23847) = true := by decide +kernel
private theorem c5_94 : finish 5 (24,2,7,24871) = true := by decide +kernel
private theorem c5_95 : finish 5 (25,2,8,25895) = true := by decide +kernel
private theorem c5_96 : finish 5 (26,0,8,26919) = true := by decide +kernel
private theorem c5_97 : finish 5 (27,0,9,27943) = true := by decide +kernel
private theorem c5_98 : finish 5 (30,2,9,31015) = true := by decide +kernel
private theorem c5_99 : finish 5 (31,2,10,32039) = true := by decide +kernel
private theorem c5_100 : finish 5 (11,1,9,11623) = true := by decide +kernel
private theorem c5_101 : finish 5 (12,1,8,12647) = true := by decide +kernel
private theorem c5_102 : finish 5 (13,0,9,13671) = true := by decide +kernel
private theorem c5_103 : finish 5 (15,1,10,15719) = true := by decide +kernel
private theorem c5_104 : finish 5 (17,0,8,17767) = true := by decide +kernel
private theorem c5_105 : finish 5 (19,1,9,19815) = true := by decide +kernel
private theorem c5_106 : finish 5 (20,1,8,20839) = true := by decide +kernel
private theorem c5_107 : finish 5 (21,0,9,21863) = true := by decide +kernel
private theorem c5_108 : finish 5 (23,1,10,23911) = true := by decide +kernel
private theorem c5_109 : finish 5 (24,1,8,24935) = true := by decide +kernel
private theorem c5_110 : finish 5 (25,0,9,25959) = true := by decide +kernel
private theorem c5_111 : finish 5 (27,1,10,28007) = true := by decide +kernel
private theorem c5_112 : finish 5 (28,1,9,29031) = true := by decide +kernel
private theorem c5_113 : finish 5 (29,0,10,30055) = true := by decide +kernel
private theorem c5_114 : finish 5 (17,2,9,17895) = true := by decide +kernel
private theorem c5_115 : finish 5 (19,1,10,19943) = true := by decide +kernel
private theorem c5_116 : finish 5 (24,3,9,25063) = true := by decide +kernel
private theorem c5_117 : finish 5 (25,2,10,26087) = true := by decide +kernel
private theorem c5_118 : finish 5 (24,11,7,25351) = true := by decide +kernel
private theorem c5_119 : finish 5 (25,10,8,26375) = true := by decide +kernel
private theorem c5_120 : finish 5 (27,9,9,28423) = true := by decide +kernel
private theorem c5_121 : finish 5 (31,11,10,32519) = true := by decide +kernel
private theorem c5_122 : finish 5 (25,10,9,26407) = true := by decide +kernel
private theorem c5_123 : finish 5 (26,8,9,27431) = true := by decide +kernel
private theorem c5_124 : finish 5 (27,8,10,28455) = true := by decide +kernel
private theorem c5_125 : finish 5 (30,10,10,31527) = true := by decide +kernel
private theorem c5_126 : finish 5 (28,9,10,29543) = true := by decide +kernel
private theorem c5_127 : finish 5 (17,6,10,17903) = true := by decide +kernel
private theorem c5_128 : finish 5 (17,6,8,17967) = true := by decide +kernel
private theorem c5_129 : finish 5 (18,4,8,18991) = true := by decide +kernel
private theorem c5_130 : finish 5 (19,4,9,20015) = true := by decide +kernel
private theorem c5_131 : finish 5 (22,2,9,23087) = true := by decide +kernel
private theorem c5_132 : finish 5 (23,2,10,24111) = true := by decide +kernel
private theorem c5_133 : finish 5 (30,6,10,31279) = true := by decide +kernel
private theorem c5_134 : finish 5 (19,5,10,20079) = true := by decide +kernel
private theorem c5_135 : finish 5 (20,1,9,21103) = true := by decide +kernel
private theorem c5_136 : finish 5 (21,0,10,22127) = true := by decide +kernel
private theorem c5_137 : finish 5 (28,5,10,29295) = true := by decide +kernel
private theorem c5_138 : finish 5 (24,3,10,25327) = true := by decide +kernel

private def prefixList5 : List Prefix := [
  (3,13,6,3171), (5,8,6,5219), (7,9,7,7267), (12,5,6,12387), (13,4,7,13411),
  (15,5,8,15459), (28,13,7,28771), (29,12,8,29795), (31,13,9,31843), (5,8,6,5283),
  (6,8,6,6307), (7,8,7,7331), (9,0,6,9379), (10,0,6,10403), (11,0,7,11427),
  (12,0,6,12451), (13,0,7,13475), (14,0,7,14499), (15,0,8,15523), (24,8,6,24739),
  (25,8,7,25763), (26,8,7,26787), (27,8,8,27811), (28,8,7,28835), (29,8,8,29859),
  (30,8,8,30883), (31,8,9,31907), (7,9,8,7395), (9,0,7,9443), (11,1,8,11491),
  (12,1,7,12515), (13,0,8,13539), (15,1,9,15587), (24,9,7,24803), (25,8,8,25827),
  (27,9,9,27875), (28,9,8,28899), (29,8,9,29923), (31,9,10,31971), (12,5,6,12675),
  (13,4,7,13699), (15,5,8,15747), (17,4,6,17795), (19,5,7,19843), (20,1,6,20867),
  (21,0,7,21891), (23,1,8,23939), (28,5,7,29059), (29,4,8,30083), (31,5,9,32131),
  (13,4,8,13731), (14,4,8,14755), (15,4,9,15779), (17,4,7,17827), (18,4,7,18851),
  (19,4,8,19875), (20,0,7,20899), (21,0,8,21923), (22,0,8,22947), (23,0,9,23971),
  (28,4,8,29091), (29,4,9,30115), (30,4,9,31139), (31,4,10,32163), (15,5,10,15843),
  (17,4,8,17891), (19,5,9,19939), (20,1,8,20963), (21,0,9,21987), (23,1,10,24035),
  (28,5,9,29155), (29,4,10,30179), (28,13,8,29571), (29,12,9,30595), (31,13,10,32643),
  (29,12,10,30627), (30,12,10,31651), (7,11,9,7399), (9,2,8,9447), (11,1,9,11495),
  (15,3,10,15591), (24,11,8,24807), (25,10,9,25831), (27,9,10,27879), (9,2,7,9511),
  (10,0,7,10535), (11,0,8,11559), (14,2,8,14631), (15,2,9,15655), (17,2,7,17703),
  (18,0,7,18727), (19,0,8,19751), (22,2,8,22823), (23,2,9,23847), (24,2,7,24871),
  (25,2,8,25895), (26,0,8,26919), (27,0,9,27943), (30,2,9,31015), (31,2,10,32039),
  (11,1,9,11623), (12,1,8,12647), (13,0,9,13671), (15,1,10,15719), (17,0,8,17767),
  (19,1,9,19815), (20,1,8,20839), (21,0,9,21863), (23,1,10,23911), (24,1,8,24935),
  (25,0,9,25959), (27,1,10,28007), (28,1,9,29031), (29,0,10,30055), (17,2,9,17895),
  (19,1,10,19943), (24,3,9,25063), (25,2,10,26087), (24,11,7,25351), (25,10,8,26375),
  (27,9,9,28423), (31,11,10,32519), (25,10,9,26407), (26,8,9,27431), (27,8,10,28455),
  (30,10,10,31527), (28,9,10,29543), (17,6,10,17903), (17,6,8,17967), (18,4,8,18991),
  (19,4,9,20015), (22,2,9,23087), (23,2,10,24111), (30,6,10,31279), (19,5,10,20079),
  (20,1,9,21103), (21,0,10,22127), (28,5,10,29295), (24,3,10,25327)]
private theorem prefixes5 : firstThree 5 = prefixList5 := by decide +kernel
theorem cap5 : (firstThree 5).all (finish 5) = true := by
  rw [prefixes5]
  simp only [prefixList5, List.all_cons, List.all_nil, Bool.and_true,
    c5_0, c5_1, c5_2, c5_3, c5_4, c5_5, c5_6, c5_7, c5_8, c5_9, c5_10, c5_11,
    c5_12, c5_13, c5_14, c5_15, c5_16, c5_17, c5_18, c5_19, c5_20, c5_21, c5_22, c5_23,
    c5_24, c5_25, c5_26, c5_27, c5_28, c5_29, c5_30, c5_31, c5_32, c5_33, c5_34, c5_35,
    c5_36, c5_37, c5_38, c5_39, c5_40, c5_41, c5_42, c5_43, c5_44, c5_45, c5_46, c5_47,
    c5_48, c5_49, c5_50, c5_51, c5_52, c5_53, c5_54, c5_55, c5_56, c5_57, c5_58, c5_59,
    c5_60, c5_61, c5_62, c5_63, c5_64, c5_65, c5_66, c5_67, c5_68, c5_69, c5_70, c5_71,
    c5_72, c5_73, c5_74, c5_75, c5_76, c5_77, c5_78, c5_79, c5_80, c5_81, c5_82, c5_83,
    c5_84, c5_85, c5_86, c5_87, c5_88, c5_89, c5_90, c5_91, c5_92, c5_93, c5_94, c5_95,
    c5_96, c5_97, c5_98, c5_99, c5_100, c5_101, c5_102, c5_103, c5_104, c5_105, c5_106, c5_107,
    c5_108, c5_109, c5_110, c5_111, c5_112, c5_113, c5_114, c5_115, c5_116, c5_117, c5_118, c5_119,
    c5_120, c5_121, c5_122, c5_123, c5_124, c5_125, c5_126, c5_127, c5_128, c5_129, c5_130, c5_131,
    c5_132, c5_133, c5_134, c5_135, c5_136, c5_137, c5_138]
end FiveCube.SliceCapacity
