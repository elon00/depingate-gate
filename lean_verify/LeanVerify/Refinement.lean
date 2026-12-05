import LeanVerify.Correctness
namespace LeanVerify
def depingate_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (depingate_gateMint depingate_gateInit 2 (2 * depingate_gateUnitCostWei)).isSome = true := by decide
example : depingate_gateMint { depingate_gateInit with locked := 2 } 1 depingate_gateUnitCostWei = none := by decide
example : depingate_gateAcceptOwner depingate_gateInit 0 = none := by decide
end LeanVerify
