import FiveCube.BitboardDefense
import TicTacToe.Common.OrdinaryAcross

namespace FiveCube.CounterDefense

open BitboardDefense

set_option maxHeartbeats 0

theorem put_comm (x : Marks) (p q : Cell) : put (put x p) q = put (put x q) p := by
  funext u
  simp only [put, or_left_comm]

theorem line_mono {x y : Marks} (sub : ∀ u, x u → y u) (line : HasLine x) :
    HasLine y := by
  obtain ⟨l, proper, owned⟩ := line
  exact ⟨l, proper, fun t => sub _ (owned t)⟩

theorem after_win (fuel : Nat) (x o : Marks)
    (safe : ¬HasLine x) (won : HasLine o) : ¬XWins fuel true x o := by
  cases fuel with
  | zero => exact safe
  | succ n =>
    rintro (win | ⟨notWon, _⟩)
    · exact safe win
    · exact notWon won

theorem reply_nonloss (fuel : Nat) (x o : Marks) (q : Cell)
    (safe : ¬HasLine x) (legal : Free x o q)
    (next : ∀ n, ¬XWins n true x (put o q)) : ¬XWins fuel false x o := by
  cases fuel with
  | zero => exact safe
  | succ n =>
    rintro (win | ⟨_, _, every⟩)
    · exact safe win
    · exact next n (every q legal)

theorem replies_nonloss (fuel : Nat) (x o : Marks)
    (safe : ¬HasLine x)
    (next : ∀ p, Free x o p → ∀ n, ¬XWins n false (put x p) o) :
    ¬XWins fuel true x o := by
  cases fuel with
  | zero => exact safe
  | succ n =>
    rintro (win | ⟨_, p, legal, later⟩)
    · exact safe win
    · exact next p legal n later

/-- A genuine two-cell O counter reduces to its two endpoint source books.
Two-X-move safety is explicit; no delayed reply or source move is replayed. -/
theorem two_endpoint_nonloss (fuel : Nat) (x o : Marks) (a b : Cell)
    (different : a ≠ b) (freeA : Free x o a) (freeB : Free x o b)
    (safeTwo : ∀ p q, Free x o p → Free (put x p) o q →
      ¬HasLine (put (put x p) q))
    (counter : HasLine (put (put o a) b))
    (left : SixCube.LocalBook HasLine (put x a) (put o b))
    (right : SixCube.LocalBook HasLine (put x b) (put o a)) :
    ¬XWins fuel true x o := by
  classical
  have safe : ¬HasLine x := by
    intro win
    exact (left.to_book.play 0) (line_mono (fun _ => Or.inr) win)
  apply replies_nonloss fuel x o safe
  intro p hp n
  by_cases pa : p = a
  · subst p
    apply LocalDefense.reply_nonloss n _ _ b
    · exact ⟨fun h => h.elim (fun eq => different eq.symm) freeB.1, freeB.2⟩
    · exact left
  by_cases pb : p = b
  · subst p
    apply LocalDefense.reply_nonloss n _ _ a
    · exact ⟨fun h => h.elim different freeA.1, freeA.2⟩
    · exact right
  have legalA : Free (put x p) o a :=
    ⟨fun h => h.elim (fun eq => pa eq.symm) freeA.1, freeA.2⟩
  have safeP : ¬HasLine (put x p) := by
    intro win
    exact safeTwo p a hp legalA (line_mono (fun _ => Or.inr) win)
  apply reply_nonloss n _ _ a safeP legalA
  intro k
  apply replies_nonloss k _ _ safeP
  intro q hq r
  have freeQ : Free (put x p) o q := ⟨hq.1, fun old => hq.2 (Or.inr old)⟩
  have safeQ := safeTwo p q hp freeQ
  by_cases qb : q = b
  · subst q
    have freeP : Free (put x b) (put o a) p :=
      ⟨fun h => h.elim pb hp.1, fun h => h.elim pa hp.2⟩
    intro win
    by_cases already : HasLine (put o a)
    · cases r with
      | zero => exact safeQ win
      | succ r => exact win.elim safeQ (fun h => h.1 already)
    · apply LocalDefense.book_nonloss (r + 1) _ _ right
      apply Or.inr
      refine ⟨already, p, freeP, ?_⟩
      simpa only [put_comm x p b] using win
  · have legalB : Free (put (put x p) q) (put o a) b := by
      refine ⟨?_, ?_⟩
      · intro h
        rcases h with eq | eq | old
        · exact qb eq.symm
        · exact pb eq.symm
        · exact freeB.1 old
      · intro h
        exact h.elim (fun eq => different eq.symm) freeB.2
    exact reply_nonloss r _ _ b safeQ legalB (fun k => after_win k _ _ safeQ counter)

