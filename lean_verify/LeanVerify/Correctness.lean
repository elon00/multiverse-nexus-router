import LeanVerify.Security
namespace LeanVerify
theorem multiverse_nexus_router_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : multiverse_nexus_routerMint st amt val = some st') :
    st'.totalSupply <= multiverse_nexus_routerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold multiverse_nexus_routerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem multiverse_nexus_router_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : multiverse_nexus_routerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold multiverse_nexus_routerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
