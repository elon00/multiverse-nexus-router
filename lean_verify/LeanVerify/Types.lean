-- Grounded in multiverse-nexus-router (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def multiverse_nexus_routerUnitCostWei : Nat := 100000
def multiverse_nexus_routerMaxCap : Nat := 10000
def multiverse_nexus_routerDecimals : Nat := 18
inductive MultiverseNexusRouterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
