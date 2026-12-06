import LeanVerify.Correctness
namespace LeanVerify
def veribuild_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (veribuild_gateMint veribuild_gateInit 2 (2 * veribuild_gateUnitCostWei)).isSome = true := by decide
example : veribuild_gateMint { veribuild_gateInit with locked := 2 } 1 veribuild_gateUnitCostWei = none := by decide
example : veribuild_gateAcceptOwner veribuild_gateInit 0 = none := by decide
end LeanVerify
