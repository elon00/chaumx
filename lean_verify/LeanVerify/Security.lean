import LeanVerify.Invariants
namespace LeanVerify
theorem chaumx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chaumxMint st amt val = none := by
  simp [chaumxMint, hLock]

theorem chaumx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chaumxUnitCostWei) : chaumxMint st amt val = none := by
  unfold chaumxMint
  simp [Nat.not_le_of_lt hUnder]

theorem chaumx_zero_owner_rejected (st : ContractState) :
    chaumxAcceptOwner st 0 = none := by
  simp [chaumxAcceptOwner]
end LeanVerify
