import LeanVerify.Correctness
namespace LeanVerify
def marshall_nirenberg_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (marshall_nirenberg_aiDisburse marshall_nirenberg_aiInitReserve 7 200).isSome = true := by decide
example : marshall_nirenberg_aiDisburse marshall_nirenberg_aiInitReserve 9 200 = none := by decide
example : marshall_nirenberg_aiDisburse marshall_nirenberg_aiInitReserve 7 600 = none := by decide
end LeanVerify
