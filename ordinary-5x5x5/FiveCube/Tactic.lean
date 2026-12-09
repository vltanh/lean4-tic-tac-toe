import FiveCube.Positions

namespace FiveCube.ForkExample

def xCells : List Cell :=
  [(1,0,0),(2,0,0),(3,0,0),(0,1,0),(0,2,0),(0,3,0),(1,0,1),(1,0,2),(1,0,3)]

def oCells : List Cell :=
  [(1,2,4),(1,3,4),(2,1,4),(2,2,4),(2,3,4),(3,1,4),(3,2,4),(3,3,4)]

def x : Marks := fun u => u ∈ xCells
def o : Marks := fun u => u ∈ oCells

private abbrev forced : Cell := (1,0,4)
private abbrev origin : Cell := (0,0,0)
private abbrev xTip : Cell := (4,0,0)
private abbrev yTip : Cell := (0,4,0)

theorem position_counts :
    xCells.length = 9 ∧ oCells.length = 8 ∧ (xCells ++ oCells).Nodup := by decide

set_option synthInstance.maxSize 2048
set_option maxRecDepth 8000
set_option maxHeartbeats 10000000

/-- Even granting O the forced block, each full line still lacks two distinct cells. -/
private theorem two_holes : ∀ l ∈ patterns, proper l = true →
    ∃ s t : Digit, point l s ≠ point l t ∧
      point l s ∉ forced :: oCells ∧ point l t ∉ forced :: oCells := by decide

private theorem no_counterwin (q : Cell) : ¬HasLine (put (put o forced) q) := by
  rintro ⟨l, hl, all⟩
  obtain ⟨s,t,hst,hs,ht⟩ := two_holes l (mem_patterns l) hl
  have hole (k : Digit) (hk : point l k ∉ forced :: oCells) : point l k = q := by
    apply (all k).resolve_right
    simpa [put,o] using hk
  exact hst ((hole s hs).trans (hole t ht).symm)

private theorem mono_win {a b : Marks} (h : ∀ u, a u → b u) : HasLine a → HasLine b := by
  rintro ⟨l, hl, win⟩
  exact ⟨l, hl, fun t => h _ (win t)⟩

private theorem no_first_counterwin (q : Cell) : ¬HasLine (put o q) := by
  apply mt (mono_win (b := put (put o forced) q) ?_) (no_counterwin q)
  rintro u (he | ho)
  · exact Or.inl he
  · exact Or.inr (Or.inr ho)

private theorem no_initial_counterwin : ¬HasLine o :=
  mt (mono_win (b := put o forced) (fun _ h => Or.inr h)) (no_first_counterwin forced)

/-- The reported tactical position starts before either player has completed a line. -/
theorem position_live : ¬HasLine x ∧ ¬HasLine o := by
  refine ⟨?_, no_initial_counterwin⟩
  have holes : ∀ l ∈ patterns, proper l = true → ∃ t : Digit, point l t ∉ xCells := by decide
  rintro ⟨l,hl,win⟩
  obtain ⟨t,ht⟩ := holes l (mem_patterns l) hl
  exact ht (win t)

private theorem vertical_win : HasLine (put x forced) := by
  refine ⟨(.fixed 1,.fixed 0,.up),rfl,?_⟩
  unfold put x
  decide

private theorem horizontal_win : HasLine (put (put x origin) xTip) := by
  refine ⟨(.up,.fixed 0,.fixed 0),rfl,?_⟩
  unfold put x
  decide

private theorem cross_win : HasLine (put (put x origin) yTip) := by
  refine ⟨(.fixed 0,.up,.fixed 0),rfl,?_⟩
  unfold put x
  decide

private theorem tip_free : Free x o forced := by unfold Free x o; decide

private theorem origin_free : Free x (put o forced) origin := by
  unfold Free x put o
  decide

private theorem x_free : Free (put x origin) (put o forced) xTip := by
  unfold Free put x o
  decide

private theorem y_free : Free (put x origin) (put o forced) yTip := by
  unfold Free put x o
  decide

private theorem still_free {m b : Marks} {p q : Cell} (h : Free m b p) (ne : p ≠ q) :
    Free m (put b q) p := ⟨h.1, fun t => t.elim ne h.2⟩

/-- O moves next. In the ordinary game X wins in at most four more plies,
including against any O move that tries to make a line first. -/
theorem forced_win : XWins 4 false x o := by
  refine Or.inr ⟨no_initial_counterwin, ⟨forced,tip_free⟩, ?_⟩
  intro q _
  refine Or.inr ⟨no_first_counterwin q, ?_⟩
  by_cases h : q = forced
  · subst q
    refine ⟨origin, origin_free, Or.inr ⟨no_first_counterwin forced, ⟨xTip,x_free⟩, ?_⟩⟩
    intro r _
    refine Or.inr ⟨no_counterwin r, ?_⟩
    by_cases hr : xTip = r
    · exact ⟨yTip, still_free y_free (by rw [← hr]; decide), cross_win⟩
    · exact ⟨xTip, still_free x_free hr, horizontal_win⟩
  · exact ⟨forced, still_free tip_free (Ne.symm h), Or.inl vertical_win⟩

end FiveCube.ForkExample
