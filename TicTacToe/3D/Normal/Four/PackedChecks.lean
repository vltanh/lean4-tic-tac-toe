module

public import TicTacToe.«3D».Normal.Four.Geometry
public import TicTacToe.«3D».Normal.Four.PackedLanes
public import TicTacToe.Common.OrdinaryNode
public import Init.Data.Nat.Power2.Bitwise
import all Init.Data.Nat.Power2.Basic

/-! Parallel line, threat, and reply tests for the Qubic certificate. -/

@[expose] public section

namespace TicTacToe.Qubic.LanePacking

open Bitboard (bit mask mask_bit)
open Ordinary (clearHigh missing missing_bit)

def clearLowest (x : Nat) : Nat := x &&& (x - 1)

def subsetMasks : List (Fin size) → List Nat
  | [] => [0]
  | p :: rest =>
    let tails := subsetMasks rest
    tails ++ tails.map fun t => t ||| bit p

private theorem filteredMask_mem (points : List (Fin size)) (keep : Fin size → Bool) :
    mask (points.filter keep) ∈ subsetMasks points := by
  induction points with
  | nil => simp [mask, subsetMasks]
  | cons p rest ih =>
    cases selected : keep p with
    | false => simp [subsetMasks, selected, ih]
    | true =>
      apply List.mem_append_right
      simp only [List.filter_cons_of_pos selected, mask, List.foldr_cons, Bitboard.put,
        List.mem_map]
      exact ⟨mask (rest.filter keep), ih, rfl⟩

def lineCells (t : Nat) : List (Fin 64) :=
  (List.finRange 64).filter fun i => t.testBit i.val

theorem target_fits {t : Nat} (mem : t ∈ targets) : t < high :=
  of_decide_eq_true (List.all_eq_true.mp
    (show targets.all (fun q => decide (q < high)) = true by decide +kernel) t mem)

theorem subsetMask_mem_of_contains {g t : Nat} (fit : t < high)
    (included : ∀ i, g.testBit i = true → t.testBit i = true) :
    g ∈ subsetMasks (lineCells t) := by
  have describes : mask ((lineCells t).filter fun i => g.testBit i.val) = g := by
    apply Nat.eq_of_testBit_eq
    intro i
    apply Bool.eq_iff_iff.mpr
    rw [mask_bit]
    constructor
    · rintro ⟨p, listed, rfl⟩
      exact (List.mem_filter.mp listed).2
    · intro found
      have on := included i found
      have under : i < 64 := by
        apply Nat.lt_of_not_ge
        intro no
        have lt := Nat.lt_of_lt_of_le fit (Nat.pow_le_pow_right (by decide) no)
        exact Bool.false_ne_true ((Nat.testBit_lt_two_pow lt).symm.trans on)
      exact ⟨⟨i, under⟩, by simp [lineCells, on, found], rfl⟩
  exact describes ▸ filteredMask_mem (lineCells t) (fun i => g.testBit i.val)

private def countsAgree (n : Nat) : Bool :=
  ((clearLowest n == 0) == (clearHigh n == 0)) &&
  ((clearLowest (clearLowest n) == 0) == (clearHigh (clearHigh n) == 0))

private theorem target_counts : targets.all (fun t => (subsetMasks (lineCells t)).all countsAgree) = true := by
  decide +kernel

theorem clear_zero_agrees {target gaps : Nat} (mem : target ∈ targets)
    (included : ∀ i, gaps.testBit i = true → target.testBit i = true) :
    ((clearLowest gaps == 0) = (clearHigh gaps == 0)) ∧
    ((clearLowest (clearLowest gaps) == 0) = (clearHigh (clearHigh gaps) == 0)) := by
  have inFamily := List.all_eq_true.mp target_counts target mem
  have test := List.all_eq_true.mp inFamily gaps (subsetMask_mem_of_contains (target_fits mem) included)
  simp only [countsAgree, Bool.and_eq_true_iff, beq_iff_eq] at test
  exact test

end TicTacToe.Qubic.LanePacking

namespace TicTacToe.Qubic.Lanes
open TicTacToe.Bitboard (bit contains mask put vacant)
open TicTacToe.Ordinary (availableMask Tactic tacticReplies)
open Ordinary.NodeCheck (withMask withMask_eq)

