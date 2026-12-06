import LeanVerify.Transitions
namespace LeanVerify
def dark_energy_inflation_gasSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dark_energy_inflation_gasMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
