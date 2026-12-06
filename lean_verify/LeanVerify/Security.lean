import LeanVerify.Invariants
namespace LeanVerify
theorem serbia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : serbia_sovereign_aiExecute st n c sig = none := by
  simp [serbia_sovereign_aiExecute, hP]

theorem serbia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    serbia_sovereign_aiExecute st n c false = none := by
  simp [serbia_sovereign_aiExecute]

theorem serbia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : serbia_sovereign_aiExecute st n c sig = none := by
  unfold serbia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
