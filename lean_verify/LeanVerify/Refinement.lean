import LeanVerify.Correctness
namespace LeanVerify
def promInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (promMint promInit 2 (2 * promUnitCostWei)).isSome = true := by decide
example : promMint { promInit with locked := 2 } 1 promUnitCostWei = none := by decide
example : promAcceptOwner promInit 0 = none := by decide
end LeanVerify
