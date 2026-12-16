import CollatzFormal.Neutral
import CollatzFormal.Return
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

open Real Finset
noncomputable section
namespace Collatz.R30
open Collatz.R29
set_option maxHeartbeats 4000000
set_option maxRecDepth 8000

def down (N : ℕ) : ℕ → ℕ → Bool
  | 0, _ => false
  | j+1, x => if x < N then true else down N j (C x)

theorem descent : ∀ i : Fin 225, down (4*i.val+3) 200 (4*i.val+3) = true := by
  decide +kernel

variable {w : Word} (c : Cycle w) (u v : ℕ)

theorem min900 (mn : ∀ i, c.x u ≤ c.x i) : 900 ≤ c.x u := by
  have safe (j i s : ℕ) : down (c.x u) j (2^s*c.x i) = false := by
    induction j generalizing i s with
    | zero => rfl
    | succ j ih =>
      rw [down,ite_eq_right (not_lt.mpr ((mn i).trans (Nat.le_mul_of_pos_left _ (by positivity))))]
      cases s with
      | zero =>
        rw [pow_zero,one_mul,C,ite_eq_right (by have := Nat.odd_iff.mp (c.odd i); omega),← c.step]
        exact ih _ _
      | succ s =>
        rw [pow_succ',mul_assoc,C,ite_eq_left (by omega),Nat.mul_div_cancel_left _ (by decide : 0 < 2)]
        exact ih _ _
  have o := (c.minimum u mn).2.1
  by_contra! h
  have e := descent ⟨c.x u / 4,by omega⟩
  simp only [show 4*(c.x u / 4)+3 = c.x u by omega] at e
  have d := safe 200 u 0
  simp [e] at d

theorem farey {a k p q r s : ℕ} (det : r*q = p*s+1) (len : k < q+s)
    (lo : p*k < q*a) : r*k ≤ s*a := by
  by_contra! h
  have e : k = s*(q*a-p*k)+q*(r*k-s*a) := by
    have d := congrArg (fun z => z*k) det
    have f := Nat.sub_add_cancel lo.le
    have g := Nat.sub_add_cancel h.le
    linarith only [d, congrArg (s * ·) f,congrArg (q * ·) g]
  have x := Nat.le_mul_of_pos_right s (show 0 < q*a-p*k by omega)
  have y := Nat.le_mul_of_pos_right q (show 0 < r*k-s*a by omega)
  omega

theorem logs :
    (9881527843552324:ℝ)/6234549927241963 < alpha ∧
    alpha < (157337933342942527:ℝ)/99269183511505125 - 1/10^35 := by
  have a := abs_log_sub_add_sum_range_le (x := (13:ℝ)/256) (by norm_num) 32
  have b := abs_log_sub_add_sum_range_le (x := (7153:ℝ)/531441) (by norm_num) 24
  rw [show (1:ℝ)-13/256 = 3^5/2^8 by norm_num,log_div (by positivity) (by positivity),log_pow,log_pow] at a
  rw [show (1:ℝ)-7153/531441 = 2^19/3^12 by norm_num,log_div (by positivity) (by positivity),log_pow,log_pow] at b
  norm_num [Finset.sum_range_succ,abs_le] at a b
  unfold alpha
  have p := log_pos (by norm_num : (1:ℝ)<2)
  rw [lt_div_iff₀ p,div_lt_iff₀ p]
  constructor <;> linarith


theorem compare {k a p q r s : ℕ} {N : ℝ} (_pos : 0 < N)
    (diff : 0 < (a:ℝ)-k*alpha) (upper : (a:ℝ)-k*alpha < k/N)
    (det : r*q = p*s+1) (len : k < q+s) (lo : (p:ℝ)/q < alpha)
    (pq : 0 < q) (ps : 0 < s) {B : ℝ} (bp : 0 < B)
    (hi : alpha ≤ (r:ℝ)/s - 1/B) : N < B := by
  have kp : 0 < k := by by_contra! h; simp [show k = 0 by omega] at upper; exact (Nat.cast_nonneg a).not_gt upper
  have f : (p:ℝ)*k < q*a := by
    have d := (div_lt_iff₀ (by positivity : 0 < (q:ℝ))).mp lo
    linarith only [mul_lt_mul_of_pos_right d (by positivity : 0 < (k:ℝ)),
      mul_lt_mul_of_pos_left diff (by positivity : 0 < (q:ℝ))]
  have e : (r:ℝ)*k ≤ s*a := by exact_mod_cast farey det len (by exact_mod_cast f : p*k < q*a)
  have g : (k:ℝ)*(r/s : ℝ) ≤ a := by
    rw [← mul_div_assoc,div_le_iff₀ (by positivity : 0 < (s:ℝ))]
    linarith
  by_contra! h
  have j := div_le_div_of_nonneg_left (Nat.cast_nonneg (α := ℝ) k) bp h
  rw [div_eq_mul_one_div (k:ℝ) B] at j
  linarith only [j,g,upper,mul_le_mul_of_nonneg_left hi (Nat.cast_nonneg k)]

theorem kappaLimit : kappa ≤ 10^10 := by
  have d := Real.rpow_le_rpow_of_exponent_le (by norm_num : (1:ℝ) ≤ 2)
    (by norm_num : (4.5:ℝ) ≤ (5:ℕ))
  rw [Real.rpow_natCast] at d
  have a : Matveev.CReal 2 ≤ 2*10^9 := by
    unfold Matveev.CReal
    norm_num at d ⊢
    linarith
  unfold kappa
  have x := log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)
  have y := log_le_sub_one_of_pos (by norm_num : (0:ℝ)<3)
  have h : 0 < Matveev.CReal 2 := by unfold Matveev.CReal; positivity
  calc
    _ ≤ (2:ℝ)*10^9*1*2 := by gcongr <;> linarith
    _ ≤ _ := by norm_num


