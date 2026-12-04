import LeanVerify.Correctness
namespace LeanVerify
def bnb_qusdInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bnb_qusdMint bnb_qusdInit 2 (2 * bnb_qusdUnitCostWei)).isSome = true := by decide
example : bnb_qusdMint { bnb_qusdInit with locked := 2 } 1 bnb_qusdUnitCostWei = none := by decide
example : bnb_qusdAcceptOwner bnb_qusdInit 0 = none := by decide
end LeanVerify
