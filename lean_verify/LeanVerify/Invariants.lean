import LeanVerify.Transitions
namespace LeanVerify
def flyovrSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= flyovrMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
