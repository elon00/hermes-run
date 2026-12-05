import LeanVerify.Invariants
namespace LeanVerify
theorem hermes_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hermes_runMint st amt val = none := by
  simp [hermes_runMint, hLock]

theorem hermes_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hermes_runUnitCostWei) : hermes_runMint st amt val = none := by
  unfold hermes_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem hermes_run_zero_owner_rejected (st : ContractState) :
    hermes_runAcceptOwner st 0 = none := by
  simp [hermes_runAcceptOwner]
end LeanVerify
