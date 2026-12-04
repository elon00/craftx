import LeanVerify.Transitions
namespace LeanVerify
def craftxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= craftxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
