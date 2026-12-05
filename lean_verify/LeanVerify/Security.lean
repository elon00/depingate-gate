import LeanVerify.Invariants
namespace LeanVerify
theorem depingate_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : depingate_gateMint st amt val = none := by
  simp [depingate_gateMint, hLock]

theorem depingate_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * depingate_gateUnitCostWei) : depingate_gateMint st amt val = none := by
  unfold depingate_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem depingate_gate_zero_owner_rejected (st : ContractState) :
    depingate_gateAcceptOwner st 0 = none := by
  simp [depingate_gateAcceptOwner]
end LeanVerify
