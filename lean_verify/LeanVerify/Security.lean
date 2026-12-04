import LeanVerify.Invariants
namespace LeanVerify
theorem nanopay_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nanopayMint st amt val = none := by
  simp [nanopayMint, hLock]

theorem nanopay_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nanopayUnitCostWei) : nanopayMint st amt val = none := by
  unfold nanopayMint
  simp [Nat.not_le_of_lt hUnder]

theorem nanopay_zero_owner_rejected (st : ContractState) :
    nanopayAcceptOwner st 0 = none := by
  simp [nanopayAcceptOwner]
end LeanVerify
