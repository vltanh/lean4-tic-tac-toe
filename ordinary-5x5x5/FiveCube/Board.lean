import Std

namespace FiveCube

abbrev Digit := Fin 5
abbrev Cell := Digit × Digit × Digit
abbrev Marks := Cell → Prop

inductive Stroke where
  | fixed (a : Digit)
  | up
  | down
  deriving DecidableEq, Repr

def flip (a : Digit) : Digit := ⟨4 - a.val, by omega⟩

@[simp] theorem flip_flip (a : Digit) : flip (flip a) = a := by
  apply Fin.ext
  simp only [flip]
  omega

def Stroke.atDigit : Stroke → Digit → Digit
  | .fixed a, _ => a
  | .up, t => t
  | .down, t => flip t

def Stroke.moves : Stroke → Bool
  | .fixed _ => false
  | _ => true

abbrev Line := Stroke × Stroke × Stroke

def proper (l : Line) : Bool := l.1.moves || l.2.1.moves || l.2.2.moves

def point (l : Line) (t : Digit) : Cell :=
  (l.1.atDigit t, l.2.1.atDigit t, l.2.2.atDigit t)

def HasLine (m : Marks) : Prop := ∃ l, proper l = true ∧ ∀ t, m (point l t)

def put (m : Marks) (u : Cell) : Marks := fun v => v = u ∨ m v
def empty : Marks := fun _ => False
def Free (x o : Marks) (u : Cell) := ¬x u ∧ ¬o u

/-- Under ordinary play X must finish before O. Fuel counts remaining individual moves. -/
def XWins : Nat → Bool → Marks → Marks → Prop
  | 0, _, x, _ => HasLine x
  | k+1, xTurn, x, o =>
    HasLine x ∨ (¬HasLine o ∧
      if xTurn then ∃ u, Free x o u ∧ XWins k false (put x u) o
      else (∃ u, Free x o u) ∧ ∀ u, Free x o u → XWins k true x (put o u))

/-- Five generators of line-preserving bijections. The last two relabel layers on all axes. -/
inductive Gen where
  | swapXY | swapYZ | reflectX | swapRadii | reflectOuter
  deriving DecidableEq, Repr