/-- Each line occupies 64 bits, followed by a high bit used in the lane tests. -/
def combinedTargets : Nat := 0x8010020040000002001000800400000100100100100000004004004004000000100100100100000004004004004000200004000080001080000400002000014000040000400004100001000010000104000040000400004100001000010000108001000200040002000100008000400100010001000100004000400040004000100010001000100004000400040004000020004000800100008000400020001000400040004000400010001000100010000400040004000400010001000100010000080010002000400020001000080004001000100010001000040004000400040001000100010001000040004000400040000200040008001000080004000200010004000400040004000100010001000100004000400040004000100010001000109240000000000002108400000000000111100000000000004444000000000000111100000000000004444000000000001e0000000000000000f0000000000000000780000000000000003c00000000000000002490000000000000842100000000000044440000000000001111000000000000044440000000000001111000000000000780000000000000003c0000000000000001e0000000000000000f000000000000000009240000000000002108400000000000111100000000000004444000000000000111100000000000004444000000000001e0000000000000000f0000000000000000780000000000000003c00000000000000002490000000000000842100000000000044440000000000001111000000000000044440000000000001111000000000000780000000000000003c0000000000000001e0000000000000000f
def lowBits : Nat := 0x8000000000000000400000000000000020000000000000001000000000000000080000000000000004000000000000000200000000000000010000000000000000800000000000000040000000000000002000000000000000100000000000000008000000000000000400000000000000020000000000000001000000000000000080000000000000004000000000000000200000000000000010000000000000000800000000000000040000000000000002000000000000000100000000000000008000000000000000400000000000000020000000000000001000000000000000080000000000000004000000000000000200000000000000010000000000000000800000000000000040000000000000002000000000000000100000000000000008000000000000000400000000000000020000000000000001000000000000000080000000000000004000000000000000200000000000000010000000000000000800000000000000040000000000000002000000000000000100000000000000008000000000000000400000000000000020000000000000001000000000000000080000000000000004000000000000000200000000000000010000000000000000800000000000000040000000000000002000000000000000100000000000000008000000000000000400000000000000020000000000000001000000000000000080000000000000004000000000000000200000000000000010000000000000000800000000000000040000000000000002000000000000000100000000000000008000000000000000400000000000000020000000000000001
def separators : Nat := 0x80000000000000004000000000000000200000000000000010000000000000000800000000000000040000000000000002000000000000000100000000000000008000000000000000400000000000000020000000000000001000000000000000080000000000000004000000000000000200000000000000010000000000000000800000000000000040000000000000002000000000000000100000000000000008000000000000000400000000000000020000000000000001000000000000000080000000000000004000000000000000200000000000000010000000000000000800000000000000040000000000000002000000000000000100000000000000008000000000000000400000000000000020000000000000001000000000000000080000000000000004000000000000000200000000000000010000000000000000800000000000000040000000000000002000000000000000100000000000000008000000000000000400000000000000020000000000000001000000000000000080000000000000004000000000000000200000000000000010000000000000000800000000000000040000000000000002000000000000000100000000000000008000000000000000400000000000000020000000000000001000000000000000080000000000000004000000000000000200000000000000010000000000000000800000000000000040000000000000002000000000000000100000000000000008000000000000000400000000000000020000000000000001000000000000000080000000000000004000000000000000200000000000000010000000000000000

def replicate (board : Nat) : Nat := (board &&& (2 ^ 64 - 1)) * lowBits

def holes (board : Nat) : Nat := combinedTargets ^^^ (combinedTargets &&& replicate board)

/-- The high bits prevent a borrow from crossing a lane boundary. -/
def preceding (word : Nat) : Nat := (word ||| separators) - lowBits

def clearLow (word : Nat) : Nat := word &&& preceding word

def zeroLanes (word : Nat) : Nat := separators ^^^ (separators &&& preceding word)

def hasLine (board : Nat) : Bool := zeroLanes (holes board) != 0

def safeReply (a b : Nat) : Bool :=
  withMask (holes b) fun gaps =>
    (zeroLanes (clearLow gaps) &&& zeroLanes (gaps &&& replicate (a ||| b))) == 0

