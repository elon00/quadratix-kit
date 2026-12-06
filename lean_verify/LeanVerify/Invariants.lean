import LeanVerify.Transitions
namespace LeanVerify
def quadratix_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quadratix_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
