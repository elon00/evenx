import LeanVerify.Correctness
namespace LeanVerify
def evenxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (evenxMint evenxInit 2 (2 * evenxUnitCostWei)).isSome = true := by decide
example : evenxMint { evenxInit with locked := 2 } 1 evenxUnitCostWei = none := by decide
example : evenxAcceptOwner evenxInit 0 = none := by decide
end LeanVerify
