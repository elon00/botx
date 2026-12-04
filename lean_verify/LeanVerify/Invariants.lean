import LeanVerify.Transitions
namespace LeanVerify
def botxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= botxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
