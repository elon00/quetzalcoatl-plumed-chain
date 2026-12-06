-- Grounded in quetzalcoatl-plumed-chain (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def quetzalcoatl_plumed_chainUnitCostWei : Nat := 100000
def quetzalcoatl_plumed_chainMaxCap : Nat := 10000
def quetzalcoatl_plumed_chainDecimals : Nat := 18
inductive QuetzalcoatlPlumedChainErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
