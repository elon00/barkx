import LeanVerify.Transitions
namespace LeanVerify
def barkxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= barkxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
