-- Grounded in quadratix-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def quadratix_kitUnitCostWei : Nat := 100000
def quadratix_kitMaxCap : Nat := 10000
def quadratix_kitDecimals : Nat := 18
inductive QuadratixKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
