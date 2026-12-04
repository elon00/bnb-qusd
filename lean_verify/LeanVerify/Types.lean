-- Grounded in bnb-qusd (contracts/PqcCommitmentGateway.sol, contracts/QBNBAutomaton.sol, contracts/QUSD.sol, contracts/QUSDVault.sol)
namespace LeanVerify
def bnb_qusdUnitCostWei : Nat := 100000
def bnb_qusdMaxCap : Nat := 10000
def bnb_qusdDecimals : Nat := 18
inductive BnbQusdErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
