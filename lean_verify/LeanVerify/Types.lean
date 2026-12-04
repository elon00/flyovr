-- Grounded in flyovr (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def flyovrUnitCostWei : Nat := 1
def flyovrMaxCap : Nat := 10000
def flyovrDecimals : Nat := 9
inductive FlyovrErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
