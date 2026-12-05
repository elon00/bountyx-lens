import LeanVerify.Invariants
namespace LeanVerify
theorem bountyx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bountyx_lensMint st amt val = none := by
  simp [bountyx_lensMint, hLock]

theorem bountyx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bountyx_lensUnitCostWei) : bountyx_lensMint st amt val = none := by
  unfold bountyx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem bountyx_lens_zero_owner_rejected (st : ContractState) :
    bountyx_lensAcceptOwner st 0 = none := by
  simp [bountyx_lensAcceptOwner]
end LeanVerify
