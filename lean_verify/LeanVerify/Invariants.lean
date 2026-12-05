import LeanVerify.Transitions
namespace LeanVerify
def echidnax_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= echidnax_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