def safeAcross (a b variants : Nat) : Bool :=
  (a &&& (b ||| variants) == 0) &&
  (withMask (holes b) fun gaps =>
    withMask (clearLow gaps) fun one =>
      withMask (clearLow one) fun two =>
        let offending := zeroLanes one |||
          (zeroLanes two &&& (separators ^^^ zeroLanes (gaps &&& replicate variants)))
        (offending &&& zeroLanes (combinedTargets &&& replicate a)) == 0)

def checkTactic (variants : Nat) : Tactic size → Nat → Nat → Nat → Bool
  | .win p, k, a, b => k != 0 && vacant a (b ||| variants) p && hasLine (put a p)
  | .fork p q r, k, a, b => withMask (put a p) fun after =>
      2 ≤ k && vacant a (b ||| variants) p && vacant after (b ||| variants) q &&
      vacant after (b ||| variants) r && q != r && safeAcross after b variants &&
      hasLine (put after q) && hasLine (put after r)
  | .force p q tail, k, a, b => withMask (put a p) fun after =>
      k != 0 && vacant a (b ||| variants) p && vacant after (b ||| variants) q &&
      safeAcross after b variants && hasLine (put after q) &&
      withMask (put b q) fun response => checkTactic variants tail (k - 1) after response

def coverage (k a b : Nat) (p witness : Fin size) (forced : Bool)
    (plans : List (Nat × Tactic size)) (links : List (Fin size)) : Bool :=
  withMask (put a p) fun after =>
    let needed := if forced then bit witness else availableMask size after b
    vacant a b p && safeReply after b && vacant after b witness &&
      (!forced || hasLine (put after witness)) &&
      contains (tacticReplies plans ||| mask links) needed &&
      plans.all (fun (group, tactic) => checkTactic group tactic k after b)


open LanePacking
open Ordinary (missing missing_bit)
open Bitboard (contains)

abbrev lanes (f : Nat → Nat) : Nat := pack (targets.map f)
abbrev Fits (f : Nat → Nat) : Prop := ∀ t ∈ targets, f t < base
abbrev FitsLow (f : Nat → Nat) : Prop := ∀ t ∈ targets, f t < high

theorem high_lt_base : high < base := by decide

theorem fit_of_low {f : Nat → Nat} (h : FitsLow f) : Fits f :=
  fun t mem => Nat.lt_trans (h t mem) high_lt_base

theorem pack_and {f g : Nat → Nat} (hf : Fits f) (hg : Fits g) :
    lanes f &&& lanes g = lanes (fun t => f t &&& g t) := by
  have eq (x y : Nat) : Nat.bitwise Bool.and x y = x &&& y := by
    apply Nat.eq_of_testBit_eq
    intro i
    rw [Nat.testBit_bitwise (by rfl), Nat.testBit_and]
  simpa only [eq] using bitwise_pack targets f g Bool.and rfl hf hg

theorem pack_or {f g : Nat → Nat} (hf : Fits f) (hg : Fits g) :
    lanes f ||| lanes g = lanes (fun t => f t ||| g t) := by
  have eq (x y : Nat) : Nat.bitwise Bool.or x y = x ||| y := by
    apply Nat.eq_of_testBit_eq
    intro i
    rw [Nat.testBit_bitwise (by rfl), Nat.testBit_or]
  simpa only [eq] using bitwise_pack targets f g Bool.or rfl hf hg

theorem pack_xor {f g : Nat → Nat} (hf : Fits f) (hg : Fits g) :
    lanes f ^^^ lanes g = lanes (fun t => f t ^^^ g t) := by
  have eq (x y : Nat) : Nat.bitwise Bool.xor x y = x ^^^ y := by
    apply Nat.eq_of_testBit_eq
    intro i
    rw [Nat.testBit_bitwise (by rfl), Nat.testBit_xor]
  simpa only [eq] using bitwise_pack targets f g Bool.xor rfl hf hg

def trim (board : Nat) : Nat := board &&& (high - 1)

theorem trim_fit (board : Nat) : trim board < high :=
  Nat.lt_of_le_of_lt Nat.and_le_right (by decide)

theorem combinedTargets_eq : combinedTargets = lanes (fun t => t) := by decide +kernel

theorem lowBits_eq : lowBits = lanes (fun _ => 1) := by decide +kernel

theorem separators_eq : separators = lanes (fun _ => high) := by decide +kernel

