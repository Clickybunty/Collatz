import CollatzFormal.Phase40
import CollatzFormal.Length39

namespace Collatz.R41
open Finset
set_option maxHeartbeats 1500000

def good (X : Finset ℕ) := X.Nonempty ∧ ∀ x ∈ X, Odd x ∧ 1 < x
def noClosed := ∀ X : Finset ℕ, good X → ¬ X.image U ⊆ X
def noPerm := ∀ X : Finset ℕ, good X → X.image U ≠ X

theorem finiteIff : R39.OddGoal ↔ noClosed := by
  constructor
  · intro g X h sub
    obtain ⟨n,hn⟩ := h.1
    have mem (j : ℕ) : U^[j] n ∈ X := by
      induction j with
      | zero => exact hn
      | succ j ih => rw [Function.iterate_succ_apply']; exact sub (mem_image_of_mem U ih)
    let f (i : ℕ) : X := ⟨_,mem i⟩
    have no (i j : ℕ) (l : i < j) (e : f i = f j) : False := by
      have a := h.2 _ (mem i)
      apply g _ (j-i) a.1 a.2 (by omega)
      rw [← Function.iterate_add_apply,Nat.sub_add_cancel l.le]
      exact congrArg Subtype.val e.symm
    obtain ⟨i,j,r,e⟩ := Finite.exists_ne_map_eq_of_infinite f
    rcases lt_or_gt_of_ne r with t|t
    · exact no i j t e
    · exact no j i t e.symm
  · intro h
    apply R39.wordIff.mpr
    intro w _ c
    let X := (range w.k).image c.x
    have mem (i : ℕ) : c.x i ∈ X := by
      rw [R36.modCycle c i]
      exact mem_image_of_mem _ (mem_range.mpr (Nat.mod_lt _ (by have := w.len; omega)))
    apply h X ⟨⟨_,mem 0⟩,?_⟩
    · intro y hy
      obtain ⟨x,hx,rfl⟩ := mem_image.mp hy
      obtain ⟨i,_,rfl⟩ := mem_image.mp hx
      rw [← (uniqueStep (c.odd _) (c.step i)).2]
      exact mem _
    · intro x hx
      obtain ⟨i,_,rfl⟩ := mem_image.mp hx
      exact ⟨c.odd i,c.large i⟩

theorem permIff : noPerm ↔ R39.WordGoal := by
  constructor
  · intro h w _ c
    let X := (range w.k).image c.x
    have mem (i : ℕ) : c.x i ∈ X := by
      rw [R36.modCycle c i]
      exact mem_image_of_mem _ (mem_range.mpr (Nat.mod_lt _ (by have := w.len; omega)))
    have eq (i) := (uniqueStep (c.odd _) (c.step i)).2
    have ok : good X := by
      refine ⟨⟨_,mem 0⟩,?_⟩
      intro x hx
      obtain ⟨i,_,rfl⟩ := mem_image.mp hx
      exact ⟨c.odd i,c.large i⟩
    apply h X ok
    ext y
    constructor
    · intro hy
      obtain ⟨x,hx,rfl⟩ := mem_image.mp hy
      obtain ⟨i,_,rfl⟩ := mem_image.mp hx
      rw [← eq i]
      exact mem _
    · intro hy
      obtain ⟨i,_,rfl⟩ := mem_image.mp hy
      obtain ⟨j,hj⟩ := c.pred i
      exact mem_image.mpr ⟨_,mem j,(eq j).symm.trans hj⟩
  · intro g X ok e
    exact finiteIff.mp (R39.wordIff.mpr g) X ok e.subset

theorem targets : (R39.ClassicalGoal ↔ noClosed) ∧ (noClosed ↔ noPerm) :=
  ⟨R39.classicalIff.trans finiteIff,finiteIff.symm.trans (R39.wordIff.trans permIff.symm)⟩

def cut (a : ℕ → ℕ) (l : ℕ) :=
  0 < l ∧ 3^l < 2^S a l ∧ ∀ i < l, 2^S a i ≤ 3^i
def rest (a : ℕ → ℕ) (n i : ℕ) : ℤ := B a i - D a i*n
def r (a : ℕ → ℕ) (i : ℕ) : ℚ := 2^S a i / 3^i
def cap (a : ℕ → ℕ) (l : ℕ) : ℚ := B a l / (3:ℚ)^l

theorem scaled (a x : ℕ → ℕ) (i : ℕ)
    (e : ∀ j < i, 2^a j*x (j+1) = 3*x j+1) :
    rest a (x 0) i = (2:ℤ)^S a i * ((x i:ℤ)-x 0) := by
  have t : (2:ℤ)^S a i*x i = 3^i*x 0+B a i := by exact_mod_cast openPath a x i e
  unfold rest D
  linarith

theorem dichotomy {w : Word} (C : Cycle w) (lo : ∀ i, C.x 0 ≤ C.x i) :
    ∃ l ≤ w.k, cut w.a l ∧
      ((l=w.k ∧ rest w.a (C.x 0) l=0) ∨
       (l<w.k ∧ (2:ℤ)^(S w.a l+1) ≤ rest w.a (C.x 0) l)) := by
  have pos : 0 < B w.a w.k := by
    obtain ⟨m,e⟩ := Nat.exists_eq_succ_of_ne_zero (show w.k≠0 by have := w.len; omega)
    rw [e,B]
    positivity
  have f := openPath w.a C.x w.k (fun i _ => C.step i)
  rw [show C.x w.k=C.x 0 by simpa using C.per 0] at f
  have big : 3^w.k < 2^S w.a w.k := by
    by_contra! h
    have := Nat.mul_le_mul_right (C.x 0) h
    omega
  have ex : ∃ j, 3^j < 2^S w.a j := ⟨_,big⟩
  let l := Nat.find ex
  have hit : 3^l < 2^S w.a l := Nat.find_spec ex
  have le : l ≤ w.k := Nat.find_min' ex big
  have pl : 0 < l := by
    by_contra! h
    simp [show l=0 by omega,S] at hit
  refine ⟨l,le,⟨pl,hit,fun i hi => not_lt.mp (Nat.find_min ex hi)⟩,?_⟩
  rw [scaled w.a C.x l (fun i _ => C.step i)]
  rcases le.eq_or_lt with t|t
  · exact Or.inl ⟨t,by rw [t,show C.x w.k=C.x 0 by simpa using C.per 0]; simp⟩
  right
  refine ⟨t,?_⟩
  have n : C.x 0 ≠ C.x l := fun e => (ne_of_lt pl) (C.inj 0 l (by omega) t e)
  have := lo l
  have o := Nat.odd_iff.mp (C.odd 0)
  have p := Nat.odd_iff.mp (C.odd l)
  rw [pow_succ]
  exact mul_le_mul_of_nonneg_left (by omega) (by positivity)

theorem thirds (a : ℕ → ℕ) (l : ℕ) :
    cap a l = (∑ i ∈ range l, r a i)/3 := by
  induction l with
  | zero => simp [cap,B]
  | succ l ih =>
    rw [sum_range_succ,add_div,← ih]
    unfold cap r
    rw [B,pow_succ (3:ℚ)]
    push_cast
    field_simp

theorem sharp {a : ℕ → ℕ} {l : ℕ} (h : cut a l) :
    cap a l ≤ (∑ i ∈ range l, (2:ℚ)^Nat.log 2 (3^i)/3^i)/3 := by
  rw [thirds]
  apply div_le_div_of_nonneg_right _ (by norm_num)
  apply sum_le_sum
  intro i hi
  have g := Nat.le_log_of_pow_le (by decide : 1 < 2) (h.2.2 i (mem_range.mp hi))
  exact div_le_div_of_nonneg_right (pow_le_pow_right₀ (by norm_num) g) (by positivity)

theorem unit {a : ℕ → ℕ} {l i : ℕ} (h : cut a l) (hi : i < l) : r a i ≤ 1 := by
  rw [r,div_le_iff₀ (by positivity),one_mul]
  exact_mod_cast h.2.2 i hi

theorem pair {a : ℕ → ℕ} {l i : ℕ} (h : cut a l) (hi : i+1 < l) :
    r a i + r a (i+1) ≤ 7/4 := by
  have x := unit h (show i<l by omega)
  have y := unit h hi
  have e : 3*r a (i+1) = 2^a i*r a i := by
    unfold r
    rw [show S a (i+1)=S a i+a i from sum_range_succ _ _,pow_add,pow_succ (3:ℚ)]
    field_simp
  by_cases b : a i ≤ 1
  · have f := pow_le_pow_right₀ (by norm_num : (1:ℚ)≤2) b
    have := mul_le_mul_of_nonneg_right f (show 0≤r a i by unfold r; positivity)
    norm_num at this
    linarith
  · have f := pow_le_pow_right₀ (by norm_num : (1:ℚ)≤2) (show 2≤a i by omega)
    have := mul_le_mul_of_nonneg_right f (show 0≤r a i by unfold r; positivity)
    norm_num at this
    linarith

theorem pairs {a : ℕ → ℕ} {l : ℕ} (h : cut a l) (m : ℕ) (hm : 2*m≤l) :
    ∑ i ∈ range (2*m), r a i ≤ 7/4*m := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Nat.mul_succ, sum_range_succ, sum_range_succ,Nat.cast_succ]
    linarith [ih (by omega), pair h (show 2*m+1<l by omega)]

