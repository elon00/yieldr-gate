-- Grounded in yieldr-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def yieldr_gateUnitCostWei : Nat := 100000
def yieldr_gateMaxCap : Nat := 10000
def yieldr_gateDecimals : Nat := 18
inductive YieldrGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
