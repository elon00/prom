import LeanVerify.Transitions
namespace LeanVerify
def promSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= promMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
