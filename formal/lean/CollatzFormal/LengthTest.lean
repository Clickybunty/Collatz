import CollatzFormal.Longer

open Real
noncomputable section
namespace Collatz.Cycle
variable {w : Word} (c : Cycle w)

/-- Exact slack in the logarithmic width estimate. -/
private theorem slack {H : ℝ} (p : H*log 2 ≤ log (1153/512)) :
    9*((H-1+4/4096)*log 2) < 299/300*log 3 := by
  have a := log_lt_log (by norm_num : (0:ℝ) < (1153/512)^9)
    (by norm_num : (1153/512:ℝ)^9 < 2^9*3*(59/60))
  rw [log_pow,log_mul (by norm_num) (by norm_num),log_mul (by norm_num) (by norm_num),log_pow] at a
  push_cast at a
  linarith [log_le_sub_one_of_pos (by norm_num : (0:ℝ)<59/60),
    log_le_sub_one_of_pos (by norm_num : (0:ℝ)<3),
    log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)]

theorem narrowLength (u m : ℕ) (b : ∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x m)
    (tight : 4*c.x m < 9*c.x u+5) (large : cut 4096 ≤ c.x u) :
    9*log w.k < 9*log 4096 + 2*log 3 + 299/300*log (c.x u) := by
  have p := log_pos (by norm_num : (1:ℝ)<2)
  have q := log_pos (by norm_num : (1:ℝ)<3)
  have n : (19963:ℝ) ≤ c.x u := by exact_mod_cast (c.narrowMinimumClass u m b tight).2
  have t : 4*(c.x m:ℝ) < 9*c.x u+5 := by exact_mod_cast tight
  have l : (0:ℝ)<c.x u := by linarith
  have r : (0:ℝ)<c.x m := by exact_mod_cast Nat.zero_lt_of_lt (c.large m)
  let H := widthLog c.loop u m
  have f : H*log 2 ≤ log (1153/512) := by
    have e := log_le_log (div_pos r l)
      ((div_le_iff₀ l).mpr (show (c.x m:ℝ) ≤ 1153/512*c.x u by linarith))
    rw [log_div r.ne' l.ne'] at e
    unfold H
    rw [c.H_eq,div_mul_cancel₀ _ p.ne']
    exact e
  have a := slack f
  have hi : H+2/4096 < 2 := by
    apply lt_of_mul_lt_mul_right _ p.le
    have d := log_lt_log (by norm_num : (0:ℝ)<3) (by norm_num : (3:ℝ)<2^2)
    rw [log_pow] at d
    push_cast at d
    linarith
  have hm : c.x m ≤ 3*c.x u := by exact_mod_cast (show (c.x m:ℝ) ≤ 3*c.x u by linarith)
  have up := (c.near u m b 4096 (by norm_num) large hm (by push_cast; exact hi)).2
  push_cast at up
  change log w.k ≤ log 4096+(2+log (c.x u)/log 3)*(H-1+4/4096)*log 2 at up
  have pos := log_pos (show (1:ℝ)<c.x u by linarith)
  have d := mul_lt_mul_of_pos_left a (by positivity : 0 < 2+log (c.x u)/log 3)
  linarith only [up,d,q,show log (c.x u)/log 3*log 3 = log (c.x u) by field_simp]

/-- A finite obstruction. No external irrationality measure is an axiom. -/
theorem narrowResonance (u m : ℕ) (b : ∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x m)
    (tight : 4*c.x m < 9*c.x u+5) (large : cut 4096 ≤ c.x u)
    (high : 36000 ≤ log (c.x u)) : (2*(w.k:ℝ))^8 * excess w < 1 := by
  have up := c.narrowLength u m b tight large
  have k : (0:ℝ)<w.k := by exact_mod_cast Nat.zero_lt_of_lt w.len
  have n : (0:ℝ)<c.x u := by exact_mod_cast Nat.zero_lt_of_lt (c.large u)
  have e := (c.smallE u (fun i => (b i).1)).2.1
  apply lt_trans (mul_lt_mul_of_pos_left e (by positivity : (0:ℝ)<(2*w.k)^8))
  rw [← log_lt_log_iff (by positivity) (by norm_num),log_one,
    log_mul (by positivity) (by positivity),log_pow,log_mul (by norm_num) k.ne',
    log_div k.ne' n.ne']
  rw [show (4096:ℝ) = 2^12 by norm_num,log_pow] at up
  push_cast at up ⊢
  linarith [log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2),
    log_le_sub_one_of_pos (by norm_num : (0:ℝ)<3)]

