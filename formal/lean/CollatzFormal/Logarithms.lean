import Matveev.Statement
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FieldSimp
open Real NumberField Height
noncomputable section
namespace Collatz
def kappa := Matveev.CReal 2 * log 2 * log 3
def K := 1+kappa

theorem lowerLog {x : ℝ} (h : 2 ≤ x) : 1/2 ≤ log x := by
  have hh := log_le_sub_one_of_pos (by norm_num : (0:ℝ) < (2:ℝ)⁻¹)
  rw [log_inv] at hh
  linarith [log_le_log (by norm_num) h]

theorem matveev23 (A k : ℕ) (upper : A ≤ 2*k) (diff : 3^k < 2^A) :
    -(kappa*(1+log (2*k))) < log ((2:ℝ)^A/3^k-1) := by
  let σ : ℚ →+* ℝ := Rat.castHom ℝ
  let a : Fin 2 → ℚ := ![2,3]
  let b : Fin 2 → ℤ := ![(A:ℤ),-(k:ℤ)]
  let H : Fin 2 → ℝ := ![log 2,log 3]
  have pos (i) : 0 < σ (a i) := by fin_cases i <;> norm_num [σ,a]
  have heights (i) : logHeight₁ (a i) ≤ H i ∧ |log (σ (a i))| ≤ H i ∧ 0.16 ≤ H i := by
    have th (m : ℕ) [NeZero m] (h : (2:ℝ) ≤ m) :
        logHeight₁ (m:ℚ) ≤ log m ∧ |log (σ (m:ℚ))| ≤ log m ∧ 0.16 ≤ log m := by
      have hp := lowerLog h
      rw [Rat.logHeight₁_natCast,map_natCast,abs_of_pos (by linarith : 0 < log m)]
      exact ⟨le_rfl,le_rfl,by linarith⟩
    fin_cases i
    · simpa [a,H] using th 2 (by norm_num)
    · simpa [a,H] using th 3 (by norm_num)
  have size (i) : (|b i|:ℝ) ≤ 2*k := by
    have e : (A:ℝ) ≤ 2*k := by exact_mod_cast upper
    fin_cases i <;> norm_num [b] <;> linarith
  have prod : ∏ i, a i ^ b i = (2:ℚ)^A/3^k := by
    simp [Fin.prod_univ_two,a,b,zpow_neg,div_eq_mul_inv]
  have ne : ∏ i, a i ^ b i ≠ 1 := by
    rw [prod]
    apply ne_of_gt
    rw [lt_div_iff₀ (by positivity),one_mul]
    exact_mod_cast diff
  have e := Matveev.matveev_real σ (by decide : 0 < 2) a pos b H heights (2*k) size ne
  have hp : (0:ℝ) < 2^A/3^k-1 := by
    rw [sub_pos,lt_div_iff₀ (by positivity),one_mul]
    exact_mod_cast diff
  rw [prod] at e
  simp only [Module.finrank_self,Nat.cast_one,one_pow,mul_one,log_one,add_zero,
    Fin.prod_univ_two,H,Matrix.cons_val_zero,Matrix.cons_val_one,map_div₀,map_pow,
    map_ofNat,abs_of_pos hp] at e
  unfold kappa
  linarith
end Collatz
