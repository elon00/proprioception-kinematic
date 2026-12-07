import LeanVerify.Correctness
namespace LeanVerify
def proprioception_kinematicInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (proprioception_kinematicMint proprioception_kinematicInit 2 (2 * proprioception_kinematicUnitCostWei)).isSome = true := by decide
example : proprioception_kinematicMint { proprioception_kinematicInit with locked := 2 } 1 proprioception_kinematicUnitCostWei = none := by decide
example : proprioception_kinematicAcceptOwner proprioception_kinematicInit 0 = none := by decide
end LeanVerify
