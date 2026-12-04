-- Grounded in chaumx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chaumxUnitCostWei : Nat := 100000
def chaumxMaxCap : Nat := 10000
def chaumxDecimals : Nat := 18
inductive ChaumxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
