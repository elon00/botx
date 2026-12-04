import LeanVerify.Invariants
namespace LeanVerify
theorem botx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : botxMint st amt val = none := by
  simp [botxMint, hLock]

theorem botx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * botxUnitCostWei) : botxMint st amt val = none := by
  unfold botxMint
  simp [Nat.not_le_of_lt hUnder]

theorem botx_zero_owner_rejected (st : ContractState) :
    botxAcceptOwner st 0 = none := by
  simp [botxAcceptOwner]
end LeanVerify