theorem powerLimit {D E N M l : ℕ} (d : 0 < D) (n : 0 < N) (len : 10 ≤ l)
    (hi : 4*N ≤ M) (small : 2*E ≤ 3*D)
    (p : (D*M)^(l+2)*N^2 ≤ (2*E*N)^(l+2)*M^2) : False := by
  have pm : 0 < M := by omega
  have powers (i : ℕ) (h : 10 ≤ i) : 3^(i+2) < (4:ℕ)^i := by
    induction i, h using Nat.le_induction with
    | base => decide
    | succ i _ ih =>
      rw [show i+1+2 = i+2+1 by omega,pow_succ,pow_succ 4]
      omega
  have a : (4*N)^l ≤ M^l := Nat.pow_le_pow_left hi _
  have f := Nat.mul_le_mul_right (N^2) (Nat.mul_le_mul_left (D^(l+2)*M^2) a)
  have g := Nat.mul_le_mul_right (M^2) (Nat.pow_le_pow_left (Nat.mul_le_mul_right N small) (l+2))
  have b := Nat.mul_lt_mul_of_pos_right (powers l len)
    (show 0 < D^(l+2)*N^(l+2)*M^2 by positivity)
  simp only [mul_pow,pow_add] at f g b p
  linarith only [f,g,b,p]

theorem tightScalar {D E N M k : ℕ} (d : 0 < D) (n : 900 ≤ N) (len : 41 ≤ k)
    (de : D < E) (big : 2*N+3 ≤ M)
    (wt : (3*N+1)*((E-D)*(M-2*N)) ≤ 2*E*M)
    (den : k*(M-2*N)*(3*N+1) ≤ 2*M*(3*M+k))
    (p : (D*M)^(k-2)*N^2 ≤ (2*E*N)^(k-2)*M^2) :
    4*M < 9*N+5 := by
  have a : M < 4*N := by
    by_contra! h
    have e : 2*E ≤ 3*D := by
      have l := Nat.mul_le_mul (show 12 ≤ 3*N+1 by omega)
        (Nat.mul_le_mul_left (E-D) (show M ≤ 2*(M-2*N) by omega))
      apply (Nat.mul_le_mul_right_iff (show 0 < M by omega)).mp
      linarith only [l,wt,congrArg (· * M) (Nat.sub_add_cancel de.le)]
    rw [show k-2 = k-4+2 by omega] at p
    exact powerLimit d (by omega) (by omega) h e p
  by_contra! b
  have h : 0 ≤ (4*(M:ℤ)-9*N)*(4*N-M) := mul_nonneg (by omega) (by omega)
  have g : 0 ≤ ((N:ℤ)-900)*N := mul_nonneg (by omega) (by omega)
  have c1 : (M:ℤ)-2*N = ((M-2*N:ℕ):ℤ) := by omega
  have j : 41*((M:ℤ)-2*N)*(3*N+1) > 2*M*(3*M+41) := by
    linarith only [h,g, show 0 < (N:ℤ) by omega,
      show 0 ≤ (4*(M:ℤ)-9*N)*(N-10) from mul_nonneg (by omega) (by omega),
      show 0 ≤ 4*(M:ℤ)-9*N by omega]
  rw [c1] at j
  have z : 41*(M-2*N)*(3*N+1) > 2*M*(3*M+41) := by exact_mod_cast j
  linarith only [Nat.mul_lt_mul_of_pos_left z (show 0 < k by omega),
    Nat.mul_le_mul_left 41 den, Nat.mul_le_mul_right (M*M) len]

