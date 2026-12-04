-- Grounded in evenx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def evenxUnitCostWei : Nat := 1
def evenxMaxCap : Nat := 10000
def evenxDecimals : Nat := 9
inductive EvenxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
