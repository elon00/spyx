import LeanVerify.Transitions
namespace LeanVerify
def spyxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spyxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
