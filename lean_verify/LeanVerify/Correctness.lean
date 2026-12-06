import LeanVerify.Security
namespace LeanVerify
theorem proprioception_kinematic_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : proprioception_kinematicMint st amt val = some st') :
    st'.totalSupply <= proprioception_kinematicMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold proprioception_kinematicMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem proprioception_kinematic_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : proprioception_kinematicMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold proprioception_kinematicMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
