import LeanVerify.Invariants
namespace LeanVerify
theorem elon00_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : elon00Mint st amt val = none := by
  simp [elon00Mint, hLock]

theorem elon00_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * elon00UnitCostWei) : elon00Mint st amt val = none := by
  unfold elon00Mint
  simp [Nat.not_le_of_lt hUnder]

theorem elon00_zero_owner_rejected (st : ContractState) :
    elon00AcceptOwner st 0 = none := by
  simp [elon00AcceptOwner]
end LeanVerify
