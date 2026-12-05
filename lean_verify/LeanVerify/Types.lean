-- Grounded in intentx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def intentx_kitUnitCostWei : Nat := 100000
def intentx_kitMaxCap : Nat := 10000
def intentx_kitDecimals : Nat := 18
inductive IntentxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
