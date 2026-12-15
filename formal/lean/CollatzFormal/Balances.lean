import CollatzFormal.ModelCheck

open Real Finset
noncomputable section
namespace Collatz
theorem windowBalance (a : ℕ → ℕ) (k l : ℕ) (per : ∀ i, a (i+k) = a i) :
    let h := fun i => S (fun j => a (i+j)) l
    (∑ i ∈ range k, h i) = l*S a k ∧ ∀ i, h (i+1)+a i = h i+a (i+l) := by
  have move (n i : ℕ) :
      S (fun j => a ((i+1)+j)) n+a i = S (fun j => a (i+j)) n+a (i+n) := by
    have e := (sum_range_succ' (fun j => a (i+j)) n).symm.trans
      (sum_range_succ (fun j => a (i+j)) n)
    simpa [S,Nat.add_assoc,Nat.add_comm 1] using e
  have rot (i : ℕ) : S (fun j => a (i+j)) k = S a k := by
    induction i with
    | zero => simp [S]
    | succ i ih =>
      have e := move k i
      rw [ih,per] at e
      omega
  refine ⟨?_,move l⟩
  simp only [S]
  rw [sum_comm]
  have e (i : ℕ) : ∑ j ∈ range k, a (j+i) = S a k := by
    simpa [S,Nat.add_comm] using rot i
  simp only [e,sum_const,card_range,smul_eq_mul,S]

namespace Cycle
variable {w : Word} (c : Cycle w)
def factor (i : ℕ) := 1+1/(3*(c.x i:ℝ))
theorem product :
    (2:ℝ)^S w.a w.k/3^w.k = ∏ i ∈ range w.k, c.factor i := by
  have aux (n : ℕ) : (2:ℝ)^S w.a n*c.x n =
      3^n*c.x 0*∏ i ∈ range n, c.factor i := by
    induction n with
    | zero => simp [S]
    | succ n ih =>
      have e : (2:ℝ)^w.a n*c.x (n+1) = 3*c.x n+1 := by exact_mod_cast c.step n
      have pn : (0:ℝ) < c.x n := by exact_mod_cast (show 0 < c.x n by have := c.large n; omega)
      rw [show S w.a (n+1) = S w.a n + w.a n from sum_range_succ _ _,pow_add,mul_assoc,e,
        prod_range_succ,pow_succ]
      have t : 3*(c.x n:ℝ)+1 = c.x n*(3*c.factor n) := by
        unfold factor
        field_simp
      rw [t,← mul_assoc,ih]
      ring
  have h := aux w.k
  rw [show c.x w.k = c.x 0 by simpa using c.per 0] at h
  have pn : (0:ℝ) < c.x 0 := by exact_mod_cast (show 0 < c.x 0 by have := c.large 0; omega)
  rw [div_eq_iff (by positivity)]
  apply mul_right_cancel₀ pn.ne'
  linarith

theorem G01 (u v : ℕ) (hu : u < w.k) (hv : v < w.k)
    (b : ∀ i < w.k, c.x u ≤ c.x i ∧ c.x i ≤ c.x v) :
    c.factor v ^ w.k < (2:ℝ)^S w.a w.k/3^w.k ∧
    (2:ℝ)^S w.a w.k/3^w.k < c.factor u ^ w.k ∧
    3^w.k < 2^S w.a w.k ∧ 2^S w.a w.k < 4^w.k := by
  have hk := w.len
  have neq : c.x u < c.x v := by
    have a := b 0 (by omega)
    have t := b 1 hk
    have n : c.x 0 ≠ c.x 1 := fun e => Nat.zero_ne_one (c.inj _ _ (by omega) hk e)
    omega
  have p (i) : (1:ℝ) < c.x i := by exact_mod_cast c.large i
  have f (i) : 0 < c.factor i := by have := p i; unfold factor; positivity
  have rev (i j) (e : c.x i < c.x j) : c.factor j < c.factor i := by
    have := p i
    unfold factor
    gcongr
  have mono (i j) (e : c.x i ≤ c.x j) : log (c.factor j) ≤ log (c.factor i) := by
    apply log_le_log (f j)
    rcases e.eq_or_lt with h|h
    · simp [factor,h]
    · exact (rev _ _ h).le
  have strict := log_lt_log (f v) (rev _ _ neq)
  have left : c.factor v^w.k < (2:ℝ)^S w.a w.k/3^w.k := by
    rw [c.product,← log_lt_log_iff (pow_pos (f _) _) (prod_pos (fun i _ => f i)),
      log_pow,log_prod (fun i _ => (f i).ne')]
    simpa using (sum_lt_sum (s := range w.k) (f := fun _ => log (c.factor v))
      (g := fun i => log (c.factor i)) (fun i hi => mono _ _ (b i (mem_range.mp hi)).2)
      ⟨u,mem_range.mpr hu,strict⟩)
  have right : (2:ℝ)^S w.a w.k/3^w.k < c.factor u^w.k := by
    rw [c.product,← log_lt_log_iff (prod_pos (fun i _ => f i)) (pow_pos (f _) _),
      log_pow,log_prod (fun i _ => (f i).ne')]
    simpa using (sum_lt_sum (s := range w.k) (f := fun i => log (c.factor i))
      (g := fun _ => log (c.factor u)) (fun i hi => mono _ _ (b i (mem_range.mp hi)).1)
      ⟨v,mem_range.mpr hv,strict⟩)
  have d := (canonical c.loop 0).1
  unfold Word.d at d
  refine ⟨left,right,by omega,?_⟩
  rw [div_lt_iff₀ (by positivity),← mul_pow] at right
  have a : c.factor u * 3 ≤ 4 := by
    unfold factor
    have pu := p u
    field_simp
    linarith
  exact_mod_cast right.trans_le (pow_le_pow_left₀ (by have := f u; positivity) a w.k)
end Cycle
end Collatz
