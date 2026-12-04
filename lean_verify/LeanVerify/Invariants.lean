import LeanVerify.Transitions
namespace LeanVerify
def evenxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= evenxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
