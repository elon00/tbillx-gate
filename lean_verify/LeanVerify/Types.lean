-- Grounded in tbillx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tbillx_gateUnitCostWei : Nat := 100000
def tbillx_gateMaxCap : Nat := 10000
def tbillx_gateDecimals : Nat := 18
inductive TbillxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
