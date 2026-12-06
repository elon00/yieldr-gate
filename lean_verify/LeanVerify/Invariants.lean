import LeanVerify.Transitions
namespace LeanVerify
def yieldr_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= yieldr_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
