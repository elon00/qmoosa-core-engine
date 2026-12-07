import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_core_engine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_core_engineMint st amt val = none := by
  simp [qmoosa_core_engineMint, hLock]

theorem qmoosa_core_engine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_core_engineUnitCostWei) : qmoosa_core_engineMint st amt val = none := by
  unfold qmoosa_core_engineMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_core_engine_zero_owner_rejected (st : ContractState) :
    qmoosa_core_engineAcceptOwner st 0 = none := by
  simp [qmoosa_core_engineAcceptOwner]
end LeanVerify
