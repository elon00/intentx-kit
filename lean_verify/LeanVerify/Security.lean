import LeanVerify.Invariants
namespace LeanVerify
theorem intentx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : intentx_kitMint st amt val = none := by
  simp [intentx_kitMint, hLock]

theorem intentx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * intentx_kitUnitCostWei) : intentx_kitMint st amt val = none := by
  unfold intentx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem intentx_kit_zero_owner_rejected (st : ContractState) :
    intentx_kitAcceptOwner st 0 = none := by
  simp [intentx_kitAcceptOwner]
end LeanVerify