theorem replicate_eq (board : Nat) : replicate board = lanes (fun _ => trim board) := by
  simp only [replicate, trim, lowBits_eq]
  exact (pack_replicate targets (Nat.lt_trans (trim_fit board) high_lt_base)).symm

private theorem trim_and (board : Nat) {target : Nat} (fits : target < high) :
    target &&& trim board = target &&& board := by
  apply Nat.eq_of_testBit_eq
  intro i
  simp only [trim, Nat.testBit_and, Nat.testBit_two_pow_sub_one]
  by_cases under : i < 64
  · simp [under]
  · have large := Nat.le_of_not_gt under
    have lt := Nat.lt_of_lt_of_le fits (Nat.pow_le_pow_right (by decide) large)
    simp [Nat.testBit_lt_two_pow lt]

theorem marks_fit (board : Nat) : FitsLow (fun t => t &&& board) :=
  fun _ mem => Nat.lt_of_le_of_lt Nat.and_le_left (target_fits mem)

theorem gap_fit (board : Nat) : FitsLow (fun t => missing t board) := by
  intro t mem
  exact Nat.lt_of_le_of_lt Nat.and_le_left (target_fits mem)

theorem gaps_eq (board : Nat) : holes board = lanes (fun t => missing t board) := by
  have both : FitsLow (fun t => t &&& trim board) := marks_fit _
  simp only [holes, combinedTargets_eq, replicate_eq]
  rw [pack_and (fit_of_low (fun _ h => target_fits h))
        (fit_of_low (fun _ _ => trim_fit board)),
      pack_xor (fit_of_low (fun _ h => target_fits h)) (fit_of_low both)]
  apply congrArg pack
  apply List.map_congr_left
  intro t mem
  rw [trim_and board (target_fits mem)]
  apply Nat.eq_of_testBit_eq
  intro i
  simp only [missing, Nat.testBit_and, Nat.testBit_xor]
  cases t.testBit i <;> cases board.testBit i <;> rfl

theorem pack_marks (board : Nat) :
    combinedTargets &&& replicate board = lanes (fun t => t &&& board) := by
  simp only [combinedTargets_eq, replicate_eq]
  rw [pack_and (fit_of_low (fun _ h => target_fits h))
        (fit_of_low (fun _ _ => trim_fit board))]
  apply congrArg pack
  apply List.map_congr_left
  intro t mem
  exact trim_and board (target_fits mem)

theorem another_mark {f : Nat → Nat} (fit : FitsLow f) (board : Nat) :
    lanes f &&& replicate board = lanes (fun t => f t &&& board) := by
  rw [replicate_eq, pack_and (fit_of_low fit) (fit_of_low (fun _ _ => trim_fit board))]
  apply congrArg pack
  apply List.map_congr_left
  intro t mem
  exact trim_and board (fit t mem)

private theorem high_or {n : Nat} (fit : n < high) : n ||| high = high + n := by
  simpa [high, Nat.or_comm] using (Nat.two_pow_add_eq_or_of_lt fit 1).symm

private theorem withHigh_lt {n : Nat} (fit : n < high) : n ||| high < base :=
  Nat.or_lt_two_pow (Nat.lt_trans fit high_lt_base) high_lt_base

private theorem preceding_fit {f : Nat → Nat} (fit : FitsLow f) :
    Fits (fun t => (f t ||| high) - 1) := fun t mem =>
  Nat.lt_of_le_of_lt (Nat.sub_le _ _) (withHigh_lt (fit t mem))

theorem preceding_eq {f : Nat → Nat} (fit : FitsLow f) :
    preceding (lanes f) = lanes (fun t => (f t ||| high) - 1) := by
  simp only [preceding, separators_eq, lowBits_eq]
  rw [pack_or (fit_of_low fit) (fun _ _ => high_lt_base)]
  apply pack_predecessor
  · intro t mem
    exact withHigh_lt (fit t mem)
  · intro t mem
    rw [high_or (fit t mem)]
    exact Nat.lt_of_lt_of_le (by decide : 0 < high) (Nat.le_add_right _ _)

private theorem high_disjoint {n : Nat} (fit : n < high) : n &&& high = 0 := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases eq : i = 64
  · subst i
    simp [Nat.testBit_lt_two_pow fit]
  · simp only [Nat.testBit_and, Nat.zero_testBit, high, Nat.testBit_two_pow]
    simp [Ne.symm eq]

