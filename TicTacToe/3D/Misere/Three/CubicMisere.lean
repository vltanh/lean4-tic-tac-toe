module

public import Std

@[expose] public section

namespace CubicMisere

abbrev Cell := Fin 27
abbrev Line := Cell × Cell × Cell
abbrev Marks := Cell → Prop

def lines : List Line :=
  [(0, 1, 2),
   (0, 3, 6),
   (0, 4, 8),
   (0, 9, 18),
   (0, 10, 20),
   (0, 12, 24),
   (0, 13, 26),
   (1, 4, 7),
   (1, 10, 19),
   (1, 13, 25),
   (2, 4, 6),
   (2, 5, 8),
   (2, 10, 18),
   (2, 11, 20),
   (2, 13, 24),
   (2, 14, 26),
   (3, 4, 5),
   (3, 12, 21),
   (3, 13, 23),
   (4, 13, 22),
   (5, 13, 21),
   (5, 14, 23),
   (6, 7, 8),
   (6, 12, 18),
   (6, 13, 20),
   (6, 15, 24),
   (6, 16, 26),
   (7, 13, 19),
   (7, 16, 25),
   (8, 13, 18),
   (8, 14, 20),
   (8, 16, 24),
   (8, 17, 26),
   (9, 10, 11),
   (9, 12, 15),
   (9, 13, 17),
   (10, 13, 16),
   (11, 13, 15),
   (11, 14, 17),
   (12, 13, 14),
   (15, 16, 17),
   (18, 19, 20),
   (18, 21, 24),
   (18, 22, 26),
   (19, 22, 25),
   (20, 22, 24),
   (20, 23, 26),
   (21, 22, 23),
   (24, 25, 26)]

/-- A player loses immediately upon owning one of these triples. -/
def hasLine (marks : Marks) : Prop :=
  ∃ l ∈ lines, marks l.1 ∧ marks l.2.1 ∧ marks l.2.2

