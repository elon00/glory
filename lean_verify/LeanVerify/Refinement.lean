import LeanVerify.Correctness
namespace LeanVerify
def gloryInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gloryMint gloryInit 2 (2 * gloryUnitCostWei)).isSome = true := by decide
example : gloryMint { gloryInit with locked := 2 } 1 gloryUnitCostWei = none := by decide
example : gloryAcceptOwner gloryInit 0 = none := by decide
end LeanVerify
