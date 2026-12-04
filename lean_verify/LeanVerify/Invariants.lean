import LeanVerify.Transitions
namespace LeanVerify
def pocketSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pocketMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