set_option maxRecDepth 32768 in
theorem noDraw (s : Marks) : hasLine s ∨ hasLine (fun p => ¬ s p) := by
  classical
  apply Classical.byContradiction; intro noLine
  have pos (l : Line) (hl : l ∈ lines) : s l.1 → s l.2.1 → s l.2.2 → False :=
    fun a b c => noLine (Or.inl ⟨l, hl, a, b, c⟩)
  have neg (l : Line) (hl : l ∈ lines) : (¬s l.1) → (¬s l.2.1) → (¬s l.2.2) → False :=
    fun a b c => noLine (Or.inr ⟨l, hl, a, b, c⟩)
  have h0 := neg (0, 1, 2) (by decide)
  have h1 := pos (0, 1, 2) (by decide)
  have h2 := neg (0, 3, 6) (by decide)
  have h3 := pos (0, 3, 6) (by decide)
  have h4 := neg (0, 4, 8) (by decide)
  have h5 := pos (0, 4, 8) (by decide)
  have h6 := neg (0, 9, 18) (by decide)
  have h7 := pos (0, 9, 18) (by decide)
  have h8 := neg (0, 10, 20) (by decide)
  have h9 := pos (0, 10, 20) (by decide)
  have h10 := neg (0, 12, 24) (by decide)
  have h11 := pos (0, 12, 24) (by decide)
  have h12 := neg (0, 13, 26) (by decide)
  have h13 := pos (0, 13, 26) (by decide)
  have h14 := neg (1, 4, 7) (by decide)
  have h15 := pos (1, 4, 7) (by decide)
  have h16 := neg (1, 10, 19) (by decide)
  have h17 := pos (1, 10, 19) (by decide)
  have h18 := neg (1, 13, 25) (by decide)
  have h19 := pos (1, 13, 25) (by decide)
  have h20 := neg (2, 4, 6) (by decide)
  have h21 := pos (2, 4, 6) (by decide)
  have h22 := neg (2, 5, 8) (by decide)
  have h23 := pos (2, 5, 8) (by decide)
  have h24 := neg (2, 10, 18) (by decide)
  have h25 := pos (2, 10, 18) (by decide)
  have h26 := neg (2, 11, 20) (by decide)
  have h27 := pos (2, 11, 20) (by decide)
  have h28 := neg (2, 13, 24) (by decide)
  have h29 := pos (2, 13, 24) (by decide)
  have h30 := neg (2, 14, 26) (by decide)
  have h31 := pos (2, 14, 26) (by decide)
  have h32 := neg (3, 4, 5) (by decide)
  have h33 := pos (3, 4, 5) (by decide)
  have h34 := neg (3, 12, 21) (by decide)
  have h35 := pos (3, 12, 21) (by decide)
  have h36 := neg (3, 13, 23) (by decide)
  have h37 := pos (3, 13, 23) (by decide)
  have h38 := neg (4, 13, 22) (by decide)
  have h39 := pos (4, 13, 22) (by decide)
  have h40 := neg (5, 13, 21) (by decide)
  have h41 := pos (5, 13, 21) (by decide)
  have h42 := neg (5, 14, 23) (by decide)
  have h43 := pos (5, 14, 23) (by decide)
  have h44 := neg (6, 7, 8) (by decide)
  have h45 := pos (6, 7, 8) (by decide)
  have h46 := neg (6, 12, 18) (by decide)
  have h47 := pos (6, 12, 18) (by decide)
  have h48 := neg (6, 13, 20) (by decide)
  have h49 := pos (6, 13, 20) (by decide)
  have h50 := neg (6, 15, 24) (by decide)
  have h51 := pos (6, 15, 24) (by decide)
  have h52 := neg (6, 16, 26) (by decide)
  have h53 := pos (6, 16, 26) (by decide)
  have h54 := neg (7, 13, 19) (by decide)
  have h55 := pos (7, 13, 19) (by decide)
  have h56 := neg (7, 16, 25) (by decide)
  have h57 := pos (7, 16, 25) (by decide)
  have h58 := neg (8, 13, 18) (by decide)
  have h59 := pos (8, 13, 18) (by decide)
  have h60 := neg (8, 14, 20) (by decide)
  have h61 := pos (8, 14, 20) (by decide)
  have h62 := neg (8, 16, 24) (by decide)
  have h63 := pos (8, 16, 24) (by decide)
  have h64 := neg (8, 17, 26) (by decide)
  have h65 := pos (8, 17, 26) (by decide)
  have h66 := neg (9, 10, 11) (by decide)
  have h67 := pos (9, 10, 11) (by decide)
  have h68 := neg (9, 12, 15) (by decide)
  have h69 := pos (9, 12, 15) (by decide)
  have h70 := neg (9, 13, 17) (by decide)
  have h71 := pos (9, 13, 17) (by decide)
  have h72 := neg (10, 13, 16) (by decide)
  have h73 := pos (10, 13, 16) (by decide)
  have h74 := neg (11, 13, 15) (by decide)
  have h75 := pos (11, 13, 15) (by decide)
  have h76 := neg (11, 14, 17) (by decide)
  have h77 := pos (11, 14, 17) (by decide)
  have h78 := neg (12, 13, 14) (by decide)
  have h79 := pos (12, 13, 14) (by decide)
  have h80 := neg (15, 16, 17) (by decide)
  have h81 := pos (15, 16, 17) (by decide)
  have h82 := neg (18, 19, 20) (by decide)
  have h83 := pos (18, 19, 20) (by decide)
  have h84 := neg (18, 21, 24) (by decide)
  have h85 := pos (18, 21, 24) (by decide)
  have h86 := neg (18, 22, 26) (by decide)
  have h87 := pos (18, 22, 26) (by decide)
  have h88 := neg (19, 22, 25) (by decide)
  have h89 := pos (19, 22, 25) (by decide)
  have h90 := neg (20, 22, 24) (by decide)
  have h91 := pos (20, 22, 24) (by decide)
  have h92 := neg (20, 23, 26) (by decide)
  have h93 := pos (20, 23, 26) (by decide)
  have h94 := neg (21, 22, 23) (by decide)
  have h95 := pos (21, 22, 23) (by decide)
  have h96 := neg (24, 25, 26) (by decide)
  have h97 := pos (24, 25, 26) (by decide)
  by_cases p13 : s 13
  · by_cases p0 : s 0
    · have n26 : ¬ s 26 := by intro p26; exact h13 p0 p13 p26
      by_cases p2 : s 2
      · have n1 : ¬ s 1 := by intro p1; exact h1 p0 p1 p2
        have n24 : ¬ s 24 := by intro p24; exact h29 p2 p13 p24
        have p25 : s 25 := by apply Classical.byContradiction; intro n25; exact h96 n24 n25 n26
        by_cases p6 : s 6
        · have n3 : ¬ s 3 := by intro p3; exact h3 p0 p3 p6
          have n4 : ¬ s 4 := by intro p4; exact h21 p2 p4 p6
          have p7 : s 7 := by apply Classical.byContradiction; intro n7; exact h14 n1 n4 n7
          have p5 : s 5 := by apply Classical.byContradiction; intro n5; exact h32 n3 n4 n5
          have n8 : ¬ s 8 := by intro p8; exact h23 p2 p5 p8
          have n21 : ¬ s 21 := by intro p21; exact h41 p5 p13 p21
          have p12 : s 12 := by apply Classical.byContradiction; intro n12; exact h34 n3 n12 n21
          have n18 : ¬ s 18 := by intro p18; exact h47 p6 p12 p18
          exact h84 n18 n21 n24
        · have n6 := p6
          have p15 : s 15 := by apply Classical.byContradiction; intro n15; exact h50 n6 n15 n24
          have p16 : s 16 := by apply Classical.byContradiction; intro n16; exact h52 n6 n16 n26
          have n7 : ¬ s 7 := by intro p7; exact h57 p7 p16 p25
          have p4 : s 4 := by apply Classical.byContradiction; intro n4; exact h14 n1 n4 n7
          have n8 : ¬ s 8 := by intro p8; exact h5 p0 p4 p8
          exact h44 n6 n7 n8
      · have n2 := p2
        have p14 : s 14 := by apply Classical.byContradiction; intro n14; exact h30 n2 n14 n26
        have n12 : ¬ s 12 := by intro p12; exact h79 p12 p13 p14
        by_cases p6 : s 6
        · have n3 : ¬ s 3 := by intro p3; exact h3 p0 p3 p6
          have p21 : s 21 := by apply Classical.byContradiction; intro n21; exact h34 n3 n12 n21
          have n5 : ¬ s 5 := by intro p5; exact h41 p5 p13 p21
          have p8 : s 8 := by apply Classical.byContradiction; intro n8; exact h22 n2 n5 n8
          have n4 : ¬ s 4 := by intro p4; exact h5 p0 p4 p8
          exact h32 n3 n4 n5
        · have n6 := p6
          have p4 : s 4 := by apply Classical.byContradiction; intro n4; exact h20 n2 n4 n6
          have n8 : ¬ s 8 := by intro p8; exact h5 p0 p4 p8
          have p5 : s 5 := by apply Classical.byContradiction; intro n5; exact h22 n2 n5 n8
          have n3 : ¬ s 3 := by intro p3; exact h33 p3 p4 p5
          have p21 : s 21 := by apply Classical.byContradiction; intro n21; exact h34 n3 n12 n21
          exact h41 p5 p13 p21
    · have n0 := p0
      by_cases p2 : s 2
      · have n24 : ¬ s 24 := by intro p24; exact h29 p2 p13 p24
        have p12 : s 12 := by apply Classical.byContradiction; intro n12; exact h10 n0 n12 n24
        have n14 : ¬ s 14 := by intro p14; exact h79 p12 p13 p14
        by_cases p6 : s 6
        · have n4 : ¬ s 4 := by intro p4; exact h21 p2 p4 p6
          have p8 : s 8 := by apply Classical.byContradiction; intro n8; exact h4 n0 n4 n8
          have n5 : ¬ s 5 := by intro p5; exact h23 p2 p5 p8
          have p3 : s 3 := by apply Classical.byContradiction; intro n3; exact h32 n3 n4 n5
          have n21 : ¬ s 21 := by intro p21; exact h35 p3 p12 p21
          have n23 : ¬ s 23 := by intro p23; exact h37 p3 p13 p23
          exact h42 n5 n14 n23
        · have n6 := p6
          have p3 : s 3 := by apply Classical.byContradiction; intro n3; exact h2 n0 n3 n6
          have n21 : ¬ s 21 := by intro p21; exact h35 p3 p12 p21
          have n23 : ¬ s 23 := by intro p23; exact h37 p3 p13 p23
          have p5 : s 5 := by apply Classical.byContradiction; intro n5; exact h42 n5 n14 n23
          have n8 : ¬ s 8 := by intro p8; exact h23 p2 p5 p8
          have p4 : s 4 := by apply Classical.byContradiction; intro n4; exact h4 n0 n4 n8
          exact h33 p3 p4 p5
      · have n2 := p2
        have p1 : s 1 := by apply Classical.byContradiction; intro n1; exact h0 n0 n1 n2
        have n25 : ¬ s 25 := by intro p25; exact h19 p1 p13 p25
        by_cases p6 : s 6
        · have n20 : ¬ s 20 := by intro p20; exact h49 p6 p13 p20
          have p10 : s 10 := by apply Classical.byContradiction; intro n10; exact h8 n0 n10 n20
          have n19 : ¬ s 19 := by intro p19; exact h17 p1 p10 p19
          have p11 : s 11 := by apply Classical.byContradiction; intro n11; exact h26 n2 n11 n20
          have n9 : ¬ s 9 := by intro p9; exact h67 p9 p10 p11
          have p18 : s 18 := by apply Classical.byContradiction; intro n18; exact h6 n0 n9 n18
          have n12 : ¬ s 12 := by intro p12; exact h47 p6 p12 p18
          have p24 : s 24 := by apply Classical.byContradiction; intro n24; exact h10 n0 n12 n24
          have n15 : ¬ s 15 := by intro p15; exact h51 p6 p15 p24
          exact h68 n9 n12 n15
        · have n6 := p6
          have p3 : s 3 := by apply Classical.byContradiction; intro n3; exact h2 n0 n3 n6
          have p4 : s 4 := by apply Classical.byContradiction; intro n4; exact h20 n2 n4 n6
          have n7 : ¬ s 7 := by intro p7; exact h15 p1 p4 p7
          have n5 : ¬ s 5 := by intro p5; exact h33 p3 p4 p5
          have p8 : s 8 := by apply Classical.byContradiction; intro n8; exact h22 n2 n5 n8
          have n23 : ¬ s 23 := by intro p23; exact h37 p3 p13 p23
          have n22 : ¬ s 22 := by intro p22; exact h39 p4 p13 p22
          have p14 : s 14 := by apply Classical.byContradiction; intro n14; exact h42 n5 n14 n23
          have p16 : s 16 := by apply Classical.byContradiction; intro n16; exact h56 n7 n16 n25
          have n18 : ¬ s 18 := by intro p18; exact h59 p8 p13 p18
          have p9 : s 9 := by apply Classical.byContradiction; intro n9; exact h6 n0 n9 n18
          have p10 : s 10 := by apply Classical.byContradiction; intro n10; exact h24 n2 n10 n18
          exact h73 p10 p13 p16
  · have n13 := p13
    by_cases p0 : s 0
    · by_cases p2 : s 2
      · have n1 : ¬ s 1 := by intro p1; exact h1 p0 p1 p2
        have p25 : s 25 := by apply Classical.byContradiction; intro n25; exact h18 n1 n13 n25
        by_cases p6 : s 6
        · have n3 : ¬ s 3 := by intro p3; exact h3 p0 p3 p6
          have n4 : ¬ s 4 := by intro p4; exact h21 p2 p4 p6
          have p7 : s 7 := by apply Classical.byContradiction; intro n7; exact h14 n1 n4 n7
          have p5 : s 5 := by apply Classical.byContradiction; intro n5; exact h32 n3 n4 n5
          have n8 : ¬ s 8 := by intro p8; exact h23 p2 p5 p8
          have p23 : s 23 := by apply Classical.byContradiction; intro n23; exact h36 n3 n13 n23
          have p22 : s 22 := by apply Classical.byContradiction; intro n22; exact h38 n4 n13 n22
          have n14 : ¬ s 14 := by intro p14; exact h43 p5 p14 p23
          have n16 : ¬ s 16 := by intro p16; exact h57 p7 p16 p25
          have p18 : s 18 := by apply Classical.byContradiction; intro n18; exact h58 n8 n13 n18
          have n9 : ¬ s 9 := by intro p9; exact h7 p0 p9 p18
          have n10 : ¬ s 10 := by intro p10; exact h25 p2 p10 p18
          exact h72 n10 n13 n16
        · have n6 := p6
          have p20 : s 20 := by apply Classical.byContradiction; intro n20; exact h48 n6 n13 n20
          have n10 : ¬ s 10 := by intro p10; exact h9 p0 p10 p20
          have p19 : s 19 := by apply Classical.byContradiction; intro n19; exact h16 n1 n10 n19
          have n11 : ¬ s 11 := by intro p11; exact h27 p2 p11 p20
          have p9 : s 9 := by apply Classical.byContradiction; intro n9; exact h66 n9 n10 n11
          have n18 : ¬ s 18 := by intro p18; exact h7 p0 p9 p18
          have p12 : s 12 := by apply Classical.byContradiction; intro n12; exact h46 n6 n12 n18
          have n24 : ¬ s 24 := by intro p24; exact h11 p0 p12 p24
          have p15 : s 15 := by apply Classical.byContradiction; intro n15; exact h50 n6 n15 n24
          exact h69 p9 p12 p15
      · have n2 := p2
        have p24 : s 24 := by apply Classical.byContradiction; intro n24; exact h28 n2 n13 n24
        have n12 : ¬ s 12 := by intro p12; exact h11 p0 p12 p24
        have p14 : s 14 := by apply Classical.byContradiction; intro n14; exact h78 n12 n13 n14
        by_cases p6 : s 6
        · have n3 : ¬ s 3 := by intro p3; exact h3 p0 p3 p6
          have p21 : s 21 := by apply Classical.byContradiction; intro n21; exact h34 n3 n12 n21
          have p23 : s 23 := by apply Classical.byContradiction; intro n23; exact h36 n3 n13 n23
          have n5 : ¬ s 5 := by intro p5; exact h43 p5 p14 p23
          have p8 : s 8 := by apply Classical.byContradiction; intro n8; exact h22 n2 n5 n8
          have n4 : ¬ s 4 := by intro p4; exact h5 p0 p4 p8
          exact h32 n3 n4 n5
        · have n6 := p6
          have p4 : s 4 := by apply Classical.byContradiction; intro n4; exact h20 n2 n4 n6
          have n8 : ¬ s 8 := by intro p8; exact h5 p0 p4 p8
          have p5 : s 5 := by apply Classical.byContradiction; intro n5; exact h22 n2 n5 n8
          have n3 : ¬ s 3 := by intro p3; exact h33 p3 p4 p5
          have p21 : s 21 := by apply Classical.byContradiction; intro n21; exact h34 n3 n12 n21
          have p23 : s 23 := by apply Classical.byContradiction; intro n23; exact h36 n3 n13 n23
          exact h43 p5 p14 p23
    · have n0 := p0
      have p26 : s 26 := by apply Classical.byContradiction; intro n26; exact h12 n0 n13 n26
      by_cases p2 : s 2
      · have n14 : ¬ s 14 := by intro p14; exact h31 p2 p14 p26
        have p12 : s 12 := by apply Classical.byContradiction; intro n12; exact h78 n12 n13 n14
        by_cases p6 : s 6
        · have n4 : ¬ s 4 := by intro p4; exact h21 p2 p4 p6
          have p8 : s 8 := by apply Classical.byContradiction; intro n8; exact h4 n0 n4 n8
          have n5 : ¬ s 5 := by intro p5; exact h23 p2 p5 p8
          have p3 : s 3 := by apply Classical.byContradiction; intro n3; exact h32 n3 n4 n5
          have n21 : ¬ s 21 := by intro p21; exact h35 p3 p12 p21
          exact h40 n5 n13 n21
        · have n6 := p6
          have p3 : s 3 := by apply Classical.byContradiction; intro n3; exact h2 n0 n3 n6
          have n21 : ¬ s 21 := by intro p21; exact h35 p3 p12 p21
          have p5 : s 5 := by apply Classical.byContradiction; intro n5; exact h40 n5 n13 n21
          have n8 : ¬ s 8 := by intro p8; exact h23 p2 p5 p8
          have p4 : s 4 := by apply Classical.byContradiction; intro n4; exact h4 n0 n4 n8
          exact h33 p3 p4 p5
      · have n2 := p2
        have p1 : s 1 := by apply Classical.byContradiction; intro n1; exact h0 n0 n1 n2
        have p24 : s 24 := by apply Classical.byContradiction; intro n24; exact h28 n2 n13 n24
        have n25 : ¬ s 25 := by intro p25; exact h97 p24 p25 p26
        by_cases p6 : s 6
        · have n15 : ¬ s 15 := by intro p15; exact h51 p6 p15 p24
          have n16 : ¬ s 16 := by intro p16; exact h53 p6 p16 p26
          have p7 : s 7 := by apply Classical.byContradiction; intro n7; exact h56 n7 n16 n25
          have n4 : ¬ s 4 := by intro p4; exact h15 p1 p4 p7
          have p8 : s 8 := by apply Classical.byContradiction; intro n8; exact h4 n0 n4 n8
          exact h45 p6 p7 p8
        · have n6 := p6
          have p3 : s 3 := by apply Classical.byContradiction; intro n3; exact h2 n0 n3 n6
          have p4 : s 4 := by apply Classical.byContradiction; intro n4; exact h20 n2 n4 n6
          have n7 : ¬ s 7 := by intro p7; exact h15 p1 p4 p7
          have n5 : ¬ s 5 := by intro p5; exact h33 p3 p4 p5
          have p8 : s 8 := by apply Classical.byContradiction; intro n8; exact h22 n2 n5 n8
          have p21 : s 21 := by apply Classical.byContradiction; intro n21; exact h40 n5 n13 n21
          have n12 : ¬ s 12 := by intro p12; exact h35 p3 p12 p21
          have p18 : s 18 := by apply Classical.byContradiction; intro n18; exact h46 n6 n12 n18
          exact h85 p18 p21 p24

