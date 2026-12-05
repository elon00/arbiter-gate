import LeanVerify.Invariants
namespace LeanVerify
theorem arbiter_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : arbiter_gateMint st amt val = none := by
  simp [arbiter_gateMint, hLock]

theorem arbiter_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * arbiter_gateUnitCostWei) : arbiter_gateMint st amt val = none := by
  unfold arbiter_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem arbiter_gate_zero_owner_rejected (st : ContractState) :
    arbiter_gateAcceptOwner st 0 = none := by
  simp [arbiter_gateAcceptOwner]
end LeanVerify
