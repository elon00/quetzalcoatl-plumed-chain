import LeanVerify.Correctness
namespace LeanVerify
def quetzalcoatl_plumed_chainInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (quetzalcoatl_plumed_chainMint quetzalcoatl_plumed_chainInit 2 (2 * quetzalcoatl_plumed_chainUnitCostWei)).isSome = true := by decide
example : quetzalcoatl_plumed_chainMint { quetzalcoatl_plumed_chainInit with locked := 2 } 1 quetzalcoatl_plumed_chainUnitCostWei = none := by decide
example : quetzalcoatl_plumed_chainAcceptOwner quetzalcoatl_plumed_chainInit 0 = none := by decide
end LeanVerify
