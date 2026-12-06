import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_core_engineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_core_engineMint qmoosa_core_engineInit 2 (2 * qmoosa_core_engineUnitCostWei)).isSome = true := by decide
example : qmoosa_core_engineMint { qmoosa_core_engineInit with locked := 2 } 1 qmoosa_core_engineUnitCostWei = none := by decide
example : qmoosa_core_engineAcceptOwner qmoosa_core_engineInit 0 = none := by decide
end LeanVerify
