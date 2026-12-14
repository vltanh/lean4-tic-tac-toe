import Std

namespace FiveCube.Pairing

abbrev Point := Fin 125
abbrev Line := List Point
abbrev Marks := Point → Prop

/-- Codes 0..4 denote fixed coordinates, 5 denotes t, and 6 denotes 4−t. -/
private def axis (a t : Nat) : Nat :=
  if a < 5 then a else if a = 5 then t else 4-t

private def oriented (a b c : Nat) : Bool :=
  a == 5 || (a < 5 && (b == 5 || (b < 5 && c == 5)))

private def encode (a b c : Fin 7) (t : Fin 5) : Point := by
  let val (w : Fin 7) := axis w.val t.val
  have bound (w : Fin 7) : val w < 5 := by
    dsimp [val, axis]
    split
    · assumption
    · split
      · exact t.isLt
      · omega
  exact ⟨25 * val a + 5 * val b + val c, by
    have := bound a; have := bound b; have := bound c; omega⟩

/-- All full straight lines, canonically oriented by their first varying coordinate. -/
def lines : List Line :=
  (List.finRange 7).flatMap fun a => (List.finRange 7).flatMap fun b =>
    (List.finRange 7).filterMap fun c =>
      if oriented a.val b.val c.val then some ((List.finRange 5).map (encode a b c))
      else none

theorem line_count : lines.length = 109 := by decide

structure Leaf where
  x : List Point
  o : List Point
  partners : Array Point

def Leaf.mate (d : Leaf) (p : Point) : Point :=
  d.partners[p.val]?.getD p

/-- A self-mate is an unpaired point. Every nontrivial mate must be free. -/
def Valid (d : Leaf) : Prop :=
  d.x.length = d.o.length ∧ (d.x ++ d.o).Nodup ∧
  (∀ l ∈ lines, ¬(∀ p ∈ l, p ∈ d.x) ∧ ¬(∀ p ∈ l, p ∈ d.o)) ∧
  (∀ p : Point, d.mate (d.mate p) = p ∧
    (d.mate p ≠ p → p ∉ d.x ∧ p ∉ d.o)) ∧
  ∀ l ∈ lines, (∃ p ∈ l, p ∈ d.o) ∨ (∃ p ∈ l, d.mate p ≠ p ∧ d.mate p ∈ l)

private def check (d : Leaf) : Bool :=
  d.x.length == d.o.length && decide (d.x ++ d.o).Nodup &&
  lines.all (fun l => !(l.all (d.x.contains ·)) && !(l.all (d.o.contains ·))) &&
  (List.finRange 125).all (fun p =>
    d.mate (d.mate p) == p && (d.mate p == p || !(d.x.contains p) && !(d.o.contains p))) &&
  lines.all (fun l =>
    l.any (d.o.contains ·) || l.any (fun p => d.mate p != p && l.contains (d.mate p)))

private theorem check_valid (d : Leaf) (h : check d = true) : Valid d := by
  simp only [check, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq,
    List.all_eq_true, Bool.not_eq_true', List.any_eq_true, List.contains_iff_mem,
    bne_iff_ne, List.mem_finRange, true_implies] at h
  rcases h with ⟨⟨⟨⟨hlen,hdisj⟩,hnowin⟩,hmate⟩,hcover⟩
  refine ⟨hlen,hdisj,?_,?_,hcover⟩
  · intro l hl
    rcases hnowin l hl with ⟨hx,ho⟩
    constructor
    · intro w
      exact Bool.false_ne_true ((hx.symm.trans (List.all_eq_true.mpr
        (fun p hp => List.contains_iff_mem.mpr (w p hp)))))
    · intro w
      exact Bool.false_ne_true ((ho.symm.trans (List.all_eq_true.mpr
        (fun p hp => List.contains_iff_mem.mpr (w p hp)))))
  · intro p
    rcases hmate p with ⟨hi,he⟩
    refine ⟨hi, fun hn => ?_⟩
    rcases he with he | ⟨hx,ho⟩
    · exact (hn he).elim
    · exact ⟨fun hp => Bool.false_ne_true (hx.symm.trans (List.contains_iff_mem.mpr hp)),
             fun hp => Bool.false_ne_true (ho.symm.trans (List.contains_iff_mem.mpr hp))⟩

