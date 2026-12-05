import LeanVerify.Transitions
namespace LeanVerify
def actorxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= actorxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
