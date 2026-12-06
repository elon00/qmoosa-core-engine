import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_core_engineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_core_engineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
