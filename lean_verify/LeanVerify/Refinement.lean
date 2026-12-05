import LeanVerify.Correctness
namespace LeanVerify
def panoramix_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (panoramix_lensMint panoramix_lensInit 2 (2 * panoramix_lensUnitCostWei)).isSome = true := by decide
example : panoramix_lensMint { panoramix_lensInit with locked := 2 } 1 panoramix_lensUnitCostWei = none := by decide
example : panoramix_lensAcceptOwner panoramix_lensInit 0 = none := by decide
end LeanVerify
