import LeanVerify.Transitions
namespace LeanVerify
def hermes_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hermes_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
