import LeanVerify.Security
namespace LeanVerify
theorem honda_asimo_balance_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : honda_asimo_balanceMint st amt val = some st') :
    st'.totalSupply <= honda_asimo_balanceMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold honda_asimo_balanceMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem honda_asimo_balance_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : honda_asimo_balanceMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold honda_asimo_balanceMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
