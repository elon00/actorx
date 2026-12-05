-- Grounded in actorx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def actorxUnitCostWei : Nat := 100000
def actorxMaxCap : Nat := 10000
def actorxDecimals : Nat := 18
inductive ActorxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
