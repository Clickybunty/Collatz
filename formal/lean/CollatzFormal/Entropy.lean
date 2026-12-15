import CollatzFormal.Counting

open Real Finset
noncomputable section
namespace Collatz
theorem codeMass {k l b : ℕ} (f : Fin k → Fin l → Fin b) (inj : Function.Injective f)
    (t : ℝ) (p : 0 < t) (u : t < 1) :
    (∑ i, ∏ j, (1-t)*t^(f i j).val) ≤ 1 := by
  let g (x : Fin l → Fin b) := ∏ j, (1-t)*t^(x j).val
  have pos : 0 < 1-t := by linarith
  have one : (∑ j : Fin b, (1-t)*t^j.val) ≤ 1 := by
    rw [← mul_sum,Fin.sum_univ_eq_sum_range (fun i => t^i)]
    nlinarith [geom_sum_mul t b,show 0 ≤ t^b by positivity]
  calc
    _ = ∑ x ∈ univ.image f, g x := (sum_image inj.injOn).symm
    _ ≤ ∑ x, g x := sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun x _ _ =>
      prod_nonneg (fun _ _ => by positivity))
    _ = (∑ j : Fin b, (1-t)*t^j.val)^l := by
      simpa only [g,prod_const,card_univ,Fintype.card_fin] using
        (Fintype.prod_sum (κ := fun _ : Fin l => Fin b) (fun _ j => (1-t)*t^j.val)).symm
    _ ≤ 1 := pow_le_one₀ (sum_nonneg (fun _ _ => by positivity)) one

def logF (r : ℝ) := r*log r-(r-1)*log (r-1)

theorem codeBound {k l b : ℕ} (hk : 0 < k)
    (f : Fin k → Fin l → Fin b) (inj : Function.Injective f)
    (r : ℝ) (hr : 1 < r)
    (balance : ∀ j, ∑ i, ((f i j).val : ℝ) = k*(r-1)) :
    log k ≤ l*logF r := by
  let t := (r-1)/r
  have pr : 0 < r := by linarith
  have p : 0 < t := by unfold t; exact div_pos (by linarith) pr
  have u : t < 1 := by unfold t; rw [div_lt_iff₀ pr]; linarith
  let a (i : Fin k) (j : Fin l) := (1-t)*t^(f i j).val
  have pa (i j) : 0 < a i j := mul_pos (by linarith) (by positivity)
  have hc : log k / 1 ≤ l*logF r := by
    rw [div_one,← div_one (k:ℝ)]
    apply meanBound hk (fun i => -(∑ j, log (a i j))) _ _ (by norm_num)
    · simp only [neg_neg,Real.exp_sum]
      have he (i j) := Real.exp_log (pa i j)
      simp only [he]
      exact codeMass f inj t p u
    · simp only [sum_neg_distrib]
      rw [sum_comm]
      have h (j : Fin l) : ∑ i, log (a i j) = -(k:ℝ)*logF r := by
        have eq : 1-t = 1/r := by unfold t; field_simp; ring
        have hm (i : Fin k) : log (a i j) = log (1-t)+log (t^(f i j).val) := log_mul (by linarith) (by positivity)
        simp only [hm,
          log_pow,sum_add_distrib,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul,← sum_mul,balance]
        rw [eq,log_div one_ne_zero pr.ne',log_one,show log t = log (r-1)-log r from
          log_div (by linarith) pr.ne']
        unfold logF
        ring
      simp only [h,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]
      exact le_of_eq (by ring)
  simpa using hc

namespace Word
variable (w : Word)
def avg := (S w.a w.k : ℝ) / w.k

theorem avg_gt (hd : 0 < w.d) : 1 < w.avg := by
  have hk := w.len
  have h : w.k < S w.a w.k := by
    by_contra! h
    have e := Nat.pow_le_pow_right (by decide : 0 < 2) h
    have b := Nat.pow_le_pow_left (by decide : 2 ≤ 3) w.k
    unfold d at hd
    omega
  unfold avg
  rw [lt_div_iff₀ (by exact_mod_cast (show 0 < w.k by omega)),one_mul]
  exact_mod_cast h

theorem entropy (hd : 0 < w.d) (pr : Primitive w) (lo hi : ℕ)
    (bounds : ∀ n, lo ≤ w.z n ∧ w.z n ≤ hi) :
    log w.k ≤ ((Nat.log 3 ((hi-lo)/2)+1 : ℕ) : ℝ)*logF w.avg := by
  let l := Nat.log 3 ((hi-lo)/2)+1
  have hk := w.len
  have ha (i : ℕ) : w.a i ≤ S w.a w.k := by
    rw [← w.rotS i]
    exact le_trans (show w.a i ≤ w.rot i 0 by simp [rot])
      (single_le_sum (f := w.rot i) (fun _ _ => Nat.zero_le _) (mem_range.mpr (by omega)))
  let f (i : Fin w.k) (j : Fin l) : Fin (S w.a w.k) :=
    ⟨w.a (i.val+j.val)-1,by have := ha (i.val+j.val); have := w.pos (i.val+j.val); omega⟩
  apply codeBound (show 0 < w.k by omega) f _ w.avg (w.avg_gt hd)
  · intro j
    have hs : ∑ i : Fin w.k, w.a (i.val+j.val) = S w.a w.k := by
      rw [Fin.sum_univ_eq_sum_range (fun i => w.a (i+j.val)),← w.rotS j.val]
      simp [S,rot,Nat.add_comm]
    have he (i : Fin w.k) : ((f i j).val : ℝ) = w.a (i.val+j.val) - (1:ℝ) := by
      simp [f,Nat.cast_sub (w.pos _)]
    simp only [he,sum_sub_distrib,← Nat.cast_sum,hs,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]
    unfold avg
    have h : (w.k : ℝ) ≠ 0 := by exact_mod_cast (show w.k ≠ 0 by omega)
    field_simp
  · intro i j e
    apply Fin.ext
    apply w.windows hd pr lo hi bounds _ _ i.isLt j.isLt
    intro n hn
    have eq := congrArg Fin.val (congrFun e ⟨n,hn⟩)
    simp only [f] at eq
    have := w.pos (i.val+n)
    have := w.pos (j.val+n)
    omega
end Word
end Collatz
