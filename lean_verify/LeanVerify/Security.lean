import LeanVerify.Invariants
namespace LeanVerify
theorem quetzalcoatl_plumed_chain_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quetzalcoatl_plumed_chainMint st amt val = none := by
  simp [quetzalcoatl_plumed_chainMint, hLock]

theorem quetzalcoatl_plumed_chain_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quetzalcoatl_plumed_chainUnitCostWei) : quetzalcoatl_plumed_chainMint st amt val = none := by
  unfold quetzalcoatl_plumed_chainMint
  simp [Nat.not_le_of_lt hUnder]

theorem quetzalcoatl_plumed_chain_zero_owner_rejected (st : ContractState) :
    quetzalcoatl_plumed_chainAcceptOwner st 0 = none := by
  simp [quetzalcoatl_plumed_chainAcceptOwner]
end LeanVerify
