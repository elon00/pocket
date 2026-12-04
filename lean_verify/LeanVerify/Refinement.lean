import LeanVerify.Correctness
namespace LeanVerify
def pocketInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pocketMint pocketInit 2 (2 * pocketUnitCostWei)).isSome = true := by decide
example : pocketMint { pocketInit with locked := 2 } 1 pocketUnitCostWei = none := by decide
example : pocketAcceptOwner pocketInit 0 = none := by decide
end LeanVerify
