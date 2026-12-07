import LeanVerify.Transitions
namespace LeanVerify
def serbia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= serbia_sovereign_aiQuotaCap
end LeanVerify
