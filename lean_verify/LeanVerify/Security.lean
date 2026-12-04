import LeanVerify.Invariants
namespace LeanVerify
theorem layerx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : layerxMint st amt val = none := by
  simp [layerxMint, hLock]

theorem layerx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * layerxUnitCostWei) : layerxMint st amt val = none := by
  unfold layerxMint
  simp [Nat.not_le_of_lt hUnder]

theorem layerx_zero_owner_rejected (st : ContractState) :
    layerxAcceptOwner st 0 = none := by
  simp [layerxAcceptOwner]
end LeanVerify
