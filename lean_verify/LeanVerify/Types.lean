-- Grounded in barkx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def barkxUnitCostWei : Nat := 1
def barkxMaxCap : Nat := 10000
def barkxDecimals : Nat := 9
inductive BarkxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
