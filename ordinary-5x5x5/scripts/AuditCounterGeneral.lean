import Lean.Elab.Command
import FiveCube.CounterDefenseGeneral

open Lean Elab Command

private meta def relevant (name : Name) : Bool :=
  [`FiveCube.CounterDefense, `FiveCube.CounterDefenseGeneral].any (·.isPrefixOf name)

run_cmd do
  let env ← getEnv
  let allowed := [``propext, ``Classical.choice, ``Quot.sound]
  let mut checked : Nat := 0
  let mut failures := #[]
  for name in env.header.moduleNames, data in env.header.moduleData do
    if relevant name then
      for decl in data.constNames do
        checked := checked + 1
        let axioms ← liftCoreM <| collectAxioms decl
        let unexpected := axioms.filter (!allowed.contains ·)
        unless unexpected.isEmpty do
          failures := failures.push (decl, unexpected)
  if checked == 0 then
    throwError "No counter declarations were audited"
  unless failures.isEmpty do
    throwError m!"Nonstandard axiom dependencies: {failures}"
  logInfo m!"Audited {checked} general and shared counter declarations"