theorem evenCap {a : ℕ → ℕ} {m : ℕ} (h : cut a (2*m)) :
    cap a (2*m) ≤ 7*(2*(m:ℚ))/24 := by
  rw [thirds]
  linarith [pairs h m le_rfl]

theorem oddCap {a : ℕ → ℕ} {m : ℕ} (h : cut a (2*m+1)) :
    cap a (2*m+1) ≤ 7*(2*(m:ℚ))/24+1/3 := by
  rw [thirds,sum_range_succ]
  linarith [pairs h m (by omega),unit h (show 2*m<2*m+1 by omega)]

theorem blocks (f : ℕ → ℚ) (L n : ℕ) (b : ℚ)
    (h : ∀ j < n, ∑ i ∈ range L, f (j*L+i) ≤ b) :
    ∑ i ∈ range (n*L), f i ≤ n*b := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.succ_mul,sum_range_add,Nat.cast_succ]
    linarith [ih (fun j hj => h j (by omega)),h n (by omega)]

theorem variance (r s m v m' v' : ℚ) (a : m'=r*m+s)
    (b : v'=r^2*v+2*r*s*m+s^2) : v'-m'^2=r^2*(v-m^2) := by
  rw [a,b]
  ring

theorem collapse (v r : ℚ) (h : v=r^2*v) (p : 0<r) (q : r<1) : v=0 := by
  apply (mul_eq_zero.mp (show (1-r^2)*v=0 by linarith)).resolve_left
  nlinarith

theorem mixed (x z c l : ℚ) :
    l*((z-c)^2-(x-c)^2) =
    ((1-l)*x+l*z-c)^2-(x-c)^2+l*(1-l)*(z-x)^2 := by ring

theorem cancelPair (x : ℕ) (a b : Multiset ℕ) :
    x ::ₘ a = x ::ₘ b ↔ a=b := by simp

def roof (i p : ℕ) : ℚ :=
  if p ≤ i then 2^Nat.log 2 (3^(i-p))/3^(i-p)
  else 3^(p-i)/2^Nat.clog 2 (3^(p-i))

theorem ratioShift (a : ℕ → ℕ) (i j : ℕ) :
    r a (i+j)*3^j = r a i * 2^(S a (i+j)-S a i) := by
  have h : S a i ≤ S a (i+j) := by
    unfold S
    rw [sum_range_add]
    omega
  unfold r
  rw [pow_add (3:ℚ),show (2:ℚ)^S a (i+j) =
    2^S a i * 2^(S a (i+j)-S a i) by rw [← pow_add,Nat.add_sub_of_le h]]
  field_simp

theorem peakBound (a : ℕ → ℕ) (i p : ℕ) (h : r a i ≤ r a p) :
    r a i ≤ r a p * roof i p := by
  have pi : 0<r a i := by unfold r; positivity
  have pp : 0<r a p := by unfold r; positivity
  unfold roof
  split
  next l =>
    have e := ratioShift a p (i-p)
    rw [Nat.add_sub_of_le l] at e
    have d : 2^(S a i-S a p) ≤ 3^(i-p) := by
      have g := mul_le_mul_of_nonneg_right h (show (0:ℚ)≤3^(i-p) by positivity)
      rw [e] at g
      exact_mod_cast (le_of_mul_le_mul_left g pp)
    rw [← mul_div_assoc,le_div_iff₀ (by positivity),e]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num)
      (Nat.le_log_of_pow_le (by decide : 1<2) d)) pp.le
  next l =>
    have e := ratioShift a i (p-i)
    rw [Nat.add_sub_of_le (by omega : i≤p)] at e
    have d : 3^(p-i) ≤ 2^(S a p-S a i) := by
      have g := mul_le_mul_of_nonneg_right h (show (0:ℚ)≤2^(S a p-S a i) by positivity)
      rw [← e] at g
      exact_mod_cast (le_of_mul_le_mul_left g pp)
    rw [← mul_div_assoc,le_div_iff₀ (by positivity),e]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num)
      (Nat.clog_le_of_le_pow d)) pi.le

