import LeanVerify.Transitions
namespace LeanVerify
def tum_quantum_entropy_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tum_quantum_entropy_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
