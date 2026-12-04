import LeanVerify.Correctness
namespace LeanVerify
def botxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (botxMint botxInit 2 (2 * botxUnitCostWei)).isSome = true := by decide
example : botxMint { botxInit with locked := 2 } 1 botxUnitCostWei = none := by decide
example : botxAcceptOwner botxInit 0 = none := by decide
end LeanVerify
