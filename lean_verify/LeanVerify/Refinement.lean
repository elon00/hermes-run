import LeanVerify.Correctness
namespace LeanVerify
def hermes_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hermes_runMint hermes_runInit 2 (2 * hermes_runUnitCostWei)).isSome = true := by decide
example : hermes_runMint { hermes_runInit with locked := 2 } 1 hermes_runUnitCostWei = none := by decide
example : hermes_runAcceptOwner hermes_runInit 0 = none := by decide
end LeanVerify
