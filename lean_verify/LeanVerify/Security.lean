import LeanVerify.Invariants
namespace LeanVerify
theorem tycho_brahe_ai_curve_price_nonzero (supply : Nat) :
    tycho_brahe_aiCurvePrice supply > 0 := by
  unfold tycho_brahe_aiCurvePrice tycho_brahe_aiInitialPrice
  omega

theorem tycho_brahe_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : tycho_brahe_aiDisburse st caller amt = none := by
  simp [tycho_brahe_aiDisburse, hAuth]

theorem tycho_brahe_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : tycho_brahe_aiDisburse st caller amt = none := by
  unfold tycho_brahe_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
