import LeanVerify.Correctness
namespace LeanVerify
def multiverse_nexus_routerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (multiverse_nexus_routerMint multiverse_nexus_routerInit 2 (2 * multiverse_nexus_routerUnitCostWei)).isSome = true := by decide
example : multiverse_nexus_routerMint { multiverse_nexus_routerInit with locked := 2 } 1 multiverse_nexus_routerUnitCostWei = none := by decide
example : multiverse_nexus_routerAcceptOwner multiverse_nexus_routerInit 0 = none := by decide
end LeanVerify
