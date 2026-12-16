import CollatzFormal.FourMark
import CollatzFormal.Balances
import CollatzFormal.MinimumBudget

namespace Collatz
open Finset
noncomputable section

def loss27 (n : ℕ) : ℕ → ℕ
  | 0 => 0
  | i+1 => 4 * loss27 n i + 2^budgetAt n i * (U^[i] n - 1)

theorem lossIdentity (n k : ℕ) (p : 1 < n) (h : ∀ i < k, n ≤ U^[i] n) :
    2^budgetAt n k * U^[k] n + loss27 n k = 4^k*n ∧ (0 < k → 0 < loss27 n k) := by
  induction k with
  | zero => simp [loss27,budgetAt,S]
  | succ k ih =>
    have e := (ih (fun i hi => h i (by omega))).1
    have d := h k (by omega)
    rw [loss27,nextBudget,pow_add,Function.iterate_succ_apply',mul_assoc,exactStep,pow_succ]
    constructor
    · have t : 3*U^[k] n+1+(U^[k] n-1) = 4*U^[k] n := by omega
      nlinarith only [congrArg (fun z => 2^budgetAt n k*z) t, e]
    · intro _
      have : 0 < U^[k] n - 1 := by omega
      positivity

theorem back27 {n a m : ℕ} (o : Odd n) (p : 0 < a) (e : 2^a*n = 3*m+1) :
    Odd m ∧ a = v m ∧ n = U m ∧ 2^(a+2)*n = 3*(4*m+1)+1 ∧
    (m % 3 ≠ 0 ↔ 2^a*n % 9 = 4 ∨ 2^a*n % 9 = 7) := by
  have t := uniqueStep o e
  have d : 2 ∣ 3*m+1 := e ▸ (dvd_mul_of_dvd_left (dvd_pow_self 2 p.ne') n)
  refine ⟨Nat.odd_iff.mpr (by omega), t.1,t.2,?_,by omega⟩
  rw [pow_add]
  linarith

theorem pairHeight {x y a n : ℕ} (hx : n ≤ x) (hy : n ≤ y)
    (pa : 0 < a) (e : 2^a*y = 3*x+1) :
    4*n ≤ 3*x+1 ∨ 4*n ≤ 3*y+1 := by
  by_cases t : a = 1
  · rw [t,pow_one] at e
    omega
  · have h : 4 ≤ 2^a := Nat.pow_le_pow_right (by decide : 0 < 2) (show 2 ≤ a by omega)
    left
    exact (Nat.mul_le_mul_left 4 hy).trans ((Nat.mul_le_mul_right y h).trans_eq e)

namespace Cycle
variable {w : Word} (c : Cycle w)

theorem pairBudget (n : ℕ) (p : 1 < n) (mn : ∀ i, n ≤ c.x i) :
    ((2:ℝ)^S w.a w.k / 3^w.k)^2 ≤
      ((1+1/(3*(n:ℝ)))*(1+1/(4*(n:ℝ)-1)))^w.k := by
  have pn : (1:ℝ) < n := by exact_mod_cast p
  have pd : 0 < 4*(n:ℝ)-1 := by linarith
  have base (i) : c.factor i ≤ 1+1/(3*(n:ℝ)) := by
    unfold factor
    gcongr
    exact mn i
  have high (i) (h : 4*n ≤ 3*c.x i+1) : c.factor i ≤ 1+1/(4*(n:ℝ)-1) := by
    have h' : 4*(n:ℝ) ≤ 3*c.x i+1 := by exact_mod_cast h
    unfold factor
    gcongr
    linarith
  have pos (i) : 0 ≤ c.factor i := by unfold factor; positivity
  have rot : ∏ i ∈ range w.k, c.factor (i+1) = ∏ i ∈ range w.k, c.factor i := by
    have e := (prod_range_succ' c.factor w.k).symm.trans (prod_range_succ c.factor w.k)
    have f : c.factor w.k = c.factor 0 := by
      unfold factor
      rw [show c.x w.k = c.x 0 by simpa using c.per 0]
    rw [f] at e
    exact mul_right_cancel₀ (show c.factor 0 ≠ 0 by unfold factor; positivity) e
  rw [c.product, sq]
  conv_lhs => rhs; rw [← rot]
  rw [← prod_mul_distrib]
  conv_rhs => rw [← card_range w.k, ← prod_const]
  apply prod_le_prod₀ (fun i _ => mul_nonneg (pos i) (pos _))
  intro i _
  rcases pairHeight (mn i) (mn (i+1)) (w.pos i) (c.step i) with h|h
  · rw [mul_comm]
    exact mul_le_mul (base _) (high i h) (pos _) (by positivity)
  · exact mul_le_mul (base _) (high _ h) (pos _) (by positivity)

include c in
theorem beyondFour : 4 < w.k := by
  obtain ⟨i,hi,j,hj,b⟩ := extrema c.x w.len
  have g := c.G01 i j hi hj b
  obtain ⟨u,m,h⟩ := c.limits
  have mn (t) := (h t).1
  have r := (c.minimum u mn).2.1
  obtain ⟨t,ht⟩ := c.pred u
  have e := c.step t
  rw [ht] at e
  have ne : c.x u ≠ 3 := by
    intro eq
    rw [eq,mul_comm] at e
    omega
  have l : 7 ≤ c.x u := by omega
  have a := (c.atMinimum u mn).2 w.k
  rw [w.rotS] at a
  have hnum : 7^w.k * 2^S w.a w.k ≤ 22^w.k := by
    apply (Nat.mul_le_mul_right_iff (show 0 < (c.x u)^w.k by positivity)).mp
    calc
      _ = 7^w.k * ((c.x u)^w.k * 2^S w.a w.k) := by ring
      _ ≤ 7^w.k * (3*c.x u+1)^w.k := Nat.mul_le_mul_left _ a
      _ = (7*(3*c.x u+1))^w.k := (mul_pow ..).symm
      _ ≤ (22*c.x u)^w.k := Nat.pow_le_pow_left (by omega) _
      _ = _ := mul_pow ..
  have lo := g.2.2.1
  have hiA := g.2.2.2
  have small : S w.a w.k < 2*w.k := by
    apply (Nat.pow_lt_pow_iff_right (by decide : 1 < 2)).mp
    rw [pow_mul]
    exact hiA
  by_contra! h4
  have len := w.len
  generalize S w.a w.k = A at lo hnum small
  generalize w.k = k at lo hnum small len h4
  interval_cases k <;> interval_cases A <;> (norm_num at lo <;> norm_num at hnum)

end Cycle

theorem excess27 (a b : ℕ → ℕ) (k : ℕ) :
    B b k ≤ 2*B a k + ∑ i ∈ range k,
      if S a i + 2 ≤ S b i then 3^(k-1-i)*2^S b i else 0 := by
  rw [weighted,weighted,Finset.mul_sum,← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro i _
  split
  · omega
  · have h := Nat.pow_le_pow_right (by decide : 0 < 2)
        (show S b i ≤ S a i + 1 by omega)
    rw [pow_succ] at h
    rw [add_zero]
    calc
      _ ≤ 3^(k-1-i)*(2^S a i*2) := Nat.mul_le_mul_left _ h
      _ = _ := by ring

theorem relaxed27 :
    let x := (19:ℚ)/5
    let y := (31:ℚ)/5
    let z := (49:ℚ)/5
    1 < x ∧ x < y ∧ y < z ∧ 3*x+1 = 2*y ∧ 3*y+1 = 2*z ∧ 3*z+1 = 8*x := by
  norm_num

end
end Collatz
