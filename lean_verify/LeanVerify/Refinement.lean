import LeanVerify.Correctness
namespace LeanVerify
def intentx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (intentx_kitMint intentx_kitInit 2 (2 * intentx_kitUnitCostWei)).isSome = true := by decide
example : intentx_kitMint { intentx_kitInit with locked := 2 } 1 intentx_kitUnitCostWei = none := by decide
example : intentx_kitAcceptOwner intentx_kitInit 0 = none := by decide
end LeanVerify
