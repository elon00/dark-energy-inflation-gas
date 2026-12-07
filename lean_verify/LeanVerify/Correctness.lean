import LeanVerify.Security
namespace LeanVerify
theorem dark_energy_inflation_gas_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : dark_energy_inflation_gasMint st amt val = some st') :
    st'.totalSupply <= dark_energy_inflation_gasMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold dark_energy_inflation_gasMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem dark_energy_inflation_gas_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : dark_energy_inflation_gasMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold dark_energy_inflation_gasMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
