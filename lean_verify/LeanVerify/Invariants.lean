import LeanVerify.Transitions
namespace LeanVerify
def wayai_nft_launchSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wayai_nft_launchMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
