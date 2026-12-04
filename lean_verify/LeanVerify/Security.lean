import LeanVerify.Invariants
namespace LeanVerify
theorem barkx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : barkxMint st amt val = none := by
  simp [barkxMint, hLock]

theorem barkx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * barkxUnitCostWei) : barkxMint st amt val = none := by
  unfold barkxMint
  simp [Nat.not_le_of_lt hUnder]

theorem barkx_zero_owner_rejected (st : ContractState) :
    barkxAcceptOwner st 0 = none := by
  simp [barkxAcceptOwner]
end LeanVerify
