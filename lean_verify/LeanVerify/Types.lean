-- Grounded in spyx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spyxUnitCostWei : Nat := 1
def spyxMaxCap : Nat := 10000
def spyxDecimals : Nat := 9
inductive SpyxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
