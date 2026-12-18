import CollatzFormal.Three
namespace Collatz.R39
open Real R30
set_option maxHeartbeats 4000000
set_option maxRecDepth 8000

theorem binaryCut {k N : ℕ} (p : 0 < k) (n : 0 < N)
    (l : k ≤ 10*(Nat.log 2 N+2))
    (h : log N < kappa*(1+log 2)+K*log k) : k < 10^16 := by
  have nk : (0:ℝ) < k := by exact_mod_cast p
  have a := log_le_log (by positivity : (0:ℝ)<2^Nat.log 2 N)
    (show (2:ℝ)^Nat.log 2 N ≤ N by exact_mod_cast Nat.pow_log_le_self 2 n.ne')
  rw [log_pow] at a
  have b := lowerLog (by norm_num : (2:ℝ) ≤ 2)
  have f := log_le_sub_one_of_pos (show (0:ℝ) < k/10^14 by positivity)
  rw [log_div nk.ne' (by norm_num),log_pow] at f
  have g := log_le_sub_one_of_pos (by norm_num : (0:ℝ) < 10)
  have x := log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)
  have y := lowerLog (by norm_num : (2:ℝ) ≤ 2)
  have j : 0 ≤ log k := log_nonneg (by exact_mod_cast p)
  unfold K at h
  have ll : (k:ℝ) ≤ 10*((Nat.log 2 N:ℝ)+2) := by exact_mod_cast l
  have lt : (k:ℝ) < 10^16 := by
    push_cast at f
    linarith only [ll,a,f,g,x,h,mul_le_mul_of_nonneg_right b (Nat.cast_nonneg (Nat.log 2 N)),
      mul_le_mul_of_nonneg_right kappaLimit (show 0 ≤ 1+log 2+log k by linarith)]
  exact_mod_cast lt

theorem descent7000 : ∀ i : Fin 1750, down (4*i.val+3) 200 (4*i.val+3) = true := by
  decide +kernel

variable {w : Word} (c : Cycle w) (u v : ℕ)

theorem min7000 (mn : ∀ i, c.x u ≤ c.x i) : 7000 ≤ c.x u := by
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
  have e := descent7000 ⟨c.x u / 4,by omega⟩
  simp only [show 4*(c.x u / 4)+3 = c.x u by omega] at e
  have d := safe 200 u 0
  simp [e] at d

theorem logBarrier (mn : ∀ i, c.x u ≤ c.x i) :
    10*(Nat.log 2 (c.x u)+1) < w.k := by
  by_contra! h
  have n := min7000 c u mn
  have pn : 0 < c.x u := by omega
  have pk : 0 < w.k := by have := w.len; omega
  obtain ⟨lo,hi⟩ := logs
  obtain ⟨pos,upper,_⟩ := c.smallE u mn
  have pn' : (0:ℝ) < c.x u := by exact_mod_cast pn
  have limit (b : ℕ) (large : c.x u < 2^b) : w.k ≤ 10*b := by
    have t : Nat.log 2 (c.x u) < b := by
      by_contra! a
      exact (not_le_of_gt large) ((Nat.pow_le_pow_right (by decide : 0 < 2) a).trans
        (Nat.pow_log_le_self 2 pn.ne'))
    omega
  have kn : w.k ≤ c.x u := by
    have aux (j : ℕ) (hj : 8 ≤ j) : 10*(j+1) ≤ 2^j := by
      induction j, hj using Nat.le_induction with
      | base => decide
      | succ j _ ih => rw [pow_succ]; omega
    by_cases b : 8 ≤ Nat.log 2 (c.x u)
    · exact h.trans ((aux _ b).trans (Nat.pow_log_le_self 2 pn.ne'))
    omega
  have ex : excess w ≤ 1 := upper.le.trans ((div_le_iff₀ pn').mpr (by
    rw [one_mul]; exact_mod_cast kn))
  have small := binaryCut pk pn (by omega) (lengthBound c u mn ex)
  have cut := R30.compare pn' pos upper (p:=9881527843552324) (q:=6234549927241963)
    (r:=157337933342942527) (s:=99269183511505125) (B:=10^35)
    (by decide) (by omega) (by exact_mod_cast lo) (by decide) (by decide) (by norm_num)
    (by push_cast; exact hi.le)
  have a := limit 117 (by
    have z : c.x u < 10^35 := by exact_mod_cast cut
    omega)
  have mid := R30.compare pn' pos upper (p:=1054) (q:=665) (r:=1539) (s:=971) (B:=10^6)
    (by decide) (by omega) (by push_cast; linarith) (by decide) (by decide) (by norm_num)
    (by push_cast; linarith)
  have b := limit 20 (by
    have z : c.x u < 10^6 := by exact_mod_cast mid
    omega)
  have bridge := R30.compare pn' pos upper (p:=1054) (q:=665) (r:=485) (s:=306) (B:=210000)
    (by decide) (by omega) (by push_cast; linarith) (by decide) (by decide) (by norm_num)
    (by push_cast; linarith)
  have bb := limit 18 (by
    have z : c.x u < 210000 := by exact_mod_cast bridge
    omega)
  have last := R30.compare pn' pos upper (p:=84) (q:=53) (r:=233) (s:=147) (B:=15000)
    (by decide) (by omega) (by push_cast; linarith) (by decide) (by decide) (by norm_num)
    (by push_cast; linarith)
  have d := limit 14 (by
    have z : c.x u < 15000 := by exact_mod_cast last
    omega)
  have fin := R30.compare pn' pos upper (p:=84) (q:=53) (r:=149) (s:=94) (B:=7000)
    (by decide) (by omega) (by push_cast; linarith) (by decide) (by decide) (by norm_num)
    (by push_cast; linarith)
  exact (not_lt.mpr (by exact_mod_cast n)) fin

theorem horizon (mn : ∀ i, c.x u ≤ c.x i) : c.x u < 2^(w.k/8) := by
  have b := logBarrier c u mn
  exact (Nat.lt_pow_succ_log_self (by decide : 1 < 2) (c.x u)).trans_le
    (Nat.pow_le_pow_right (by decide) (by omega))

theorem smallRoot {N M a b d : ℕ} (cp : Nat.Coprime b a)
    (hn : N < b) (hm : M < b) (p : b ∣ a*N+d) (q : b ∣ a*M+d) : N=M := by
  have le (x y : ℕ) (bound : y < b) (px : b ∣ a*x+d) (py : b ∣ a*y+d) : y ≤ x := by
    by_contra! h
    have t := Nat.dvd_sub py px
    rw [Nat.add_sub_add_right,← Nat.mul_sub] at t
    have := Nat.le_of_dvd (by omega : 0 < y-x) (cp.dvd_of_dvd_mul_left t)
    omega
  exact le_antisymm (le _ _ hn q p) (le _ _ hm p q)

theorem endRoots (mn : ∀ i, c.x u ≤ c.x i) (M s t d e : ℕ)
    (small : M < 2^(w.k/8)) (len : w.k/8 ≤ s)
    (test : (2^s ∣ 3^(w.k/8)*c.x u+d ∧ 2^s ∣ 3^(w.k/8)*M+d) ∨
      (2^t*c.x u ≡ e [MOD 3^(w.k/8)] ∧ 2^t*M ≡ e [MOD 3^(w.k/8)])) :
    c.x u=M := by
  have h := horizon c u mn
  rcases test with ⟨p,q⟩|⟨p,q⟩
  · have l := Nat.pow_le_pow_right (by decide : 0 < 2) len
    exact smallRoot (((show Nat.Coprime 2 3 by decide).pow_left s).pow_right _)
      (h.trans_le l) (small.trans_le l) p q
  · have l := Nat.pow_le_pow_left (by decide : 2 ≤ 3) (w.k/8)
    have eq := p.trans q.symm
    have aux (x y : ℕ) (lim : y < 3^(w.k/8))
        (a : 2^t*x ≡ 2^t*y [MOD 3^(w.k/8)]) : y ≤ x := by
      by_contra! lt
      have g := (Nat.modEq_iff_dvd' (Nat.mul_le_mul_left (2^t) lt.le)).mp a
      rw [← Nat.mul_sub] at g
      have cp := ((show Nat.Coprime 3 2 by decide).pow_left (w.k/8)).pow_right t
      have := Nat.le_of_dvd (by omega : 0 < y-x) (cp.dvd_of_dvd_mul_left g)
      omega
    exact le_antisymm (aux _ _ (h.trans_le l) eq.symm) (aux _ _ (small.trans_le l) eq)

theorem tenthPower (mn : ∀ i, c.x u ≤ c.x i) : c.x u ^ 10 < 2^w.k := by
  have p := Nat.lt_pow_succ_log_self (by decide : 1 < 2) (c.x u)
  have q := Nat.pow_lt_pow_left p (by decide : (10:ℕ) ≠ 0)
  rw [← pow_mul,mul_comm _ 10] at q
  exact q.trans_le (Nat.pow_le_pow_right (by decide) (logBarrier c u mn).le)

theorem run12 (mn : ∀ i, c.x u ≤ c.x i) (r : ℕ)
    (blocks : ∀ j<r, w.a (u+2*j)=1 ∧ w.a (u+2*j+1)=2) : 30*r < w.k := by
  have eq (j : ℕ) (hj : j ≤ r) :
      8^j*(c.x (u+2*j)+5)=9^j*(c.x u+5) := by
    induction j with
    | zero => simp
    | succ j ih =>
      have a := c.step (u+2*j)
      have b := c.step (u+2*j+1)
      rw [(blocks j hj).1] at a
      rw [(blocks j hj).2] at b
      have l : 8*(c.x (u+2*(j+1))+5)=9*(c.x (u+2*j)+5) := by
        rw [show u+2*(j+1)=u+2*j+1+1 by omega]
        norm_num at a b
        omega
      rw [pow_succ,mul_assoc,l,mul_left_comm,ih (by omega),pow_succ' 9,mul_assoc]
  have div : 8^r ∣ c.x u+5 := by
    apply (((show Nat.Coprime 8 9 by decide).pow_left r).pow_right r).dvd_of_dvd_mul_left
    exact ⟨_,(eq r le_rfl).symm⟩
  obtain ⟨t,ht⟩ := div
  have e := eq r le_rfl
  rw [ht,mul_left_comm (9^r)] at e
  have z := Nat.mul_left_cancel (by positivity : 0 < (8:ℕ)^r) e
  have n := min900 c u mn
  have two : 2 ≤ t := by
    have odd := Nat.odd_iff.mp (c.odd (u+2*r))
    have p := Nat.odd_iff.mp (show Odd ((9:ℕ)^r) from (show Odd (9:ℕ) by decide).pow)
    by_contra! h
    interval_cases t <;> simp at z; omega
  have le := Nat.mul_le_mul_left (8^r) two
  have g : 8^r ≤ c.x u := by omega
  have l : 2^(30*r) < 2^w.k := by
    rw [show 30*r = 3*r*10 by omega,pow_mul,pow_mul]
    exact (Nat.pow_le_pow_left g 10).trans_lt (tenthPower c u mn)
  by_contra! bad
  exact (not_le_of_gt l) (Nat.pow_le_pow_right (by decide) bad)

end Collatz.R39
