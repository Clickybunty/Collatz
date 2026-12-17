import CollatzFormal.Signs

namespace Collatz.R35
open Finset

theorem gridPoint (a m l u : ℚ) (hm : 0 < m) (gap : m ≤ u-l) :
    ∃ t : ℤ, l ≤ a+m*t ∧ a+m*t ≤ u := by
  let t := ⌈(l-a)/m⌉
  have h : (l-a)/m ≤ (t:ℚ) := Int.le_ceil _
  have g : (t:ℚ) < (l-a)/m+1 := Int.ceil_lt_add_one _
  have p := (div_le_iff₀ hm).mp h
  have q := (lt_div_iff₀ hm).mp (show (t:ℚ)-1 < (l-a)/m by linarith)
  exact ⟨t,by linarith,by linarith⟩

theorem late {i r : ℕ} (a : ℚ) (m : ℚ) (hm : 0 < m)
    (width : m ≤ 18*3^r) (lateStart : 6+54*3^r ≤ i)
    (T R U : ℕ → ℚ)
    (ht : ∀ j ≤ r, 1 ≤ T j)
    (hr : ∀ j ≤ r, 0 ≤ R j ∧ R j ≤ (j:ℚ)/3)
    (hu : ∀ j ≤ r, ((i:ℚ)+j)/3 ≤ U j) :
    ∃ t : ℤ, ∀ j ≤ r, 2 ≤ T j*(a+m*t+R j) ∧ a+m*t+R j ≤ U j := by
  have b : (6:ℚ)+54*3^r ≤ (i:ℚ) := by exact_mod_cast lateStart
  obtain ⟨t,h,g⟩ := gridPoint a m 2 (i/3:ℚ) hm (by linarith)
  refine ⟨t,fun j hj => ?_⟩
  have e := hr j hj
  constructor
  · have z := ht j hj
    nlinarith [mul_nonneg (sub_nonneg.mpr z) (show 0 ≤ a+m*t+R j by linarith)]
  · linarith [hu j hj]

theorem anchor {w : Word} (C : Cycle w) (N p d : ℕ)
    (lo : ∀ i, N ≤ C.x i) :
    3^d*C.x p ≤ 2^S (fun i => w.a (p+i)) d * C.x (p+d) ∧
    N^d*(2^S (fun i => w.a (p+i)) d*C.x (p+d)) ≤ (3*N+1)^d*C.x p := by
  induction d with
  | zero => simp [S]
  | succ d ih =>
    rw [R33.nextSum, pow_add (2:ℕ), mul_assoc, ← Nat.add_assoc, C.step]
    constructor
    · rw [pow_succ]
      nlinarith only [ih.1, Nat.zero_le (2^S (fun i => w.a (p+i)) d)]
    · calc
        _ = (N^d*2^S (fun i => w.a (p+i)) d)*(N*(3*C.x (p+d)+1)) := by ring
        _ ≤ (N^d*2^S (fun i => w.a (p+i)) d)*((3*N+1)*C.x (p+d)) :=
          Nat.mul_le_mul_left _ (by nlinarith [lo (p+d)])
        _ = (3*N+1)*(N^d*(2^S (fun i => w.a (p+i)) d*C.x (p+d))) := by ring
        _ ≤ (3*N+1)*((3*N+1)^d*C.x p) := Nat.mul_le_mul_left _ ih.2
        _ = _ := by ring

theorem rankSum (x : ℕ → ℤ) (N : ℤ) (k : ℕ)
    (h : ∀ j < k, N+2*j ≤ x j) :
    (k:ℤ)*(N+k-2) ≤ ∑ j ∈ range k, (x j-1) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [sum_range_succ]
    have b := ih (fun j hj => h j (by omega))
    have c := h k (by omega)
    push_cast
    nlinarith

theorem assignmentDual {ι σ : Type} [DecidableEq σ] (I : Finset ι) (V : Finset σ)
    (f : ι → σ) (u : ι → ℚ) (v : σ → ℚ) (cost : ι → σ → ℚ)
    (inj : Set.InjOn f I) (mem : ∀ i ∈ I, f i ∈ V)
    (pos : ∀ s ∈ V, 0 ≤ v s) (edge : ∀ i ∈ I, cost i (f i) ≤ u i + v (f i)) :
    ∑ i ∈ I, cost i (f i) ≤ ∑ i ∈ I, u i + ∑ s ∈ V, v s := by
  have sub : I.image f ⊆ V := by
    intro x h
    obtain ⟨i,hi,rfl⟩ := mem_image.mp h
    exact mem i hi
  calc
    _ ≤ ∑ i ∈ I, (u i+v (f i)) := sum_le_sum edge
    _ = ∑ i ∈ I, u i + ∑ s ∈ I.image f, v s := by rw [sum_add_distrib,sum_image inj]
    _ ≤ _ := add_le_add le_rfl (sum_le_sum_of_subset_of_nonneg sub (fun s hs _ => pos s hs))