def Wins (m : Marks) : Prop := ∃ l ∈ lines, ∀ p ∈ l, m p

def Protected (d : Leaf) (m b : Marks) : Prop :=
  (∀ p, p ∈ d.o → b p) ∧ (∀ p, d.mate p ≠ p → m p → b (d.mate p))

def add (m : Marks) (p : Point) : Marks := fun q => q = p ∨ m q

def free (m b : Marks) (p : Point) : Prop := ¬m p ∧ ¬b p

def record (b : Marks) : Option Point → Marks
  | none => b
  | some q => add b q

def legal (m b : Marks) : Option Point → Prop
  | none => ∀ q, ¬free m b q
  | some q => free m b q

/-- A defender's reply is mandatory whenever a free point remains. -/
def survives : Nat → Marks → Marks → Prop
  | 0, m, _ => ¬Wins m
  | n+1, m, b => ¬Wins m ∧ ∀ p, free m b p →
     ¬Wins (add m p) ∧ ∃ r, legal (add m p) b r ∧ survives n (add m p) (record b r)

theorem protected_safe {d : Leaf} (hd : Valid d) {m b : Marks}
    (h : Protected d m b) (disj : ∀ q, m q → ¬b q) : ¬Wins m := by
  rintro ⟨l,hl,win⟩
  rcases hd.2.2.2.2 l hl with ⟨p,hp,ho⟩ | ⟨p,hp,hne,hm⟩
  · exact disj p (win p hp) (h.1 p ho)
  · exact disj (d.mate p) (win _ hm) (h.2 p hne (win p hp))

private theorem protected_play {d : Leaf} (hd : Valid d) (n : Nat) {m b : Marks}
    (h : Protected d m b) (disj : ∀ q, m q → ¬b q) : survives n m b := by
  classical
  induction n generalizing m b with
  | zero => exact protected_safe hd h disj
  | succ n ih =>
    refine ⟨protected_safe hd h disj, ?_⟩
    intro p hp
    have disjP : ∀ q, add m p q → ¬b q := by
      rintro q (rfl | hm)
      · exact hp.2
      · exact disj q hm
    have invol := (hd.2.2.2.1 p).1
    have mateFree (hne : d.mate p ≠ p) : ¬add m p (d.mate p) := by
      rintro (heq | hm)
      · exact hne heq
      · have h' : d.mate (d.mate p) ≠ d.mate p := by simpa [invol] using Ne.symm hne
        have := h.2 _ h' hm
        exact hp.2 (invol ▸ this)
    have finish (r : Option Point) (hr : legal (add m p) b r)
        (hx : Protected d (add m p) (record b r)) :
        ¬Wins (add m p) ∧ ∃ s, legal (add m p) b s ∧ survives n (add m p) (record b s) := by
      have dj : ∀ q, add m p q → ¬record b r q := by
        intro q hq
        cases r with
        | none => exact disjP q hq
        | some s =>
          rintro (rfl | hb)
          · exact hr.1 hq
          · exact disjP q hq hb
      exact ⟨protected_safe hd hx dj, r, hr, ih hx dj⟩
    by_cases need : d.mate p ≠ p ∧ ¬b (d.mate p)
    · apply finish (some (d.mate p)) ⟨mateFree need.1, need.2⟩
      refine ⟨fun q hq => Or.inr (h.1 q hq), ?_⟩
      rintro q hne (rfl | hm)
      · exact Or.inl rfl
      · exact Or.inr (h.2 q hne hm)
    · have old : Protected d (add m p) b := by
        refine ⟨h.1, ?_⟩
        rintro q hne (rfl | hm)
        · exact Classical.byContradiction (fun hmissing => need ⟨hne, hmissing⟩)
        · exact h.2 q hne hm
      by_cases avail : ∃ q, free (add m p) b q
      · obtain ⟨q,hq⟩ := avail
        exact finish (some q) hq ⟨fun z hz => Or.inr (old.1 z hz),
          fun z hne hz => Or.inr (old.2 z hne hz)⟩
      · exact finish none (fun q hq => avail ⟨q,hq⟩) old

/-- Any choice of X marks among the initially unmatched cells outside O admits
    the same defensive strategy. -/