/-- Build the lines from all endpoint pairs with integral midpoint in each axis. -/
def geometricLines : List (Nat × Nat × Nat) :=
  (List.range 27).flatMap fun a =>
    (List.range 27).filterMap fun c =>
      if a < c ∧ (a % 3 + c % 3) % 2 = 0 ∧ (a / 3 % 3 + c / 3 % 3) % 2 = 0 ∧ (a / 9 + c / 9) % 2 = 0 then
        some (a,(a + c) / 2, c)
      else none

set_option maxRecDepth 10000 in
theorem geometry :
    lines.map (fun (a, b, c) => (a.val, b.val, c.val)) = geometricLines := by decide +kernel

theorem lineCount : lines.length = 49 := rfl

def flip (p : Cell) : Cell := ⟨26 - p.val, by omega⟩
@[simp] theorem flip_flip : ∀ p, flip (flip p) = p := by decide
@[simp] theorem flip_center : flip 13 = 13 := rfl
theorem flip_fixed : ∀ p, flip p = p ↔ p = 13 := by decide
theorem flip_eq (p q : Cell) : flip p = q ↔ p = flip q := by
  constructor <;> intro h
  · have t := congrArg flip h; simpa using t
  · rw [h, flip_flip]

def centerCase (l : Line) : Prop :=
  (l.1 ≠ 13 ∧ l.2.1 ≠ 13 ∧ l.2.2 ≠ 13 ∧ (flip l.2.2, flip l.2.1, flip l.1) ∈ lines) ∨
  (l.2.1 = 13 ∧ l.1 = flip l.2.2 ∧ l.1 ≠ 13 ∧ l.2.2 ≠ 13)
