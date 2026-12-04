import LeanVerify.Correctness
namespace LeanVerify
def craftxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (craftxMint craftxInit 2 (2 * craftxUnitCostWei)).isSome = true := by decide
example : craftxMint { craftxInit with locked := 2 } 1 craftxUnitCostWei = none := by decide
example : craftxAcceptOwner craftxInit 0 = none := by decide
end LeanVerify
