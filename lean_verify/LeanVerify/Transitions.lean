import LeanVerify.State
namespace LeanVerify
def dark_energy_inflation_gasMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * dark_energy_inflation_gasUnitCostWei then none
  else if st.totalSupply + amount > dark_energy_inflation_gasMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def dark_energy_inflation_gasAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
