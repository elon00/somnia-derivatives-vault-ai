import LeanVerify.Invariants
namespace LeanVerify
theorem somnia_derivatives_vault_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : somnia_derivatives_vault_aiMint st amt val = none := by
  simp [somnia_derivatives_vault_aiMint, hLock]

theorem somnia_derivatives_vault_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * somnia_derivatives_vault_aiUnitCostWei) : somnia_derivatives_vault_aiMint st amt val = none := by
  unfold somnia_derivatives_vault_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem somnia_derivatives_vault_ai_zero_owner_rejected (st : ContractState) :
    somnia_derivatives_vault_aiAcceptOwner st 0 = none := by
  simp [somnia_derivatives_vault_aiAcceptOwner]
end LeanVerify
