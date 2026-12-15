import CollatzFormal.Rational

namespace Collatz.Word
variable (w : Word) (hd : 0 < w.d)
include hd

theorem separation (i j l : ℕ) (lt : w.z i < w.z j)
    (same : ∀ r < l, w.a (i+r) = w.a (j+r)) :
    2*3^l + w.z (i+l) ≤ w.z (j+l) := by
  have aux (n : ℕ) (hn : n ≤ l) :
      ∃ b : ℕ, 0 < b ∧ w.z (j+n) = w.z (i+n)+2*3^n*b := by
    induction n with
    | zero =>
      have := Nat.odd_iff.mp (w.oddZ hd i)
      have := Nat.odd_iff.mp (w.oddZ hd j)
      refine ⟨(w.z j-w.z i)/2,by omega,?_⟩
      simp only [Nat.add_zero,pow_zero,mul_one]
      omega
    | succ n ih =>
      obtain ⟨b,hb,h⟩ := ih (by omega)
      have x := w.normalized hd (i+n)
      have y := w.normalized hd (j+n)
      rw [same n hn] at x
      rw [h] at y
      let g := w.z (j+n+1)-w.z (i+n+1)
      have eq : 2^w.a (j+n)*g = 2*3^(n+1)*b := by
        unfold g
        rw [Nat.mul_sub,y,x,pow_succ]
        exact Nat.sub_eq_of_eq_add (by ring)
      have dvd : 3^(n+1) ∣ g := by
        apply (((show Nat.Coprime 3 2 by decide).pow_left (n+1)).pow_right _).dvd_of_dvd_mul_left
        rw [eq]
        exact dvd_mul_of_dvd_left (dvd_mul_left ..) _
      obtain ⟨m,hm⟩ := dvd
      have pg : 0 < g := Nat.pos_of_mul_pos_left (eq.symm ▸ (by positivity : 0 < 2*3^(n+1)*b))
      have oo := Nat.odd_iff.mp (w.oddZ hd (i+n+1))
      have oo' := Nat.odd_iff.mp (w.oddZ hd (j+n+1))
      have ev : 2 ∣ g := by unfold g; omega
      rw [hm] at ev
      obtain ⟨c,hc⟩ := ((show Nat.Coprime 2 3 by decide).pow_right _).dvd_of_dvd_mul_left ev
      rw [hc] at hm
      refine ⟨c,?_,?_⟩
      · by_contra! h0
        simp [show c = 0 by omega] at hm
        omega
      · rw [← Nat.add_assoc,← Nat.add_assoc i,show 2*3^(n+1)*c = g by rw [hm]; ring]
        unfold g at *
        omega
  obtain ⟨b,hb,e⟩ := aux l le_rfl
  rw [e]
  nlinarith [show 0 < 3^l by positivity]

theorem windows (pr : Primitive w) (lo hi : ℕ)
    (bounds : ∀ n, lo ≤ w.z n ∧ w.z n ≤ hi)
    (i j : ℕ) (hi' : i < w.k) (hj : j < w.k)
    (same : ∀ r < Nat.log 3 ((hi-lo)/2)+1, w.a (i+r) = w.a (j+r)) :
    i = j := by
  have h := Nat.lt_pow_succ_log_self (by decide : 1 < 3) ((hi-lo)/2)
  have f := (bounds (i+(Nat.log 3 ((hi-lo)/2)+1)))
  have g := (bounds (j+(Nat.log 3 ((hi-lo)/2)+1)))
  rcases lt_trichotomy (w.z i) (w.z j) with lt|eq|gt
  · have := w.separation hd _ _ _ lt same
    omega
  · exact w.zInj hd pr i j hi' hj eq
  · have := w.separation hd _ _ _ gt (fun r hr => (same r hr).symm)
    omega
end Collatz.Word
