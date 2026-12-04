-- Grounded in glory (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gloryUnitCostWei : Nat := 1
def gloryMaxCap : Nat := 10000
def gloryDecimals : Nat := 9
inductive GloryErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
