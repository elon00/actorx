import LeanVerify.Invariants
namespace LeanVerify
theorem actorx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : actorxMint st amt val = none := by
  simp [actorxMint, hLock]

theorem actorx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * actorxUnitCostWei) : actorxMint st amt val = none := by
  unfold actorxMint
  simp [Nat.not_le_of_lt hUnder]

theorem actorx_zero_owner_rejected (st : ContractState) :
    actorxAcceptOwner st 0 = none := by
  simp [actorxAcceptOwner]
end LeanVerify
