-- Grounded in nanopay (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nanopayUnitCostWei : Nat := 100000
def nanopayMaxCap : Nat := 10000
def nanopayDecimals : Nat := 18
inductive NanopayErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
