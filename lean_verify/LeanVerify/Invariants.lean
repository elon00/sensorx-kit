import LeanVerify.Transitions
namespace LeanVerify
def sensorx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sensorx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
