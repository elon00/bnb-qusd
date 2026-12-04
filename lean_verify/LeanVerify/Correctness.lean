import LeanVerify.Security
namespace LeanVerify
theorem bnb_qusd_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : bnb_qusdMint st amt val = some st') :
    st'.totalSupply <= bnb_qusdMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold bnb_qusdMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem bnb_qusd_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : bnb_qusdMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold bnb_qusdMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
