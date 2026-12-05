-- Grounded in bountyx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bountyx_lensUnitCostWei : Nat := 100000
def bountyx_lensMaxCap : Nat := 10000
def bountyx_lensDecimals : Nat := 18
inductive BountyxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
