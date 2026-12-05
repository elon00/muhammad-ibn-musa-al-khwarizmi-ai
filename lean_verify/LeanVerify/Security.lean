import LeanVerify.Invariants
namespace LeanVerify
theorem muhammad_ibn_musa_al_khwarizmi_ai_curve_price_nonzero (supply : Nat) :
    muhammad_ibn_musa_al_khwarizmi_aiCurvePrice supply > 0 := by
  unfold muhammad_ibn_musa_al_khwarizmi_aiCurvePrice muhammad_ibn_musa_al_khwarizmi_aiInitialPrice
  omega

theorem muhammad_ibn_musa_al_khwarizmi_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : muhammad_ibn_musa_al_khwarizmi_aiDisburse st caller amt = none := by
  simp [muhammad_ibn_musa_al_khwarizmi_aiDisburse, hAuth]

theorem muhammad_ibn_musa_al_khwarizmi_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : muhammad_ibn_musa_al_khwarizmi_aiDisburse st caller amt = none := by
  unfold muhammad_ibn_musa_al_khwarizmi_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
