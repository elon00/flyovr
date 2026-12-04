import LeanVerify.Invariants
namespace LeanVerify
theorem flyovr_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : flyovrMint st amt val = none := by
  simp [flyovrMint, hLock]

theorem flyovr_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * flyovrUnitCostWei) : flyovrMint st amt val = none := by
  unfold flyovrMint
  simp [Nat.not_le_of_lt hUnder]

theorem flyovr_zero_owner_rejected (st : ContractState) :
    flyovrAcceptOwner st 0 = none := by
  simp [flyovrAcceptOwner]
end LeanVerify