theorem thread (x D b : ℕ → ℤ) (k : ℕ) :
    ∑ i ∈ range k, b i*(x i-1) =
    (∑ i ∈ range k, b i*((4-D i)*x (i+1)+(D i*x (i+1)-3*x i-1))) +
    4*(∑ i ∈ range k, b i*(x i-x (i+1))) := by
  rw [mul_sum, ← sum_add_distrib]
  exact sum_congr rfl fun i _ => by ring

theorem pathBalance (x D : ℕ → ℤ) (k : ℕ) :
    ∑ i ∈ range k, (x i-1) =
    (∑ i ∈ range k, (4-D i)*x (i+1)) + 4*(x 0-x k) +
    ∑ i ∈ range k, (D i*x (i+1)-3*x i-1) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [sum_range_succ,sum_range_succ,sum_range_succ,ih]
    ring

theorem zeroTrap (x D : ℕ → ℤ) (k : ℕ)
    (balance : ∑ i ∈ range k, (x i-1) =
      (∑ i ∈ range k, (4-D i)*x (i+1))+4*(x 0-x k))
    (pos : ∀ i < k, 3*x i+1 ≤ D i*x (i+1)) :
    ∀ i < k, D i*x (i+1)=3*x i+1 := by
  have z : ∑ i ∈ range k, (D i*x (i+1)-3*x i-1) = 0 := by
    linarith [pathBalance x D k]
  intro j hj
  have t := single_le_sum (f:=fun i => D i*x (i+1)-3*x i-1)
    (s:=range k) (fun i hi => by linarith [pos i (mem_range.mp hi)]) (mem_range.mpr hj)
  linarith [pos j hj]

theorem dust {w : Word} (C : Cycle w) (j : ℕ) :
    4*(2^S w.a j*C.x j) = 2^S w.a (j+1)*C.x (j+1)+2^S w.a j*(C.x j-1) := by
  rw [R33.nextSum,pow_add (2:ℕ),mul_assoc (2^S w.a j) (2^w.a j),C.step,← Nat.mul_add]
  rw [show 3*C.x j+1+(C.x j-1)=4*C.x j by have := C.large j; omega]
  ring

theorem dustSum {w : Word} (C : Cycle w) (k : ℕ) :
    4^k*C.x 0 = 2^S w.a k*C.x k +
      ∑ j ∈ range k, 4^(k-1-j)*2^S w.a j*(C.x j-1) := by
  induction k with
  | zero => simp [S]
  | succ k ih =>
    rw [pow_succ, mul_comm (4^k),mul_assoc,ih,mul_add,dust,sum_range_succ,mul_sum]
    have h : (∑ j ∈ range k, 4^(k+1-1-j)*2^S w.a j*(C.x j-1)) =
        ∑ j ∈ range k, 4*(4^(k-1-j)*2^S w.a j*(C.x j-1)) := by
      refine sum_congr rfl fun j hj => ?_
      have t := mem_range.mp hj
      rw [show k+1-1-j=k-1-j+1 by omega,pow_succ]
      ring
    rw [h]
    simp only [Nat.add_sub_cancel, Nat.sub_self,pow_zero,one_mul]
    ring

theorem scaleStep {x y c D t : ℤ} (h : D*y=3*x+c) :
    D*(t*y)=3*(t*x)+t*c := by linear_combination t*h

theorem localFive {x y c : ℤ} (hx : x%8=3) (hy : y%8=7)
    (step : 2*y=3*x+c) (p : c>0) : 5 ≤ c := by omega

theorem sharpLate {i r : ℕ} (a : ℚ) (m : ℚ) (hm : 0 < m)
    (width : m ≤ 18*3^r) (lateStart : 54*3^r ≤ i) :
    ∃ t : ℤ, 0 < a+m*t ∧ a+m*t ≤ (i:ℚ)/3 := by
  have b : (54:ℚ)*3^r ≤ (i:ℚ) := by exact_mod_cast lateStart
  obtain ⟨t,h,g⟩ := gridPoint a m 0 (i/3:ℚ) hm (by linarith)
  rcases h.eq_or_lt with he|hl
  · refine ⟨t+1,?_⟩
    push_cast
    constructor <;> linarith
  · exact ⟨t,hl,g⟩

