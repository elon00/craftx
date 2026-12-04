import LeanVerify.Invariants
namespace LeanVerify
theorem craftx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : craftxMint st amt val = none := by
  simp [craftxMint, hLock]

theorem craftx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * craftxUnitCostWei) : craftxMint st amt val = none := by
  unfold craftxMint
  simp [Nat.not_le_of_lt hUnder]

theorem craftx_zero_owner_rejected (st : ContractState) :
    craftxAcceptOwner st 0 = none := by
  simp [craftxAcceptOwner]
end LeanVerify