instance (l : Line) : Decidable (centerCase l) := by unfold centerCase; infer_instance
private theorem classify : lines.all (fun l => decide (centerCase l)) = true := by decide

def mirror (o : Marks) : Marks := fun p => p = 13 ∨ o (flip p)
def separated (o : Marks) : Prop := ∀ q, o q → ¬ o (flip q)
def insert (m : Marks) (p : Cell) : Marks := fun q => q = p ∨ m q
def free (a b : Marks) (p : Cell) : Prop := ¬ a p ∧ ¬ b p
def empty : Marks := fun _ => False

theorem mirrorSafe {o : Marks} (ho : ¬ hasLine o) (hs : separated o) :
    ¬ hasLine (mirror o) := by
  rintro ⟨l, hl, ha, hb, hc⟩
  have cl : centerCase l := of_decide_eq_true ((List.all_eq_true.mp classify) l hl)
  rcases cl with ⟨an, bn, cn, hr⟩ | ⟨_, hh, an, cn⟩
  · exact ho ⟨_, hr, hc.resolve_left cn, hb.resolve_left bn, ha.resolve_left an⟩
  · have t := hs _ (hc.resolve_left cn)
    rw [← hh] at t
    exact t (ha.resolve_left an)

theorem spaceRemains {a b : Marks} (ha : ¬ hasLine a) (hb : ¬ hasLine b) :
    ∃ q, free a b q := by
  classical
  apply Classical.byContradiction; intro no
  obtain ⟨l, hl, h1, h2, h3⟩ := (noDraw a).resolve_left ha
  have owned : ∀ q, ¬a q → b q := fun q h =>
    Classical.byContradiction (fun nh => no ⟨q, h, nh⟩)
  exact hb ⟨l, hl, owned _ h1, owned _ h2, owned _ h3⟩

