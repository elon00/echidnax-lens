import LeanVerify.Correctness
namespace LeanVerify
def echidnax_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (echidnax_lensMint echidnax_lensInit 2 (2 * echidnax_lensUnitCostWei)).isSome = true := by decide
example : echidnax_lensMint { echidnax_lensInit with locked := 2 } 1 echidnax_lensUnitCostWei = none := by decide
example : echidnax_lensAcceptOwner echidnax_lensInit 0 = none := by decide
end LeanVerify
