import CollatzFormal.Longer
open Real
noncomputable section
namespace Collatz

theorem cutoffScale : 336555*(J:ℝ) < cutoff := by
  have j := Jpos
  have a : 1 ≤ (2*exp 1)^kappa :=
    Real.one_le_rpow (by linarith [Real.add_one_le_exp 1]) (by linarith [show 4 < 1+kappa from bigK])
  have b := Real.rpow_le_rpow_of_exponent_le (show (1:ℝ) ≤ 4*J by linarith)
    (show (2:ℝ) ≤ K by linarith [bigK])
  rw [Real.rpow_two] at b
  have h : 128*(J:ℝ) ≤ (2*exp 1)^kappa*(4*(J:ℝ))^K := by
    have := mul_le_mul a b (sq_nonneg _) (by linarith)
    nlinarith
  have z : ((2*exp 1)^kappa*(4*(J:ℝ))^K)^2 ≤ cutoff :=
    le_trans (le_max_right ..) (le_max_right ..)
  nlinarith [pow_le_pow_left₀ (by positivity : (0:ℝ) ≤ 128*J) h 2]

theorem scaleBound : 336555*gap ≤ 1/(J:ℝ) := by
  have j : 0 < (J:ℝ) := by linarith [Jpos]
  have z : 0 < cutoff := by linarith [cutoffScale]
  have a : 336555/cutoff ≤ 1/(J:ℝ) := (div_le_div_iff₀ z j).mpr (by linarith [cutoffScale])
  rw [show (336555:ℝ)/cutoff = 336555*(1/cutoff) by ring] at a
  exact le_trans (mul_le_mul_of_nonneg_left (min_le_left ..) (by norm_num)) a

theorem strongerGap {w : Word} (c : Cycle w) (u m : ℕ)
    (b : ∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x m) :
    (2+336555*gap)*(c.x u:ℝ) < c.x m := by
  have p : (1:ℝ) < c.x u := by exact_mod_cast c.large u
  have z : (0:ℝ) < c.x u := by linarith
  have j : 0 < (J:ℝ) := by linarith [Jpos]
  have a : 1/(J:ℝ) < 1/4 := by rw [div_lt_iff₀ j]; linarith [Jpos]
  by_contra! h
  have r : (c.x m:ℝ) ≤ (2+1/(J:ℝ))*c.x u :=
    h.trans (mul_le_mul_of_nonneg_right (by linarith [scaleBound]) z.le)
  have tight : 4*c.x m < 9*c.x u + 5 := by
    have : 4*(c.x m:ℝ) < 9*c.x u + 5 := by nlinarith
    exact_mod_cast this
  by_cases sm : (c.x u:ℝ) < cutoff
  · have n : (19963:ℝ) ≤ c.x u := by exact_mod_cast (c.narrowMinimumClass u m b tight).2
    have j' : 1/(J:ℝ) < 1/64 := by rw [div_lt_iff₀ j]; linarith [Jpos]
    have inner : 243*c.x m+557 < 512*c.x u := by
      exact_mod_cast (show 243*(c.x m:ℝ)+557 < 512*c.x u by
        linarith only [r,n,mul_lt_mul_of_pos_right j' z])
    have g := (c.innerClass u m b inner).1
    have d : 2*c.x u+336555 ≤ c.x m := by have := c.J06 u m b; omega
    have dd : 2*(c.x u:ℝ)+336555 ≤ c.x m := by exact_mod_cast d
    have e : gap*c.x u < 1 := by
      apply lt_of_le_of_lt (mul_le_mul_of_nonneg_right (show gap ≤ 1/cutoff from min_le_left ..) z.le)
      rw [one_div,inv_mul_eq_div]
      exact (div_lt_one (by linarith)).mpr sm
    linarith
  have hh : 2+1/(J:ℝ) ≤ (2:ℝ)^(1+1/(J:ℝ)) := by
    rw [Real.rpow_add (by norm_num : (0:ℝ)<2),Real.rpow_one,
      Real.rpow_def_of_pos (by norm_num : (0:ℝ)<2)]
    nlinarith [Real.add_one_le_exp (log 2*(1/(J:ℝ))),Real.log_two_gt_d9,
      one_div_pos.mpr j]
  have eq := (height_test c u m (y := 1+1/(J:ℝ))).mp
    (r.trans (mul_le_mul_of_nonneg_right hh z.le))
  have hm : c.x m ≤ 3*c.x u := by
    exact_mod_cast (show (c.x m:ℝ) ≤ 3*c.x u by nlinarith)
  have hj : 2 ≤ J := by exact_mod_cast (show (2:ℝ) ≤ J by linarith [Jpos])
  have bb := le_of_not_gt sm
  obtain ⟨lo,hi⟩ := c.near u m b J hj (max_le_iff.mp (max_le_iff.mp bb).2).1 hm
    (by linarith [show (2:ℝ)/J = 2*(1/J) by ring])
  exact crush p lo hi eq bb

theorem firstReturnStrongerGap {n k : ℕ} (hk : 1 < k) (odd : Odd n)
    (ret : U^[k] n = n) (first : ∀ j, 0 < j → j < k → U^[j] n ≠ n) :
    ∃ u v : ℕ, (∀ i, U^[u] n ≤ U^[i] n ∧ U^[i] n ≤ U^[v] n) ∧
      (2+336555*gap)*(U^[u] n : ℝ) < U^[v] n := by
  obtain ⟨w,c,_,e⟩ := (firstReturn hk odd).mp ⟨ret,first⟩
  have orbit (i) : U^[i] n = c.x i := by
    induction i with
    | zero => exact e.symm
    | succ i ih =>
      rw [Function.iterate_succ_apply',ih]
      exact (uniqueStep (c.odd _) (c.step i)).2.symm
  obtain ⟨u,v,b⟩ := c.limits
  exact ⟨u,v,by simpa only [orbit] using b,by simpa only [orbit] using strongerGap c u v b⟩

end Collatz
