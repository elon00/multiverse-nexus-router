import LeanVerify.Transitions
namespace LeanVerify
def multiverse_nexus_routerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= multiverse_nexus_routerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
