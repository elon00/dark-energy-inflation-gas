import LeanVerify.Invariants
namespace LeanVerify
theorem dark_energy_inflation_gas_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dark_energy_inflation_gasMint st amt val = none := by
  simp [dark_energy_inflation_gasMint, hLock]

theorem dark_energy_inflation_gas_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dark_energy_inflation_gasUnitCostWei) : dark_energy_inflation_gasMint st amt val = none := by
  unfold dark_energy_inflation_gasMint
  simp [Nat.not_le_of_lt hUnder]

theorem dark_energy_inflation_gas_zero_owner_rejected (st : ContractState) :
    dark_energy_inflation_gasAcceptOwner st 0 = none := by
  simp [dark_energy_inflation_gasAcceptOwner]
end LeanVerify
