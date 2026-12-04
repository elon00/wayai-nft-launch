-- Grounded in wayai-nft-launch (contracts/WayAINFT.sol, contracts/WayAIStaking.sol, contracts/WayAIToken.sol, contracts/core/BaseDappContract.sol)
namespace LeanVerify
def wayai_nft_launchUnitCostWei : Nat := 100000
def wayai_nft_launchMaxCap : Nat := 10000
def wayai_nft_launchDecimals : Nat := 18
inductive WayaiNftLaunchErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
