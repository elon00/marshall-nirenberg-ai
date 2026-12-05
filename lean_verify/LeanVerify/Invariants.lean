import LeanVerify.Transitions
namespace LeanVerify
def marshall_nirenberg_aiCurvePrice (supply : Nat) : Nat :=
  marshall_nirenberg_aiInitialPrice + marshall_nirenberg_aiSlope * supply
end LeanVerify
