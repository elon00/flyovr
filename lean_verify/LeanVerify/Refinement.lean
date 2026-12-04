import LeanVerify.Correctness
namespace LeanVerify
def flyovrInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (flyovrMint flyovrInit 2 (2 * flyovrUnitCostWei)).isSome = true := by decide
example : flyovrMint { flyovrInit with locked := 2 } 1 flyovrUnitCostWei = none := by decide
example : flyovrAcceptOwner flyovrInit 0 = none := by decide
end LeanVerify
