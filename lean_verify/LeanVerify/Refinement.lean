import LeanVerify.Correctness
namespace LeanVerify
def nanopayInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nanopayMint nanopayInit 2 (2 * nanopayUnitCostWei)).isSome = true := by decide
example : nanopayMint { nanopayInit with locked := 2 } 1 nanopayUnitCostWei = none := by decide
example : nanopayAcceptOwner nanopayInit 0 = none := by decide
end LeanVerify
