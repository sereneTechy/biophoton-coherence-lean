import BiophotonCoherence

namespace BiophotonCoherence

/-- Squared refractive index represented as an exact positive rational `num / den`. -/
abbrev RefractiveIndexSq := PosRate

/-- Dielectric waveguide geometry (e.g., tubulin protein wall vs. cellular water). -/
structure DielectricWaveguide where
  (n_core_sq : RefractiveIndexSq)
  (n_clad_sq : RefractiveIndexSq)
  (h_index_contrast : PosRate.lt n_clad_sq n_core_sq)

/-- Critical squared sine threshold for Total Internal Reflection:
    sin^2(theta_c) = n_clad^2 / n_core^2 -/
@[reducible] def criticalSinSq (W : DielectricWaveguide) : PosRate where
  num := W.n_clad_sq.num * W.n_core_sq.den
  den := W.n_clad_sq.den * W.n_core_sq.num
  h_num := Nat.mul_pos W.n_clad_sq.h_num W.n_core_sq.h_den
  h_den := Nat.mul_pos W.n_clad_sq.h_den W.n_core_sq.h_num

/-- General Waveguide Trapping Theorem:
    Whenever the core refractive index exceeds the cladding refractive index
    (n_core > n_clad), the critical squared-sine threshold is strictly less than 1,
    proving that a non-empty cone of guided optical modes exists. -/
theorem guided_optical_mode_exists (W : DielectricWaveguide) :
    PosRate.lt (criticalSinSq W)
      { num := 1, den := 1, h_num := by decide, h_den := by decide } := by
  dsimp only [PosRate.lt, criticalSinSq]
  rw [Nat.mul_one, Nat.one_mul, Nat.mul_comm W.n_clad_sq.den W.n_core_sq.num]
  exact W.h_index_contrast

/-- Physiological Microtubule Optical Waveguide:
    - Tubulin protein wall: n_core = 1.51  -> n_core^2 = 22801 / 10000
    - Intracellular water:  n_clad = 1.33  -> n_clad^2 = 17689 / 10000 -/
def physiologicalMicrotubule : DielectricWaveguide where
  n_core_sq := { num := 22801, den := 10000, h_num := by decide, h_den := by decide }
  n_clad_sq := { num := 17689, den := 10000, h_num := by decide, h_den := by decide }
  h_index_contrast := by decide

/-- Concrete Microtubule Waveguide Theorem:
    Any biophoton propagating inside a tubulin wall at an angle satisfying
    sin^2(theta) >= 78 / 100 (within ~28 degrees of the microtubule axis)
    undergoes Total Internal Reflection without leaking into cellular water. -/
theorem microtubule_total_internal_reflection :
    PosRate.lt
      (criticalSinSq physiologicalMicrotubule)
      { num := 78, den := 100, h_num := by decide, h_den := by decide } := by
  decide

end BiophotonCoherence