theorem target_in_common (t : Nat) (member : t ∈ targets) :
    t ∈ TicTacToe.Bitboard.lineMasks 5 3 := by
  have checked : targets.all (fun t => (TicTacToe.Bitboard.lineMasks 5 3).contains t) = true := by
    set_option maxHeartbeats 0 in decide +kernel
  exact List.contains_iff_mem.mp (List.all_eq_true.mp checked t member)

theorem target_in_five (t : Nat) (member : t ∈ TicTacToe.Bitboard.lineMasks 5 3) :
    t ∈ targets := by
  have checked : (TicTacToe.Bitboard.lineMasks 5 3).all (fun t => targets.contains t) = true := by
    set_option maxHeartbeats 0 in decide +kernel
  exact List.contains_iff_mem.mp (List.all_eq_true.mp checked t member)

/-- The shared ordinary-game bitboard geometry is exactly the five-cube geometry. -/
theorem common_iff (a : Nat) :
    TicTacToe.HasLine (@TicTacToe.Bitboard.marks 5 3 a) ↔ HasLine (marks a) := by
  constructor
  · intro win
    obtain ⟨t, member, contained⟩ := List.any_eq_true.mp ((TicTacToe.Bitboard.hasLine_iff ..).mpr win)
    apply geometric_line
    refine ⟨t, target_in_five t member, ?_⟩
    intro p on
    simpa only [restrict_marks, TicTacToe.LocalFamilies.marked] using
      (TicTacToe.Ordinary.contains_bits.mp contained p.val on)
  · rintro ⟨l, valid, owned⟩
    apply (TicTacToe.Bitboard.hasLine_iff ..).mp
    apply List.any_eq_true.mpr
    refine ⟨lineMask l, target_in_common _ (lineMask_mem l valid), ?_⟩
    apply (TicTacToe.Bitboard.contains_iff ..).mpr
    intro p listed
    obtain ⟨t, _, rfl⟩ := List.mem_map.mp listed
    exact owned t

theorem vacant_cell (x o : Nat) (p : Cell) :
    TicTacToe.Bitboard.vacant x o (idOf p) = true ↔ Free (marks x) (marks o) p := by
  simpa [SixCube.free, Free, BitboardDefense.marks, liftMarks] using
    (TicTacToe.LocalFamilies.available x o (idOf p))

/-- The shared incidence check excludes an X win during both counter moves. -/
theorem across_safe (x o variants : Nat)
    (checked : TicTacToe.Ordinary.noWinAcross
      (TicTacToe.Bitboard.lineMasks 5 3) o x variants = true)
    (covered : ∀ p : Fin 125, TicTacToe.Bitboard.vacant x o p = true →
      variants.testBit p.val = true) :
    ∀ p q, Free (marks x) (marks o) p → Free (put (marks x) p) (marks o) q →
      ¬HasLine (put (put (marks x) p) q) := by
  intro p q hp hq win
  have first := (vacant_cell x o p).mpr hp
  have second : TicTacToe.Bitboard.vacant o
      (TicTacToe.Bitboard.put x (idOf p)) (idOf q) = true := by
    apply (vacant_cell _ _ q).mpr
    refine ⟨hq.2, ?_⟩
    simpa only [marks_put, cell_id] using hq.1
  have wrong : TicTacToe.HasLine (@TicTacToe.Bitboard.marks 5 3
      (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x (idOf p)) (idOf q))) := by
    apply (common_iff _).mpr
    simpa only [marks_put, cell_id] using win
  exact TicTacToe.Ordinary.checked_across_safe
    (n := 5) (d := 3) (a := o) (b := x) (variants := variants) (idOf p) (idOf q)
    checked (covered _ first) second wrong

end FiveCube.CounterDefense