/-- Finite game-tree semantics for positions reached before any loss.
A winning mover claims an empty cell safely and leaves a losing opponent.
A losing mover has a legal move, and every safe move leaves a winning opponent.
A full board is never classified as a forced loss by the second rule. -/
inductive Outcome : Bool → Marks → Marks → Prop where
  | win {a b : Marks} (p : Cell) : free a b p → ¬ hasLine (insert a p) →
      Outcome false b (insert a p) → Outcome true a b
  | lose {a b : Marks} : (∃ p, free a b p) →
      (∀ p, free a b p → ¬ hasLine (insert a p) → Outcome true b (insert a p)) →
      Outcome false a b

theorem mirror_loses (o : Marks) (rest : List Cell) (contains : ∀ p, ¬o p → p ∈ rest)
    (hs : separated o) (safe : ¬ hasLine o) : Outcome false o (mirror o) := by
  classical
  apply Outcome.lose (spaceRemains safe (mirrorSafe safe hs))
  intro p hp hpSafe
  obtain ⟨hpO, hpX⟩ := hp
  have pnc : p ≠ 13 := fun h => hpX (Or.inl h)
  have hpR : ¬o (flip p) := fun h => hpX (Or.inr h)
  have rne : flip p ≠ p := fun h => pnc ((flip_fixed p).mp h)
  have sep : separated (insert o p) := by
    intro q h k
    rcases h with h|h <;> rcases k with k|k
    · subst q; exact rne k
    · subst q; exact hpR k
    · have hq := (flip_eq q p).mp k
      rw [hq] at h; exact hpR h
    · exact hs q h k
  have next : insert (mirror o) (flip p) = mirror (insert o p) := by
    funext q; apply propext
    simp only [insert, mirror, flip_eq, or_left_comm, or_assoc, or_comm]
  apply Outcome.win (flip p)
  · constructor
    · rintro (h | h)
      · exact pnc ((flip_eq p 13).mp h)
      · exact hpO (by simpa using h)
    · exact fun h => h.elim rne hpR
  · rw [next]
    exact mirrorSafe hpSafe sep
  · rw [next]
    exact mirror_loses (insert o p) (rest.erase p) (fun q h =>
      (List.mem_erase_of_ne (fun e => h (Or.inl e))).mpr
        (contains q (fun k => h (Or.inr k)))) sep hpSafe
