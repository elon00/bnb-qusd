import LeanVerify.Transitions
namespace LeanVerify
def bnb_qusdSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bnb_qusdMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
