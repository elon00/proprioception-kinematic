-- Grounded in proprioception-kinematic (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def proprioception_kinematicUnitCostWei : Nat := 100000
def proprioception_kinematicMaxCap : Nat := 10000
def proprioception_kinematicDecimals : Nat := 18
inductive ProprioceptionKinematicErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