private theorem lane_clear {n : Nat} (fit : n < high) :
    n &&& ((n ||| high) - 1) = clearLowest n := by
  cases n with
  | zero => simp [clearLowest]
  | succ m =>
    have predFit : m < high := Nat.lt_of_succ_lt fit
    rw [high_or fit, show high + (m + 1) - 1 = high + m by omega, ← high_or predFit,
      Nat.and_or_distrib_left, high_disjoint fit, Nat.or_zero]
    rfl

theorem clear_fit {f : Nat → Nat} (fit : FitsLow f) : FitsLow (fun t => clearLowest (f t)) :=
  fun t mem => Nat.lt_of_le_of_lt Nat.and_le_left (fit t mem)

theorem clearLanes_eq {f : Nat → Nat} (fit : FitsLow f) :
    clearLow (lanes f) = lanes (fun t => clearLowest (f t)) := by
  rw [clearLow, preceding_eq fit, pack_and (fit_of_low fit) (preceding_fit fit)]
  apply congrArg pack
  apply List.map_congr_left
  intro t mem
  exact lane_clear (fit t mem)

def zeroFlag (n : Nat) : Nat := if n = 0 then high else 0

theorem flag_fit (f : Nat → Nat) : Fits (fun t => zeroFlag (f t)) := by
  intro t _
  change (if f t = 0 then high else 0) < base
  split
  · exact high_lt_base
  · decide

private theorem lane_zero {n : Nat} (fit : n < high) :
    high ^^^ (high &&& ((n ||| high) - 1)) = zeroFlag n := by
  cases n with
  | zero => decide +kernel
  | succ m =>
    have predFit : m < high := Nat.lt_of_succ_lt fit
    rw [high_or fit, show high + (m + 1) - 1 = high + m by omega, ← high_or predFit, Nat.or_comm,
      Nat.and_or_distrib_left, Nat.and_self, Nat.and_comm high m, high_disjoint predFit,
      Nat.or_zero, Nat.xor_self]
    rfl

theorem zeroLanes_eq {f : Nat → Nat} (fit : FitsLow f) :
    zeroLanes (lanes f) = lanes (fun t => zeroFlag (f t)) := by
  rw [zeroLanes, preceding_eq fit, separators_eq,
    pack_and (fun _ _ => high_lt_base) (preceding_fit fit),
    pack_xor (fun _ _ => high_lt_base)
      (fun t mem => Nat.lt_of_le_of_lt Nat.and_le_left high_lt_base)]
  apply congrArg pack
  apply List.map_congr_left
  intro t mem
  exact lane_zero (fit t mem)


open Ordinary (missing missing_bit clearHigh noReplyWin noWinAcross)
open Bitboard (contains)

def flag (b : Bool) : Nat := if b then high else 0
abbrev flags (f : Nat → Bool) : Nat := lanes (fun t => flag (f t))

private theorem flag_lt (b : Bool) : flag b < base := by cases b <;> decide

private theorem flags_fit (f : Nat → Bool) : Fits (fun t => flag (f t)) :=
  fun t _ => flag_lt (f t)

private theorem flag_and (a b : Bool) : flag a &&& flag b = flag (a && b) := by
  cases a <;> cases b <;> decide

private theorem flag_or (a b : Bool) : flag a ||| flag b = flag (a || b) := by
  cases a <;> cases b <;> decide

private theorem flag_not (b : Bool) : high ^^^ flag b = flag (!b) := by cases b <;> decide

theorem flags_and (f g : Nat → Bool) : flags f &&& flags g = flags (fun t => f t && g t) := by
  rw [pack_and (flags_fit f) (flags_fit g)]
  simp only [flag_and]

theorem flags_or (f g : Nat → Bool) : flags f ||| flags g = flags (fun t => f t || g t) := by
  rw [pack_or (flags_fit f) (flags_fit g)]
  simp only [flag_or]

theorem flags_not (f : Nat → Bool) : separators ^^^ flags f = flags (fun t => !f t) := by
  rw [separators_eq, pack_xor (fun _ _ => high_lt_base) (flags_fit f)]
  simp only [flag_not]

