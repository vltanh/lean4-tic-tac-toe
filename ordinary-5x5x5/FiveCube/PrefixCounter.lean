import FiveCube.Openings

namespace FiveCube.PrefixCounter

/-!
A reusable ordinary-game reduction for a one-cell counterthreat.  The guard
`next_safe` says that no legal next X move wins immediately.  If O can win by
playing the free cell `c`, X must take `c`; otherwise O's actual reply is `c`.

The continuation is an explicit hypothesis about `XWins`.  This file does not
assert that any externally checked strategy or census has a Lean proof.
-/

private theorem no_xWin_after_o_line (fuel : Nat) (xTurn : Bool)
    (x o : Marks) (hx : ¬HasLine x) (ho : HasLine o) :
    ¬XWins fuel xTurn x o := by
  cases fuel with
  | zero => exact hx
  | succ fuel =>
    rintro (win | ⟨live, _⟩)
    · exact hx win
    · exact live ho

/-- The ordinary-game winning predicate at an O counterthreat reduces to the
single X reply that occupies its winning cell.  Fuel counts individual moves,
so taking that cell consumes exactly one unit of fuel.  No reachability or
certificate theorem is implicit in the statement. -/
theorem forced_reply_iff (fuel : Nat) (x o : Marks) (c : Cell)
    (hc : Free x o c)
    (next_safe : ∀ u, Free x o u → ¬HasLine (put x u))
    (counter : HasLine (put o c)) :
    XWins (fuel + 1) true x o ↔ XWins fuel false (put x c) o := by
  have no_initial : ¬HasLine x := by
    rintro ⟨l, hl, win⟩
    exact next_safe c hc ⟨l, hl, fun t => Or.inr (win t)⟩
  constructor
  · rintro (win | ⟨_, u, hu, later⟩)
    · exact (no_initial win).elim
    · by_cases same : u = c
      · simpa [same] using later
      · have reply_free : Free (put x u) o c := by
          refine ⟨?_, hc.2⟩
          rintro (same' | occupied)
          · exact same same'.symm
          · exact hc.1 occupied
        cases fuel with
        | zero => exact (next_safe u hu later).elim
        | succ fuel =>
          rcases later with win | ⟨_, _, every_reply⟩
          · exact (next_safe u hu win).elim
          · exact (no_xWin_after_o_line fuel true (put x u) (put o c)
              (next_safe u hu) counter (every_reply c reply_free)).elim
  · intro later
    cases fuel with
    | zero => exact (next_safe c hc later).elim
    | succ fuel =>
      have no_o_line : ¬HasLine o := by
        rcases later with win | ⟨live, _⟩
        · exact (next_safe c hc win).elim
        · exact live
      exact Or.inr ⟨no_o_line, c, hc, later⟩

/-- A supplied defense after the forced X reply excludes an X forced win one
move earlier.  The proof uses the actual legal O move `c` on every deviation. -/
theorem nonloss_of_forced_reply (fuel : Nat) (x o : Marks) (c : Cell)
    (hc : Free x o c)
    (next_safe : ∀ u, Free x o u → ¬HasLine (put x u))
    (counter : HasLine (put o c))
    (continuation : ¬XWins fuel false (put x c) o) :
    ¬XWins (fuel + 1) true x o :=
  fun win => continuation ((forced_reply_iff fuel x o c hc next_safe counter).mp win)

/-- Cell 120 in the repository's numerical convention. -/
def mainCounter : Cell := (4, 4, 0)

/-- The four O marks used by the main fourth-move prefix. -/
def mainO : Marks := fun u => code u ∈ [4, 33, 62, 91]

theorem mainCounter_code : code mainCounter = 120 := rfl

theorem mainCounter_not_owned : ¬mainO mainCounter := by
  unfold mainO mainCounter
  decide

/-- The completed diagonal has numerical cells 4,33,62,91,120. -/
theorem main_counter_line : HasLine (put mainO mainCounter) := by
  refine ⟨(.up, .up, .down), rfl, ?_⟩
  unfold put mainO mainCounter
  decide

/-- Conditional fourth-to-fifth prefix reduction for O={4,33,62,91}.
At an actual fourth-round position there are 117 free cells, so `fuel = 116`
is the full remaining-game instance.  The guard is the operational form of
having no live X four; the fifth-position defense is still a hypothesis. -/
theorem main_prefix_nonloss (fuel : Nat) (x : Marks)
    (counter_free : ¬x mainCounter)
    (next_safe : ∀ u, Free x mainO u → ¬HasLine (put x u))
    (fifth_source : ¬XWins fuel false (put x mainCounter) mainO) :
    ¬XWins (fuel + 1) true x mainO :=
  nonloss_of_forced_reply fuel x mainO mainCounter
    ⟨counter_free, mainCounter_not_owned⟩ next_safe main_counter_line fifth_source

end FiveCube.PrefixCounter