theorem dustRatio {x : ℚ} (h : 1 < x) :
    0 < (x-1)/(4*x) ∧ (x-1)/(3*x)=4/3*((x-1)/(4*x)) := by
  have hx : 0 < x := by linarith
  exact ⟨div_pos (by linarith) (by linarith),by field_simp⟩

theorem noCyclicPotential (v : ℕ → ℚ) {k : ℕ} (hk : 0 < k)
    (per : v k=v 0) (dec : ∀ i < k, v (i+1)<v i) : False := by
  have h : ∀ j ≤ k, v j ≤ v 0 := by
    intro j
    induction j with
    | zero => exact fun _ => le_rfl
    | succ j ih =>
      intro e
      exact (dec j e).le.trans (ih (by omega))
  have g := dec (k-1) (by omega)
  rw [Nat.sub_add_cancel hk,per] at g
  exact g.not_ge (h _ (by omega))

theorem cDifference {x y u v c d D : ℤ} (l : D*y=3*x+c) (r : D*v=3*u+d) :
    D*(y-v)=3*(x-u)+(c-d) := by linear_combination l-r

theorem asymm {x y D e : ℤ} (h : D*y=3*x+1+e) :
    x-1=(4-D)*y+4*(x-y)+e := by linear_combination h

set_option maxHeartbeats 4000000 in
theorem window20A {a b c d f e g : ℤ}
    (ha : 0 ≤ a ∧ a ≤ 2) (hb : 0 ≤ b ∧ b ≤ 4) (hc : 0 ≤ c ∧ c ≤ 2)
    (hf : 0 ≤ f ∧ f ≤ 3)
    (l : e=4*(311155+12*b)-3*(414881+24*a)-1)
    (m : g=2*(466745+24*c)-3*(311155+12*b)-1)
    (r : e=4*(350059+12*d)-3*(466745+24*c)-1)
    (s : g=2*(525089+24*f)-3*(350059+12*d)-1) :
    e+g ≤ -48 := by
  obtain ⟨cl,cu⟩ := hc
  interval_cases c <;> omega

set_option maxHeartbeats 4000000 in
theorem strict35 {a b c d f e g : ℤ}
    (ha : 0 ≤ a ∧ a ≤ 4) (hb : 0 ≤ b ∧ b ≤ 6)
    (hd : 0 ≤ d ∧ d ≤ 8) (hf : 0 ≤ f ∧ f ≤ 2)
    (l : e=4*(338383+12*b)-3*(451177+24*a)-1)
    (m : g=2*(507563+12*c)-3*(338383+12*b)-1)
    (r : g=2*(761345+24*d)-3*(507563+12*c)-1)
    (s : e=4*(571021+48*f)-3*(761345+24*d)-1) :
    -2*(e+g) ≤ -24 := by
  obtain ⟨fl,fu⟩ := hf
  obtain ⟨al,au⟩ := ha
  interval_cases f <;> interval_cases a <;> omega

set_option maxHeartbeats 4000000 in
theorem gap35 {a b c d f e g : ℤ}
    (ha : 0 ≤ a ∧ a ≤ 9) (hb : 0 ≤ b ∧ b ≤ 7) (hc : 0 ≤ c ∧ c ≤ 5)
    (l : e=2*(478073+24*b)-3*(318719+12*a)-1)
    (m : g=4*(358561+24*c)-3*(478073+24*b)-1)
    (r : g=4*(268927+12*d)-3*(358561+24*c)-1)
    (s : e=2*(403385+24*f)-3*(268927+12*d)-1) :
    -2*(e+g) ≠ 0 := by
  intro eq
  obtain ⟨cl,cu⟩ := hc
  interval_cases c <;> omega

