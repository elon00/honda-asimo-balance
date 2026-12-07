-- Grounded in honda-asimo-balance (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def honda_asimo_balanceUnitCostWei : Nat := 100000
def honda_asimo_balanceMaxCap : Nat := 10000
def honda_asimo_balanceDecimals : Nat := 18
inductive HondaAsimoBalanceErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
