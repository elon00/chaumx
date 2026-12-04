import LeanVerify.Transitions
namespace LeanVerify
def chaumxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chaumxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
