import LeanVerify.Correctness
namespace LeanVerify
def layerxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (layerxMint layerxInit 2 (2 * layerxUnitCostWei)).isSome = true := by decide
example : layerxMint { layerxInit with locked := 2 } 1 layerxUnitCostWei = none := by decide
example : layerxAcceptOwner layerxInit 0 = none := by decide
end LeanVerify
