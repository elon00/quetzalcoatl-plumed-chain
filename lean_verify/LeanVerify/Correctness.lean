import LeanVerify.Security
namespace LeanVerify
theorem quetzalcoatl_plumed_chain_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : quetzalcoatl_plumed_chainMint st amt val = some st') :
    st'.totalSupply <= quetzalcoatl_plumed_chainMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold quetzalcoatl_plumed_chainMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem quetzalcoatl_plumed_chain_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : quetzalcoatl_plumed_chainMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold quetzalcoatl_plumed_chainMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
