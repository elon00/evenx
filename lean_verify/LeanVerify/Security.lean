import LeanVerify.Invariants
namespace LeanVerify
theorem evenx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : evenxMint st amt val = none := by
  simp [evenxMint, hLock]

theorem evenx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * evenxUnitCostWei) : evenxMint st amt val = none := by
  unfold evenxMint
  simp [Nat.not_le_of_lt hUnder]

theorem evenx_zero_owner_rejected (st : ContractState) :
    evenxAcceptOwner st 0 = none := by
  simp [evenxAcceptOwner]
end LeanVerify
