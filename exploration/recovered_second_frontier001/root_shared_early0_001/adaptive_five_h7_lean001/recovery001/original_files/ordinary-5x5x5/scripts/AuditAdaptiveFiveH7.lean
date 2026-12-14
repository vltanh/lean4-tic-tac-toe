import Lean.Elab.Command
import FiveCube.AdaptiveFiveH7.Strategy

open Lean Elab Command

private meta def relevant (name : Name) : Bool :=
  [`FiveCube.BitboardDefense, `FiveCube.CounterDefense, `FiveCube.OneEndpointDefense, `FiveCube.AdaptiveFiveH7].any
    (·.isPrefixOf name)

run_cmd do
  let env ← getEnv
  let allowed := [``propext, ``Classical.choice, ``Quot.sound]
  let required := [
    ``TicTacToe.LocalFamilies.with_moves,
    ``FiveCube.BitboardDefense.moves_book,
    ``FiveCube.CounterDefense.one_endpoint_nonloss_of_book,
    ``FiveCube.AdaptiveFiveH7.scope_size,
    ``FiveCube.AdaptiveFiveH7.scope_unique,
    ``FiveCube.AdaptiveFiveH7.positions_unique,
    ``FiveCube.AdaptiveFiveH7.family_after_O7,
    ``FiveCube.AdaptiveFiveH7.family_before_O7]
  for decl in required do
    unless env.contains decl do
      throwError m!"Missing concrete AdaptiveFive declaration: {decl}"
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
    throwError "No concrete AdaptiveFive declarations were audited"
  unless failures.isEmpty do
    throwError m!"Nonstandard axiom dependencies: {failures}"
  logInfo m!"ADAPTIVE_FIVE_AXIOM_AUDIT_OK declarations={checked} required={required.length}"
