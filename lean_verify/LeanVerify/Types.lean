-- Grounded in craftx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def craftxUnitCostWei : Nat := 100000
def craftxMaxCap : Nat := 10000
def craftxDecimals : Nat := 18
inductive CraftxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
