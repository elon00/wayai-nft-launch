import LeanVerify.Security
namespace LeanVerify
theorem wayai_nft_launch_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : wayai_nft_launchMint st amt val = some st') :
    st'.totalSupply <= wayai_nft_launchMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold wayai_nft_launchMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem wayai_nft_launch_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : wayai_nft_launchMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold wayai_nft_launchMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
