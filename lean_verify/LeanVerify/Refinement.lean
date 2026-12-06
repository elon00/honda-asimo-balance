import LeanVerify.Correctness
namespace LeanVerify
def honda_asimo_balanceInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (honda_asimo_balanceMint honda_asimo_balanceInit 2 (2 * honda_asimo_balanceUnitCostWei)).isSome = true := by decide
example : honda_asimo_balanceMint { honda_asimo_balanceInit with locked := 2 } 1 honda_asimo_balanceUnitCostWei = none := by decide
example : honda_asimo_balanceAcceptOwner honda_asimo_balanceInit 0 = none := by decide
end LeanVerify
