-- Grounded in panoramix-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def panoramix_lensUnitCostWei : Nat := 100000
def panoramix_lensMaxCap : Nat := 10000
def panoramix_lensDecimals : Nat := 18
inductive PanoramixLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
