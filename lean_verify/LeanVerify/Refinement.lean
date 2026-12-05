import LeanVerify.Correctness
namespace LeanVerify
def bountyx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bountyx_lensMint bountyx_lensInit 2 (2 * bountyx_lensUnitCostWei)).isSome = true := by decide
example : bountyx_lensMint { bountyx_lensInit with locked := 2 } 1 bountyx_lensUnitCostWei = none := by decide
example : bountyx_lensAcceptOwner bountyx_lensInit 0 = none := by decide
end LeanVerify