theorem caps {D E N M k z : ℕ} (d : 0 < D) (n : 900 ≤ N) (_len : 41 ≤ k)
    (de : D < E) (big : 2*N+3 ≤ M)
    (wt : (3*N+1)*(M*((E-D)*(M-2*N))+z*(D*N)) ≤ 6*(E*M*M))
    (tight : 4*M < 9*N+5) (gap : 4779 ≤ M-2*N) :
    E ≤ 2*D ∧ z ≤ 10 := by
  have pm : 0 < M := by omega
  have cut : 100*E ≤ 101*D := by
    have a : 3*M ≤ 7*N := by omega
    have h : 0 ≤ (3*N+1)*(z*(D*N)) := Nat.zero_le _
    have f := Nat.mul_le_mul_left ((3*N+1)*M*(E-D)) gap
    have j := Nat.mul_le_mul_left (E*M) a
    apply (Nat.mul_le_mul_right_iff (show 0 < N*M by positivity)).mp
    linarith only [wt,h,f,j,congrArg (· * (N*M)) (Nat.sub_add_cancel de.le),
      Nat.zero_le (M*(E-D)),Nat.zero_le (N*M*D)]
  refine ⟨by omega,?_⟩
  by_contra! h
  have a : 100*M ≤ 226*N := by omega
  have f := Nat.mul_le_mul_left (3*N*(D*N)) h
  have j := Nat.mul_le_mul cut (Nat.mul_le_mul a a)
  linarith only [wt,f,j, Nat.zero_le ((3*N+1)*(M*((E-D)*(M-2*N)))),
    Nat.zero_le (z*(D*N)),show 0 < D*N*N by positivity]

