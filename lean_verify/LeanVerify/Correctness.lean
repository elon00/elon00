import LeanVerify.Security
namespace LeanVerify
theorem elon00_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : elon00Mint st amt val = some st') :
    st'.totalSupply <= elon00MaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold elon00Mint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem elon00_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : elon00Mint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold elon00Mint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
