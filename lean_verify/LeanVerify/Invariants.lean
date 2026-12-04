import LeanVerify.Transitions
namespace LeanVerify
def layerxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= layerxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
