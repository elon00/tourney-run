import LeanVerify.Transitions
namespace LeanVerify
def tourney_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tourney_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
