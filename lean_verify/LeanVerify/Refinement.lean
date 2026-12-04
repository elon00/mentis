import LeanVerify.Correctness
namespace LeanVerify
def mentisInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mentisMint mentisInit 2 (2 * mentisUnitCostWei)).isSome = true := by decide
example : mentisMint { mentisInit with locked := 2 } 1 mentisUnitCostWei = none := by decide
example : mentisAcceptOwner mentisInit 0 = none := by decide
end LeanVerify
