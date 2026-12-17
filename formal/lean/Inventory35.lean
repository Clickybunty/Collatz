import CollatzFormal
import Lean

open Lean in
run_cmd do
  let env ← getEnv
  let mut rows : Array String := #[]
  for (name, info) in env.constants.toList do
    let some idx := env.getModuleIdxFor? name | continue
    let mod := env.header.moduleNames[idx.toNat]!
    unless (`CollatzFormal).isPrefixOf mod do continue
    let kind := match info with
      | .thmInfo _ => "thm"
      | .defnInfo _ => "def"
      | .axiomInfo _ => "axiom"
      | _ => "other"
    let ax ← collectAxioms name
    let body := match info with
      | .thmInfo th => th.value.getUsedConstants
      | .defnInfo d => d.value.getUsedConstants
      | .opaqueInfo o => o.value.getUsedConstants
      | _ => #[]
    let used := (info.type.getUsedConstants ++ body).filter fun dep =>
      match env.getModuleIdxFor? dep with
      | none => false
      | some di => (`CollatzFormal).isPrefixOf env.header.moduleNames[di.toNat]!
    rows := rows.push s!"{mod}\t{kind}\t{name}\t{ax}\t{used}"
  for row in rows.qsort (· < ·) do
    IO.println row