theorem peakSum {a : ℕ → ℕ} {l : ℕ} (h : cut a l) (s : Finset ℕ)
    (ne : s.Nonempty) (lt : ∀ i ∈ s, i<l) :
    ∃ p ∈ s, ∑ i ∈ s, r a i ≤ ∑ i ∈ s, roof i p := by
  obtain ⟨p,hp,e⟩ := exists_max_image s (r a) ne
  refine ⟨p,hp,sum_le_sum (fun i hi => (peakBound a i p (e i hi)).trans ?_)⟩
  exact mul_le_of_le_one_left (by unfold roof; split <;> positivity) (unit h (lt p hp))

theorem roofShift (i j p : ℕ) : roof (i+j) (i+p) = roof j p := by
  simp [roof,show i+j-(i+p)=j-p by omega,show i+p-(i+j)=p-j by omega]

theorem localBlock {a : ℕ → ℕ} {l : ℕ} (h : cut a l) (i m : ℕ)
    (hm : 0<m) (le : i+m≤l) (b : ℚ)
    (top : ∀ p<m, ∑ j ∈ range m, roof j p ≤ b) :
    ∑ j ∈ range m, r a (i+j) ≤ b := by
  obtain ⟨p,hp,e⟩ := exists_max_image (range m) (fun j => r a (i+j))
    (nonempty_range_iff.mpr hm.ne')
  have u := unit h (show i+p<l by have := mem_range.mp hp; omega)
  apply le_trans _ (top p (mem_range.mp hp))
  apply sum_le_sum
  intro j hj
  have q := peakBound a (i+j) (i+p) (e j hj)
  rw [roofShift] at q
  exact q.trans (mul_le_of_le_one_left (by unfold roof; split <;> positivity) u)

theorem triple {a : ℕ → ℕ} {l : ℕ} (h : cut a l) (i : ℕ) (le : i+3≤l) :
    ∑ j ∈ range 3, r a (i+j) ≤ 23/9 := by
  apply localBlock h i 3 (by decide) le
  intro p hp
  interval_cases p <;> decide +kernel

theorem quartet {a : ℕ → ℕ} {l : ℕ} (h : cut a l) (i : ℕ) (le : i+4≤l) :
    ∑ j ∈ range 4, r a (i+j) ≤ 119/36 := by
  apply localBlock h i 4 (by decide) le
  intro p hp
  interval_cases p <;> decide +kernel

theorem defect (a : ℕ → ℕ) (l : ℕ) :
    cap a l + ∑ i ∈ range l, (1-r a i)/3 = (l:ℚ)/3 := by
  rw [thirds,← sum_div,sum_sub_distrib,sum_const,card_range,nsmul_eq_mul]
  ring

open Real
set_option maxHeartbeats 4000000

theorem bitCut {N k A : ℕ} (n : 7000 ≤ N) (pk : 0<k)
    (diff : 3^k < 2^A) (bound : 3*2^A*N ≤ 3*3^k*N+3^k*k) :
    10*(Nat.log 2 N+1)<k := by
  by_contra! h
  have pn : 0<N := by omega
  have pn' : (0:ℝ)<N := by exact_mod_cast pn
  have pk' : (0:ℝ)<k := by exact_mod_cast pk
  obtain ⟨lo,hi⟩ := R30.logs
  have limit (b : ℕ) (large : N < 2^b) : k ≤ 10*b := by
    have t : Nat.log 2 (N) < b := by
      by_contra! a
      exact (not_le_of_gt large) ((Nat.pow_le_pow_right (by decide : 0 < 2) a).trans
        (Nat.pow_log_le_self 2 pn.ne'))
    omega
  have kn : k ≤ N := by
    have aux (j : ℕ) (hj : 8 ≤ j) : 10*(j+1) ≤ 2^j := by
      induction j, hj using Nat.le_induction with
      | base => decide
      | succ j _ ih => rw [pow_succ]; omega
    by_cases b : 8 ≤ Nat.log 2 (N)
    · exact h.trans ((aux _ b).trans (Nat.pow_log_le_self 2 pn.ne'))
    omega
  have t : A ≤ 2*k := by
    by_contra! b
    have e : 2*3^k ≤ 2^A := by
      calc
        _ ≤ 2*4^k := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by decide) _)
        _ = 2^(2*k+1) := by rw [pow_succ',pow_mul]; norm_num
        _ ≤ _ := Nat.pow_le_pow_right (by decide) b
    have f := Nat.mul_le_mul_left (3^k) kn
    have g := Nat.mul_le_mul_right N e
    have l : 0<3^k*N := by positivity
    linarith only [bound,f,g,l]
  have lt : (0:ℝ)<2^A/3^k-1 := by
    rw [sub_pos,one_lt_div (by positivity)]
    exact_mod_cast diff
  have u : (2:ℝ)^A/3^k-1 ≤ k/N/3 := by
    have g : (3:ℝ)*2^A*N ≤ 3*3^k*N+3^k*k := by exact_mod_cast bound
    field_simp
    linarith
  have logt := log_pos (show (1:ℝ)<2^A/3^k by linarith)
  have f := log_le_sub_one_of_pos (show (0:ℝ)<2^A/3^k by positivity)
  rw [log_div (by positivity) (by positivity),log_pow,log_pow] at logt f
  have eq : ((A:ℝ)-k*alpha)*log 2=A*log 2-k*log 3 := by
    have := log_pos (by norm_num : (1:ℝ)<2)
    unfold alpha
    field_simp
  have pos : 0<(A:ℝ)-k*alpha := pos_of_mul_pos_left (eq.symm ▸ logt) (log_pos (by norm_num)).le
  have upper : (A:ℝ)-k*alpha < k/N := by
    have l := mul_le_mul_of_nonneg_left (lowerLog (by norm_num : (2:ℝ)≤2)) pos.le
    linarith
  have z := matveev23 A k t diff
  have g := log_lt_log lt (show (2:ℝ)^A/3^k-1<k/N by linarith)
  rw [log_div pk'.ne' pn'.ne'] at g
  rw [log_mul (by norm_num) pk'.ne'] at z
  have small := R39.binaryCut pk pn (by omega) (by unfold K; linarith only [z,g])
  have cut := R30.compare pn' pos upper (p:=9881527843552324) (q:=6234549927241963)
    (r:=157337933342942527) (s:=99269183511505125) (B:=10^35)
    (by decide) (by omega) (by exact_mod_cast lo) (by decide) (by decide) (by norm_num)
    (by push_cast; exact hi.le)
  have a := limit 117 (by
    have z : N < 10^35 := by exact_mod_cast cut
    omega)
  have mid := R30.compare pn' pos upper (p:=1054) (q:=665) (r:=1539) (s:=971) (B:=10^6)
    (by decide) (by omega) (by push_cast; linarith) (by decide) (by decide) (by norm_num)
    (by push_cast; linarith)
  have b := limit 20 (by
    have z : N < 10^6 := by exact_mod_cast mid
    omega)
  have bridge := R30.compare pn' pos upper (p:=1054) (q:=665) (r:=485) (s:=306) (B:=210000)
    (by decide) (by omega) (by push_cast; linarith) (by decide) (by decide) (by norm_num)
    (by push_cast; linarith)
  have bb := limit 18 (by
    have z : N < 210000 := by exact_mod_cast bridge
    omega)
  have last := R30.compare pn' pos upper (p:=84) (q:=53) (r:=233) (s:=147) (B:=15000)
    (by decide) (by omega) (by push_cast; linarith) (by decide) (by decide) (by norm_num)
    (by push_cast; linarith)
  have d := limit 14 (by
    have z : N < 15000 := by exact_mod_cast last
    omega)
  have fin := R30.compare pn' pos upper (p:=84) (q:=53) (r:=149) (s:=94) (B:=7000)
    (by decide) (by omega) (by push_cast; linarith) (by decide) (by decide) (by norm_num)
    (by push_cast; linarith)
  exact (not_lt.mpr (by exact_mod_cast n)) fin


theorem firstLength {a : ℕ → ℕ} {l n : ℕ} (h : cut a l) (pn : 7000≤n)
    (nonneg : 0 ≤ rest a n l) : 10*(Nat.log 2 n+1)<l := by
  have c : cap a l ≤ (l:ℚ)/3 := by
    rw [thirds]
    apply div_le_div_of_nonneg_right _ (by norm_num)
    simpa using sum_le_sum (s:=range l) (fun i hi => unit h (mem_range.mp hi))
  rw [cap,div_le_div_iff₀ (by positivity) (by norm_num)] at c
  have b : (B a l:ℤ)*3 ≤ l*3^l := by exact_mod_cast c
  apply bitCut pn h.1 h.2.1
  unfold rest D at nonneg
  have f : (3:ℤ)*2^S a l*n ≤ 3*3^l*n+3^l*l := by linarith
  exact_mod_cast f

theorem cycleFirst {w : Word} (C : Cycle w) (lo : ∀ i, C.x 0 ≤ C.x i) :
    ∃ l ≤ w.k, cut w.a l ∧ 10*(Nat.log 2 (C.x 0)+1)<l := by
  obtain ⟨l,le,h,g⟩ := dichotomy C lo
  refine ⟨l,le,h,firstLength h (R39.min7000 C 0 lo) ?_⟩
  rcases g with ⟨_,e⟩|⟨_,e⟩
  · exact e.ge
  · exact le_trans (by positivity) e

theorem lossCell {a : ℕ → ℕ} {l i : ℕ} (h : cut a l) (hi : i<l) :
    r a i + (if S a i < Nat.log 2 (3^i) then (1:ℚ)/4 else 0)
      ≤ (2:ℚ)^Nat.log 2 (3^i)/3^i := by
  have b := Nat.le_log_of_pow_le (by decide : 1<2) (h.2.2 i hi)
  unfold r
  split
  next t =>
    have u : (2:ℚ)^(S a i+1) ≤ 2^Nat.log 2 (3^i) :=
      pow_le_pow_right₀ (by norm_num) t
    have v : (3:ℚ)^i < 2^(Nat.log 2 (3^i)+1) := by
      exact_mod_cast Nat.lt_pow_succ_log_self (by decide : 1<2) (3^i)
    rw [pow_succ] at u v
    field_simp
    linarith
  next t =>
    rw [le_antisymm b (not_lt.mp t),add_zero]

theorem lossTotal {a : ℕ → ℕ} {l : ℕ} (h : cut a l) :
    cap a l + (((range l).filter (fun i => S a i < Nat.log 2 (3^i))).card:ℚ)/12
      ≤ (∑ i ∈ range l, (2:ℚ)^Nat.log 2 (3^i)/3^i)/3 := by
  have t := sum_le_sum (s:=range l) (fun i hi => lossCell h (mem_range.mp hi))
  rw [sum_add_distrib,← sum_filter,sum_const,nsmul_eq_mul] at t
  rw [thirds]
  linarith

theorem mixedSum {ι : Type} (s : Finset ι) (w x z l : ι → ℚ) (c : ℚ)
    (bal : ∑ i ∈ s, w i * ((1-l i)*x i+l i*z i-c)^2 =
      ∑ i ∈ s, w i * (x i-c)^2) :
    ∑ i ∈ s, w i * (l i*((z i-c)^2-(x i-c)^2)) =
      ∑ i ∈ s, w i * (l i*(1-l i)*(z i-x i)^2) := by
  simp_rw [mixed, mul_add, mul_sub]
  rw [sum_add_distrib,sum_sub_distrib,bal,sub_self,zero_add]

theorem atom {ι : Type} (s : Finset ι) (w x : ι → ℚ) (m : ℚ)
    (p : ∀ i ∈ s, 0 ≤ w i) (h : ∑ i ∈ s, w i * (x i-m)^2 = 0)
    (i : ι) (hi : i ∈ s) (pi : 0<w i) : x i=m := by
  have e := (sum_eq_zero_iff_of_nonneg (fun j hj => mul_nonneg (p j hj) (sq_nonneg (x j-m)))).mp h i hi
  exact sub_eq_zero.mp (sq_eq_zero_iff.mp ((mul_eq_zero.mp e).resolve_left pi.ne'))

end Collatz.R41
