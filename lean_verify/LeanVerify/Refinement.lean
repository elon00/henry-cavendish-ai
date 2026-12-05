import LeanVerify.Correctness
namespace LeanVerify
def henry_cavendish_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (henry_cavendish_aiDisburse henry_cavendish_aiInitReserve 7 200).isSome = true := by decide
example : henry_cavendish_aiDisburse henry_cavendish_aiInitReserve 9 200 = none := by decide
example : henry_cavendish_aiDisburse henry_cavendish_aiInitReserve 7 600 = none := by decide
end LeanVerify
