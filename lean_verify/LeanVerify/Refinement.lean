import LeanVerify.Correctness
namespace LeanVerify
def actorxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (actorxMint actorxInit 2 (2 * actorxUnitCostWei)).isSome = true := by decide
example : actorxMint { actorxInit with locked := 2 } 1 actorxUnitCostWei = none := by decide
example : actorxAcceptOwner actorxInit 0 = none := by decide
end LeanVerify
