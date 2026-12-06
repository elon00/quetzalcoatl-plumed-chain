import LeanVerify.Transitions
namespace LeanVerify
def quetzalcoatl_plumed_chainSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quetzalcoatl_plumed_chainMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
