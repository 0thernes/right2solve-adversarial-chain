/-
AxiomScan: kernel-environment axiom audit of a *named list* of theorems,
including `private` theorems (which `#print axioms` cannot name from outside
their module). For each name it resolves the constant (public, or the mangled
`_private.<Module>.0.<name>` form), runs `Lean.collectAxioms`, and prints
  AXREP <TAB> <name> <TAB> public|private|MISSING <TAB> [<axiom>, ...]
Design follows the HumanLean convention (0thernes/HumanLean, VerifyAxioms.lean).
Usage: lake env lean --run AxiomScan.lean <namesFile> <importRoot>...
-/
import Lean

open Lean

def main (args : List String) : IO UInt32 := do
  let names ← IO.FS.lines args.head!
  let roots := args.tail!
  initSearchPath (← findSysroot)
  let env ← importModules (roots.toArray.map fun r => { module := r.toName }) {} (trustLevel := 1024)
  let mut priv : Std.HashMap Name Name := {}
  for (n, ci) in env.constants.toList do
    if ci matches .thmInfo _ then
      if isPrivateName n then
        if let some u := privateToUserName? n then priv := priv.insert u n
  let mut found := 0
  let mut missing := 0
  for s in names do
    let s := s.trimAscii.toString
    if s.isEmpty then continue
    let u := s.toName
    let (kind, target) :=
      if env.contains u then ("public", some u)
      else match priv[u]? with
        | some m => ("private", some m)
        | none => ("MISSING", none)
    match target with
    | none =>
      missing := missing + 1
      IO.println s!"AXREP\t{s}\tMISSING\t[]"
    | some t =>
      let (ax, _) ← (collectAxioms t : CoreM (Array Name)).toIO { fileName := "<axscan>", fileMap := default } { env := env }
      found := found + 1
      IO.println s!"AXREP\t{s}\t{kind}\t[{String.intercalate ", " (ax.toList.map toString)}]"
  IO.println s!"AXREP_TOTAL\t{found}\t{missing}"
  return 0
