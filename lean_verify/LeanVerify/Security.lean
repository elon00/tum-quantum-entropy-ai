import LeanVerify.Invariants
namespace LeanVerify
theorem tum_quantum_entropy_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tum_quantum_entropy_aiMint st amt val = none := by
  simp [tum_quantum_entropy_aiMint, hLock]

theorem tum_quantum_entropy_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tum_quantum_entropy_aiUnitCostWei) : tum_quantum_entropy_aiMint st amt val = none := by
  unfold tum_quantum_entropy_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem tum_quantum_entropy_ai_zero_owner_rejected (st : ContractState) :
    tum_quantum_entropy_aiAcceptOwner st 0 = none := by
  simp [tum_quantum_entropy_aiAcceptOwner]
end LeanVerify
