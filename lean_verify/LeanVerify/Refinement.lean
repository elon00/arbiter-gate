import LeanVerify.Correctness
namespace LeanVerify
def arbiter_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (arbiter_gateMint arbiter_gateInit 2 (2 * arbiter_gateUnitCostWei)).isSome = true := by decide
example : arbiter_gateMint { arbiter_gateInit with locked := 2 } 1 arbiter_gateUnitCostWei = none := by decide
example : arbiter_gateAcceptOwner arbiter_gateInit 0 = none := by decide
end LeanVerify