theorem zeroLanes_flags {f : Nat → Nat} (fit : FitsLow f) :
    zeroLanes (lanes f) = flags (fun t => f t == 0) := by
  rw [zeroLanes_eq fit]
  apply congrArg pack
  apply List.map_congr_left
  intro t _
  unfold zeroFlag flag
  by_cases h : f t = 0 <;> simp [h]

theorem flags_zero (f : Nat → Bool) :
    (flags f == 0) = targets.all (fun t => !f t) := by
  apply Bool.eq_iff_iff.mpr
  rw [beq_iff_eq, pack_eq_zero _ _ (flags_fit f), List.all_eq_true]
  constructor <;> intro h t mem <;> specialize h t mem <;>
    cases ht : f t <;> simp [ht, flag, high] at h ⊢

private theorem missing_zero (l b : Nat) : missing l b = 0 ↔ contains b l = true := by
  constructor
  · intro empty
    apply Ordinary.contains_bits.mpr
    intro i on
    have hit := congrArg (fun n : Nat => n.testBit i) empty
    simpa [missing_bit, on] using hit
  · intro covered
    apply Nat.eq_of_testBit_eq
    intro i
    cases on : l.testBit i with
    | false => simp [missing_bit, on]
    | true => simp [missing_bit, on, Ordinary.contains_bits.mp covered i on]

private theorem zero_gap (l b : Nat) : (missing l b == 0) = contains b l :=
  Bool.eq_iff_iff.mpr (by simpa using missing_zero l b)

theorem hasLine_eq (board : Nat) : hasLine board = Bitboard.hasLine targets board := by
  rw [hasLine, gaps_eq, zeroLanes_flags (gap_fit board)]
  change (!(flags (fun t => missing t board == 0) == 0)) = _
  rw [flags_zero]
  simp [Bitboard.hasLine, zero_gap, List.not_all_eq_any_not]

private theorem land_power (x k : Nat) :
    (2^k &&& x) = if x.testBit k then 2^k else 0 := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases h : i = k
  · subst i
    cases hbit : x.testBit k <;> simp [Nat.testBit_and, hbit]
  · simp only [Nat.testBit_and, Nat.testBit_two_pow, Ne.symm h, decide_false, Bool.false_and]
    cases x.testBit k <;> simp [Ne.symm h]

private theorem reply_line (t a b : Nat) :
    (!(clearLowest (missing t b) == 0 && (missing t b &&& (a ||| b) == 0))) =
    (missing t b != 0 &&
      ((missing t b != 2 ^ (missing t b).log2) || contains (a ||| b) (missing t b))) := by
  generalize hg : missing t b = g
  by_cases empty : g = 0
  · simp [empty, clearLowest]
  · by_cases power : g = 2 ^ g.log2
    · have cleared : clearLowest g = 0 := (Nat.and_sub_one_eq_zero_iff_isPowerOfTwo empty).mpr ⟨_, power⟩
      have clean : (!(g &&& (a ||| b) == 0)) = contains (a ||| b) g := by
        obtain ⟨k, rfl⟩ : g.isPowerOfTwo := ⟨_, power⟩
        rw [contains, Nat.and_comm (a ||| b), land_power]
        have nonzero : (0 : Nat) ≠ 2 ^ k := Nat.ne_of_lt (Nat.two_pow_pos k)
        cases (a ||| b).testBit k <;> simp [nonzero]
      have e : (g == 0) = false := by simp [empty]
      have p : (g == 2 ^ g.log2) = true := beq_iff_eq.mpr power
      change (!((clearLowest g == 0) && _)) = (!(g == 0) && (!(g == 2 ^ g.log2) || _))
      simp only [cleared, BEq.refl, Bool.true_and, clean, e, p, Bool.not_false, Bool.not_true,
        Bool.false_or]
    · have notPower : ¬g.isPowerOfTwo := by
        rintro ⟨k, rfl⟩
        exact power (by simp [Nat.log2_two_pow])
      have remaining : clearLowest g ≠ 0 := fun h =>
        notPower ((Nat.and_sub_one_eq_zero_iff_isPowerOfTwo empty).mp h)
      have e : (g == 0) = false := by simp [empty]
      have p : (g == 2 ^ g.log2) = false := by simp [power]
      have left : (clearLowest g == 0) = false := by simp [remaining]
      change (!((clearLowest g == 0) && _)) = (!(g == 0) && (!(g == 2 ^ g.log2) || _))
      simp only [left, e, p, Bool.not_false, Bool.false_and, Bool.true_or, Bool.true_and]

