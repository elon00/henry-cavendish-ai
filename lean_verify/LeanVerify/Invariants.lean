import LeanVerify.Transitions
namespace LeanVerify
def henry_cavendish_aiCurvePrice (supply : Nat) : Nat :=
  henry_cavendish_aiInitialPrice + henry_cavendish_aiSlope * supply
end LeanVerify
