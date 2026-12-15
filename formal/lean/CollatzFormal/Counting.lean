import CollatzFormal.Windows
import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.GCongr

open Real Finset
namespace Collatz
noncomputable section

/-- Average code length. No common bound on individual lengths is assumed. -/
theorem meanBound {k : ℕ} (hk : 0 < k) (s : Fin k → ℝ)
    (J L : ℝ) (hj : 0 < J)
    (mass : ∑ i, exp (-s i) ≤ J)
    (budget : ∑ i, s i ≤ k * L) :
    log ((k:ℝ)/J) ≤ L := by
  have h : (k:ℝ) ≤ exp L * J := by
    calc
      (k:ℝ) ≤ ∑ i, (L - s i + 1) := by
        rw [sum_add_distrib,sum_sub_distrib]
        simp only [sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]
        linarith
      _ ≤ ∑ i, exp (L - s i) := sum_le_sum fun i _ => add_one_le_exp _
      _ = exp L * ∑ i, exp (-s i) := by simp [sub_eq_add_neg, exp_add,mul_sum]
      _ ≤ exp L * J := mul_le_mul_of_nonneg_left mass (exp_pos _).le
  exact (log_le_iff_le_exp (by positivity)).mpr ((div_le_iff₀ hj).mpr h)

theorem T01_mean {k : ℕ} (hk : 0 < k) (m : Fin k → ℕ)
    (J L : ℝ) (hj : 0 < J)
    (mass : ∑ i, ((2:ℝ)^m i)⁻¹ ≤ J)
    (budget : ∑ i, (m i : ℝ) ≤ k * L) :
    log ((k:ℝ)/J) / log 2 ≤ L := by
  have hp := log_pos (by norm_num : (1:ℝ) < 2)
  apply (div_le_iff₀ hp).mpr
  apply meanBound hk (fun i => (m i : ℝ)*log 2) _ _ hj
  · simpa only [exp_neg, exp_nat_mul,exp_log (by norm_num : (0:ℝ) < 2)] using mass
  · rw [← sum_mul,← mul_assoc]
    exact mul_le_mul_of_nonneg_right budget hp.le

theorem twoChoices (u w : ℝ) (hw : w < 1) (n : ℤ)
    (lo : u - (1+w) ≤ n) (hi : (n : ℝ) ≤ u) :
    n = ⌊u⌋ ∨ (n = ⌊u⌋-1 ∧ u - ⌊u⌋ ≤ w) := by
  have a := Int.le_floor.mpr hi
  have b : ((⌊u⌋ : ℤ) : ℝ) ≤ u := Int.floor_le _
  have c : (⌊u⌋ : ℤ) < n+2 := by
    have d : ((⌊u⌋ : ℤ) : ℝ) < (n : ℝ)+2 := by linarith
    exact_mod_cast d
  by_cases e : n = ⌊u⌋
  · exact Or.inl e
  · have eq : n = ⌊u⌋ - 1 := by omega
    rw [eq,Int.cast_sub,Int.cast_one] at lo
    exact Or.inr ⟨eq,by linarith⟩

theorem prefixEnvelope (f b r J d u H E dmin : ℝ) (n : ℤ)
    (left : b ≤ f) (right : f < b+1/J) (du : 0 ≤ u) (hu : u ≤ H)
    (dl : dmin ≤ d) (dh : d ≤ dmin+E) (e : u = f+r-n+d) :
    b+r+1/J+dmin+E - (1+(H-1+1/J+E)) ≤ n ∧
    (n:ℝ) ≤ b+r+1/J+dmin+E := by constructor <;> linarith

end
end Collatz
