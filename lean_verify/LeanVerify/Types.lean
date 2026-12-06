-- Grounded in sensorx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sensorx_kitUnitCostWei : Nat := 100000
def sensorx_kitMaxCap : Nat := 10000
def sensorx_kitDecimals : Nat := 18
inductive SensorxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
