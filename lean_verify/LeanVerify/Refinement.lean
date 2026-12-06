import LeanVerify.Correctness
namespace LeanVerify
def tycho_brahe_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (tycho_brahe_aiDisburse tycho_brahe_aiInitReserve 7 200).isSome = true := by decide
example : tycho_brahe_aiDisburse tycho_brahe_aiInitReserve 9 200 = none := by decide
example : tycho_brahe_aiDisburse tycho_brahe_aiInitReserve 7 600 = none := by decide
end LeanVerify
