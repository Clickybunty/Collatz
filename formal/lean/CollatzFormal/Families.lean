import CollatzFormal.RelativeGap
import Mathlib.Data.EReal.Basic

open Real Filter
noncomputable section
namespace Collatz
structure Sample where
  w : Word
  c : Cycle w
  u : ℕ
  v : ℕ
  bounds : ∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x v

namespace Sample
def N (z : Sample) := z.c.x z.u
def M (z : Sample) := z.c.x z.v
def ratio (z : Sample) := (z.M:ℝ)/z.N

theorem np (z : Sample) : (1:ℝ) < z.N := by exact_mod_cast z.c.large z.u

theorem minGrows (z : ℕ → Sample)
    (h : Tendsto (fun n => (z n).w.k) atTop atTop) :
    Tendsto (fun n => (z n).N) atTop atTop := by
  apply tendsto_atTop.mpr
  intro b
  induction b with
  | zero => exact Eventually.of_forall (fun _ => Nat.zero_le _)
  | succ b ih =>
    by_cases ex : ∃ n, (z n).N = b
    · obtain ⟨m,hm⟩ := ex
      filter_upwards [ih,h.eventually (eventually_gt_atTop (z m).w.k)] with n ge gt
      by_contra! hle
      change b ≤ (z n).N at ge
      change (z n).N < b+1 at hle
      have e : (z n).c.x (z n).u = (z m).c.x (z m).u :=
        show (z n).N = (z m).N by omega
      have sync (i : ℕ) :
          (z n).c.x ((z n).u+i) = (z m).c.x ((z m).u+i) := by
        induction i with
        | zero => exact e
        | succ i ih =>
          have det (y : Sample) (j : ℕ) :=
            (uniqueStep (y.c.odd (j+1)) (y.c.step j)).2
          rw [← Nat.add_assoc,← Nat.add_assoc (z m).u,det,det (z m),ih]
      have ret := sync (z m).w.k
      rw [(z m).c.per,← e] at ret
      have back (i : ℕ) : (z n).c.x (i+(z m).w.k) = (z n).c.x i →
          (z n).c.x (i+1+(z m).w.k) = (z n).c.x (i+1) := by
        intro a
        have det (j : ℕ) := (uniqueStep ((z n).c.odd (j+1)) ((z n).c.step j)).2
        rw [Nat.add_right_comm,det,det i,a]
      let y := z n
      have push (a : ℕ) : y.c.x (y.u+a+(z m).w.k) = y.c.x (y.u+a) := by
        induction a with
        | zero => exact ret
        | succ a ih => exact back _ ih
      have wrap (i j : ℕ) : y.c.x (y.w.k*j+i) = y.c.x i := by
        induction j with
        | zero => simp
        | succ j ih => rw [Nat.mul_succ,Nat.add_right_comm,y.c.per,ih]
      have l := y.w.len
      have le : y.u ≤ y.w.k*y.u := by nlinarith
      have same := push (y.w.k*y.u-y.u)
      rw [Nat.add_sub_of_le le,wrap,show y.c.x (y.w.k*y.u) = y.c.x 0 by simpa using wrap 0 y.u] at same
      have := y.c.inj _ 0 gt (by omega) same
      have := (z m).w.len
      omega
    · filter_upwards [ih] with n ge
      exact Nat.lt_of_le_of_ne ge (fun e => ex ⟨n,e.symm⟩)
end Sample

def target := 2*(3:ℝ)^(1/K)
theorem target_gt : 2 < target := by
  have p : 0 < K := by linarith [bigK]
  have h := Real.rpow_lt_rpow_of_exponent_lt (by norm_num : (1:ℝ)<3)
    (show (0:ℝ)<1/K by positivity)
  rw [Real.rpow_zero] at h
  unfold target
  linarith
