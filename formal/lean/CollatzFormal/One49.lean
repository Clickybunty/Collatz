import CollatzFormal.Words
namespace Collatz.R49
theorem scaleGap (a x y : ℕ → ℕ) (k t : ℕ)
    (u : ∀ i < k, 2^a i*x (i+1) = 3*x i+1)
    (v : ∀ i < k, 2^a i*y (i+1) = 3*y i+1)
    (s : y 0 = t*x 0) :
    2^S a k*y k + t*B a k = t*(2^S a k*x k)+B a k := by
  rw [openPath a x k u,openPath a y k v,s]
  ring

theorem scaleRigid (a x y : ℕ → ℕ) (k t : ℕ)
    (u : ∀ i < k+1, 2^a i*x (i+1) = 3*x i+1)
    (v : ∀ i < k+1, 2^a i*y (i+1) = 3*y i+1)
    (s : y 0 = t*x 0) (e : y (k+1) = t*x (k+1)) : t = 1 := by
  have h := scaleGap a x y _ _ u v s
  rw [e] at h
  have p : 0 < B a (k+1) := by rw [B]; positivity
  exact mul_right_cancel₀ p.ne' (show t*B a (k+1) = 1*B a (k+1) by nlinarith only [h])

theorem tangent (Q g u r τ L b P k : ℚ)
    (hb : 1 ≤ b) (t : 0 ≤ τ) (m : τ ≤ 10/21)
    (load : k ≤ P+u+b*g) (hg : g ≤ u)
    (price : τ*g+(u-g)/4+(10/21-τ)*r-L ≤ Q) :
    τ*((k-P)/(b+1))+(10/21-τ)*r-L ≤ Q := by
  have p : 0 < b+1 := by linarith
  rw [← mul_div_assoc,div_add' _ _ _ p.ne', div_sub' p.ne', div_le_iff₀ p]
  nlinarith only [mul_le_mul_of_nonneg_left load t,
    mul_le_mul_of_nonneg_right price p.le,
    mul_nonneg (sub_nonneg.mpr hg) (show 0 ≤ (b+1)/4-τ by linarith)]

end Collatz.R49
