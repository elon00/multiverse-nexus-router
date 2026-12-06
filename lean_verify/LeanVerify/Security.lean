import LeanVerify.Invariants
namespace LeanVerify
theorem multiverse_nexus_router_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : multiverse_nexus_routerMint st amt val = none := by
  simp [multiverse_nexus_routerMint, hLock]

theorem multiverse_nexus_router_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * multiverse_nexus_routerUnitCostWei) : multiverse_nexus_routerMint st amt val = none := by
  unfold multiverse_nexus_routerMint
  simp [Nat.not_le_of_lt hUnder]

theorem multiverse_nexus_router_zero_owner_rejected (st : ContractState) :
    multiverse_nexus_routerAcceptOwner st 0 = none := by
  simp [multiverse_nexus_routerAcceptOwner]
end LeanVerify
