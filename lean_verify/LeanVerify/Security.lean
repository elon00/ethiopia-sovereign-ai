import LeanVerify.Invariants
namespace LeanVerify
theorem ethiopia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : ethiopia_sovereign_aiExecute st n c sig = none := by
  simp [ethiopia_sovereign_aiExecute, hP]

theorem ethiopia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    ethiopia_sovereign_aiExecute st n c false = none := by
  simp [ethiopia_sovereign_aiExecute]

theorem ethiopia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : ethiopia_sovereign_aiExecute st n c sig = none := by
  unfold ethiopia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
