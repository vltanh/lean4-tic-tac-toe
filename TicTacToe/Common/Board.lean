module

public import TicTacToe.Common.Positional

/-! Full lines on a finite hypercube, with coordinates oriented by reversal. -/

@[expose] public section

namespace TicTacToe

abbrev Cell (n d : Nat) := Fin d → Fin n

inductive Axis (n : Nat) where
  | fixed (x : Fin n)
  | rising
  | falling
  deriving DecidableEq

namespace Axis

def varies : Axis n → Bool
  | .fixed _ => false
  | _ => true

def eval : Axis n → Fin n → Fin n
  | .fixed x, _ => x
  | .rising, t => t
  | .falling, t => t.rev

def reflect : Axis n → Axis n
  | .fixed x => .fixed x.rev
  | .rising => .falling
  | .falling => .rising

@[simp] theorem varies_reflect (a : Axis n) : a.reflect.varies = a.varies := by
  cases a <;> rfl

@[simp] theorem eval_reflect (a : Axis n) (t : Fin n) :
    a.reflect.eval t = (a.eval t).rev := by
  cases a <;> simp [reflect, eval]

end Axis

abbrev Line (n d : Nat) := Fin d → Axis n

def point (l : Line n d) (t : Fin n) : Cell n d := fun i => (l i).eval t

def HasLine (marks : SixCube.Marks (Cell n d)) : Prop :=
  ∃ l : Line n d, (∃ i, (l i).varies = true) ∧ ∀ t, marks (point l t)

def antipode (p : Cell n d) : Cell n d := fun i => (p i).rev

@[simp] theorem antipode_antipode (p : Cell n d) : antipode (antipode p) = p := by
  funext i
  simp [antipode]

theorem hasLine_antipode {m : SixCube.Marks (Cell n d)}
    (h : HasLine m) : HasLine (fun p => m (antipode p)) := by
  obtain ⟨l, ⟨i, hi⟩, owned⟩ := h
  refine ⟨fun j => (l j).reflect, ⟨i, by simpa using hi⟩, fun t => ?_⟩
  have e : point (fun j => (l j).reflect) t = antipode (point l t) := by
    funext j
    exact (l j).eval_reflect t
  simpa only [e, antipode_antipode] using owned t

theorem point_injective {l : Line n d} {i : Fin d} (hi : (l i).varies = true) :
    Function.Injective (point l) := by
  intro s t h
  have hp : (l i).eval s = (l i).eval t := congrFun h i
  cases e : l i with
  | fixed x => simp [e, Axis.varies] at hi
  | rising => simpa [e, Axis.eval] using hp
  | falling => simpa [e, Axis.eval] using hp

/-- A line through a fixed point of central reflection has split antipodal endpoints. -/
theorem line_through_fixed {l : Line n d} {i : Fin d} (hi : (l i).varies = true)
    (hn : 2 ≤ n) {t : Fin n} (ht : antipode (point l t) = point l t) :
    ∃ s : Fin n, antipode (point l s) = point l s.rev ∧
      antipode (point l s) ≠ point l s := by
  let s : Fin n := ⟨0, by omega⟩
  have eq : antipode (point l s) = point l s.rev := by
    funext j
    have hj : ((l j).eval t).rev = (l j).eval t := congrFun ht j
    cases e : l j with
    | fixed x => simpa [antipode, point, e, Axis.eval] using (show x.rev = x by simpa [e, Axis.eval] using hj)
    | rising => simp [antipode, point, e, Axis.eval]
    | falling => simp [antipode, point, e, Axis.eval]
  refine ⟨s, eq, fun h => ?_⟩
  have e : s.rev = s := point_injective hi (eq.symm.trans h)
  have ev := congrArg Fin.val e
  simp only [Fin.val_rev, s] at ev
  omega

end TicTacToe