set_option maxHeartbeats 6000000 in
theorem window20B {a b c d f e g : ℤ}
    (ha : 0 ≤ a ∧ a ≤ 3) (hb : 0 ≤ b ∧ b ≤ 5) (hc : 0 ≤ c ∧ c ≤ 8)
    (hd : 0 ≤ d ∧ d ≤ 5) (hf : 0 ≤ f ∧ f ≤ 9)
    (l : e=4*(76063+12*b)-3*(101417+24*a)-1)
    (m : g=2*(114083+12*c)-3*(76063+12*b)-1)
    (r : g=2*(171137+24*d)-3*(114083+12*c)-1)
    (s : e=4*(128347+12*f)-3*(171137+24*d)-1) :
    ¬ (0 ≤ e ∧ 0 ≤ g) := by
  intro t
  obtain ⟨al,au⟩ := ha
  obtain ⟨bl,bu⟩ := hb
  interval_cases a <;> interval_cases b <;> omega

theorem noWeight20B (p q : ℚ) (hp : 0 ≤ p) (hq : 0 ≤ q) :
    ¬ (p*144+q*(-12)<0 ∧ p*(-216)+q*72<0) := by
  rintro ⟨l,r⟩
  exact R34.obstruction (p:=3/5) (q:=2/5) (a:=144) (b:= -12) (c:= -216) (d:=72)
    (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) hp hq l r (by norm_num)

theorem cycleMass {w : Word} (C : Cycle w) :
    ∑ i ∈ range w.k, ((C.x i:ℤ)-1) =
    ∑ i ∈ range w.k, (4-(2:ℤ)^w.a i)*C.x (i+1) := by
  have t := pathBalance (fun i => (C.x i:ℤ)) (fun i => (2:ℤ)^w.a i) w.k
  have p := C.per 0
  rw [zero_add] at p
  have z : ∑ i ∈ range w.k, ((2:ℤ)^w.a i*C.x (i+1)-3*C.x i-1) = 0 :=
    sum_eq_zero fun i _ => R34.exactStep C i
  rw [z,p] at t
  simpa using t

theorem shiftOperator {x y u v c d P A D : ℤ}
    (l : D*y=A*x+c*P) (r : D*v=A*u+d*P) :
    D*(y-v)=A*(x-u)+(c-d)*P := by linear_combination l-r

theorem dual79 {x y z : ℤ} (a : x=119 ∨ x=323) (b : y=179 ∨ y=323)
    (c : z=293 ∨ z=389) (inj : x≠y) : 4-13*79+x+y+z ≤ -132 := by omega

theorem pairGap {x y z u v e g : ℤ}
    (l : 2*y=3*x+1+e) (m : 4*z=3*y+1+g)
    (r : 4*u=3*z+1+g) (s : 2*v=3*u+1+e) :
    2*y+2*v+4*(x-v)-(x+y+z+u-4) = -2*(e+g) := by omega

theorem commonStrip {a b front back oldL oldU x : ℚ}
    (l : oldL ≤ a) (u : b ≤ oldU) (hl : back ≤ a) (hu : b ≤ front) :
    (oldL ≤ x ∧ x ≤ oldU ∧ a ≤ x ∧ x ≤ front ∧ back ≤ x ∧ x ≤ b) ↔
    (a ≤ x ∧ x ≤ b) := by
  constructor
  · exact fun h => ⟨h.2.2.1,h.2.2.2.2.2⟩
  · exact fun h => ⟨l.trans h.1,h.2.trans u,h.1,h.2.trans hu,hl.trans h.1,h.2⟩

theorem stripStable {l u x y d z t : ℤ} (pos : 0 < d)
    (hx : x-d < l ∧ l ≤ x) (hy : y ≤ u ∧ u < y+d)
    (grid : d ∣ z-x) (last : d ∣ y-x) :
    (l+t ≤ z+t ∧ z+t ≤ u+t) ↔ (x ≤ z ∧ z ≤ y) := by
  have g : d ∣ z-y := by
    rw [show z-y = (z-x)-(y-x) by ring]
    exact dvd_sub grid last
  constructor
  · intro h
    constructor
    · by_contra! p
      have b : d ∣ x-z := by
        rw [show x-z = -(z-x) by ring]
        exact dvd_neg.mpr grid
      have := Int.le_of_dvd (show 0 < x-z by omega) b
      omega
    · by_contra! p
      have := Int.le_of_dvd (show 0 < z-y by omega) g
      omega
  · omega

theorem distinctSlope {a b c d t u : ℚ} (ne : a ≠ c)
    (x : a*t+b=c*t+d) (y : a*u+b=c*u+d) : t=u := by
  have h : (a-c)*(t-u)=0 := by linear_combination x-y
  exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_left (sub_ne_zero.mpr ne))

end Collatz.R35
