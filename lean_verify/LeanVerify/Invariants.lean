import LeanVerify.Transitions
namespace LeanVerify
def edmond_halley_aiCurvePrice (supply : Nat) : Nat :=
  edmond_halley_aiInitialPrice + edmond_halley_aiSlope * supply
end LeanVerify
