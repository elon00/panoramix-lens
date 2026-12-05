import LeanVerify.Invariants
namespace LeanVerify
theorem panoramix_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : panoramix_lensMint st amt val = none := by
  simp [panoramix_lensMint, hLock]

theorem panoramix_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * panoramix_lensUnitCostWei) : panoramix_lensMint st amt val = none := by
  unfold panoramix_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem panoramix_lens_zero_owner_rejected (st : ContractState) :
    panoramix_lensAcceptOwner st 0 = none := by
  simp [panoramix_lensAcceptOwner]
end LeanVerify
