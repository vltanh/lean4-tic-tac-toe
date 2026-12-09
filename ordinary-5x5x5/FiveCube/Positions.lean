import FiveCube.Census
import FiveCube.Pairing

namespace FiveCube

def idOf (u : Cell) : Pairing.Point :=
  ⟨code u, by obtain ⟨x,y,z⟩ := u; dsimp [code]; omega⟩

def cellOf (p : Pairing.Point) : Cell :=
  (⟨p.val / 25, by omega⟩, ⟨p.val / 5 % 5, by omega⟩, ⟨p.val % 5, by omega⟩)

@[simp] theorem id_cell : ∀ p, idOf (cellOf p) = p := by decide

@[simp] theorem cell_id (u : Cell) : cellOf (idOf u) = u := by
  obtain ⟨x,y,z⟩ := u
  have h : ∀ x y z : Digit, cellOf (idOf (x,y,z)) = (x,y,z) := by decide
  exact h x y z

def liftMarks (m : Pairing.Marks) : Marks := fun u => m (idOf u)

private def strokes : List Stroke := ((List.finRange 5).map Stroke.fixed) ++ [.up,.down]
private def patterns : List Line :=
  strokes.flatMap fun x => strokes.flatMap fun y => strokes.map fun z => (x,y,z)

private theorem mem_strokes (s : Stroke) : s ∈ strokes := by
  cases s <;> simp [strokes]

private theorem mem_patterns (l : Line) : l ∈ patterns := by
  obtain ⟨x,y,z⟩ := l
  simp [patterns,mem_strokes]

private def numerical (l : Line) : List Pairing.Point :=
  (List.finRange 5).map fun t => idOf (point l t)

/-- The mate certificates enumerate each line in one orientation. The ordinary
    game allows both parametrizations of the same geometric line. -/
private theorem lines_agree : ∀ l ∈ patterns, proper l = true →
    numerical l ∈ Pairing.lines ∨ (numerical l).reverse ∈ Pairing.lines := by
  set_option maxHeartbeats 0 in decide +kernel

private theorem numeric_win {m : Pairing.Marks} (h : HasLine (liftMarks m)) : Pairing.Wins m := by
  obtain ⟨l,hl,win⟩ := h
  have all : ∀ p ∈ numerical l, m p := by
    intro p hp
    obtain ⟨t,_,rfl⟩ := List.mem_map.mp hp
    exact win t
  rcases lines_agree l (mem_patterns l) hl with hp | hp
  · exact ⟨_,hp,all⟩
  · exact ⟨_,hp,fun p hmem => all p (List.mem_reverse.mp hmem)⟩

@[simp] private theorem put_lift (m : Pairing.Marks) (u : Cell) :
    put (liftMarks m) u = liftMarks (Pairing.add m (idOf u)) := by
  funext v
  have h : idOf v = idOf u ↔ v = u := ⟨fun e => by simpa using congrArg cellOf e,
    fun e => e ▸ rfl⟩
  simp [put, liftMarks, Pairing.add, h]

private theorem trim (n : Nat) (mm bb : Pairing.Marks) (hs : Pairing.survives (n+1) mm bb) :
    Pairing.survives n mm bb := by
  induction n generalizing mm bb with
  | zero => exact hs.1
  | succ n sub =>
    refine ⟨hs.1,fun p hp => ?_⟩
    obtain ⟨h₁,s,h₂,h₃⟩ := hs.2 p hp
    exact ⟨h₁,s,h₂,sub _ _ h₃⟩

/-- A defense in the numerical Maker–Breaker game excludes a forced X win in
    the ordinary game. Fuel counts single moves on the ordinary side. -/
theorem no_ordinary_win_of_survival (k : Nat) (m b : Pairing.Marks)
    (safe : Pairing.survives k m b) : ¬XWins k true (liftMarks m) (liftMarks b) := by
  induction k using Nat.strongRecOn generalizing m b with
  | ind k ih =>
    cases k with
    | zero => exact fun win => safe (numeric_win win)
    | succ j =>
      rintro (win | ⟨_,u,hu,next⟩)
      · exact safe.1 (numeric_win win)
      obtain ⟨noX,r,hr,rem⟩ := safe.2 (idOf u) hu
      rw [put_lift] at next
      cases j with
      | zero => exact noX (numeric_win next)
      | succ i =>
        rcases next with win | ⟨_,⟨v,hv⟩,every⟩
        · exact noX (numeric_win win)
        cases r with
        | none => exact hr (idOf v) hv
        | some q =>
          have freeQ : Free (liftMarks (Pairing.add m (idOf u))) (liftMarks b) (cellOf q) := by
            simpa [Free,liftMarks,Pairing.legal,Pairing.free] using hr
          have h := every (cellOf q) freeQ
          rw [put_lift, id_cell] at h
          exact ih i (by omega) _ _ (trim i _ _ rem) h

def OrdinaryLeaf (d : Pairing.Leaf) (k : Nat) : Prop :=
  XWins k true (liftMarks (fun p => p ∈ d.x)) (liftMarks (fun p => p ∈ d.o))

theorem round10_ordinary : ¬OrdinaryLeaf Pairing.leaf10 105 :=
  no_ordinary_win_of_survival _ _ _ (Pairing.leaf10_survives _)

theorem center_round12_ordinary : ¬OrdinaryLeaf Pairing.leaf12 101 :=
  no_ordinary_win_of_survival _ _ _ (Pairing.leaf12_survives _)

end FiveCube
