-- Grounded in elon00 (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/ecosystem_health_monitor.py)
namespace LeanVerify
def elon00UnitCostWei : Nat := 100000
def elon00MaxCap : Nat := 10000
def elon00Decimals : Nat := 18
inductive Elon00Err where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