termination_by rest.length
decreasing_by
  have hm := contains p hpO
  have hpos := List.length_pos_of_mem hm
  rw [List.length_erase_of_mem hm]
  omega

/-- The second player loses after the first player opens at the center. -/
theorem centerWins : Outcome false empty (insert empty 13) := by
  have eqn : insert empty 13 = mirror empty := rfl
  rw [eqn]
  exact mirror_loses empty (List.finRange 27) (fun p _ => List.mem_finRange p)
    (fun _ h => False.elim h) (fun ⟨_, _, h, _⟩ => False.elim h)


/-- A canonical opening for each of the four orbits. -/
def representative (p : Cell) : Cell :=
  match [p.val%3, p.val/3%3, p.val/9].count 1 with
  | 0 => 0
  | 1 => 1
  | 2 => 4
  | _ => 13

private def symCode (p : Cell) : Nat :=
  match p.val with
  | 2 => 1
  | 3 => 16
  | 5 => 19
  | 6 => 2
  | 7 => 2
  | 8 => 3
  | 9 => 40
  | 10 => 8
  | 11 => 45
  | 12 => 40
  | 14 => 45
  | 15 => 42
  | 16 => 14
  | 17 => 47
  | 18 => 4
  | 19 => 4
  | 20 => 5
  | 21 => 20
  | 22 => 4
  | 23 => 23
  | 24 => 6
  | 25 => 6
  | 26 => 7
  | _ => 0

private def sym (p q : Cell) : Cell :=
  let k := symCode p
  let x := q.val % 3
  let y := q.val / 3 % 3
  let z := q.val / 9
  let a := match k/8 with
    | 0 => (x, y, z) | 1 => (x, z, y) | 2 => (y, x, z)
    | 3 => (y, z, x) | 4 => (z, x, y) | _ => (z, y, x)
  let flipIf (i u : Nat) := if k.testBit i then 2-u else u
  Fin.ofNat 27 (flipIf 0 a.1 + 3 * flipIf 1 a.2.1 + 9 * flipIf 2 a.2.2)

