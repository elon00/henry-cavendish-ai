import LeanVerify.Invariants
namespace LeanVerify
theorem henry_cavendish_ai_curve_price_nonzero (supply : Nat) :
    henry_cavendish_aiCurvePrice supply > 0 := by
  unfold henry_cavendish_aiCurvePrice henry_cavendish_aiInitialPrice
  omega

theorem henry_cavendish_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : henry_cavendish_aiDisburse st caller amt = none := by
  simp [henry_cavendish_aiDisburse, hAuth]

theorem henry_cavendish_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : henry_cavendish_aiDisburse st caller amt = none := by
  unfold henry_cavendish_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
