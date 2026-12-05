import LeanVerify.Transitions
namespace LeanVerify
def arbiter_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= arbiter_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
