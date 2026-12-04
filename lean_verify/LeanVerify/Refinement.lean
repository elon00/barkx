import LeanVerify.Correctness
namespace LeanVerify
def barkxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (barkxMint barkxInit 2 (2 * barkxUnitCostWei)).isSome = true := by decide
example : barkxMint { barkxInit with locked := 2 } 1 barkxUnitCostWei = none := by decide
example : barkxAcceptOwner barkxInit 0 = none := by decide
end LeanVerify
