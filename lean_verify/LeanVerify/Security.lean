import LeanVerify.Invariants
namespace LeanVerify
theorem yieldr_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : yieldr_gateMint st amt val = none := by
  simp [yieldr_gateMint, hLock]

theorem yieldr_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * yieldr_gateUnitCostWei) : yieldr_gateMint st amt val = none := by
  unfold yieldr_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem yieldr_gate_zero_owner_rejected (st : ContractState) :
    yieldr_gateAcceptOwner st 0 = none := by
  simp [yieldr_gateAcceptOwner]
end LeanVerify
