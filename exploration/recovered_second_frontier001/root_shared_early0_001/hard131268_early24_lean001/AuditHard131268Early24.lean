import Lean.Elab.Command
import FiveCube.Hard131268Early24.Strategy

open Lean Elab Command

private meta def relevant (name : Name) : Bool :=
  [`FiveCube.BitboardDefense, `FiveCube.CounterDefense, `FiveCube.Hard131268Early24].any
    (·.isPrefixOf name)

run_cmd do
  let env ← getEnv
  let allowed := [``propext, ``Classical.choice, ``Quot.sound]
  let required := [
    ``FiveCube.Hard131268Early24.complete_book1,
    ``FiveCube.Hard131268Early24.complete_book2,
    ``FiveCube.Hard131268Early24.counter_nonloss,
    ``FiveCube.Hard131268Early24.nonloss_after_O6,
    ``FiveCube.Hard131268Early24.nonloss_before_O6]
  for decl in required do
    unless env.contains decl do
      throwError m!"Missing concrete hard24 declaration: {decl}"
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
    throwError "No concrete hard24 declarations were audited"
  unless failures.isEmpty do
    throwError m!"Nonstandard axiom dependencies: {failures}"
  logInfo m!"HARD24_AXIOM_AUDIT_OK declarations={checked} required={required.length}"
