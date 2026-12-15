import CollatzFormal.MinimumBudget

open Filter Real Finset
noncomputable section
namespace Collatz

def gain (n k : ℕ) : ℝ := k*log 3 - budgetAt n k*log 2
def Critical (n : ℕ) : Prop := ∀ k, 0 ≤ gain n k
def Free (n : ℕ) : Prop := Function.Injective (fun i : ℕ => U^[i] n)

theorem gainAdd (n i j : ℕ) :
    gain n (i+j) = gain n i + gain (U^[i] n) j := by
  have b : budgetAt n (i+j) = budgetAt n i + budgetAt (U^[i] n) j := by
    unfold budgetAt S
    rw [sum_range_add]
    simp only [← Function.iterate_add_apply, Nat.add_comm i]
  unfold gain
  rw [b]
  push_cast
  ring

theorem rising (n k : ℕ) (h : 0 ≤ gain n k) : n ≤ U^[k] n := by
  have e : (2:ℝ)^budgetAt n k ≤ 3^k := by
    rw [← log_le_log_iff (by positivity) (by positivity),log_pow,log_pow]
    exact sub_nonneg.mp h
  have le : 2^budgetAt n k ≤ 3^k := by exact_mod_cast e
  exact (affineGround n k).mpr ((Nat.mul_le_mul_right _ le).trans (Nat.le_add_right _ _))

theorem returnLoss {x d : ℕ} (o : Odd x) (p : 0 < d) (r : U^[d] x = x) :
    gain x d < 0 := by
  have t := logBudget o d
  rw [r,sub_self] at t
  have pos : 0 < ∑ i ∈ range d, correction (U^[i] x) := by
    refine sum_pos (fun i _ => ?_) (nonempty_range_iff.mpr p.ne')
    have : 0 < U^[i] x := by have := Nat.odd_iff.mp (oddAt o i); omega
    exact log_pos (lt_add_of_pos_right _ (by positivity))
  unfold gain
  linarith only [pos,t]

theorem repeatedLoss {n i d : ℕ} (r : U^[d] (U^[i] n) = U^[i] n) (l : ℕ) :
    gain n (i+l*d) = gain n i + l*gain (U^[i] n) d := by
  induction l with
  | zero => simp
  | succ l ih =>
    have e : gain (U^[i] n) (l*d) = l*gain (U^[i] n) d := by
      rw [gainAdd] at ih
      exact add_left_cancel ih
    rw [Nat.succ_mul,add_comm (l*d),gainAdd n i,gainAdd _ d,r,e]
    push_cast
    ring

theorem boundedFree {n : ℕ} (o : Odd n) {b : ℝ} (g : ∀ i, b ≤ gain n i) :
    Free n := by
  have no (i j : ℕ) (lt : i < j) (eq : U^[i] n = U^[j] n) : False := by
    let d := j-i
    have r : U^[d] (U^[i] n) = U^[i] n := by
      rw [← Function.iterate_add_apply,show d+i = j by unfold d; omega,eq]
    have neg := returnLoss (oddAt o i) (by unfold d; omega : 0 < d) r
    obtain ⟨l,hl⟩ := exists_nat_gt ((gain n i-b)/(-gain (U^[i] n) d))
    rw [div_lt_iff₀ (by linarith)] at hl
    have a := g (i+l*d)
    rw [repeatedLoss r] at a
    linarith
  intro i j h
  rcases lt_trichotomy i j with l|e|l
  · exact (no i j l h).elim
  · exact e
  · exact (no j i l h.symm).elim

theorem criticalEscape {n : ℕ} (o : Odd n) (h : Critical n) :
    Ground n ∧ Free n ∧ Tendsto (fun i : ℕ => U^[i] n) atTop atTop :=
  ⟨fun i => rising n i (h i),boundedFree o h,escape (boundedFree o h)⟩

theorem tailGround {n : ℕ} (f : Free n) (K : ℕ) :
    ∃ i ≥ K, Ground (U^[i] n) ∧ ∀ l : ℕ, 0 < l → U^[i] n < U^[i+l] n := by
  have t : Tendsto (fun i : ℕ => U^[i] n) cofinite atTop := by
    rw [Nat.cofinite_eq_atTop]
    exact escape f
  obtain ⟨i,hi,h⟩ := t.exists_within_forall_le (Set.nonempty_Ici (a := K))
  refine ⟨i,hi,fun j => ?_,fun j hj => ?_⟩
  · rw [← Function.iterate_add_apply]
    exact h _ (show K ≤ j+i by change K ≤ i at hi; omega)
  · exact lt_of_le_of_ne (h _ (show K ≤ i+j by change K ≤ i at hi; omega))
      (fun e => by have : i = i+j := f e; omega)

theorem gainEscape {n : ℕ} (o : Odd n) (f : Free n)
    (b : ℝ) (cap : ∀ k, (∑ i ∈ range k, correction (U^[i] n)) ≤ b) :
    Tendsto (gain n) atTop atTop := by
  have t : Tendsto (fun i : ℕ => (U^[i] n:ℝ)) atTop atTop :=
    tendsto_natCast_atTop_atTop.comp (escape f)
  apply tendsto_atTop.mpr
  intro y
  filter_upwards [(tendsto_log_atTop.comp t).eventually_ge_atTop (y+log n+b)] with k h
  change y+log n+b ≤ log (U^[k] n) at h
  unfold gain
  linarith only [h,cap k,logBudget o k]

theorem tailCritical {n : ℕ} (t : Tendsto (gain n) atTop atTop) (K : ℕ) :
    ∃ i ≥ K, Critical (U^[i] n) := by
  rw [← Nat.cofinite_eq_atTop] at t
  obtain ⟨i,hi,h⟩ := t.exists_within_forall_le (Set.nonempty_Ici (a := K))
  refine ⟨i,hi,fun j => ?_⟩
  have e := h (i+j) (show K ≤ i+j by change K ≤ i at hi; omega)
  rw [gainAdd] at e
  linarith

end Collatz
