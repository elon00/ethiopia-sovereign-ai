import LeanVerify.Transitions
namespace LeanVerify
def ethiopia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= ethiopia_sovereign_aiQuotaCap
end LeanVerify
