import CollatzFormal
import Lean

open Lean in
set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  for (name, info) in env.constants.toList do
    let some idx := env.getModuleIdxFor? name | continue
    let mod := env.header.moduleNames[idx.toNat]!
    unless (`CollatzFormal).isPrefixOf mod do continue
    let kind := match info with
      | .thmInfo _ => "thm"
      | .defnInfo _ => "def"
      | .axiomInfo _ => "axiom"
      | .inductInfo _ => "inductive"
      | _ => "other"
    let ax ← collectAxioms name
    let body := match info with
      | .thmInfo th => th.value.getUsedConstants
      | .defnInfo d => d.value.getUsedConstants
      | .opaqueInfo o => o.value.getUsedConstants
      | _ => #[]
    let used := (info.type.getUsedConstants ++ body).map fun dep =>
      let src := match env.getModuleIdxFor? dep with
        | none => "builtin"
        | some di => toString env.header.moduleNames[di.toNat]!
      s!"{src}:{dep}"
    let tp ← Lean.Elab.Command.liftTermElabM do
      let fmt ← Meta.ppExpr info.type
      pure ((toString fmt).replace "\n" " ")
    IO.println s!"{mod}\t{kind}\t{name}\t{ax}\t{String.intercalate "|" used.toList}\t{tp}"
