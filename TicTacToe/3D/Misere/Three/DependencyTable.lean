module

public import TicTacToe.«3D».Misere.Three.PackedDependencies
public import TicTacToe.«3D».Misere.Three.Endgame
public meta import Lean.Elab.Term

/-! Balanced lookup for imported replay groups. -/

@[expose] public section

namespace CubicMisere.Replay

inductive DependencyTable where
  | leaf (group : ProvedGroup)
  | branch (pivot : Nat) (left right : DependencyTable)

def DependencyTable.get (i : Nat) : DependencyTable → ProvedGroup
  | .leaf group => group
  | .branch pivot left right =>
    if i < pivot then left.get i else right.get i

def DependencyTable.lookup (size : Nat) (tree : DependencyTable) (i : Nat) : Option ProvedGroup :=
  withMask i fun j => if j < size then some (tree.get j) else none

end CubicMisere.Replay

end

public meta section

namespace CubicMisere.Replay

open Lean

private partial def dependencyTree (entries : Array Term) (start stop : Nat) : MacroM Term := do
  if stop ≤ start + 1 then
    `(DependencyTable.leaf $(entries[start]!))
  else
    let pivot := start + (stop - start) / 2
    let left ← dependencyTree entries start pivot
    let right ← dependencyTree entries pivot stop
    `(DependencyTable.branch $(quote pivot) $left $right)

/-- Build an indexed table with the same order as the supplied groups. -/
macro "dependencyTable%" "[" entries:term,* "]" : term => do
  let groups := entries.getElems
  if groups.isEmpty then Macro.throwError "a dependency table needs at least one group"
  let tree ← dependencyTree groups 0 groups.size
  `(DependencyTable.lookup $(quote groups.size) $tree)

end CubicMisere.Replay
