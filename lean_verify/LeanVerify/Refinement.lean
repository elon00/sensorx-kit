import LeanVerify.Correctness
namespace LeanVerify
def sensorx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sensorx_kitMint sensorx_kitInit 2 (2 * sensorx_kitUnitCostWei)).isSome = true := by decide
example : sensorx_kitMint { sensorx_kitInit with locked := 2 } 1 sensorx_kitUnitCostWei = none := by decide
example : sensorx_kitAcceptOwner sensorx_kitInit 0 = none := by decide
end LeanVerify
