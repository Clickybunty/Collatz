import CollatzFormal.Definitions
import Mathlib.RingTheory.Coprime.Lemmas
namespace Collatz.R48

theorem cop (a b : ℕ) : IsCoprime ((2:ℤ)^a) (3^b) :=
  IsCoprime.pow_left (IsCoprime.pow_right (by exact ⟨-1,1,by norm_num⟩))

theorem masks {p t f s : ℕ} {x y u v z w b c : ℤ}
    (px : 2^t*x=3^p*u+b) (py : 2^t*y=3^p*v+b)
    (fx : 3^f*x+c=2^s*z) (fy : 3^f*y+c=2^s*w) (oz : Odd z) (ow : Odd w) :
    (2:ℤ)^(s+1)*3^p ∣ x-y := by
  apply (cop (s+1) p).mul_dvd
  · apply (cop (s+1) f).dvd_of_dvd_mul_left
    obtain ⟨m,hm⟩ := oz
    obtain ⟨n,hn⟩ := ow
    rw [hm] at fx
    rw [hn] at fy
    exact ⟨m-n,by rw [pow_succ]; linarith only [fx,fy]⟩
  · apply (cop t p).symm.dvd_of_dvd_mul_left
    exact ⟨u-v,by linarith only [px,py]⟩

theorem defect {a p t f s : ℕ} {x y u v j k z w b c : ℤ}
    (left : 3*x+1=2^a*u) (right : 3*v+1=2^a*y)
    (px : 2^t*x=3^p*j+b) (pv : 2^t*v=3^p*k+b)
    (fu : 3^f*u+c=2^s*z) (fy : 3^f*y+c=2^s*w) (oz : Odd z) (ow : Odd w) :
    (2:ℤ)^(a+s+1)*3^(p+1) ∣ 3*x+1-2^a*y := by
  apply (cop (a+s+1) (p+1)).mul_dvd
  · have h : (2:ℤ)^(s+1) ∣ u-y := by
      apply (cop (s+1) f).dvd_of_dvd_mul_left
      obtain ⟨m,hm⟩ := oz
      obtain ⟨n,hn⟩ := ow
      rw [hm] at fu
      rw [hn] at fy
      exact ⟨m-n,by rw [pow_succ]; linarith only [fu,fy]⟩
    rw [left,← mul_sub,Nat.add_assoc,pow_add]
    exact mul_dvd_mul_left _ h
  · have h : (3:ℤ)^p ∣ x-v := by
      apply (cop t p).symm.dvd_of_dvd_mul_left
      exact ⟨j-k,by linarith only [px,pv]⟩
    rw [show 3*x+1-2^a*y=3*(x-v) by linarith only [right],pow_succ']
    exact mul_dvd_mul_left _ h

theorem forced {e g : ℤ} (d : g ∣ e) (l : -g<e) (h : e<g) : e=0 := by
  obtain ⟨t,rfl⟩ := d
  have p : 0<g := by omega
  rcases lt_trichotomy t 0 with n|n|n
  · have := mul_le_mul_of_nonneg_left (show t ≤ -1 by omega) p.le
    linarith
  · rw [n,mul_zero]
  · have := mul_le_mul_of_nonneg_left (show 1 ≤ t by omega) p.le
    linarith
theorem adaptive {a p f s t l : ℕ} {x y u v j k z w b c M : ℤ}
    (left : 3*x+1=2^a*u) (right : 3*v+1=2^a*y)
    (px : 2^t*x=3^p*j+b) (pv : 2^t*v=3^p*k+b)
    (fu : 3^f*u+c=2^s*z) (fy : 3^f*y+c=2^s*w) (oz : Odd z) (ow : Odd w)
    (hp : l≤p+1) (hs : l≤s+1) (xu : 0≤u) (xy : 0≤y)
    (um : u<M) (ym : y<M) (small : M≤6^l) :
    3*x+1=2^a*y := by
  have e := defect left right px pv fu fy oz ow
  rw [left,← mul_sub,Nat.add_assoc,pow_add,mul_assoc] at e
  have h : (2:ℤ)^(s+1)*3^(p+1) ∣ u-y :=
    (mul_dvd_mul_iff_left (by positivity : (2:ℤ)^a ≠ 0)).mp e
  have size : M≤(2:ℤ)^(s+1)*3^(p+1) := by
    apply small.trans
    rw [show (6:ℤ)=2*3 by norm_num,mul_pow]
    exact mul_le_mul (pow_le_pow_right₀ (by norm_num) hs)
      (pow_le_pow_right₀ (by norm_num) hp) (by positivity) (by positivity)
  have := forced h (by omega) (by omega)
  rw [left,sub_eq_zero.mp this]
end Collatz.R48
