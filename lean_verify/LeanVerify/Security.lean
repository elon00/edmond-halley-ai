import LeanVerify.Invariants
namespace LeanVerify
theorem edmond_halley_ai_curve_price_nonzero (supply : Nat) :
    edmond_halley_aiCurvePrice supply > 0 := by
  unfold edmond_halley_aiCurvePrice edmond_halley_aiInitialPrice
  omega

theorem edmond_halley_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : edmond_halley_aiDisburse st caller amt = none := by
  simp [edmond_halley_aiDisburse, hAuth]

theorem edmond_halley_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : edmond_halley_aiDisburse st caller amt = none := by
  unfold edmond_halley_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
