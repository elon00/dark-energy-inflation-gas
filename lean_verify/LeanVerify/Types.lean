-- Grounded in dark-energy-inflation-gas (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dark_energy_inflation_gasUnitCostWei : Nat := 100000
def dark_energy_inflation_gasMaxCap : Nat := 10000
def dark_energy_inflation_gasDecimals : Nat := 18
inductive DarkEnergyInflationGasErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
