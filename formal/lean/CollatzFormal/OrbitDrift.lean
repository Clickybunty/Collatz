import CollatzFormal.BalanceTest
import CollatzFormal.LengthTest
import Mathlib.Analysis.Asymptotics.SpecificAsymptotics

open Real Filter Finset Topology
noncomputable section
namespace Collatz

def correction (x : ℕ) := log (1+1/(3*(x:ℝ)))

theorem escape {x : ℕ → ℕ} (h : Function.Injective x) : Tendsto x atTop atTop :=
  h.nat_tendsto_atTop

private theorem logStep (x : ℕ) (p : 0 < x) :
    log (U x) - log x = log 3 - v x * log 2 + correction x := by
  have l : (0:ℝ) < x := by positivity
  have u : (0:ℝ) < U x := by
    exact_mod_cast (show 0 < U x by have := Nat.odd_iff.mp (oddU x); omega)
  have e : (2:ℝ)^v x*U x = 3*x+1 := by exact_mod_cast exactStep x
  have g : (3:ℝ)*x+1 = 3*x*(1+1/(3*x)) := by field_simp
  rw [g] at e
  have t := congrArg log e
  rw [log_mul (by positivity) u.ne',log_pow,log_mul (by positivity) (by positivity),
    log_mul (by norm_num) l.ne'] at t
  unfold correction
  linarith only [t]

theorem logBudget {n : ℕ} (o : Odd n) (k : ℕ) :
    log (U^[k] n) - log n = k*log 3 - budgetAt n k*log 2 +
      ∑ i ∈ range k, correction (U^[i] n) := by
  induction k with
  | zero => simp [budgetAt,S]
  | succ k ih =>
    have p : 0 < U^[k] n := by have := Nat.odd_iff.mp (oddAt o k); omega
    rw [nextBudget,Function.iterate_succ_apply',sum_range_succ]
    push_cast
    linarith only [ih,logStep _ p]

theorem meanCorrection {x : ℕ → ℕ} (h : Tendsto x atTop atTop) :
    Tendsto (fun k : ℕ => (k:ℝ)⁻¹ * ∑ i ∈ range k, correction (x i)) atTop (𝓝 0) := by
  have t : Tendsto (fun i => (x i:ℝ)) atTop atTop := tendsto_natCast_atTop_atTop.comp h
  have l : Tendsto (fun i => 1+1/(3*(x i:ℝ))) atTop (𝓝 1) := by
    simpa using (tendsto_const_nhds (x := (1:ℝ))).add
      (tendsto_const_nhds (x := (1:ℝ)) |>.div_atTop (t.const_mul_atTop (by norm_num : (0:ℝ)<3)))
  have g : Tendsto (fun i => correction (x i)) atTop (𝓝 0) := by
    simpa [correction] using l.log (by norm_num)
  exact g.cesaro

/-- Eventual upper bound for every positive tolerance, with no limit assumption on A/k. -/
theorem divergentBudget {n : ℕ} (o : Odd n)
    (h : Tendsto (fun i : ℕ => U^[i] n) atTop atTop) {ε : ℝ} (p : 0 < ε) :
    ∀ᶠ k : ℕ in atTop, (budgetAt n k:ℝ)/k < alpha + ε := by
  have l : 0 < log 2 := log_pos (by norm_num)
  filter_upwards [eventually_gt_atTop 0,h.eventually (eventually_ge_atTop n),
    (meanCorrection h).eventually (gt_mem_nhds (mul_pos p l))] with k hk ge small
  have kp : (0:ℝ) < k := by positivity
  have np : (0:ℝ) < n := by exact_mod_cast (show 0 < n by rw [Nat.odd_iff] at o; omega)
  have a := log_le_log np (show (n:ℝ) ≤ U^[k] n by exact_mod_cast ge)
  change (k:ℝ)⁻¹ * (∑ i ∈ range k, correction (U^[i] n)) < ε*log 2 at small
  rw [inv_mul_lt_iff₀ kp] at small
  unfold alpha
  field_simp
  linarith only [a,logBudget o k,small]

/-- The arithmetic input is an explicit hypothesis, not a new axiom. -/
theorem Cycle.narrowBarrier {w : Word} (c : Cycle w) (u m : ℕ)
    (b : ∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x m)
    (tight : 4*c.x m < 9*c.x u+5)
    (lower : 1 ≤ (2*(w.k:ℝ))^8 * ((S w.a w.k:ℝ)*log 2 - w.k*log 3)) :
    (c.x u:ℝ) < cut 4096 ∨ log (c.x u) < 36000 := by
  by_contra! h
  have hi := c.narrowResonance u m b tight h.1 h.2
  have pos := (c.smallE u (fun i => (b i).1)).1
  have l : 0 < log 2 := log_pos (by norm_num)
  have e : (S w.a w.k:ℝ)*log 2 - w.k*log 3 = excess w * log 2 := by
    unfold excess alpha
    field_simp
  rw [e,← mul_assoc] at lower
  have d : log 2 ≤ 1 := by linarith [log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)]
  exact (not_lt_of_ge lower) (lt_of_le_of_lt (mul_le_of_le_one_right (by positivity) d) hi)

/-- The threshold at a single prefix is quantified over all odd starts. -/
theorem universalBalance :
    (∀ n : ℕ, 0 < n → reachesOne n) ↔
      ∀ n : ℕ, Odd n → 1 < n → ∃ k : ℕ, 10^k < 3^k * 2^budgetAt n k := by
  constructor
  · intro all n o p
    obtain ⟨k,hk⟩ := (reachTest o).mp (all n (by omega))
    exact ⟨k,lt_of_le_of_lt (Nat.le_mul_of_pos_right _ (by omega : 0 < n)) hk⟩
  intro test n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro p
    by_cases h : n%2 = 0
    · apply pullback (ih (n/2) (by omega) (by omega)) (t := 1)
      simp [C,h]
    have o : Odd n := Nat.odd_iff.mpr (by omega)
    by_cases z : n = 1
    · exact ⟨0,z⟩
    obtain ⟨k,hk⟩ := test n o (by omega)
    by_contra miss
    have ne : ∀ i, U^[i] n ≠ 1 := fun i hi => miss ((oddReach o).mpr ⟨i,hi⟩)
    have b := noHitBudget o k (fun i _ => ne i)
    have lt : U^[k] n < n := by
      by_contra! big
      exact (not_lt_of_ge b) (lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right hk p)
        (Nat.mul_le_mul_left _ big))
    have r := ih _ lt (by have := Nat.odd_iff.mp (oddAt o k); omega)
    obtain ⟨j,hj⟩ := (oddReach (oddAt o k)).mp r
    exact ne (j+k) (by rw [Function.iterate_add_apply,hj])

end Collatz
