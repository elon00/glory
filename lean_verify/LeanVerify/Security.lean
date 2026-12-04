import LeanVerify.Invariants
namespace LeanVerify
theorem glory_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gloryMint st amt val = none := by
  simp [gloryMint, hLock]

theorem glory_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gloryUnitCostWei) : gloryMint st amt val = none := by
  unfold gloryMint
  simp [Nat.not_le_of_lt hUnder]

theorem glory_zero_owner_rejected (st : ContractState) :
    gloryAcceptOwner st 0 = none := by
  simp [gloryAcceptOwner]
end LeanVerify
