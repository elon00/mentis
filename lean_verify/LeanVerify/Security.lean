import LeanVerify.Invariants
namespace LeanVerify
theorem mentis_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mentisMint st amt val = none := by
  simp [mentisMint, hLock]

theorem mentis_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mentisUnitCostWei) : mentisMint st amt val = none := by
  unfold mentisMint
  simp [Nat.not_le_of_lt hUnder]

theorem mentis_zero_owner_rejected (st : ContractState) :
    mentisAcceptOwner st 0 = none := by
  simp [mentisAcceptOwner]
end LeanVerify
