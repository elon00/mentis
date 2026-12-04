-- Grounded in mentis (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mentisUnitCostWei : Nat := 1
def mentisMaxCap : Nat := 10000
def mentisDecimals : Nat := 9
inductive MentisErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
