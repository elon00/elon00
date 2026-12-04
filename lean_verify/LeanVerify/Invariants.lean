import LeanVerify.Transitions
namespace LeanVerify
def elon00SupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= elon00MaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
