import LeanVerify.Correctness
namespace LeanVerify
def edmond_halley_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (edmond_halley_aiDisburse edmond_halley_aiInitReserve 7 200).isSome = true := by decide
example : edmond_halley_aiDisburse edmond_halley_aiInitReserve 9 200 = none := by decide
example : edmond_halley_aiDisburse edmond_halley_aiInitReserve 7 600 = none := by decide
end LeanVerify
