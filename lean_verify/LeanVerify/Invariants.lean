import LeanVerify.Transitions
namespace LeanVerify
def intentx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= intentx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
