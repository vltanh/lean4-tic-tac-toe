module

meta import Lean.Elab.Command
import all CubicMisere
import all CubicMiserePalomar.Solution
import all KernelSearch
import all Planar
import all Planar.L0Part0
import all Planar.L1Part0
import all Planar.L1Part1
import all Planar.L1Part2
import all Planar.L1Part3
import all Planar.L2Part0
import all Planar.L2Part1
import all Planar.L2Part2
import all Planar.L2Part3
import all Planar.L2Part4
import all Planar.L2Part5
import all Planar.L2Part6
import all Planar.L3Part0
import all Planar.L3Part1
import all Planar.L3Part2
import all Planar.L3Part3
import all Planar.L3Part4
import all Planar.L3Part5
import all Planar.L3Part6
import all Planar.L3Part7
import all Planar.L3Part8
import all Planar.L3Part9
import all Planar.L4Part0
import all Planar.L4Part1
import all Planar.L4Part2
import all Planar.L4Part3
import all Planar.L4Part4
import all Planar.L4Part5
import all Planar.L4Part6
import all Planar.L4Part7
import all Planar.L5Part0
import all Planar.L5Part1
import all Planar.L5Part2
import all Planar.L5Part3
import all Planar.L5Part4
import all Planar.L5Part5
import all Planar.L6Part0
import all Planar.L6Part1
import all Planar.L6Part2
import all Planar.L7Part0
import all Planar.L7Part1
import all Planar.L8Part0
import all Planar.Level0
import all Planar.Level1
import all Planar.Level2
import all Planar.Level3
import all Planar.Level4
import all Planar.Level5
import all Planar.Level6
import all Planar.Level7
import all Planar.Level8
import all Planar.Rules
import all PlanarPalomar.Solution
import all SixCube
import all SixCube.Board
import all SixCube.Defense
import all SixCube.Defs
import all SixCube.FixedFive
import all SixCubePalomar.Solution

/-! Audit the axioms of the game libraries and Palomar solutions. -/

open Lean Elab Command

private meta def isGameModule (m : Name) : Bool :=
  [`SixCube, `CubicMisere, `KernelSearch, `Planar, `SixCubePalomar.Solution,
    `CubicMiserePalomar.Solution, `PlanarPalomar.Solution].any (·.isPrefixOf m)

run_cmd do
  let env ← getEnv
  let allowed := [``propext, ``Classical.choice, ``Quot.sound]
  let mut failures := #[]
  for m in env.header.moduleNames, d in env.header.moduleData do
    if isGameModule m then
      for decl in d.constNames do
        let axioms ← liftCoreM <| collectAxioms decl
        let unexpected := axioms.filter (!allowed.contains ·)
        unless unexpected.isEmpty do
          failures := failures.push (decl, unexpected)
  unless failures.isEmpty do
    throwError m!"Nonstandard axiom dependencies: {failures}"
  logInfo "All game declarations use only the standard Lean axioms."
