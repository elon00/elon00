import LeanVerify.Correctness
namespace LeanVerify
def elon00Init : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (elon00Mint elon00Init 2 (2 * elon00UnitCostWei)).isSome = true := by decide
example : elon00Mint { elon00Init with locked := 2 } 1 elon00UnitCostWei = none := by decide
example : elon00AcceptOwner elon00Init 0 = none := by decide
end LeanVerify
