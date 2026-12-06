import LeanVerify.Correctness
namespace LeanVerify
def dark_energy_inflation_gasInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dark_energy_inflation_gasMint dark_energy_inflation_gasInit 2 (2 * dark_energy_inflation_gasUnitCostWei)).isSome = true := by decide
example : dark_energy_inflation_gasMint { dark_energy_inflation_gasInit with locked := 2 } 1 dark_energy_inflation_gasUnitCostWei = none := by decide
example : dark_energy_inflation_gasAcceptOwner dark_energy_inflation_gasInit 0 = none := by decide
end LeanVerify
