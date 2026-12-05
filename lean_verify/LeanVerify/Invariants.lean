import LeanVerify.Transitions
namespace LeanVerify
def panoramix_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= panoramix_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
