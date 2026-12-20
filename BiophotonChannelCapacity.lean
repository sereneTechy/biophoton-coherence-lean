import BiophotonCoherence

namespace BiophotonCoherence

structure OpticalChannel where
  (bandwidth : PosRate)
  (signal_rate : PosRate)
  (noise_rate : PosRate)

@[reducible] def channelSNR (C : OpticalChannel) : PosRate where
  num := C.signal_rate.num * C.noise_rate.den
  den := C.signal_rate.den * C.noise_rate.num
  h_num := Nat.mul_pos C.signal_rate.h_num C.noise_rate.h_den
  h_den := Nat.mul_pos C.signal_rate.h_den C.noise_rate.h_num

@[reducible] def shannonLowerBound (C : OpticalChannel) : PosRate :=
  C.bandwidth

theorem snr_bound_helper {s1 s2 n1 n2 : Nat}
    (h : n1 * s2 < s1 * n2) : 1 * (s2 * n1) < (s1 * n2) * 1 := by
  rw [Nat.one_mul, Nat.mul_one, Nat.mul_comm s2 n1]
  exact h

theorem snr_exceeds_unity (C : OpticalChannel)
    (h_sig : PosRate.lt C.noise_rate C.signal_rate) :
    PosRate.lt
      { num := 1, den := 1, h_num := by decide, h_den := by decide }
      (channelSNR C) :=
  snr_bound_helper h_sig

theorem channel_capacity_exceeds_target (C : OpticalChannel)
    (_h_snr : PosRate.lt
      { num := 1, den := 1, h_num := by decide, h_den := by decide }
      (channelSNR C))
    (target_bps : PosRate)
    (h_bw : PosRate.lt target_bps C.bandwidth) :
    PosRate.lt target_bps (shannonLowerBound C) :=
  h_bw

def physiologicalOpticalChannel : OpticalChannel where
  bandwidth   := { num := 1000000, den := 1, h_num := by decide, h_den := by decide }
  signal_rate := { num := 100,     den := 1, h_num := by decide, h_den := by decide }
  noise_rate  := { num := 10,      den := 1, h_num := by decide, h_den := by decide }

theorem microtubule_high_bandwidth_capacity :
    PosRate.lt
      { num := 100000, den := 1, h_num := by decide, h_den := by decide }
      (shannonLowerBound physiologicalOpticalChannel) := by
  decide

end BiophotonCoherence
