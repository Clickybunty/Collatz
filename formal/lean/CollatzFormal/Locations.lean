import CollatzFormal.Width

open Real
noncomputable section
namespace Collatz
def alpha := log 3/log 2
def excess (w : Word) := (S w.a w.k:ℝ)-w.k*alpha
def height {w : Word} (r : Loop w) (i : ℕ) := log (r.x i : ℝ)/log 2
def drift {w : Word} (r : Loop w) (i : ℕ) :=
  height r i + S w.a i - i*w.avg

theorem driftBounds {w : Word} (r : Loop w) :
    ∃ b : ℝ, ∀ i, b ≤ drift r i ∧ drift r i ≤ b+excess w := by
  have hk := w.len
  have kp : (0:ℝ) < w.k := by exact_mod_cast (show 0 < w.k by omega)
  have ss (n : ℕ) : S w.a (n+w.k) = S w.a n + S w.a w.k := by
    rw [S,Finset.sum_range_add]
    exact congrArg (S w.a n + ·) (w.rotS n)
  have per (n : ℕ) : drift r (n+w.k) = drift r n := by
    have e : (w.k:ℝ)*w.avg = S w.a w.k := by rw [Word.avg,mul_div_cancel₀ _ kp.ne']
    unfold drift height
    rw [r.per,ss]
    push_cast
    linarith
  let f (i : ℕ) := height r i + S w.a i - i*alpha
  have mono : Monotone f := by
    apply monotone_nat_of_le_succ
    intro i
    have hp (j) : (0:ℝ) < r.x j := by exact_mod_cast r.pos j
    have e : (2:ℝ)^w.a i*r.x (i+1) = 3*r.x i+1 := by exact_mod_cast r.step i
    have h := log_le_log (show (0:ℝ)<3*r.x i by have := hp i; positivity)
      (show (3:ℝ)*r.x i ≤ 2^w.a i*r.x (i+1) by linarith)
    rw [log_mul (by norm_num) (hp i).ne', log_mul (by positivity) (hp _).ne',log_pow] at h
    unfold f height alpha
    rw [show S w.a (i+1) = S w.a i + w.a i from Finset.sum_range_succ _ _]
    push_cast
    have := log_pos (by norm_num : (1:ℝ) < 2)
    field_simp
    linarith
  have tot : f w.k - f 0 = excess w := by
    have e := r.per 0
    rw [Nat.zero_add] at e
    unfold f height excess
    rw [e,show S w.a 0 = 0 by simp [S]]
    push_cast
    ring
  have ep : 0 ≤ excess w := by rw [← tot]; exact sub_nonneg.mpr (mono (Nat.zero_le _))
  have delta (i : ℕ) : drift r i = f i - (i:ℝ)*excess w/w.k := by
    unfold drift f excess Word.avg
    field_simp
    ring
  have comp (i j : ℕ) (h : i ≤ j) (l : j ≤ w.k) :
      drift r i ≤ drift r j + excess w ∧ drift r j ≤ drift r i + excess w := by
    have p : 0 ≤ ((j:ℝ)-i)*excess w/w.k := div_nonneg
      (mul_nonneg (sub_nonneg.mpr (by exact_mod_cast h)) ep) kp.le
    have q : ((j:ℝ)-i)*excess w/w.k ≤ excess w := by
      rw [div_le_iff₀ kp,mul_comm (excess w)]
      exact mul_le_mul_of_nonneg_right (le_trans (sub_le_self _ (by positivity)) (by exact_mod_cast l)) ep
    rw [sub_mul,sub_div] at p q
    rw [delta,delta]
    constructor <;> linarith [mono h,mono l,mono (Nat.zero_le i)]
  obtain ⟨i,hi,j,hj,b⟩ := extrema (drift r) w.len
  refine ⟨drift r i,?_⟩
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    by_cases hn : n < w.k
    · refine ⟨(b n hn).1,?_⟩
      rcases le_total i n with h|h
      · exact (comp i n h hn.le).2
      · exact (comp n i h hi.le).1
    · have h := per (n-w.k)
      rw [Nat.sub_add_cancel (by omega)] at h
      rw [h]
      exact ih _ (by omega)
end Collatz
