import LeanVerify.Correctness
namespace LeanVerify
def tbillx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tbillx_gateMint tbillx_gateInit 2 (2 * tbillx_gateUnitCostWei)).isSome = true := by decide
example : tbillx_gateMint { tbillx_gateInit with locked := 2 } 1 tbillx_gateUnitCostWei = none := by decide
example : tbillx_gateAcceptOwner tbillx_gateInit 0 = none := by decide
end LeanVerify
