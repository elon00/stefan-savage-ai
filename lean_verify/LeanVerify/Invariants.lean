import LeanVerify.Transitions
namespace LeanVerify
def stefan_savage_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stefan_savage_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
