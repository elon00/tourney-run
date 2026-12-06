import LeanVerify.Invariants
namespace LeanVerify
theorem tourney_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tourney_runMint st amt val = none := by
  simp [tourney_runMint, hLock]

theorem tourney_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tourney_runUnitCostWei) : tourney_runMint st amt val = none := by
  unfold tourney_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem tourney_run_zero_owner_rejected (st : ContractState) :
    tourney_runAcceptOwner st 0 = none := by
  simp [tourney_runAcceptOwner]
end LeanVerify
