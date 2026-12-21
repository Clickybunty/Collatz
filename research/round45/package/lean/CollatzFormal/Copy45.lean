import CollatzFormal.Definitions

namespace Collatz.R45

set_option maxHeartbeats 1200000

theorem oddIter {z : ℕ} (o : Odd z) (b : ℕ) : Odd (U^[b] z) := by
  cases b with
  | zero => exact o
  | succ b => rw [Function.iterate_succ_apply']; exact oddU _

/-- At every remaining step the displacement is a multiple of the
remaining power of three. h is the smaller, copied orbit value. -/
theorem copyBack {z N : ℕ} (o : Odd z) (r : ℕ) {K h : ℕ}
    (eq : U^[r] z = 3^r*K + h) (ph : 0 < h) (oh : h%2=1)
    (low : N ≤ 3^r*K) (high : h*N < 3*(3^r*K)) : N < z ∧ ∃ q, Odd q ∧ U^[r] q=h ∧
      ∀ j<r, v (U^[j] q) = v (U^[j] z) := by
  induction r generalizing K h with
  | zero =>
    simp only [Function.iterate_zero_apply,pow_zero,one_mul] at eq low
    exact ⟨by omega,h,Nat.odd_iff.mpr oh,rfl,by simp⟩
  | succ r ih =>
    let w := U^[r] z
    let p := 2^v w
    have two : 2 ≤ p := Nat.pow_le_pow_right (by decide : 0<2) (posV (oddIter o r))
    have step : p*U w = 3*w+1 := exactStep w
    rw [Function.iterate_succ_apply'] at eq
    change U w = _ at eq
    rw [eq] at step
    let D := 3^r*(p*K)
    have scale : p*(3^(r+1)*K) = 3*D := by unfold D; ring
    rw [Nat.mul_add,scale] at step
    have hp : 2 ≤ p*h := two.trans (Nat.le_mul_of_pos_right _ ph)
    have pos : D < w := by omega
    let t := w-D
    have recEq : 3*t+1=p*h := by unfold t; omega
    have ub : t*N < 3*D := by
      have q := Nat.mul_lt_mul_of_pos_left high (show 0<p by omega)
      have a : p*(h*N)=(3*t+1)*N := by rw [← mul_assoc,recEq]
      have b : p*(3*(3^(r+1)*K))=3*(3*D) := by rw [mul_left_comm,scale]
      rw [a,b] at q
      linarith only [q,Nat.zero_le N]
    have ev : 2 ∣ p := dvd_pow_self 2 (posV (oddIter o r)).ne'
    have dv : 2 ∣ 3*t+1 := by rw [recEq]; exact dvd_mul_of_dvd_left ev h
    have lb : N ≤ D := by
      by_cases big : 3 ≤ t
      · have := Nat.mul_le_mul_right N big
        omega
      have ht : t=1 := by omega
      have pp : 3 ≤ p := by
        by_contra! contra
        have ep : p=2 := by omega
        rw [ep,ht] at recEq
        omega
      have a := Nat.mul_le_mul_right (3^(r+1)*K) pp
      omega
    obtain ⟨lt,q,oq,qe,ve⟩ := ih (K:=p*K) (h:=t) (show w=D+t by unfold t; omega)
      (by unfold t; omega) (by omega) lb ub
    obtain ⟨va,ua⟩ := uniqueStep (x:=t) (y:=h) (a:=v w) (Nat.odd_iff.mpr oh) recEq.symm
    refine ⟨lt,q,oq,?_,?_⟩
    · rw [Function.iterate_succ_apply',qe,← ua]
    · intro j hj
      by_cases eqj : j=r
      · subst j
        rw [qe]
        exact va.symm
      · exact ve j (by omega)

/-- A scaled near-match pulled over an ordinary or exceptional step. -/
theorem pull {x w m a f t : ℕ}
    (fx : f*U x=3*x+1) (ft : f*t ≤ 3*a-1) (ta : t≤a)
    (lo : m*U x ≤ U w) (hi : U w < m*(U x+t))
    {d : ℕ} (scale : 2^v w*m=d*f) :
    d*x ≤ w ∧ w < d*(x+a) := by
  let p := 2^v w
  have E : p*U w = 3*w+1 := exactStep w
  have H : p*m=d*f := scale
  have A := Nat.mul_le_mul_left p lo
  have B := Nat.mul_lt_mul_of_pos_left hi (show 0<p by positivity)
  have C : p*(m*U x)=d*(3*x+1) := by rw [← mul_assoc,H,mul_assoc,fx]
  have F : p*(m*(U x+t))=d*(3*x+1)+d*(f*t) := by
    rw [mul_add m, mul_add p, C,← mul_assoc p m,H,mul_assoc]
  have pos : 0<a := by
    by_contra! h
    have : t=0 := by omega
    rw [this,add_zero] at hi
    omega
  have G := Nat.mul_le_mul_left d (show f*t+1 ≤ 3*a by omega)
  rw [E,C] at A
  rw [E,F] at B
  constructor <;> linarith only [A,B,G]

end Collatz.R45
