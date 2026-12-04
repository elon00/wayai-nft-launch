import LeanVerify.Correctness
namespace LeanVerify
def wayai_nft_launchInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wayai_nft_launchMint wayai_nft_launchInit 2 (2 * wayai_nft_launchUnitCostWei)).isSome = true := by decide
example : wayai_nft_launchMint { wayai_nft_launchInit with locked := 2 } 1 wayai_nft_launchUnitCostWei = none := by decide
example : wayai_nft_launchAcceptOwner wayai_nft_launchInit 0 = none := by decide
end LeanVerify
