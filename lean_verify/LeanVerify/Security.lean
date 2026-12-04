import LeanVerify.Invariants
namespace LeanVerify
theorem bnb_qusd_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bnb_qusdMint st amt val = none := by
  simp [bnb_qusdMint, hLock]

theorem bnb_qusd_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bnb_qusdUnitCostWei) : bnb_qusdMint st amt val = none := by
  unfold bnb_qusdMint
  simp [Nat.not_le_of_lt hUnder]

theorem bnb_qusd_zero_owner_rejected (st : ContractState) :
    bnb_qusdAcceptOwner st 0 = none := by
  simp [bnb_qusdAcceptOwner]
end LeanVerify
