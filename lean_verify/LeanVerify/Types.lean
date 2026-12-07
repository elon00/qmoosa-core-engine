-- Grounded in qmoosa-core-engine (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def qmoosa_core_engineUnitCostWei : Nat := 100000
def qmoosa_core_engineMaxCap : Nat := 10000
def qmoosa_core_engineDecimals : Nat := 18
inductive QmoosaCoreEngineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