def radiusMap (a : Digit) : Digit := (#[1, 0, 2, 4, 3] : Array Digit)[a.val]!
def outerMap (a : Digit) : Digit := (#[4, 1, 2, 3, 0] : Array Digit)[a.val]!

def Gen.act : Gen → Cell → Cell
  | .swapXY, (x,y,z) => (y,x,z)
  | .swapYZ, (x,y,z) => (x,z,y)
  | .reflectX, (x,y,z) => (flip x,y,z)
  | .swapRadii, (x,y,z) => (radiusMap x,radiusMap y,radiusMap z)
  | .reflectOuter, (x,y,z) => (outerMap x,outerMap y,outerMap z)

theorem swapRadii_sq : ∀ a, radiusMap (radiusMap a) = a := by decide
theorem reflectOuter_sq : ∀ a, outerMap (outerMap a) = a := by decide
theorem swapRadii_flip : ∀ a, flip (radiusMap a) = radiusMap (flip a) := by decide
theorem reflectOuter_flip : ∀ a, flip (outerMap a) = outerMap (flip a) := by decide

@[simp] theorem Gen.sq (g : Gen) (u : Cell) : g.act (g.act u) = u := by
  obtain ⟨x,y,z⟩ := u
  cases g <;> simp [Gen.act, swapRadii_sq, reflectOuter_sq]

def Stroke.reflected : Stroke → Stroke
  | .fixed a => .fixed (flip a)
  | .up => .down
  | .down => .up

def Stroke.relabel (p : Digit → Digit) : Stroke → Stroke
  | .fixed a => .fixed (p a)
  | .up => .up
  | .down => .down

def Gen.onLine : Gen → Line → Line
  | .swapXY, (x,y,z) => (y,x,z)
  | .swapYZ, (x,y,z) => (x,z,y)
  | .reflectX, (x,y,z) => (x.reflected,y,z)
  | .swapRadii, (x,y,z) => (x.relabel radiusMap,y.relabel radiusMap,z.relabel radiusMap)
  | .reflectOuter, (x,y,z) =>
    (x.relabel outerMap,y.relabel outerMap,z.relabel outerMap)

def Gen.param : Gen → Digit → Digit
  | .swapRadii => radiusMap
  | .reflectOuter => outerMap
  | _ => id

theorem Gen.param_sq (g : Gen) (t : Digit) : g.param (g.param t) = t := by
  cases g <;> simp [Gen.param, swapRadii_sq, reflectOuter_sq]

theorem Gen.proper_line (g : Gen) (l : Line) : proper (g.onLine l) = proper l := by
  obtain ⟨x,y,z⟩ := l
  cases g <;> cases x <;> cases y <;> cases z <;> rfl

theorem Gen.on_point (g : Gen) (l : Line) (t : Digit) :
    point (g.onLine l) (g.param t) = g.act (point l t) := by
  obtain ⟨x,y,z⟩ := l
  cases g <;> cases x <;> cases y <;> cases z <;>
    simp [Gen.onLine, Gen.act, Gen.param, point, Stroke.atDigit, Stroke.reflected,
      Stroke.relabel, swapRadii_flip, reflectOuter_flip]

def Gen.pull (g : Gen) (m : Marks) : Marks := fun u => m (g.act u)

theorem Gen.map_win (g : Gen) {m : Marks} (h : HasLine m) : HasLine (g.pull m) := by
  obtain ⟨l, hl, hm⟩ := h
  refine ⟨g.onLine l, (g.proper_line l).trans hl, fun t => ?_⟩
  have hp := g.on_point l (g.param t)
  rw [g.param_sq] at hp
  simpa [Gen.pull, hp] using hm (g.param t)

@[simp] theorem Gen.pull_sq (g : Gen) (m : Marks) : g.pull (g.pull m) = m := by
  funext u
  simp [Gen.pull]

@[simp] theorem Gen.win_iff (g : Gen) (m : Marks) : HasLine (g.pull m) ↔ HasLine m := by
  constructor
  · intro h
    simpa using g.map_win h
  · exact g.map_win

@[simp] theorem Gen.pull_put (g : Gen) (m : Marks) (u : Cell) :
    g.pull (put m u) = put (g.pull m) (g.act u) := by
  funext v
  have hv : g.act v = u ↔ v = g.act u := ⟨fun h => by rw [← h, g.sq],
    fun h => by rw [h, g.sq]⟩
  simp [Gen.pull, put, hv]

@[simp] theorem Gen.free_act (g : Gen) (x o : Marks) (u : Cell) :
    Free (g.pull x) (g.pull o) (g.act u) ↔ Free x o u := by simp [Free, Gen.pull]

theorem Gen.map_game (g : Gen) (k : Nat) (b : Bool) (x o : Marks) :
    XWins k b x o → XWins k b (g.pull x) (g.pull o) := by
  induction k generalizing b x o with
  | zero => exact g.map_win
  | succ k ih =>
    intro h
    rcases h with h | ⟨ho, h⟩
    · exact Or.inl (g.map_win h)
    refine Or.inr ⟨fun w => ho ((g.win_iff o).mp w), ?_⟩
    cases b
    · obtain ⟨⟨u,hu⟩, hr⟩ := h
      refine ⟨⟨g.act u, (g.free_act x o u).mpr hu⟩, fun v hv => ?_⟩
      have hv' : Free x o (g.act v) := hv
      simpa using ih true x (put o (g.act v)) (hr (g.act v) hv')
    · obtain ⟨u,hu,hr⟩ := h
      exact ⟨g.act u, (g.free_act x o u).mpr hu, by simpa using ih false (put x u) o hr⟩

theorem Gen.game_iff (g : Gen) (k : Nat) (b : Bool) (x o : Marks) :
    XWins k b (g.pull x) (g.pull o) ↔ XWins k b x o := by
  constructor
  · intro h
    simpa using g.map_game k b _ _ h
  · exact g.map_game k b x o

end FiveCube