theorem lengthCut {k N : ℕ} (p : 0 < k) (n : 0 < N)
    (l : k ≤ 12*(Nat.log 3 N+2))
    (h : log N < kappa*(1+log 2)+K*log k) : k < 10^16 := by
  have nk : (0:ℝ) < k := by exact_mod_cast p
  have a := log_le_log (by positivity : (0:ℝ)<3^Nat.log 3 N)
    (show (3:ℝ)^Nat.log 3 N ≤ N by exact_mod_cast Nat.pow_log_le_self 3 n.ne')
  rw [log_pow] at a
  have b := lowerLog (by norm_num : (2:ℝ) ≤ 3)
  have f := log_le_sub_one_of_pos (show (0:ℝ) < k/10^14 by positivity)
  rw [log_div nk.ne' (by norm_num),log_pow] at f
  have g := log_le_sub_one_of_pos (by norm_num : (0:ℝ) < 10)
  have x := log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)
  have y := lowerLog (by norm_num : (2:ℝ) ≤ 2)
  have j : 0 ≤ log k := log_nonneg (by exact_mod_cast p)
  unfold K at h
  have ll : (k:ℝ) ≤ 12*((Nat.log 3 N:ℝ)+2) := by exact_mod_cast l
  have lt : (k:ℝ) < 10^16 := by
    push_cast at f
    linarith only [ll,a,f,g,x,h,mul_le_mul_of_nonneg_right b (Nat.cast_nonneg (Nat.log 3 N)),
      mul_le_mul_of_nonneg_right kappaLimit (show 0 ≤ 1+log 2+log k by linarith)]
  exact_mod_cast lt

theorem cycleThree (bounds : ∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x v) :
    3 ≤ (hits w u v).card := by
  by_contra! bad
  obtain ⟨i,hi,j,hj,ne,ai,aj⟩ := R28.cycleTwo c u v bounds
  have sub : ({i,j}:Finset ℕ) ⊆ hits w u v := by
    intro i' e
    simp only [mem_insert,mem_singleton] at e
    rcases e with rfl|rfl <;> simp_all only [hits,mem_filter,mem_range,and_self]
  have two : (hits w u v).card = 2 := by
    have e := card_le_card sub
    simp [ne] at e
    omega
  have mn (i) := (bounds i).1
  have n := min900 c u mn
  have pn : 0 < c.x u := by omega
  have pk : 0 < w.k := by have := w.len; omega
  obtain ⟨lo,hi⟩ := logs
  obtain ⟨pos,upper,_⟩ := c.smallE u mn
  have pn' : (0:ℝ) < c.x u := by exact_mod_cast pn
  have len : 41 ≤ w.k := by
    by_contra! sm
    have h := compare pn' pos upper (p:=19) (q:=12) (r:=46) (s:=29) (B:=900)
      (by decide) (by omega) (by push_cast; linarith) (by decide) (by decide) (by norm_num)
      (by push_cast; linarith)
    exact (not_lt.mpr (by exact_mod_cast n)) h
  have de : 3^w.k < 2^S w.a w.k := by
    have := (canonical c.loop 0).1
    unfold Word.d at this
    omega
  have big := c.J06 u v bounds
  have wgt := weightL c u v bounds
  have dn := density c u v bounds
  have pr := cyclicProduct c u v bounds
  dsimp only at pr
  rw [two] at wgt dn pr
  unfold Word.d at wgt
  have tight : 4*c.x v < 9*c.x u+5 := by
    apply tightScalar (by positivity : 0 < 3^w.k) n len de big _ dn pr
    apply (Nat.mul_le_mul_right_iff (show 0 < c.x v by omega)).mp
    linarith only [wgt,Nat.zero_le ((3*c.x u+1)*((losses w u v).card*(3^(w.k-1)*c.x u)))]
  have gp : 4779 ≤ c.x v-2*c.x u := by have := c.narrowResidue u v bounds tight; omega
  have sc := (c.narrowMinimumClass u v bounds tight).2
  obtain ⟨dbl,z⟩ := caps (by positivity : 0 < 3^w.k) n len de big
    (z:=(losses w u v).card) (by
      have e : 3^w.k = 3*3^(w.k-1) := by
        conv_lhs => rw [show w.k = w.k-1+1 by omega,pow_succ']
      linarith only [wgt,congrArg (fun x => (3*c.x u+1)*(losses w u v).card*x*c.x u) e,
        Nat.zero_le ((3*c.x u+1)*(c.x v*((2^S w.a w.k-3^w.k)*(c.x v-2*c.x u))))]) tight gp
  have ex : excess w ≤ 1 := by
    have a := log_le_log (by positivity : (0:ℝ)<2^S w.a w.k)
      (show (2:ℝ)^S w.a w.k ≤ 2*3^w.k by exact_mod_cast dbl)
    rw [log_mul (by norm_num) (by positivity),log_pow,log_pow] at a
    unfold excess alpha
    have b := log_pos (by norm_num : (1:ℝ)<2)
    rw [← mul_div_assoc,sub_le_comm,le_div_iff₀ b]
    linarith
  have limit (b : ℕ) (large : c.x u < 3^b) : w.k ≤ 12*(b+1) := by
    have a := R29.lengthL c u v b bounds (by omega)
    exact a.trans (Nat.mul_le_mul_right _ (by omega))
  have small := lengthCut pk pn (limit (Nat.log 3 (c.x u)+1) (Nat.lt_pow_succ_log_self (by decide) _))
    (lengthBound c u mn ex)
  have cut := compare pn' pos upper (p:=9881527843552324) (q:=6234549927241963)
    (r:=157337933342942527) (s:=99269183511505125) (B:=10^35)
    (by decide) (by omega) (by exact_mod_cast lo) (by decide) (by decide) (by norm_num)
    (by push_cast; exact hi.le)
  have l := limit 74 (by have a : c.x u < 10^35 := by exact_mod_cast cut
                         omega)
  have cut' := compare pn' pos upper (p:=1054) (q:=665) (r:=1539) (s:=971) (B:=10^6)
    (by decide) (by omega) (by push_cast; linarith) (by decide) (by decide) (by norm_num)
    (by push_cast; linarith)
  have l' := limit 13 (by have a : c.x u < 10^6 := by exact_mod_cast cut'
                          omega)
  have fin := compare pn' pos upper (p:=84) (q:=53) (r:=233) (s:=147) (B:=19963)
    (by decide) (by omega) (by push_cast; linarith) (by decide) (by decide) (by norm_num)
    (by push_cast; linarith)
  exact (not_lt.mpr (by exact_mod_cast sc)) fin

end Collatz.R30