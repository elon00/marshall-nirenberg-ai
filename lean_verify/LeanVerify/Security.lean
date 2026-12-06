import LeanVerify.Invariants
namespace LeanVerify
theorem marshall_nirenberg_ai_curve_price_nonzero (supply : Nat) :
    marshall_nirenberg_aiCurvePrice supply > 0 := by
  unfold marshall_nirenberg_aiCurvePrice marshall_nirenberg_aiInitialPrice
  omega

theorem marshall_nirenberg_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : marshall_nirenberg_aiDisburse st caller amt = none := by
  simp [marshall_nirenberg_aiDisburse, hAuth]

theorem marshall_nirenberg_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : marshall_nirenberg_aiDisburse st caller amt = none := by
  unfold marshall_nirenberg_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
