import CollatzFormal.Bridge39
namespace Collatz.Grain
set_option maxHeartbeats 1500000
structure Tape where
  a : ℕ → ℕ
  k : ℕ
  len : 0 < k
  pos : ∀ i, 0 < a i
  per : ∀ i, a (i+k) = a i

variable (t : Tape)
def rot (i j : ℕ) := t.a (i+j)
def top (i : ℕ) := B (rot t i) t.k
def d := 2^S t.a t.k - 3^t.k
def g := Nat.gcd (top t 0) (d t)
def q := d t / g t
def z (i : ℕ) := top t i / g t
theorem zero : top t 0 = B t.a t.k := by
  rw [top,show rot t 0 = t.a by funext j; simp [rot]]
theorem periodic (i : ℕ) : top t (i+t.k) = top t i := by
  have e : rot t (i+t.k) = rot t i := by
    funext j
    unfold rot
    rw [Nat.add_right_comm,t.per]
  rw [top,e,top]
theorem cat (a : ℕ → ℕ) (u v : ℕ) :
    S a (u+v) = S a u + S (fun j => a (u+j)) v ∧
    B a (u+v) = 3^v*B a u + 2^S a u*B (fun j => a (u+j)) v := by
  induction v with
  | zero => simp [S,B]
  | succ v ih =>
    rw [← Nat.add_assoc,B,B,ih.1,ih.2,pow_add,pow_succ]
    constructor
    · simp only [S,Finset.sum_range_succ]
      unfold S at ih
      rw [ih.1,Nat.add_assoc]
    · ring
theorem rotateS (i : ℕ) : S (rot t i) t.k = S t.a t.k := by
  have e := (cat t.a t.k i).1
  rw [show (fun j => t.a (t.k+j)) = t.a by funext j; rw [Nat.add_comm,t.per],
    Nat.add_comm t.k i,(cat t.a i t.k).1] at e
  unfold rot
  omega
theorem shift (i : ℕ) :
    3*(top t i:ℤ)+D t.a t.k = (2:ℤ)^t.a i*top t (i+1) := by
  have e := (cat (rot t i) 1 t.k).2
  rw [Nat.add_comm 1,B,rotateS,show B (rot t i) 1 = 1 by simp [B,S],
    show S (rot t i) 1 = t.a i by simp [S,rot],
    show (fun j => rot t i (1+j)) = rot t (i+1) by funext j; simp [rot,Nat.add_assoc]] at e
  rw [mul_one] at e
  have h : 3*(top t i:ℤ)+2^S t.a t.k = 3^t.k+2^t.a i*(top t (i+1):ℤ) := by
    unfold top
    exact_mod_cast e
  unfold D
  linarith
theorem odd (i : ℕ) : Odd (top t i) := by
  obtain ⟨n,h⟩ := Nat.exists_eq_succ_of_ne_zero t.len.ne'
  unfold top
  rw [h,Nat.succ_eq_add_one,← Nat.add_comm 1 n,(cat _ 1 n).2,show B (rot t i) 1 = 1 by simp [B,S],
    show S (rot t i) 1 = t.a i by simp [S,rot],mul_one]
  have o := Nat.odd_iff.mp ((show Odd (3:ℕ) by decide).pow (n:=n))
  obtain ⟨m,hm⟩ := Nat.exists_eq_succ_of_ne_zero (t.pos i).ne'
  rw [hm,pow_succ,mul_right_comm,Nat.odd_iff]
  omega
variable (hd : 0 < d t)
include hd
theorem castD : (d t:ℤ) = D t.a t.k := by
  unfold d at *
  rw [Int.ofNat_sub (by omega)]
  simp [D]
theorem step (i : ℕ) : 2^t.a i*top t (i+1) = 3*top t i + d t := by
  have e := shift t i
  rw [← castD t hd] at e
  exact_mod_cast e.symm
