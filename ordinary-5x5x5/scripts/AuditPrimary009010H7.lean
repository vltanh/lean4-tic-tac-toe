import Lean.Elab.Command
import FiveCube.Primary009010H7.Strategy

open Lean Elab Command

private meta def relevant (name : Name) : Bool :=
  [`FiveCube.BitboardDefense, `FiveCube.CounterDefense, `FiveCube.OneEndpointDefense, `FiveCube.Primary009010H7].any
    (·.isPrefixOf name)

run_cmd do
  let env ← getEnv
  let allowed := [``propext, ``Classical.choice, ``Quot.sound]
  let required := [
    ``FiveCube.CounterDefense.one_endpoint_nonloss_of_book,
    ``FiveCube.Primary009010H7.scope_size,
    ``FiveCube.Primary009010H7.scope_unique,
    ``FiveCube.Primary009010H7.positions_unique,
    ``FiveCube.Primary009010H7.family_after_O7,
    ``FiveCube.Primary009010H7.family_before_O7]
  for decl in required do
    unless env.contains decl do
      throwError m!"Missing concrete Primary009010 declaration: {decl}"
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
    throwError "No concrete Primary009010 declarations were audited"
  unless failures.isEmpty do
    throwError m!"Nonstandard axiom dependencies: {failures}"
  logInfo m!"PRIMARY009010_AXIOM_AUDIT_OK declarations={checked} required={required.length}"
