import LeanVerify.Transitions
namespace LeanVerify
def somnia_derivatives_vault_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= somnia_derivatives_vault_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
