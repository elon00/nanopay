import LeanVerify.Transitions
namespace LeanVerify
def nanopaySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nanopayMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
