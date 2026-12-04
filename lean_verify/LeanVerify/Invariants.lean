import LeanVerify.Transitions
namespace LeanVerify
def mentisSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mentisMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
