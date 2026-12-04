import LeanVerify.Correctness
namespace LeanVerify
def spyxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spyxMint spyxInit 2 (2 * spyxUnitCostWei)).isSome = true := by decide
example : spyxMint { spyxInit with locked := 2 } 1 spyxUnitCostWei = none := by decide
example : spyxAcceptOwner spyxInit 0 = none := by decide
end LeanVerify
