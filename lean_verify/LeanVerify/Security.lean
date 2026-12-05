import LeanVerify.Invariants
namespace LeanVerify
theorem spyx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spyxMint st amt val = none := by
  simp [spyxMint, hLock]

theorem spyx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spyxUnitCostWei) : spyxMint st amt val = none := by
  unfold spyxMint
  simp [Nat.not_le_of_lt hUnder]

theorem spyx_zero_owner_rejected (st : ContractState) :
    spyxAcceptOwner st 0 = none := by
  simp [spyxAcceptOwner]
end LeanVerify
