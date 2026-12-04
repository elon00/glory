import LeanVerify.Transitions
namespace LeanVerify
def glorySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gloryMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
