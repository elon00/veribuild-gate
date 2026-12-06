import LeanVerify.Transitions
namespace LeanVerify
def veribuild_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= veribuild_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
