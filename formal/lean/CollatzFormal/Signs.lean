import CollatzFormal.Inner

namespace Collatz.R34

theorem difference {D x y z e : ℤ} (cop : IsCoprime 3 (D+3))
    (l : D*y=3*x+1+e) (r : D*z=3*y+1+e) :
    D+3 ∣ z-x := by
  obtain ⟨a,b,h⟩ := cop
  use a*(z-y)+b*(z-x)
  linear_combination -(z-x)*h + a*l - a*r

theorem rounded {q d L U : ℤ} (hq : 0 < q) (hd : q ∣ d) (le : d ≤ U-L) :
    d ≤ q*((U-L)/q) := by
  obtain ⟨t,rfl⟩ := hd
  exact mul_le_mul_of_nonneg_left ((Int.le_ediv_iff_mul_le hq).mpr (by rwa [mul_comm])) hq.le

theorem boundLow {D x y z e L δ : ℤ} (h0 : 0 ≤ D) (h : D ≤ 3) (xl : L ≤ x) (g : z-x ≤ δ)
    (l : D*y=3*x+1+e) (r : D*z=3*y+1+e) :
    (D+3)*(1+e) ≤ (D^2-9)*L+D^2*δ := by
  have t : D^2-9 ≤ 0 := by nlinarith
  have b := mul_le_mul_of_nonpos_left xl t
  have c := mul_le_mul_of_nonneg_left g (sq_nonneg D)
  linear_combination b + c - 3*l - D*r

theorem boundHigh {D x y z e U δ : ℤ} (h : 3 ≤ D) (zu : z ≤ U) (g : z-x ≤ δ)
    (l : D*y=3*x+1+e) (r : D*z=3*y+1+e) :
    (D+3)*(1+e) ≤ (D^2-9)*U+9*δ := by
  have b := mul_le_mul_of_nonneg_left zu (show 0 ≤ D^2-9 by nlinarith)
  linear_combination b + 9*g - 3*l - D*r

theorem attain (D x t : ℤ) :
    ∃ y z e : ℤ, z-x=(D+3)*t ∧ D*y=3*x+1+e ∧ D*z=3*y+1+e ∧
    1+e=(D-3)*x+D^2*t ∧ 1+e=(D-3)*z+9*t := by
  refine ⟨x+D*t,x+(D+3)*t,(D-3)*x+D^2*t-1,?_⟩
  constructor <;> [ring; skip]
  exact ⟨by ring,by ring,by ring,by ring⟩

theorem short77 {x y z e : ℤ} (xl : 5139 ≤ x) (zu : z ≤ 11623)
    (a : x%12=11) (b : z%12=11) (l : 2*y=3*x+1+e) (r : 2*z=3*y+1+e) :
    e ≤ -12 := by omega

def Path : List (Finset ℤ × ℤ) → ℤ → Prop
  | [], _ => True
  | (X,D)::xs, b => ∃ x ∈ X, b ≤ D*x ∧ Path xs (3*x+1)

def Greedy : List (Finset ℤ × ℤ) → ℤ → Prop
  | [], _ => True
  | (X,D)::xs, b => ∃ x ∈ X, b ≤ D*x ∧ (∀ y ∈ X, b ≤ D*y → x ≤ y) ∧ Greedy xs (3*x+1)

theorem lowerPath (xs : List (Finset ℤ × ℤ)) {a b : ℤ} (h : a ≤ b) (p : Path xs b) :
    Path xs a := by
  cases xs with
  | nil => trivial
  | cons hd tl =>
    obtain ⟨x,hx,t,r⟩ := p
    exact ⟨x,hx,h.trans t,r⟩