theorem safeReply_eq (a b : Nat) : safeReply a b = noReplyWin targets a b := by
  rw [← Ordinary.NodeCheck.repliesFast_eq]
  simp only [safeReply, withMask_eq, Ordinary.NodeCheck.repliesFast, Ordinary.NodeCheck.withMask_eq]
  rw [gaps_eq, clearLanes_eq (gap_fit b), another_mark (gap_fit b),
    zeroLanes_flags (clear_fit (gap_fit b)),
    zeroLanes_flags (fun t ht => Nat.lt_of_le_of_lt Nat.and_le_left (gap_fit b t ht)),
    flags_and, flags_zero]
  apply List.all_congr rfl
  intro t
  exact reply_line t a b

private theorem across_line (t a gaps variants : Nat) (found : t ∈ targets)
    (included : ∀ i, gaps.testBit i = true → t.testBit i = true) :
    (!(((clearLowest gaps == 0) || ((clearLowest (clearLowest gaps) == 0) &&
          !(gaps &&& variants == 0))) && (t &&& a == 0))) =
    ((t &&& a != 0) ||
      (clearHigh gaps != 0 && ((gaps &&& variants == 0) || clearHigh (clearHigh gaps) != 0))) := by
  obtain ⟨first, second⟩ := clear_zero_agrees found included
  rw [first, second]
  change (!(((clearHigh gaps == 0) || ((clearHigh (clearHigh gaps) == 0) &&
        !(gaps &&& variants == 0))) && (t &&& a == 0))) =
      (!(t &&& a == 0) || (!(clearHigh gaps == 0) &&
        ((gaps &&& variants == 0) || !(clearHigh (clearHigh gaps) == 0))))
  cases t &&& a == 0 <;> cases clearHigh gaps == 0 <;>
    cases clearHigh (clearHigh gaps) == 0 <;> cases gaps &&& variants == 0 <;> rfl

theorem safeAcross_eq (a b variants : Nat) :
    safeAcross a b variants = noWinAcross targets a b variants := by
  simp only [safeAcross, withMask_eq, noWinAcross]
  rw [gaps_eq, clearLanes_eq (gap_fit b), clearLanes_eq (clear_fit (gap_fit b)),
    another_mark (gap_fit b), pack_marks,
    zeroLanes_flags (clear_fit (gap_fit b)), zeroLanes_flags (clear_fit (clear_fit (gap_fit b))),
    zeroLanes_flags (fun t ht => Nat.lt_of_le_of_lt Nat.and_le_left (gap_fit b t ht)),
    zeroLanes_flags (marks_fit a), flags_not, flags_and, flags_or, flags_and, flags_zero]
  congr 1
  apply Bool.eq_iff_iff.mpr
  simp only [List.all_eq_true]
  apply forall_congr'
  intro t
  constructor <;> intro h found
  · rw [← across_line t a (missing t b) variants found
      (fun i on => (Bool.and_eq_true_iff.mp (missing_bit t b i ▸ on)).1)]
    exact h found
  · rw [across_line t a (missing t b) variants found
      (fun i on => (Bool.and_eq_true_iff.mp (missing_bit t b i ▸ on)).1)]
    exact h found

theorem checkTactic_eq (variants : Nat) (tactic : Ordinary.Tactic size) (k a b : Nat) :
    checkTactic variants tactic k a b = tactic.check targets variants k a b := by
  induction tactic generalizing k a b <;>
    simp [checkTactic, Ordinary.Tactic.check, withMask_eq, hasLine_eq, safeAcross_eq, *]

theorem coverage_eq (k a b : Nat) (p witness : Fin size) (forced : Bool)
    (plans : List (Nat × Ordinary.Tactic size)) (links : List (Fin size)) :
    coverage k a b p witness forced plans links =
      Ordinary.coversOrdinary targets k a b p witness forced plans links := by
  simp [coverage, Ordinary.coversOrdinary, withMask_eq, safeReply_eq, hasLine_eq,
    Ordinary.NodeCheck.repliesFast_eq,
    Ordinary.NodeCheck.tacticFast_eq, Ordinary.NodeCheck.lineFast, checkTactic_eq]

end TicTacToe.Qubic.Lanes
