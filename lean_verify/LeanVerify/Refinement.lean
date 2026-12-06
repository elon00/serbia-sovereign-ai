import LeanVerify.Correctness
namespace LeanVerify
def serbia_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (serbia_sovereign_aiExecute serbia_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : serbia_sovereign_aiExecute serbia_sovereign_aiInitNode 101 5 false = none := by decide
example : serbia_sovereign_aiExecute { serbia_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
