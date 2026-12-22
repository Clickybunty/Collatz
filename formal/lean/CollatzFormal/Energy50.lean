import CollatzFormal.VisitCover
open Real Finset
namespace Collatz.R50
noncomputable section
set_option maxHeartbeats 3000000

def V (n : ℕ) := log (n+1 : ℝ)
def loss (n : ℕ) := log 2 - log (1+1/((n:ℝ)+1))
def net (n : ℕ) := if n%2=0 then -loss n else log 3-log 2

theorem energyStep (n : ℕ) : V (shortStep n)-V n = net n := by
  have P : 0 < (n:ℝ)+1 := by positivity
  have Q : 0 < (shortStep n:ℝ)+1 := by positivity
  unfold V net loss
  split
  next e =>
    have h : 2*((shortStep n:ℝ)+1)=(n:ℝ)+2 := by
      exact_mod_cast (show 2*(shortStep n+1)=n+2 by rw [shortStep,ite_eq_left e]; omega)
    have g : (n:ℝ)+2=(n+1)*(1+1/((n:ℝ)+1)) := by field_simp; ring
    rw [g] at h
    have d := congrArg log h
    rw [log_mul (by norm_num) Q.ne',log_mul P.ne' (by positivity)] at d
    linarith
  next e =>
    have h : 2*((shortStep n:ℝ)+1)=3*((n:ℝ)+1) := by
      exact_mod_cast (show 2*(shortStep n+1)=3*(n+1) by rw [shortStep,ite_eq_right e]; omega)
    have d := congrArg log h
    rw [log_mul (by norm_num) Q.ne',log_mul (by norm_num) P.ne'] at d
    linarith

theorem balance (n k : ℕ) :
    V (shortStep^[k] n)-V n=∑ i ∈ range k,net (shortStep^[i] n) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply',sum_range_succ,← ih,← energyStep]
    ring

theorem moreLoss {m n : ℕ} (h : m<n) : loss m < loss n := by
  unfold loss
  apply sub_lt_sub_left
  apply Real.log_lt_log (by positivity)
  have e : (m:ℝ)+1<(n:ℝ)+1 := by exact_mod_cast Nat.add_lt_add_right h 1
  exact add_lt_add_right (one_div_lt_one_div_of_lt (by positivity) e) _

theorem symmetry : loss 2=log 3-log 2 := by
  have u := energyStep 1
  have v := energyStep 2
  rw [show shortStep 1=2 by decide,net,ite_eq_right (by decide)] at u
  rw [show shortStep 2=1 by decide,net,ite_eq_left (by decide)] at v
  linarith

theorem exponential {n : ℕ} (o : Odd n) (k : ℕ) :
    (U^[k] n : ℝ)=n*exp (k*log 3-budgetAt n k*log 2+
      ∑ i ∈ range k,correction (U^[i] n)) := by
  have a : 0<n := by have := Nat.odd_iff.mp o; omega
  have b : 0<U^[k] n := by have := Nat.odd_iff.mp (oddAt o k); omega
  rw [← logBudget o k,exp_sub,exp_log (by positivity),exp_log (by positivity)]
  field_simp

theorem attrition (x a y : ℕ) (e : 2^a*y=3*x+1) (h : 2≤a) :
    4*(y-1)≤3*(x-1) := by
  have b : (4:ℕ)≤2^a := Nat.pow_le_pow_right (by decide : 0<(2:ℕ)) h
  have := Nat.mul_le_mul_right y b
  omega

theorem halvingChains {z w i j : ℕ} (a : Odd z) (b : Odd w)
    (e : 2^i*z=2^j*w) : i=j ∧ z=w := by
  have cmp {x y d f : ℕ} (u : Odd x) (t : 2^d*x=2^f*y) : f ≤ d := by
    by_contra! h
    obtain ⟨l,g⟩ := Nat.exists_eq_add_of_le (show d+1≤f by omega)
    rw [g,pow_add,pow_succ,mul_assoc,mul_assoc] at t
    have := Nat.mul_left_cancel (by positivity) t
    rw [Nat.odd_iff] at u
    omega
  have r := le_antisymm (cmp b e.symm) (cmp a e)
  subst j
  exact ⟨rfl,Nat.mul_left_cancel (by positivity) e⟩

theorem sufficient (fall : ∀ x : ℕ, Odd x → 1<x → ∃ j, U^[j] x < x) :
    ∀ x : ℕ, Odd x → ∃ k, U^[k] x=1 := by
  intro x
  induction x using Nat.strong_induction_on with
  | ind x ih =>
    intro o
    by_cases q : 1<x
    · obtain ⟨j,l⟩ := fall x o q
      obtain ⟨k,e⟩ := ih _ l (oddAt o j)
      exact ⟨k+j,by rw [Function.iterate_add_apply,e]⟩
    exact ⟨0,by simp; have := Nat.odd_iff.mp o; omega⟩

end
end Collatz.R50
