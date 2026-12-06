import LeanVerify.Invariants
namespace LeanVerify
theorem veribuild_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : veribuild_gateMint st amt val = none := by
  simp [veribuild_gateMint, hLock]

theorem veribuild_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * veribuild_gateUnitCostWei) : veribuild_gateMint st amt val = none := by
  unfold veribuild_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem veribuild_gate_zero_owner_rejected (st : ContractState) :
    veribuild_gateAcceptOwner st 0 = none := by
  simp [veribuild_gateAcceptOwner]
end LeanVerify
