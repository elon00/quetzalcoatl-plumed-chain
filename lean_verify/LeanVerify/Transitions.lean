import LeanVerify.State
namespace LeanVerify
def quetzalcoatl_plumed_chainMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * quetzalcoatl_plumed_chainUnitCostWei then none
  else if st.totalSupply + amount > quetzalcoatl_plumed_chainMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def quetzalcoatl_plumed_chainAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
