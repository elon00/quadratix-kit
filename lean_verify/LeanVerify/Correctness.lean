import LeanVerify.Security
namespace LeanVerify
theorem quadratix_kit_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : quadratix_kitMint st amt val = some st') :
    st'.totalSupply <= quadratix_kitMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold quadratix_kitMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem quadratix_kit_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : quadratix_kitMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold quadratix_kitMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
