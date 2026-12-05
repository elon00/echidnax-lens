-- Grounded in echidnax-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def echidnax_lensUnitCostWei : Nat := 100000
def echidnax_lensMaxCap : Nat := 10000
def echidnax_lensDecimals : Nat := 18
inductive EchidnaxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
