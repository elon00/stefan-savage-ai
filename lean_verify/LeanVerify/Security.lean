import LeanVerify.Invariants
namespace LeanVerify
theorem stefan_savage_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stefan_savage_aiMint st amt val = none := by
  simp [stefan_savage_aiMint, hLock]

theorem stefan_savage_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stefan_savage_aiUnitCostWei) : stefan_savage_aiMint st amt val = none := by
  unfold stefan_savage_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem stefan_savage_ai_zero_owner_rejected (st : ContractState) :
    stefan_savage_aiAcceptOwner st 0 = none := by
  simp [stefan_savage_aiAcceptOwner]
end LeanVerify
