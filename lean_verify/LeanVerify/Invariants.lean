import LeanVerify.Transitions
namespace LeanVerify
def tbillx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tbillx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