/-- Exact slack in the logarithmic width estimate. -/
private theorem innerSlack {H : ℝ} (p : H*log 2 ≤ log (512/243)) :
    15*((H-1+4/512)*log 2) < 49/50*log 3 := by
  have a := log_lt_log (by norm_num : (0:ℝ) < (512/243)^15)
    (by norm_num : (512/243:ℝ)^15 < 2^15*3*(5/6))
  rw [log_pow,log_mul (by norm_num) (by norm_num),log_mul (by norm_num) (by norm_num),log_pow] at a
  push_cast at a
  linarith [log_le_sub_one_of_pos (by norm_num : (0:ℝ)<5/6),
    log_le_sub_one_of_pos (by norm_num : (0:ℝ)<3),
    log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)]

theorem innerLength (u m : ℕ) (b : ∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x m)
    (inner : 243*c.x m+557 < 512*c.x u) (large : cut 512 ≤ c.x u) :
    15*log w.k < 15*log 512 + 2*log 3 + 49/50*log (c.x u) := by
  have p := log_pos (by norm_num : (1:ℝ)<2)
  have q := log_pos (by norm_num : (1:ℝ)<3)
  have n : (3145517:ℝ) ≤ c.x u := by exact_mod_cast (c.innerClass u m b inner).2
  have t : 243*(c.x m:ℝ)+557 < 512*c.x u := by exact_mod_cast inner
  have l : (0:ℝ)<c.x u := by linarith
  have r : (0:ℝ)<c.x m := by exact_mod_cast Nat.zero_lt_of_lt (c.large m)
  let H := widthLog c.loop u m
  have f : H*log 2 ≤ log (512/243) := by
    have e := log_le_log (div_pos r l)
      ((div_le_iff₀ l).mpr (show (c.x m:ℝ) ≤ 512/243*c.x u by linarith))
    rw [log_div r.ne' l.ne'] at e
    unfold H
    rw [c.H_eq,div_mul_cancel₀ _ p.ne']
    exact e
  have a := innerSlack f
  have hi : H+2/512 < 2 := by
    apply lt_of_mul_lt_mul_right _ p.le
    have d := log_lt_log (by norm_num : (0:ℝ)<3) (by norm_num : (3:ℝ)<2^2)
    rw [log_pow] at d
    push_cast at d
    linarith
  have hm : c.x m ≤ 3*c.x u := by exact_mod_cast (show (c.x m:ℝ) ≤ 3*c.x u by linarith)
  have up := (c.near u m b 512 (by norm_num) large hm (by push_cast; exact hi)).2
  push_cast at up
  change log w.k ≤ log 512+(2+log (c.x u)/log 3)*(H-1+4/512)*log 2 at up
  have pos := log_pos (show (1:ℝ)<c.x u by linarith)
  have d := mul_lt_mul_of_pos_left a (by positivity : 0 < 2+log (c.x u)/log 3)
  linarith only [up,d,q,show log (c.x u)/log 3*log 3 = log (c.x u) by field_simp]

/-- A finite obstruction. No external irrationality measure is an axiom. -/
theorem innerResonance (u m : ℕ) (b : ∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x m)
    (inner : 243*c.x m+557 < 512*c.x u) (large : cut 512 ≤ c.x u)
    (high : 8000 ≤ log (c.x u)) : (2*(w.k:ℝ))^14 * excess w < 1 := by
  have up := c.innerLength u m b inner large
  have k : (0:ℝ)<w.k := by exact_mod_cast Nat.zero_lt_of_lt w.len
  have n : (0:ℝ)<c.x u := by exact_mod_cast Nat.zero_lt_of_lt (c.large u)
  have e := (c.smallE u (fun i => (b i).1)).2.1
  apply lt_trans (mul_lt_mul_of_pos_left e (by positivity : (0:ℝ)<(2*w.k)^14))
  rw [← log_lt_log_iff (by positivity) (by norm_num),log_one,
    log_mul (by positivity) (by positivity),log_pow,log_mul (by norm_num) k.ne',
    log_div k.ne' n.ne']
  rw [show (512:ℝ) = 2^9 by norm_num,log_pow] at up
  push_cast at up ⊢
  linarith [log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2),
    log_le_sub_one_of_pos (by norm_num : (0:ℝ)<3)]
end Collatz.Cycle
