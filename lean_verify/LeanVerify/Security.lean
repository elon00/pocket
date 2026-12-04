import LeanVerify.Invariants
namespace LeanVerify
theorem pocket_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pocketMint st amt val = none := by
  simp [pocketMint, hLock]

theorem pocket_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pocketUnitCostWei) : pocketMint st amt val = none := by
  unfold pocketMint
  simp [Nat.not_le_of_lt hUnder]

theorem pocket_zero_owner_rejected (st : ContractState) :
    pocketAcceptOwner st 0 = none := by
  simp [pocketAcceptOwner]
end LeanVerify
