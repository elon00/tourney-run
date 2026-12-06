import LeanVerify.Correctness
namespace LeanVerify
def tourney_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tourney_runMint tourney_runInit 2 (2 * tourney_runUnitCostWei)).isSome = true := by decide
example : tourney_runMint { tourney_runInit with locked := 2 } 1 tourney_runUnitCostWei = none := by decide
example : tourney_runAcceptOwner tourney_runInit 0 = none := by decide
end LeanVerify
