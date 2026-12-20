namespace BiophotonCoherence

structure PosRate where
  (num : Nat)
  (den : Nat)
  (h_num : 0 < num)
  (h_den : 0 < den)

@[reducible] def PosRate.lt (a b : PosRate) : Prop :=
  a.num * b.den < b.num * a.den

structure Lattice where
  (g0 : PosRate)
  (gth : PosRate)

@[reducible] def srRate (L : Lattice) (N : Nat) (hN : 0 < N) : PosRate :=
  { num := N * L.g0.num
    den := L.g0.den
    h_num := Nat.mul_pos hN L.g0.h_num
    h_den := L.g0.h_den }

@[reducible] def srTime (L : Lattice) (N : Nat) (hN : 0 < N) : PosRate :=
  { num := (srRate L N hN).den
    den := (srRate L N hN).num
    h_num := (srRate L N hN).h_den
    h_den := (srRate L N hN).h_num }

@[reducible] def thTime (L : Lattice) : PosRate :=
  { num := L.gth.den
    den := L.gth.num
    h_num := L.gth.h_den
    h_den := L.gth.h_num }

theorem step1 (N m : Nat) (hm : 0 < m) : N ≤ N * m :=
  Eq.subst (motive := fun x => x ≤ N * m)
    (Nat.mul_one N)
    (Nat.mul_le_mul_left N hm)

theorem sr_bound (L : Lattice) (N : Nat) (hN : 0 < N)
    (h : L.gth.num * L.g0.den + 1 ≤ N) :
    PosRate.lt L.gth (srRate L N hN) :=
  Nat.lt_of_lt_of_le
    (Nat.lt_of_lt_of_le
      (Nat.lt_of_lt_of_le
        (Nat.lt_succ_self (L.gth.num * L.g0.den))
        h)
      (step1 N L.g0.num L.g0.h_num))
    (step1 (N * L.g0.num) L.gth.den L.gth.h_den)

theorem critical_threshold (L : Lattice) :
    ∃ (N0 : Nat) (h0 : 0 < N0), ∀ (N : Nat) (hN : N0 ≤ N),
      PosRate.lt L.gth
        (srRate L N (Nat.lt_of_lt_of_le h0 hN)) :=
  ⟨L.gth.num * L.g0.den + 1, Nat.succ_pos _,
    fun N hN => sr_bound L N _ hN⟩

theorem flip_mul {a b c d : Nat} (h : a * b < c * d) :
    b * a < d * c :=
  Eq.subst (motive := fun x => x < d * c)
    (Nat.mul_comm a b)
    (Eq.subst (motive := fun y => a * b < y)
      (Nat.mul_comm c d) h)

theorem timescale_survival (L : Lattice) :
    ∃ (N0 : Nat) (h0 : 0 < N0), ∀ (N : Nat) (hN : N0 ≤ N),
      PosRate.lt
        (srTime L N (Nat.lt_of_lt_of_le h0 hN))
        (thTime L) :=
  let ⟨N0, h0, ht⟩ := critical_threshold L
  ⟨N0, h0, fun N hN => flip_mul (ht N hN)⟩

end BiophotonCoherence
