import LeanVerify.Correctness
namespace LeanVerify
def riemannInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (riemannMint riemannInit 2 (2 * riemannUnitCostWei)).isSome = true := by decide
example : riemannMint { riemannInit with locked := 2 } 1 riemannUnitCostWei = none := by decide
example : riemannAcceptOwner riemannInit 0 = none := by decide
end LeanVerify
