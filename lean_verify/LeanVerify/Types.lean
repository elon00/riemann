-- Grounded in riemann (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def riemannUnitCostWei : Nat := 1
def riemannMaxCap : Nat := 10000
def riemannDecimals : Nat := 9
inductive RiemannErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
