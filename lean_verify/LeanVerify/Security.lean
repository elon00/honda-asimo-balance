import LeanVerify.Invariants
namespace LeanVerify
theorem honda_asimo_balance_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : honda_asimo_balanceMint st amt val = none := by
  simp [honda_asimo_balanceMint, hLock]

theorem honda_asimo_balance_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * honda_asimo_balanceUnitCostWei) : honda_asimo_balanceMint st amt val = none := by
  unfold honda_asimo_balanceMint
  simp [Nat.not_le_of_lt hUnder]

theorem honda_asimo_balance_zero_owner_rejected (st : ContractState) :
    honda_asimo_balanceAcceptOwner st 0 = none := by
  simp [honda_asimo_balanceAcceptOwner]
end LeanVerify
