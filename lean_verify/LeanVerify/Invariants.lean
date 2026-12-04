import LeanVerify.Transitions
namespace LeanVerify
def riemannSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= riemannMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
