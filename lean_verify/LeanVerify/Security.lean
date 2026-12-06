import LeanVerify.Invariants
namespace LeanVerify
theorem sensorx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sensorx_kitMint st amt val = none := by
  simp [sensorx_kitMint, hLock]

theorem sensorx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sensorx_kitUnitCostWei) : sensorx_kitMint st amt val = none := by
  unfold sensorx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem sensorx_kit_zero_owner_rejected (st : ContractState) :
    sensorx_kitAcceptOwner st 0 = none := by
  simp [sensorx_kitAcceptOwner]
end LeanVerify
