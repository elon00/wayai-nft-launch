import LeanVerify.Invariants
namespace LeanVerify
theorem wayai_nft_launch_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wayai_nft_launchMint st amt val = none := by
  simp [wayai_nft_launchMint, hLock]

theorem wayai_nft_launch_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wayai_nft_launchUnitCostWei) : wayai_nft_launchMint st amt val = none := by
  unfold wayai_nft_launchMint
  simp [Nat.not_le_of_lt hUnder]

theorem wayai_nft_launch_zero_owner_rejected (st : ContractState) :
    wayai_nft_launchAcceptOwner st 0 = none := by
  simp [wayai_nft_launchAcceptOwner]
end LeanVerify
