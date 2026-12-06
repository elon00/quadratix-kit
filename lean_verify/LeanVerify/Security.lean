import LeanVerify.Invariants
namespace LeanVerify
theorem quadratix_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quadratix_kitMint st amt val = none := by
  simp [quadratix_kitMint, hLock]

theorem quadratix_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quadratix_kitUnitCostWei) : quadratix_kitMint st amt val = none := by
  unfold quadratix_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem quadratix_kit_zero_owner_rejected (st : ContractState) :
    quadratix_kitAcceptOwner st 0 = none := by
  simp [quadratix_kitAcceptOwner]
end LeanVerify
