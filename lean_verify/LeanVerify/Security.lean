import LeanVerify.Invariants
namespace LeanVerify
theorem prom_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : promMint st amt val = none := by
  simp [promMint, hLock]

theorem prom_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * promUnitCostWei) : promMint st amt val = none := by
  unfold promMint
  simp [Nat.not_le_of_lt hUnder]

theorem prom_zero_owner_rejected (st : ContractState) :
    promAcceptOwner st 0 = none := by
  simp [promAcceptOwner]
end LeanVerify
