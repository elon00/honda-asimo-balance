import LeanVerify.Transitions
namespace LeanVerify
def honda_asimo_balanceSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= honda_asimo_balanceMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
