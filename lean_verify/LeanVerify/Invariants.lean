import LeanVerify.Transitions
namespace LeanVerify
def bountyx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bountyx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