theorem eventual_bound (z : ℕ → Sample)
    (growth : Tendsto (fun n => (z n).N) atTop atTop)
    (y : ℝ) (hy : y < target) : ∀ᶠ n in atTop, y < (z n).ratio := by
  have pos := log_pos (by norm_num : (1:ℝ)<3)
  have p := log_pos (by norm_num : (1:ℝ)<2)
  have pk : 0 < K := by linarith [bigK]
  by_cases sm : y ≤ 2
  · apply Eventually.of_forall
    intro n
    let s := z n
    have e : 2*(s.N:ℝ)+3 ≤ s.M := by exact_mod_cast s.c.J06 s.u s.v s.bounds
    have pn := s.np
    apply lt_of_le_of_lt sm
    change 2 < (s.M:ℝ)/s.N
    rw [lt_div_iff₀ (by linarith : (0:ℝ)<s.N)]
    linarith
  have py : 0 < y := by linarith
  have gapL : 0 < log 3-K*(log y-log 2) := by
    have e := log_lt_log py hy
    rw [target,log_mul (by norm_num) (by positivity),log_rpow (by norm_num)] at e
    have g : log y-log 2 < log 3/K := by linarith [show 1/K*log 3 = log 3/K by ring]
    rw [lt_div_iff₀ pk] at g
    linarith
  obtain ⟨j,hj⟩ := exists_nat_gt (max 2 (4*K*log 2/(log 3-K*(log y-log 2))))
  obtain ⟨pj,e⟩ := max_lt_iff.mp hj
  have jp : 0 < (j:ℝ) := by linarith
  rw [div_lt_iff₀ gapL] at e
  let a := K*(log y-log 2+4/j*log 2)
  have pa : a < log 3 := by unfold a; field_simp; linarith
  have ly : log 3 < 2*log 2 := by
    have x := log_lt_log (by norm_num) (by norm_num : (3:ℝ)<2^2)
    rw [log_pow] at x
    norm_num at x
    exact x
  have sy := log_lt_log (by norm_num : (0:ℝ)<2) (lt_of_not_ge sm)
  have p4 : 0 < 4/(j:ℝ)*log 2 := by positivity
  have sh : log y-log 2+4/j*log 2 < log 2/2 := by
    unfold a at pa
    nlinarith [mul_lt_mul_of_pos_right bigK (show 0 < log y-log 2+4/j*log 2 by linarith)]
  have y3 : y < 3 := by
    apply (log_lt_log_iff py (by norm_num)).mp
    have t := log_lt_log (by norm_num) (by norm_num : (2:ℝ)^3<3^2)
    rw [log_pow,log_pow] at t
    norm_num at t
    linarith
  have pp := sub_pos.mpr pa
  let L := kappa*(1+log 2)+K*log j+2*a
  have t : Tendsto (fun n => ((z n).N:ℝ)) atTop atTop :=
    tendsto_natCast_atTop_atTop.comp growth
  filter_upwards [t.eventually (eventually_ge_atTop (cut j)),
    (tendsto_log_atTop.comp t).eventually (eventually_gt_atTop (L*log 3/(log 3-a)))] with n large high
  let s := z n
  change L*log 3/(log 3-a) < log s.N at high
  rw [div_lt_iff₀ pp] at high
  by_contra! h
  have pn := s.np
  have nn : (0:ℝ)<s.N := by linarith
  have h2 : (s.M:ℝ)/s.N ≤ y := h
  have hm : s.M ≤ 3*s.N := by
    exact_mod_cast (div_le_iff₀ nn).mp (h2.trans y3.le)
  let H := widthLog s.c.loop s.u s.v
  have he : H*log 2 ≤ log y := by
    have mp : (0:ℝ)<s.M := by exact_mod_cast (show 0 < s.M by have := s.c.large s.v; exact Nat.zero_lt_of_lt this)
    have l := log_le_log (div_pos mp nn) h2
    rw [log_div mp.ne' nn.ne'] at l
    rw [show H = _ from s.c.H_eq s.u s.v,div_mul_cancel₀ _ p.ne']
    exact l
  have narrow : H+2/j < 2 := by
    apply lt_of_mul_lt_mul_right _ p.le
    linarith [show (4:ℝ)/j = 2*(2/j) by ring, show 0 < 2/(j:ℝ)*log 2 by positivity,
      show 4/(j:ℝ)*log 2 = 2*(2/j*log 2) by ring]
  obtain ⟨lo,up⟩ := s.c.near _ _ s.bounds j (by exact_mod_cast (show (2:ℝ) ≤ j by linarith)) large hm narrow
  have co : K*((H-1+4/j)*log 2) ≤ a := by
    unfold a
    apply mul_le_mul_of_nonneg_left _ pk.le
    linarith
  have b : log s.N < L + log s.N/log 3*a := by
    have tr := mul_le_mul_of_nonneg_left co (show 0 ≤ 2+log s.N/log 3 by
      have := log_pos pn
      positivity)
    change log s.N < _ at lo
    change log s.w.k ≤ log j+(2+log s.N/log 3)*(H-1+4/j)*log 2 at up
    unfold L
    linarith [mul_le_mul_of_nonneg_left up pk.le]
  have aa := mul_lt_mul_of_pos_right b pos
  linarith [show log s.N/log 3*a*log 3 = log s.N*a by field_simp]

theorem T02 (z : ℕ → Sample)
    (h : Tendsto (fun n => (z n).N) atTop atTop ∨ Tendsto (fun n => (z n).w.k) atTop atTop) :
    2 < target ∧ (target : EReal) ≤ liminf (fun n => ((z n).ratio : EReal)) atTop := by
  refine ⟨target_gt,?_⟩
  apply (le_liminf_iff).mpr
  intro y hy
  induction y using EReal.rec with
  | bot => exact Eventually.of_forall (fun _ => EReal.bot_lt_coe _)
  | top => exact False.elim (not_top_lt hy)
  | coe y =>
    filter_upwards [eventual_bound z (h.elim id (Sample.minGrows z)) y
      (EReal.coe_lt_coe_iff.mp hy)] with n hn
    exact EReal.coe_lt_coe_iff.mpr hn
end Collatz
