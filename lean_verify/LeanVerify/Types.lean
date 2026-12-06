-- Grounded in veribuild-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def veribuild_gateUnitCostWei : Nat := 100000
def veribuild_gateMaxCap : Nat := 10000
def veribuild_gateDecimals : Nat := 18
inductive VeribuildGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
