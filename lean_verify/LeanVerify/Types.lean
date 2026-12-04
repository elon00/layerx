-- Grounded in layerx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def layerxUnitCostWei : Nat := 1
def layerxMaxCap : Nat := 10000
def layerxDecimals : Nat := 9
inductive LayerxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
