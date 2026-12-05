import LeanVerify.Correctness
namespace LeanVerify
def muhammad_ibn_musa_al_khwarizmi_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (muhammad_ibn_musa_al_khwarizmi_aiDisburse muhammad_ibn_musa_al_khwarizmi_aiInitReserve 7 200).isSome = true := by decide
example : muhammad_ibn_musa_al_khwarizmi_aiDisburse muhammad_ibn_musa_al_khwarizmi_aiInitReserve 9 200 = none := by decide
example : muhammad_ibn_musa_al_khwarizmi_aiDisburse muhammad_ibn_musa_al_khwarizmi_aiInitReserve 7 600 = none := by decide
end LeanVerify
