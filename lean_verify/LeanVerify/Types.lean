-- Grounded in pocket (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pocketUnitCostWei : Nat := 1
def pocketMaxCap : Nat := 10000
def pocketDecimals : Nat := 9
inductive PocketErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
