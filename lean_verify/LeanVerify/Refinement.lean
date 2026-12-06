import LeanVerify.Correctness
namespace LeanVerify
def stefan_savage_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stefan_savage_aiMint stefan_savage_aiInit 2 (2 * stefan_savage_aiUnitCostWei)).isSome = true := by decide
example : stefan_savage_aiMint { stefan_savage_aiInit with locked := 2 } 1 stefan_savage_aiUnitCostWei = none := by decide
example : stefan_savage_aiAcceptOwner stefan_savage_aiInit 0 = none := by decide
end LeanVerify
