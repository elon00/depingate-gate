-- Grounded in depingate-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def depingate_gateUnitCostWei : Nat := 100000
def depingate_gateMaxCap : Nat := 10000
def depingate_gateDecimals : Nat := 18
inductive DepingateGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
