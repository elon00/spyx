import LeanVerify.Security
namespace LeanVerify
theorem spyx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : spyxMint st amt val = some st') :
    st'.totalSupply <= spyxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold spyxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem spyx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : spyxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold spyxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
