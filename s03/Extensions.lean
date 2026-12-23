import Cases
namespace Collatz.S03
open Grain
set_option maxHeartbeats 6000000
set_option maxRecDepth 30000
theorem exactThree (t : Tape) (w : Weights) (p : ℕ) (len : p+1 ≤ t.k)
    (lo : (3:ℤ)^p ∣ tail t w (p+1)) (hi : ¬ (3:ℤ)^(p+1) ∣ tail t w (p+1)) :
    (3:ℤ)^p ∣ lin t w 0 ∧ ¬ (3:ℤ)^(p+1) ∣ lin t w 0 := by
  have a := backwardResidue t w (p+1) len
  have b := dvd_trans (pow_dvd_pow (3:ℤ) (show p≤p+1 by omega)) a
  exact ⟨by simpa using dvd_add b lo,fun e => hi (by simpa using dvd_sub e a)⟩
theorem noThree : ¬ (3:ℤ) ∣ lin big best 0 := by
  have h := exactThree big best 0 (by decide) (by simp) (by
    simp only [tail,best,four,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]
    have eq (a : ℕ → ℕ) : B a 1 = 1 := by simp [B,S]
    simp only [eq]
    rw [show big.k=306 by rfl]
    have f (i : ℕ) : S (rot big i) (306-1) = (fast (rot big i) 305).1 := by rw [fastSpec]
    simp only [f]
    decide +kernel)
  exact h.2
theorem stable (x y : ℤ) (s m : ℕ) (e : (2:ℤ)^s*y = 3^m*x) :
    S02.C y.natAbs = S02.C x.natAbs := by
  have h := congrArg Int.natAbs e
  simp only [Int.natAbs_mul,Int.natAbs_pow] at h
  change (2:ℕ)^s*y.natAbs = 3^m*x.natAbs at h
  by_cases a : x.natAbs = 0
  · rw [a,mul_zero] at h
    rw [a,(mul_eq_zero.mp h).resolve_left (by positivity)]
  have b : y.natAbs ≠ 0 := by intro w; rw [w,mul_zero] at h; exact (mul_ne_zero (by positivity) a) h.symm
  have aux (u v : ℕ) (p : 0 < u) (f : u ∣ v) (q : Nat.Coprime 2 u) (r : Nat.Coprime 3 u) :
      u ∣ S02.C v := (S02.strip v v u q r).mpr f
  obtain ⟨u,v⟩ := S02.coreUnits _ (Nat.pos_of_ne_zero a)
  obtain ⟨l,r⟩ := S02.coreUnits _ (Nat.pos_of_ne_zero b)
  obtain ⟨p,_,_,dx⟩ := S02.normal _ _ (Nat.pos_of_ne_zero a) le_rfl
  obtain ⟨q,_,_,dy⟩ := S02.normal _ _ (Nat.pos_of_ne_zero b) le_rfl
  apply Nat.dvd_antisymm
  · exact aux _ _ q ((r.symm.pow_right m).dvd_of_dvd_mul_left (by rw [← h]; exact dvd_mul_of_dvd_right dy _)) l r
  · exact aux _ _ p ((u.symm.pow_right s).dvd_of_dvd_mul_left (by rw [h]; exact dvd_mul_of_dvd_right dx _)) u v
theorem extraFactors (d H s m : ℕ) (a : H=d*m) (c : Nat.Coprime s d) (dv : s ∣ H) : s ∣ m :=
  c.dvd_of_dvd_mul_left (a ▸ dv)
theorem gap35 (d H : ℕ) (a : 0<H) (b : H<35*d) (x : 5 ∣ H) (y : 7 ∣ H)
    (u : ¬ 5 ∣ d) (v : ¬ 7 ∣ d) : ¬ d ∣ H := by
  rintro ⟨m,e⟩
  have c := extraFactors _ _ _ _ e ((show Nat.Prime 5 by decide).coprime_iff_not_dvd.mpr u) x
  have f := extraFactors _ _ _ _ e ((show Nat.Prime 7 by decide).coprime_iff_not_dvd.mpr v) y
  have l : 0<m := by by_contra! h; rw [show m=0 by omega,mul_zero] at e; omega
  have := Nat.mul_le_mul_left d (show 35≤m by omega)
  nlinarith
end Collatz.S03