private def mapLine (f : Cell → Cell) (l : Line) : Line := (f l.1, f l.2.1, f l.2.2)
private def revLine (l : Line) : Line := (l.2.2, l.2.1, l.1)

private theorem sym_invol : ∀ (p q : Cell), sym p (sym p q) = q := by decide
private theorem sym_first : ∀ p : Cell, sym p p = representative p := by decide
private def preservesLines (p : Cell) : Bool :=
  lines.all fun l =>
    let m := mapLine (sym p) l
    decide (m ∈ lines ∨ revLine m ∈ lines)

private theorem symmetry0 : preservesLines 0 = true := by decide +kernel
private theorem symmetry1 : preservesLines 1 = true := by decide +kernel
private theorem symmetry2 : preservesLines 2 = true := by decide +kernel
private theorem symmetry3 : preservesLines 3 = true := by decide +kernel
private theorem symmetry4 : preservesLines 4 = true := by decide +kernel
private theorem symmetry5 : preservesLines 5 = true := by decide +kernel
private theorem symmetry6 : preservesLines 6 = true := by decide +kernel
private theorem symmetry7 : preservesLines 7 = true := by decide +kernel
private theorem symmetry8 : preservesLines 8 = true := by decide +kernel
private theorem symmetry9 : preservesLines 9 = true := by decide +kernel
private theorem symmetry10 : preservesLines 10 = true := by decide +kernel
private theorem symmetry11 : preservesLines 11 = true := by decide +kernel
private theorem symmetry12 : preservesLines 12 = true := by decide +kernel
private theorem symmetry13 : preservesLines 13 = true := by decide +kernel
private theorem symmetry14 : preservesLines 14 = true := by decide +kernel
private theorem symmetry15 : preservesLines 15 = true := by decide +kernel
private theorem symmetry16 : preservesLines 16 = true := by decide +kernel
private theorem symmetry17 : preservesLines 17 = true := by decide +kernel
private theorem symmetry18 : preservesLines 18 = true := by decide +kernel
private theorem symmetry19 : preservesLines 19 = true := by decide +kernel
private theorem symmetry20 : preservesLines 20 = true := by decide +kernel
private theorem symmetry21 : preservesLines 21 = true := by decide +kernel
private theorem symmetry22 : preservesLines 22 = true := by decide +kernel
private theorem symmetry23 : preservesLines 23 = true := by decide +kernel
private theorem symmetry24 : preservesLines 24 = true := by decide +kernel
private theorem symmetry25 : preservesLines 25 = true := by decide +kernel
private theorem symmetry26 : preservesLines 26 = true := by decide +kernel

private theorem sym_lines (p : Cell) : preservesLines p = true := by
  match p with
  | ⟨0, _⟩ => exact symmetry0
  | ⟨1, _⟩ => exact symmetry1
  | ⟨2, _⟩ => exact symmetry2
  | ⟨3, _⟩ => exact symmetry3
  | ⟨4, _⟩ => exact symmetry4
  | ⟨5, _⟩ => exact symmetry5
  | ⟨6, _⟩ => exact symmetry6
  | ⟨7, _⟩ => exact symmetry7
  | ⟨8, _⟩ => exact symmetry8
  | ⟨9, _⟩ => exact symmetry9
  | ⟨10, _⟩ => exact symmetry10
  | ⟨11, _⟩ => exact symmetry11
  | ⟨12, _⟩ => exact symmetry12
  | ⟨13, _⟩ => exact symmetry13
  | ⟨14, _⟩ => exact symmetry14
  | ⟨15, _⟩ => exact symmetry15
  | ⟨16, _⟩ => exact symmetry16
  | ⟨17, _⟩ => exact symmetry17
  | ⟨18, _⟩ => exact symmetry18
  | ⟨19, _⟩ => exact symmetry19
  | ⟨20, _⟩ => exact symmetry20
  | ⟨21, _⟩ => exact symmetry21
  | ⟨22, _⟩ => exact symmetry22
  | ⟨23, _⟩ => exact symmetry23
  | ⟨24, _⟩ => exact symmetry24
  | ⟨25, _⟩ => exact symmetry25
  | ⟨26, _⟩ => exact symmetry26
  | ⟨n + 27, h⟩ => omega

private def rename (p : Cell) (a : Marks) : Marks := fun q => a (sym p q)

private theorem rename_line {p : Cell} {a : Marks} :
    hasLine (rename p a) → hasLine a := by
  rintro ⟨l, hl, h1, h2, h3⟩
  have mem := of_decide_eq_true (List.all_eq_true.mp (sym_lines p) l hl)
  rcases mem with hf | hr
  · exact ⟨_, hf, h1, h2, h3⟩
  · exact ⟨_, hr, h3, h2, h1⟩

private theorem rename_invol (p : Cell) (a : Marks) :
    rename p (rename p a) = a := by
  funext q; simp [rename, sym_invol]

private theorem sym_eq (p q t : Cell) : sym p q = t ↔ q = sym p t := by
  constructor <;> intro h
  · have h' := congrArg (sym p) h; simpa [sym_invol] using h'
  · rw [h, sym_invol]