theorem units : Nat.Coprime 2 (d t) ∧ Nat.Coprime 3 (d t) := by
  constructor
  · have h := step t hd 0
    have o := Nat.odd_iff.mp (odd t 0)
    obtain ⟨m,e⟩ := Nat.exists_eq_succ_of_ne_zero (t.pos 0).ne'
    rw [e,pow_succ,mul_right_comm] at h
    rw [Nat.coprime_two_left,Nat.odd_iff]
    omega
  · apply (Nat.prime_three.coprime_iff_not_dvd).mpr
    intro h
    have e : 2^S t.a t.k = d t + 3^t.k := by unfold d at *; omega
    have c := (show Nat.Coprime 3 2 by decide).pow_right (S t.a t.k)
    rw [e] at c
    exact (Nat.prime_three.coprime_iff_not_dvd.mp c)
      (dvd_add h (dvd_pow_self _ t.len.ne'))
theorem gcdAll (i : ℕ) : Nat.gcd (top t i) (d t) = g t := by
  induction i with
  | zero => rfl
  | succ i ih =>
    obtain ⟨a,b⟩ := units t hd
    rw [← (a.pow_left (t.a i)).gcd_mul_left_cancel, step t hd,
      show 3*top t i+d t=3*top t i+d t*1 by ring,
      Nat.gcd_add_mul_left_left,b.gcd_mul_left_cancel,ih]
theorem residue (i : ℕ) :
    (3*(top t i%d t))%d t = (2^t.a i*(top t (i+1)%d t))%d t ∧
    (top t i%d t=0 ↔ top t 0%d t=0) := by
  constructor
  · rw [Nat.mul_mod, Nat.mod_mod,← Nat.mul_mod,Nat.mul_mod (2^_),Nat.mod_mod,
      ← Nat.mul_mod,step t hd,Nat.add_mod_right]
  · rw [← Nat.dvd_iff_mod_eq_zero,← Nat.dvd_iff_mod_eq_zero,
      ← Nat.gcd_eq_right_iff_dvd,← Nat.gcd_eq_right_iff_dvd,gcdAll t hd i,gcdAll t hd 0]
theorem reduced (i : ℕ) :
    g t * z t i = top t i ∧ g t * q t = d t ∧ Nat.Coprime (z t i) (q t) ∧
    Odd (z t i) ∧ 0 < q t ∧ 2^t.a i*z t (i+1) = 3*z t i+q t := by
  have gp : 0 < g t := Nat.gcd_pos_of_pos_right _ hd
  have gz (j : ℕ) : g t*z t j = top t j := Nat.mul_div_cancel' (by
    rw [← gcdAll t hd j]; exact Nat.gcd_dvd_left ..)
  have gq : g t*q t = d t := Nat.mul_div_cancel' (Nat.gcd_dvd_right ..)
  have o := odd t i
  rw [← gz i] at o
  refine ⟨gz i,gq,?_,(Nat.odd_mul.mp o).2,Nat.pos_of_ne_zero ?_,?_⟩
  · unfold z q
    rw [← gcdAll t hd i]
    exact Nat.coprime_div_gcd_div_gcd (Nat.gcd_pos_of_pos_right _ hd)
  · intro h
    rw [h,mul_zero] at gq
    omega
  · apply Nat.mul_left_cancel gp
    rw [mul_add,mul_left_comm (g t) 3,mul_left_comm (g t) (2^_),gz,gz,gq,step t hd]
theorem one : q t = 1 ↔ d t ∣ top t 0 := by
  have h := (reduced t hd 0).2.1
  have p : 0 < g t := Nat.gcd_pos_of_pos_right _ hd
  rw [← Nat.gcd_eq_right_iff_dvd]
  change q t = 1 ↔ g t = d t
  constructor
  · intro e; simpa [e] using h
  · intro e; apply Nat.mul_left_cancel p; rw [h,mul_one,e]
theorem minimumQ (h : 1 < q t) : 5 ≤ q t := by
  have e := (reduced t hd 0).2.1
  obtain ⟨a,b⟩ := units t hd
  rw [← e] at a b
  have x := Nat.odd_iff.mp (Nat.coprime_two_left.mp
    (a.of_dvd_right (dvd_mul_left (q t) (g t))))
  have y := Nat.prime_three.coprime_iff_not_dvd.mp
    (b.of_dvd_right (dvd_mul_left (q t) (g t)))
  omega
theorem realize (h : d t ∣ top t 0) (i : ℕ) :
    top t i = d t*z t i ∧ Odd (z t i) ∧ 0 < z t i ∧
    t.a i = v (z t i) ∧ z t i = U^[i] (z t 0) ∧ z t (i+t.k) = z t i := by
  have a := (one t hd).mpr h
  have gp := (reduced t hd i).2.1
  rw [a,mul_one] at gp
  have o (j : ℕ) := (reduced t hd j).2.2.2.1
  have det (j : ℕ) : t.a j = v (z t j) ∧ z t (j+1) = U (z t j) := by
    apply uniqueStep (o (j+1))
    simpa [a] using (reduced t hd j).2.2.2.2.2
  refine ⟨?_,o i,?_,(det i).1,?_,?_⟩
  · rw [← gp]; exact (reduced t hd i).1.symm
  · have := Nat.odd_iff.mp (o i); omega
  · induction i with
    | zero => rfl
    | succ i ih => rw [(det i).2,ih,Function.iterate_succ_apply']
  · simp [z,periodic]
theorem twos : top t 0 = d t ↔ ∀ i, t.a i = 2 := by
  constructor
  · intro h
    have r := realize t hd (dvd_of_eq h.symm)
    have init : z t 0 = 1 := by
      apply Nat.mul_left_cancel hd
      rw [mul_one,← (r 0).1,h]
    have stay (i : ℕ) : U^[i] 1 = 1 := by
      induction i with
      | zero => rfl
      | succ i ih => rw [Function.iterate_succ_apply',ih,U_one]
    intro i
    rw [(r i).2.2.2.1,(r i).2.2.2.2.1,init,stay,v_one]
  · intro h
    have eq := (closure t.a (fun _ => 1) t.k (fun i _ => by rw [h]; decide)).mp rfl
    rw [← castD t hd,Nat.cast_one,mul_one] at eq
    rw [zero]; exact_mod_cast eq.symm
omit hd
def bad (w : Tape) := 0 < d w ∧ d w ∣ top w 0 ∧ d w < top w 0
theorem T1 : (∃ w : Tape, bad w) ↔ ∃ w : Word, Primitive w ∧ Nonempty (Cycle w) := by
  constructor
  · rintro ⟨w,h,b,l⟩
    have r := realize w h b
    have s := r 0
    have big : 1 < z w 0 := by
      by_contra! e
      have := Nat.mul_le_mul_left (d w) e
      rw [s.1] at l
      omega
    by_contra neg
    have goal : R39.WordGoal := fun u p c => neg ⟨u,p,⟨c⟩⟩
    apply R39.wordIff.mpr goal _ _ s.2.1 big w.len
    rw [← (r w.k).2.2.2.2.1]
    simpa using s.2.2.2.2.2
  · rintro ⟨w,p,⟨c⟩⟩
    let u : Tape := ⟨w.a,w.k,by have := w.len; omega,w.pos,w.per⟩
    have h : 0 < d u := (canonical c.loop 0).1
    have e := (closure w.a c.x w.k (fun i _ => c.step i)).mp (by simpa using c.per 0)
    change D u.a u.k * (c.x 0:ℤ) = B u.a u.k at e
    rw [← castD u h,← zero] at e
    have b : d u*c.x 0 = top u 0 := by exact_mod_cast e
    refine ⟨u,h,⟨c.x 0,b.symm⟩,?_⟩
    rw [← b]
    exact lt_mul_of_one_lt_right h (c.large 0)
theorem T2 : R39.ClassicalGoal ↔ ∀ w : Tape, 0 < d w → d w < top w 0 → 0 < top w 0 % d w := by
  rw [R39.target]
  constructor
  · intro goal w h l
    by_contra! e
    obtain ⟨u,p,⟨c⟩⟩ := T1.mp ⟨w,h,Nat.dvd_of_mod_eq_zero (by omega),l⟩
    exact goal u p c
  · intro test w p c
    obtain ⟨u,h,b,l⟩ := T1.mpr ⟨w,p,⟨c⟩⟩
    have := test u h l
    rw [Nat.mod_eq_zero_of_dvd b] at this
    omega
def factor (m : ℕ) := ∑ j ∈ Finset.range m, (2^S t.a t.k)^(m-1-j)*(3^t.k)^j
theorem grow (m : ℕ) : factor t (m+1) = 2^S t.a t.k*factor t m + (3^t.k)^m := by
  unfold factor
  rw [Finset.sum_range_succ,Finset.mul_sum]
  congr 1
  · refine Finset.sum_congr rfl fun j hj => ?_
    have := Finset.mem_range.mp hj
    rw [show m+1-1-j=m-1-j+1 by omega,pow_succ]
    ring
  · simp
theorem repeatData (m : ℕ) :
    S t.a (t.k*m) = S t.a t.k*m ∧
    B t.a (t.k*m) = factor t m*top t 0 ∧
    D t.a (t.k*m) = (factor t m:ℤ)*D t.a t.k := by
  induction m with
  | zero => simp [factor,S,B,D]
  | succ m ih =>
    rw [Nat.mul_succ,Nat.add_comm (t.k*m)]
    have e := cat t.a t.k (t.k*m)
    rw [show (fun j => t.a (t.k+j)) = t.a by funext j; rw [Nat.add_comm,t.per]] at e
    refine ⟨by rw [e.1,ih.1,Nat.mul_succ,Nat.add_comm],?_,?_⟩
    · rw [e.2,ih.2.1,grow,zero,pow_mul]
      ring
    · have h := ih.2.2
      unfold D at *
      rw [e.1,pow_add,pow_add,grow,Nat.cast_add,Nat.cast_mul,Nat.cast_pow,
        Nat.cast_pow,Nat.cast_pow,Nat.cast_ofNat,Nat.cast_ofNat,← pow_mul]
      linear_combination (2:ℤ)^S t.a t.k * h
theorem repeatScale (m : ℕ) (hm : 0 < m) (h : 0 < d t) :
    let b := B t.a (t.k*m)
    let e := 2^S t.a (t.k*m) - 3^(t.k*m)
    e = factor t m*d t ∧ Nat.gcd b e = factor t m*g t ∧
    e / Nat.gcd b e = q t ∧ b % e = factor t m*(top t 0 % d t) := by
  have f : 0 < factor t m := by
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hm.ne'
    rw [grow]; positivity
  have x := (repeatData t m).2.2
  rw [← castD t h] at x
  unfold D at x
  have y : 2^S t.a (t.k*m) = 3^(t.k*m) + factor t m*d t := by
    have e := sub_eq_iff_eq_add'.mp x
    exact_mod_cast e
  dsimp only
  rw [y,Nat.add_sub_cancel_left,(repeatData t m).2.1,Nat.gcd_mul_left,
    Nat.mul_div_mul_left _ _ f,Nat.mul_mod_mul_left]
  exact ⟨rfl,rfl,rfl,rfl⟩
theorem targetOne : R39.ClassicalGoal ↔ ∀ w : Tape, 0 < d w → d w ∣ top w 0 → ∀ i, w.a i = 2 := by
  rw [T2]
  constructor
  · intro test w h b
    apply (twos w h).mp
    have o := Nat.odd_iff.mp (odd w 0)
    have l := Nat.le_of_dvd (show 0 < top w 0 by omega) b
    by_contra ne
    have p := test w h (by omega)
    rw [Nat.mod_eq_zero_of_dvd b] at p
    omega
  · intro f w h l
    by_contra! e
    have p := (twos w h).mpr (f w h (Nat.dvd_of_mod_eq_zero (by omega)))
    omega
theorem denominatorTest : R39.ClassicalGoal ↔ ∀ w : Tape, 0 < d w → d w < top w 0 → 5 ≤ q w := by
  rw [T2]
  constructor
  · intro test w h l
    apply minimumQ w h
    have p := (reduced w h 0).2.2.2.2.1
    by_contra! e
    have x := test w h l
    rw [Nat.mod_eq_zero_of_dvd ((one w h).mp (by omega))] at x
    omega
  · intro test w h l
    have a := test w h l
    by_contra! e
    have := (one w h).mpr (Nat.dvd_of_mod_eq_zero (by omega))
    omega

-- A repeated block followed by one fixed suffix.
theorem determinant (s r b a c e f u v : ℤ)
    (link : (s-r)*f = u-v) :
    (s-r)*(a*c*f+u*e)-c*(u*b-v*a) = u*((s-r)*e-(b-a)*c) := by
  linear_combination a*c*link

theorem certificate (s r b a c e f u v h : ℤ)
    (link : (s-r)*f = u-v) (cop : IsCoprime h u)
    (divB : h ∣ a*c*f+u*e) (divD : h ∣ u*b-v*a) :
    h ∣ (s-r)*e-(b-a)*c := by
  apply cop.dvd_of_dvd_mul_left
  rw [← determinant s r b a c e f u v link]
  exact dvd_sub (dvd_mul_of_dvd_right divB _) (dvd_mul_of_dvd_right divD _)

theorem minimumResidue (w : Tape) (h : 0 < d w) (i : ℕ) :
    top w i % d w = g w * (z w i % q w) := by
  obtain ⟨e,f,_⟩ := reduced w h i
  rw [← e,← f,Nat.mul_mod_mul_left]

-- A repeated block at two consecutive positions forces a large price.
theorem pairGap (s r c q x y z L H : ℕ) (cop : Nat.Coprime s r)
    (ne : x ≠ y)
    (first : s*y = r*x+c*q) (second : s*z = r*y+c*q)
    (lo : L ≤ c) (hi : c ≤ H)
    (low : r*x+L*q ≤ s*x) (high : s*x ≤ r*x+H*q) :
    s*s ≤ (H-L)*q := by
  have gap : s*x+s*s ≤ s*y ∨ s*y+s*s ≤ s*x := by
    rcases lt_or_gt_of_ne ne with a|a
    · have h : s ∣ r*(y-x) := by
        rw [Nat.mul_sub]
        have e : r*y-r*x = s*z-s*y := by omega
        rw [e]
        exact Nat.dvd_sub (dvd_mul_right ..) (dvd_mul_right ..)
      left; rw [← Nat.mul_add]; exact Nat.mul_le_mul_left s (by have := Nat.le_of_dvd (show 0<y-x by omega) (cop.dvd_of_dvd_mul_left h); omega)
    · have h : s ∣ r*(x-y) := by
        rw [Nat.mul_sub]
        have e : r*x-r*y = s*y-s*z := by omega
        rw [e]
        exact Nat.dvd_sub (dvd_mul_right ..) (dvd_mul_right ..)
      right; rw [← Nat.mul_add]; exact Nat.mul_le_mul_left s (by have := Nat.le_of_dvd (show 0<x-y by omega) (cop.dvd_of_dvd_mul_left h); omega)
  rw [Nat.sub_mul]
  have := Nat.mul_le_mul_right q lo
  have := Nat.mul_le_mul_right q hi
  omega

end Collatz.Grain
