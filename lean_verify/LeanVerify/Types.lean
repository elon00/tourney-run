-- Grounded in tourney-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tourney_runUnitCostWei : Nat := 100000
def tourney_runMaxCap : Nat := 10000
def tourney_runDecimals : Nat := 18
inductive TourneyRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
