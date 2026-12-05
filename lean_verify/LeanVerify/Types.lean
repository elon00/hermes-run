-- Grounded in hermes-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hermes_runUnitCostWei : Nat := 100000
def hermes_runMaxCap : Nat := 10000
def hermes_runDecimals : Nat := 18
inductive HermesRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
