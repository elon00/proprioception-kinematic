import LeanVerify.Transitions
namespace LeanVerify
def proprioception_kinematicSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= proprioception_kinematicMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
