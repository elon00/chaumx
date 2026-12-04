import LeanVerify.Correctness
namespace LeanVerify
def chaumxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chaumxMint chaumxInit 2 (2 * chaumxUnitCostWei)).isSome = true := by decide
example : chaumxMint { chaumxInit with locked := 2 } 1 chaumxUnitCostWei = none := by decide
example : chaumxAcceptOwner chaumxInit 0 = none := by decide
end LeanVerify