theorem minimal (xs : List (Finset ℤ × ℤ)) (b : ℤ) : Greedy xs b ↔ Path xs b := by
  induction xs generalizing b with
  | nil => exact Iff.rfl
  | cons hd tl ih =>
    obtain ⟨X,D⟩ := hd
    constructor
    · rintro ⟨x,hx,h,_,p⟩
      exact ⟨x,hx,h,(ih _).mp p⟩
    · rintro ⟨y,hy,h,p⟩
      let F := X.filter (fun x => b ≤ D*x)
      have fy : y ∈ F := Finset.mem_filter.mpr ⟨hy,h⟩
      have ne : F.Nonempty := ⟨y,fy⟩
      obtain ⟨hx,t⟩ := Finset.mem_filter.mp (F.min'_mem ne)
      refine ⟨F.min' ne,hx,t,fun z hz e => F.min'_le z (Finset.mem_filter.mpr ⟨hz,e⟩),?_⟩
      have := F.min'_le y fy
      exact (ih _).mpr (lowerPath tl (by linarith : 3*F.min' ne+1 ≤ 3*y+1) p)

theorem separate {ι : Type} (I : Finset ι) (w e : ι → ℚ)
    (hw : ∀ i ∈ I, 0 ≤ w i) (h : ∑ i ∈ I, w i*e i < 0) :
    ¬ ∀ i ∈ I, 0 ≤ e i := by
  intro he
  exact h.not_ge (Finset.sum_nonneg fun i hi => mul_nonneg (hw i hi) (he i hi))

theorem obstruction {a b c d p q : ℚ} (p0 : 0 ≤ p) (q0 : 0 ≤ q)
    (x : 0 ≤ p*a+q*c) (y : 0 ≤ p*b+q*d)
    {u v : ℚ} (hu : 0 ≤ u) (hv : 0 ≤ v) (l : u*a+v*b < 0) (r : u*c+v*d < 0)
    (s : p+q=1) : False := by
  have i := mul_nonneg hu x
  have j := mul_nonneg hv y
  rcases p0.eq_or_lt with h|h
  · have t : 0 < q := by linarith
    have := mul_neg_of_pos_of_neg t r
    subst p
    simp at i j
    nlinarith
  · have t := mul_neg_of_pos_of_neg h l
    have z := mul_nonpos_of_nonneg_of_nonpos q0 r.le
    linarith only [i,j,t,z]

theorem gridCost {ι : Type} (I : Finset ι) (w d m : ι → ℤ) (B : ℤ)
    (hw : ∀ i ∈ I, 0 ≤ w i) (hd : ∀ i ∈ I, 0 ≤ d i) (hm : ∀ i ∈ I, 0 ≤ m i)
    (h : ∑ i ∈ I, w i*(d i*m i) ≤ B) {j : ι} (hj : j ∈ I) (t : 0 < m j) :
    w j*d j ≤ B := by
  have le : 1 ≤ m j := t
  calc
    _ ≤ w j*(d j*m j) := by
      rw [← mul_assoc]
      exact le_mul_of_one_le_right (mul_nonneg (hw j hj) (hd j hj)) le
    _ ≤ ∑ i ∈ I, w i*(d i*m i) := Finset.single_le_sum
      (f := fun i => w i*(d i*m i))
      (fun i hi => mul_nonneg (hw i hi) (mul_nonneg (hd i hi) (hm i hi))) hj
    _ ≤ _ := h

theorem shift {D x y u v : ℤ} (h : D*v=3*u) :
    D*(y+v)-3*(x+u)-1=D*y-3*x-1 := by linarith

theorem shiftBox {x l h m r t : ℤ} (ht : m ∣ t) :
    (l ≤ x+t ∧ x+t ≤ h ∧ m ∣ x+t-r) ↔ (l-t ≤ x ∧ x ≤ h-t ∧ m ∣ x-r) := by
  rw [show x+t-r=x-r+t by ring, dvd_add_left ht]
  exact and_congr (by omega) (and_congr (by omega) Iff.rfl)

set_option maxHeartbeats 2000000 in
theorem windowA {a b c d f e g : ℤ}
    (ha : 0 ≤ a ∧ a ≤ 14) (hb : 0 ≤ b ∧ b ≤ 5)
    (hd : 0 ≤ d ∧ d ≤ 2) (hf : 0 ≤ f ∧ f ≤ 2)
    (l : e=2*(407501+48*b)-3*(271667+12*a)-1)
    (m : g=8*(152819+12*c)-3*(407501+48*b)-1)
    (r : e=2*(229229+48*d)-3*(152819+12*c)-1)
    (s : g=8*(85961+24*f)-3*(229229+48*d)-1) :
    e+g ≤ -24 := by
  have t : 8*(d-b)=3*(c-a) := by omega
  have u : 4*f-2*c=1+3*(d-b) := by omega
  have v : d-b = -3 := by omega
  omega

set_option maxHeartbeats 2000000 in
theorem windowB {a b c d f e g : ℤ}
    (_ha : 0 ≤ a ∧ a ≤ 3) (hb : 0 ≤ b ∧ b ≤ 2) (hc : 0 ≤ c ∧ c ≤ 2)
    (hd : 0 ≤ d ∧ d ≤ 3) (hf : 0 ≤ f ∧ f ≤ 2)
    (l : e=2*(42665+24*b)-3*(28447+12*a)-1)
    (m : g=4*(31993+24*c)-3*(42665+24*b)-1)
    (r : g=4*(23995+12*d)-3*(31993+24*c)-1)
    (s : e=2*(35993+24*f)-3*(23995+12*d)-1) :
    (e= -12 ∧ g=72) ∨ (e=48 ∧ g= -72) := by
  have t : 7*c=2*d+3*b+1 := by omega
  obtain ⟨cl,cu⟩ := hc
  obtain ⟨bl,bu⟩ := hb
  interval_cases c <;> interval_cases b <;> omega

theorem noWeightB (p q : ℚ) (_hp : 0 ≤ p) (_hq : 0 ≤ q) :
    ¬ (p*(-12)+q*72 < 0 ∧ p*48+q*(-72) < 0) := by
  rintro ⟨l,r⟩
  linarith

theorem exactStep {w : Word} (C : Cycle w) (j : ℕ) :
    (2:ℤ)^w.a j*C.x (j+1)-3*C.x j-1=0 := by
  have h := congrArg (fun x : ℕ => (x : ℤ)) (C.step j)
  push_cast at h
  linarith

theorem envelope {w : Word} (C : Cycle w) (N : ℕ) (hn : C.x 0=N)
    (lo : ∀ i, N ≤ C.x i) (i : ℕ) :
    3^i*N ≤ 2^S w.a i*C.x i ∧
    N^i*(2^S w.a i*C.x i) ≤ (3*N+1)^i*N := by
  induction i with
  | zero => simp [S,hn]
  | succ i ih =>
    rw [R33.nextSum, pow_add (2:ℕ), mul_assoc, C.step]
    constructor
    · rw [pow_succ]
      nlinarith only [ih.1, Nat.zero_le (2^S w.a i)]
    · calc
        _ = (N^i*2^S w.a i)*(N*(3*C.x i+1)) := by ring
        _ ≤ (N^i*2^S w.a i)*((3*N+1)*C.x i) :=
          Nat.mul_le_mul_left _ (by nlinarith [lo i])
        _ = (3*N+1)*(N^i*(2^S w.a i*C.x i)) := by ring
        _ ≤ (3*N+1)*((3*N+1)^i*N) := Nat.mul_le_mul_left _ ih.2
        _ = _ := by ring

theorem floorStable {v t : ℚ} {m : ℤ} (lo : m ≤ v) (hi : v < m+1) :
    ⌊v+(t : ℚ)⌋ = m+⌊t⌋ ∨ ⌊v+t⌋ = m+⌊t⌋+1 := by
  have a := Int.floor_le t
  have b := Int.lt_floor_add_one t
  have c := Int.floor_le (v+t)
  have d := Int.lt_floor_add_one (v+t)
  have h : m+⌊t⌋ ≤ ⌊v+t⌋ := by
    by_contra! h
    have g : ⌊v+t⌋+1 ≤ m+⌊t⌋ := by omega
    have g' : (⌊v+t⌋:ℚ)+1 ≤ m+(⌊t⌋:ℚ) := by exact_mod_cast g
    linarith
  have k : ⌊v+t⌋ ≤ m+⌊t⌋+1 := by
    by_contra! h
    have g : m+⌊t⌋+2 ≤ ⌊v+t⌋ := by omega
    have g' : (m:ℚ)+(⌊t⌋:ℚ)+2 ≤ (⌊v+t⌋:ℚ) := by exact_mod_cast g
    linarith
  omega

theorem transferFloor {a b c : ℚ} {t : ℤ} (lo : a ≤ b) (hi : b ≤ c)
    (same : ⌊a⌋=⌊c⌋) : ⌊b+(t:ℚ)⌋=⌊c⌋+t := by
  rw [Int.floor_add_intCast]
  have h := Int.floor_mono lo
  have g := Int.floor_mono hi
  omega

theorem twoBranches {e f : ℤ} (h : (e= -12 ∧ f=72) ∨ (e=48 ∧ f= -72)) :
    ¬ (0 ≤ e ∧ 0 ≤ f) := by omega

theorem grid77middle {x y z : ℤ} (xl : 5139 ≤ x) (zu : z ≤ 11623)
    (a : x%3=2) (b : z%4=3) (yl : 7709 ≤ y) (yu : y ≤ 7748) (yr : y%12=11)
    (l : 5*y=3*x+2*z) (p : 3*x+1 ≤ 2*y) : False := by omega

set_option maxHeartbeats 3000000 in
theorem cycleB {w : Word} (C : Cycle w) (hn : C.x 0 = 16367)
    (lo : ∀ i, 16367 ≤ C.x i) (s : S w.a 80 = 126)
    (word : w.a 79=4 ∧ w.a 80=1 ∧ w.a 81=2 ∧ w.a 82=2 ∧ w.a 83=1 ∧ w.a 84=2) : False := by
  obtain ⟨a79,a80,a81,a82,a83,a84⟩ := word
  have h79 := C.step 79
  rw [a79] at h79
  norm_num at h79
  have o80 := Nat.odd_iff.mp (C.odd 80)
  have h80 := C.step 80
  rw [a80] at h80
  norm_num at h80
  have o81 := Nat.odd_iff.mp (C.odd 81)
  have h81 := C.step 81
  rw [a81] at h81
  norm_num at h81
  have o82 := Nat.odd_iff.mp (C.odd 82)
  have h82 := C.step 82
  rw [a82] at h82
  norm_num at h82
  have o83 := Nat.odd_iff.mp (C.odd 83)
  have h83 := C.step 83
  rw [a83] at h83
  norm_num at h83
  have o84 := Nat.odd_iff.mp (C.odd 84)
  have h84 := C.step 84
  rw [a84] at h84
  norm_num at h84
  have o85 := Nat.odd_iff.mp (C.odd 85)
  have b80 := envelope C 16367 hn lo 80
  rw [s] at b80
  have q80 : 28438 ≤ C.x 80 ∧ C.x 80 ≤ 28483 := by
    constructor
    · by_contra! h
      have m := Nat.mul_le_mul_left (2^126) (show C.x 80 ≤ 28437 by clear * - h; omega)
      exact (by decide : ¬ 3^80*16367 ≤ 2^126*28437) (b80.1.trans m)
    · by_contra! h
      have m := Nat.mul_le_mul_left (16367^80) (Nat.mul_le_mul_left (2^126) (show 28484 ≤ C.x 80 by clear * - h; omega))
      exact (by decide : ¬ 16367^80*(2^126*28484) ≤ 49102^80*16367) (m.trans b80.2)
  let t80 := ((C.x 80 : ℤ)-28447)/12
  have v80 : 0 ≤ t80 ∧ t80 ≤ 3 ∧ (C.x 80:ℤ)=28447+12*t80 := by
    unfold t80
    clear * - q80 h79 h80 o81
    omega
  have b81 := envelope C 16367 hn lo 81
  rw [R33.nextSum w.a 80, a80, s] at b81
  have q81 : 42657 ≤ C.x 81 ∧ C.x 81 ≤ 42726 := by
    constructor
    · by_contra! h
      have m := Nat.mul_le_mul_left (2^127) (show C.x 81 ≤ 42656 by clear * - h; omega)
      exact (by decide : ¬ 3^81*16367 ≤ 2^127*42656) (b81.1.trans m)
    · by_contra! h
      have m := Nat.mul_le_mul_left (16367^81) (Nat.mul_le_mul_left (2^127) (show 42727 ≤ C.x 81 by clear * - h; omega))
      exact (by decide : ¬ 16367^81*(2^127*42727) ≤ 49102^81*16367) (m.trans b81.2)
  let t81 := ((C.x 81 : ℤ)-42665)/24
  have v81 : 0 ≤ t81 ∧ t81 ≤ 2 ∧ (C.x 81:ℤ)=42665+24*t81 := by
    unfold t81
    clear * - q81 h80 h81 o82
    omega
  have b82 := envelope C 16367 hn lo 82
  rw [R33.nextSum w.a 81, a81, R33.nextSum w.a 80, a80, s] at b82
  have q82 : 31993 ≤ C.x 82 ∧ C.x 82 ≤ 32045 := by
    constructor
    · by_contra! h
      have m := Nat.mul_le_mul_left (2^129) (show C.x 82 ≤ 31992 by clear * - h; omega)
      exact (by decide : ¬ 3^82*16367 ≤ 2^129*31992) (b82.1.trans m)
    · by_contra! h
      have m := Nat.mul_le_mul_left (16367^82) (Nat.mul_le_mul_left (2^129) (show 32046 ≤ C.x 82 by clear * - h; omega))
      exact (by decide : ¬ 16367^82*(2^129*32046) ≤ 49102^82*16367) (m.trans b82.2)
  let t82 := ((C.x 82 : ℤ)-31993)/24
  have v82 : 0 ≤ t82 ∧ t82 ≤ 2 ∧ (C.x 82:ℤ)=31993+24*t82 := by
    unfold t82
    clear * - q82 h81 h82 o83
    omega
  have b83 := envelope C 16367 hn lo 83
  rw [R33.nextSum w.a 82, a82, R33.nextSum w.a 81, a81, R33.nextSum w.a 80, a80, s] at b83
  have q83 : 23995 ≤ C.x 83 ∧ C.x 83 ≤ 24034 := by
    constructor
    · by_contra! h
      have m := Nat.mul_le_mul_left (2^131) (show C.x 83 ≤ 23994 by clear * - h; omega)
      exact (by decide : ¬ 3^83*16367 ≤ 2^131*23994) (b83.1.trans m)
    · by_contra! h
      have m := Nat.mul_le_mul_left (16367^83) (Nat.mul_le_mul_left (2^131) (show 24035 ≤ C.x 83 by clear * - h; omega))
      exact (by decide : ¬ 16367^83*(2^131*24035) ≤ 49102^83*16367) (m.trans b83.2)
  let t83 := ((C.x 83 : ℤ)-23995)/12
  have v83 : 0 ≤ t83 ∧ t83 ≤ 3 ∧ (C.x 83:ℤ)=23995+12*t83 := by
    unfold t83
    clear * - q83 h82 h83 o84
    omega
  have b84 := envelope C 16367 hn lo 84
  rw [R33.nextSum w.a 83, a83, R33.nextSum w.a 82, a82, R33.nextSum w.a 81, a81, R33.nextSum w.a 80, a80, s] at b84
  have q84 : 35992 ≤ C.x 84 ∧ C.x 84 ≤ 36052 := by
    constructor
    · by_contra! h
      have m := Nat.mul_le_mul_left (2^132) (show C.x 84 ≤ 35991 by clear * - h; omega)
      exact (by decide : ¬ 3^84*16367 ≤ 2^132*35991) (b84.1.trans m)
    · by_contra! h
      have m := Nat.mul_le_mul_left (16367^84) (Nat.mul_le_mul_left (2^132) (show 36053 ≤ C.x 84 by clear * - h; omega))
      exact (by decide : ¬ 16367^84*(2^132*36053) ≤ 49102^84*16367) (m.trans b84.2)
  let t84 := ((C.x 84 : ℤ)-35993)/24
  have v84 : 0 ≤ t84 ∧ t84 ≤ 2 ∧ (C.x 84:ℤ)=35993+24*t84 := by
    unfold t84
    clear * - q84 h83 h84 o85
    omega
  clear * - v80 v81 v82 v83 v84 h80 h81 h82 h83
  refine twoBranches (e := 0) (f := 0) ?_ ⟨le_rfl,le_rfl⟩
  apply windowB (a:=t80) (b:=t81) (c:=t82) (d:=t83) (f:=t84)
    ⟨v80.1,v80.2.1⟩ ⟨v81.1,v81.2.1⟩ ⟨v82.1,v82.2.1⟩ ⟨v83.1,v83.2.1⟩ ⟨v84.1,v84.2.1⟩
  all_goals simp only [← v80.2.2, ← v81.2.2, ← v82.2.2, ← v83.2.2, ← v84.2.2]; omega

theorem lattice {D x y z e h : ℤ} (cop : IsCoprime 3 (D+3))
    (l : D*y=3*x+1+e) (r : D*z=3*y+1+e) (same : h ∣ z-x) :
    lcm h (D+3) ∣ z-x := lcm_dvd same (difference cop l r)

def BoxB (x y z u v : ℤ) : Prop :=
  (28447 ≤ x ∧ x ≤ 28483 ∧ (x-28447)%12=0) ∧
  (42665 ≤ y ∧ y ≤ 42713 ∧ (y-42665)%24=0) ∧
  (31993 ≤ z ∧ z ≤ 32041 ∧ (z-31993)%24=0) ∧
  (23995 ≤ u ∧ u ≤ 24031 ∧ (u-23995)%12=0) ∧
  (35993 ≤ v ∧ v ≤ 36041 ∧ (v-35993)%24=0)

def ErrorsB (x y z u v : ℤ) : ℤ × ℤ × ℤ × ℤ :=
  (2*y-3*x-1,4*z-3*y-1,4*u-3*z-1,2*v-3*u-1)

theorem witnessesB :
    (BoxB 28447 42665 32017 24031 36041 ∧
     ErrorsB 28447 42665 32017 24031 36041 = (-12,72,72,-12)) ∧
    (BoxB 28459 42713 32017 23995 36017 ∧
     ErrorsB 28459 42713 32017 23995 36017 = (48,-72,-72,48)) ∧
    (BoxB 28447 42689 32017 24019 36041 ∧
     ErrorsB 28447 42689 32017 24019 36041 = (36,0,24,24)) ∧
    (BoxB 28459 42689 32017 24019 36041 ∧
     ErrorsB 28459 42689 32017 24019 36041 = (0,0,24,24)) ∧
    (BoxB 28447 42665 31993 23995 35993 ∧
     (ErrorsB 28447 42665 31993 23995 35993).2.2 = (0,0)) := by
  norm_num [BoxB, ErrorsB]

theorem projectB {x y z u v e g : ℤ} (box : BoxB x y z u v)
    (link : ErrorsB x y z u v = (e,g,g,e)) :
    (e= -12 ∧ g=72) ∨ (e=48 ∧ g= -72) := by
  unfold BoxB at box
  simp [ErrorsB] at link
  apply windowB (a:=(x-28447)/12) (b:=(y-42665)/24) (c:=(z-31993)/24)
    (d:=(u-23995)/12) (f:=(v-35993)/24) <;> omega

end Collatz.R34