theorem unmatched_survives {d : Leaf} (hd : Valid d) (n : Nat) {m : Marks}
    (unmatched : ∀ p, m p → d.mate p = p) (disj : ∀ p, m p → p ∉ d.o) :
    survives n m (fun p => p ∈ d.o) :=
  protected_play hd n ⟨fun _ h => h, fun p hn hm => (hn (unmatched p hm)).elim⟩ disj

theorem valid_survives {d : Leaf} (hd : Valid d) (n : Nat) :
    survives n (fun p => p ∈ d.x) (fun p => p ∈ d.o) := by
  apply protected_play hd
  · exact ⟨fun _ h => h, fun p hne hp => False.elim (((hd.2.2.2.1 p).2 hne).1 hp)⟩
  · exact fun q hx ho => (List.nodup_append.mp hd.2.1).2.2 q hx q ho rfl

def leaf10 : Leaf where
  x := [63, 68, 69, 89, 92, 94, 97, 98, 99, 123]
  o := [0, 8, 24, 29, 31, 43, 62, 93, 95, 100]
  partners := #[
    0, 6, 7, 28, 64, 80, 1, 2, 8, 33, 12, 86, 10, 38, 39,
    18, 66, 42, 15, 44, 72, 41, 47, 48, 24, 30, 76, 32, 3, 29,
    25, 31, 27, 9, 109, 85, 37, 36, 13, 14, 90, 21, 17, 43, 19,
    49, 121, 22, 23, 45, 51, 50, 102, 58, 59, 56, 55, 107, 53, 54,
    70, 71, 62, 63, 4, 67, 16, 65, 68, 69, 60, 61, 20, 74, 73,
    78, 26, 82, 75, 84, 5, 83, 77, 81, 79, 35, 11, 88, 87, 89,
    40, 96, 92, 93, 94, 95, 91, 97, 98, 99, 100, 116, 52, 113, 108,
    106, 105, 57, 104, 34, 111, 110, 117, 103, 119, 118, 101, 112, 115, 114,
    122, 46, 120, 123, 124]

def leaf12 : Leaf where
  x := [62, 4, 12, 17, 19, 21, 44, 49, 66, 69, 73, 79]
  o := [0, 16, 24, 33, 37, 46, 54, 61, 67, 83, 94, 100]
  partners := #[
    0, 51, 7, 8, 4, 6, 5, 2, 3, 59, 11, 10, 12, 63, 38,
    65, 16, 17, 43, 19, 45, 21, 42, 48, 24, 26, 25, 52, 78, 34,
    35, 106, 57, 33, 29, 30, 88, 37, 14, 64, 41, 40, 22, 18, 44,
    20, 46, 72, 23, 49, 60, 1, 27, 58, 54, 56, 55, 32, 53, 9,
    50, 61, 62, 13, 39, 15, 66, 67, 74, 69, 71, 70, 47, 73, 68,
    76, 75, 82, 28, 79, 105, 91, 77, 83, 84, 110, 89, 93, 36, 86,
    95, 81, 122, 87, 94, 90, 97, 96, 98, 99, 100, 121, 117, 113, 108,
    80, 31, 109, 104, 107, 85, 112, 111, 103, 119, 116, 115, 102, 118, 114,
    123, 101, 92, 120, 124]

def leaf12AllReplies : Leaf where
  x := [62, 12, 17, 19, 44, 49, 52, 69, 73, 84, 97, 98]
  o := [7, 0, 24, 33, 37, 46, 54, 61, 67, 83, 94, 100]
  partners := #[
    0, 21, 27, 13, 8, 55, 31, 7, 4, 59, 11, 10, 12, 3, 38,
    16, 15, 17, 43, 19, 45, 1, 42, 48, 24, 26, 25, 2, 78, 34,
    35, 6, 92, 33, 29, 30, 114, 37, 14, 64, 41, 40, 22, 18, 44,
    20, 46, 72, 23, 49, 60, 76, 52, 58, 54, 5, 57, 56, 53, 9,
    50, 61, 62, 88, 39, 115, 116, 67, 74, 69, 71, 70, 47, 73, 68,
    79, 51, 82, 28, 75, 90, 91, 77, 83, 84, 110, 89, 93, 63, 86,
    80, 81, 32, 87, 94, 96, 95, 97, 98, 99, 100, 121, 107, 113, 108,
    106, 105, 102, 104, 119, 85, 112, 111, 103, 36, 65, 66, 118, 117, 109,
    122, 101, 120, 123, 124]

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

