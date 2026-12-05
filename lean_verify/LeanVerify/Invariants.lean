import LeanVerify.Transitions
namespace LeanVerify
def depingate_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= depingate_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
