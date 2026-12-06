import LeanVerify.Invariants
namespace LeanVerify
theorem proprioception_kinematic_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : proprioception_kinematicMint st amt val = none := by
  simp [proprioception_kinematicMint, hLock]

theorem proprioception_kinematic_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * proprioception_kinematicUnitCostWei) : proprioception_kinematicMint st amt val = none := by
  unfold proprioception_kinematicMint
  simp [Nat.not_le_of_lt hUnder]

theorem proprioception_kinematic_zero_owner_rejected (st : ContractState) :
    proprioception_kinematicAcceptOwner st 0 = none := by
  simp [proprioception_kinematicAcceptOwner]
end LeanVerify