def availableUnmatched (d : Leaf) : List Point :=
  (List.finRange 125).filter (fun p => d.mate p == p && !(d.o.contains p))

theorem leaf10_unmatched : (availableUnmatched leaf10).length = 11 := by decide
theorem leaf12_unmatched :
    (availableUnmatched leaf12).length = 17 ∧ 62 ∈ availableUnmatched leaf12 := by decide

theorem leaf10_valid : Valid leaf10 := by
  apply check_valid
  decide

theorem leaf10_survives (n : Nat) :
    survives n (fun p => p ∈ leaf10.x) (fun p => p ∈ leaf10.o) :=
  valid_survives leaf10_valid n

theorem leaf12_valid : Valid leaf12 := by
  apply check_valid
  decide

theorem leaf12_survives (n : Nat) :
    survives n (fun p => p ∈ leaf12.x) (fun p => p ∈ leaf12.o) :=
  valid_survives leaf12_valid n

theorem leaf12AllReplies_valid : Valid leaf12AllReplies := by
  apply check_valid
  decide

/-- Witness points in the five noncentral opening classes. -/
theorem leaf10_opening_examples :
    [124,94,68,69,63].all (fun p => (availableUnmatched leaf10).contains p) = true := by
  decide

/-- Representatives of all five noncentral classes occur in O's mark set.
    Their order can be permuted without changing the final position. -/
theorem leaf12_reply_examples :
    leaf12AllReplies.x.head? = some 62 ∧
      [0,46,54,7,37].all (fun p => leaf12AllReplies.o.contains p) = true := by decide

/-- The non-space-diagonal surplus, number of body diagonals, and number of
    directions with a missing coordinate level. Negative surpluses are rounded
    upward to zero since only upper bounds are needed. -/
structure Profile where
  surplus : Nat
  diagonals : Nat
  missing : Nat
  deriving DecidableEq, Repr

private def limits : List Profile :=
  [⟨4,2,0⟩, ⟨3,3,1⟩, ⟨3,2,2⟩, ⟨2,4,1⟩, ⟨2,1,3⟩]

private def profile (mask : Fin 256) : Profile :=
  let corners := (List.range 8).filter (fun i => mask.val.testBit i)
  let s := corners.length
  let b := (corners.filter (fun i => i < 4 && mask.val.testBit (7-i))).length
  let c := ((List.range 3).filter fun j =>
    corners.all (fun i => i.testBit j) || corners.all (fun i => !i.testBit j)).length
  ⟨2*s+b-(s*(s-1)/2), s-b, c⟩

private def dominated (p r : Profile) : Bool :=
  p.surplus <= r.surplus && p.diagonals <= r.diagonals && p.missing <= r.missing

theorem corner_profiles : ∀ m : Fin 256, limits.any (dominated (profile m)) = true := by
  decide

def combine (a b : Profile) : Nat :=
  a.surplus + b.surplus + min 4 (a.diagonals+b.diagonals) + min 3 (a.missing+b.missing)

theorem profile_table : limits.all (fun a => limits.all (fun b => combine a b ≤ 13)) = true := by
  decide

theorem combined_corner_bound (u v : Fin 256) : combine (profile u) (profile v) ≤ 13 := by
  obtain ⟨a,ha,hua⟩ := List.any_eq_true.mp (corner_profiles u)
  obtain ⟨b,hb,hvb⟩ := List.any_eq_true.mp (corner_profiles v)
  have h := List.all_eq_true.mp (List.all_eq_true.mp profile_table a ha) b hb
  simp only [dominated, Bool.and_eq_true, decide_eq_true_eq] at hua hvb
  have hab : combine a b ≤ 13 := of_decide_eq_true h
  unfold combine at hab ⊢
  omega

/-- Arithmetic step used after counting blocked lines and available pairs. -/
theorem depth_of_coverage {t hit : Nat} (hpairs : 47+t ≤ hit) :
    (hit ≤ 4*t+17 → 10 ≤ t) ∧ (hit ≤ 4*t+13 → 12 ≤ t) := by omega

end FiveCube.Pairing
