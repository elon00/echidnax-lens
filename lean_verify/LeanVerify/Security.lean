import LeanVerify.Invariants
namespace LeanVerify
theorem echidnax_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : echidnax_lensMint st amt val = none := by
  simp [echidnax_lensMint, hLock]

theorem echidnax_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * echidnax_lensUnitCostWei) : echidnax_lensMint st amt val = none := by
  unfold echidnax_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem echidnax_lens_zero_owner_rejected (st : ContractState) :
    echidnax_lensAcceptOwner st 0 = none := by
  simp [echidnax_lensAcceptOwner]
end LeanVerify