private theorem rename_insert (p : Cell) (a : Marks) (t : Cell) :
    rename p (insert a t) = insert (rename p a) (sym p t) := by
  funext q; apply propext; simp [rename, insert, sym_eq]

private theorem moveOutcome {v a b} (p : Cell) (h : Outcome v a b) :
    Outcome v (rename p a) (rename p b) := by
  induction h with
  | @win a b q freeQ safeQ _ ih =>
    rw [rename_insert] at ih
    apply Outcome.win (sym p q) _ _ ih
    · simpa [free, rename, sym_invol] using freeQ
    · rw [←rename_insert]; exact fun t => safeQ (rename_line t)
  | @lose a b hasFree _ ih =>
    apply Outcome.lose
    · obtain ⟨t, ht⟩ := hasFree
      exact ⟨sym p t, by simpa [free, rename, sym_invol] using ht⟩
    · intro t ht st
      have hst : ¬ hasLine (insert a (sym p t)) := by
        intro hh
        apply st
        suffices hs : hasLine (rename p (insert (rename p a) t)) from rename_line hs
        rwa [rename_insert, rename_invol]
      have ind := ih (sym p t) ht hst
      simpa only [rename_insert, sym_invol] using ind

private theorem incompatible {v a b} (h : Outcome v a b) :
    ¬ Outcome (!v) a b := by
  induction h with
  | win p hp hs _ ih =>
    intro contra; cases contra with
    | lose _ all => exact ih (all p hp hs)
  | lose _ _ ih =>
    intro contra; cases contra with
    | win p hp hs tail => exact ih p hp hs tail

def singleton (p : Cell) : Marks := insert empty p
def winsOpening (p : Cell) : Prop := Outcome false empty (singleton p)

private theorem reply_wins {p q : Cell} (ne : q ≠ p)
    (safe : ¬ hasLine (singleton q))
    (h : Outcome false (singleton p) (singleton q)) :
    Outcome true empty (singleton p) :=
  Outcome.win q ⟨fun e => e, fun e => e.elim ne False.elim⟩ safe h

theorem singleton_safe (p : Cell) : ¬ hasLine (singleton p) := by
  rintro ⟨l, hl, h1, h2, _⟩
  have different : l.1 ≠ l.2.1 := of_decide_eq_true (List.all_eq_true.mp
    (show lines.all (fun t => decide (t.1 ≠ t.2.1)) = true by decide) l hl)
  exact different ((h1.resolve_right id).trans (h2.resolve_right id).symm)

private theorem orbits : ∀ p : Cell,
    representative p = 0 ∨ representative p = 1 ∨ representative p = 4 ∨
    p = 13 := by decide

/-- Wins for the second player at the representatives transport to all noncentral openings. -/
theorem noncentral_loses_of_representatives
    (corner : Outcome true empty (singleton 0))
    (edge : Outcome true empty (singleton 1))
    (face : Outcome true empty (singleton 4)) :
    ∀ p : Cell, p ≠ 13 → Outcome true empty (singleton p) := by
  intro p offCenter
  have win : Outcome true empty (singleton (representative p)) := by
    rcases orbits p with h0 | h1 | h4 | hc
    · rw [h0]
      exact corner
    · rw [h1]
      exact edge
    · rw [h4]
      exact face
    · exact (offCenter hc).elim
  have transported := moveOutcome p win
  change Outcome true empty (rename p (insert empty (representative p))) at transported
  rw [rename_insert, ← sym_first p, sym_invol] at transported
  exact transported

theorem uniqueness_of_representatives
    (corner : Outcome true empty (singleton 0))
    (edge : Outcome true empty (singleton 1))
    (face : Outcome true empty (singleton 4)) :
    ∀ p : Cell, winsOpening p ↔ p = 13 := by
  intro p
  constructor
  · intro h
    apply Classical.byContradiction
    intro offCenter
    exact incompatible (noncentral_loses_of_representatives corner edge face p offCenter) h
  · rintro rfl
    exact centerWins

theorem noncentral_loses_of_three
    (corner : Outcome false (singleton 0) (singleton 14))
    (edge : Outcome false (singleton 1) (singleton 3))
    (face : Outcome false (singleton 4) (singleton 14)) :
    ∀ p : Cell, p ≠ 13 → Outcome true empty (singleton p) :=
  noncentral_loses_of_representatives (reply_wins (by decide) (singleton_safe 14) corner)
    (reply_wins (by decide) (singleton_safe 3) edge)
    (reply_wins (by decide) (singleton_safe 14) face)

theorem uniqueness_of_three
    (corner : Outcome false (singleton 0) (singleton 14))
    (edge : Outcome false (singleton 1) (singleton 3))
    (face : Outcome false (singleton 4) (singleton 14)) :
    ∀ p : Cell, winsOpening p ↔ p = 13 :=
  uniqueness_of_representatives (reply_wins (by decide) (singleton_safe 14) corner)
    (reply_wins (by decide) (singleton_safe 3) edge)
    (reply_wins (by decide) (singleton_safe 14) face)

end CubicMisere
