import LeanVerify.Invariants
namespace LeanVerify
theorem tbillx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tbillx_gateMint st amt val = none := by
  simp [tbillx_gateMint, hLock]

theorem tbillx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tbillx_gateUnitCostWei) : tbillx_gateMint st amt val = none := by
  unfold tbillx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem tbillx_gate_zero_owner_rejected (st : ContractState) :
    tbillx_gateAcceptOwner st 0 = none := by
  simp [tbillx_gateAcceptOwner]
end LeanVerify
