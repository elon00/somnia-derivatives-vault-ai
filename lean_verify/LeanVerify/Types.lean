-- Grounded in somnia-derivatives-vault-ai (contracts/SOMVAULTProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def somnia_derivatives_vault_aiUnitCostWei : Nat := 100000
def somnia_derivatives_vault_aiMaxCap : Nat := 10000
def somnia_derivatives_vault_aiDecimals : Nat := 9
inductive SomniaDerivativesVaultAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
