import LeanVerify.Correctness
namespace LeanVerify
def somnia_derivatives_vault_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (somnia_derivatives_vault_aiMint somnia_derivatives_vault_aiInit 2 (2 * somnia_derivatives_vault_aiUnitCostWei)).isSome = true := by decide
example : somnia_derivatives_vault_aiMint { somnia_derivatives_vault_aiInit with locked := 2 } 1 somnia_derivatives_vault_aiUnitCostWei = none := by decide
example : somnia_derivatives_vault_aiAcceptOwner somnia_derivatives_vault_aiInit 0 = none := by decide
end LeanVerify
