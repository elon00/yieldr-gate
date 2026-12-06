import LeanVerify.Correctness
namespace LeanVerify
def yieldr_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (yieldr_gateMint yieldr_gateInit 2 (2 * yieldr_gateUnitCostWei)).isSome = true := by decide
example : yieldr_gateMint { yieldr_gateInit with locked := 2 } 1 yieldr_gateUnitCostWei = none := by decide
example : yieldr_gateAcceptOwner yieldr_gateInit 0 = none := by decide
end LeanVerify
