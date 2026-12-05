-- Grounded in arbiter-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def arbiter_gateUnitCostWei : Nat := 100000
def arbiter_gateMaxCap : Nat := 10000
def arbiter_gateDecimals : Nat := 18
inductive ArbiterGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
