import CollatzFormal.Recovery

namespace Collatz.R33

theorem glue {J E : Type} [Zero E] {X : J → Type} (R : (j : J) → X j → E → Prop)
    (h : ∀ j, ∃ x, R j x 0) : ∃ f : (j : J) → X j, ∀ j, R j (f j) 0 :=
  ⟨fun j => Classical.choose (h j), fun j => Classical.choose_spec (h j)⟩

theorem same {D x y z t : ℤ} (h : D*(t-y) = 3*(z-x)) :
    D*y-3*x-1 = D*t-3*z-1 := by linarith

theorem elimCut {D F A B x y z p q b c e : ℤ}
    (l : D*y = A*x+p+b*e) (r : F*z = B*y+q+c*e) :
    (c*D+b*B)*y = c*(A*x+p)+b*(F*z-q) := by
  linear_combination c*l - b*r

theorem residue {D F A B x y z p q b c e m u v : ℤ}
    (l : D*y = A*x+p+b*e) (r : F*z = B*y+q+c*e)
    (hx : m ∣ x-u) (hz : m ∣ z-v) :
    m ∣ (c*D+b*B)*y - (c*(A*u+p)+b*(F*v-q)) := by
  rw [elimCut l r]
  obtain ⟨i,hi⟩ := hx
  obtain ⟨j,hj⟩ := hz
  use c*A*i+b*F*j
  linear_combination c*A*hi + b*F*hj

theorem inner40 {x y z e : ℤ}
    (xl : 13158 ≤ x) (xu : x ≤ 13192) (xr : x % 18 = 17)
    (zl : 29605 ≤ z) (zu : z ≤ 29687) (zr : z % 24 = 17)
    (l : 2*y = 3*x+1+e) (r : 2*z = 3*y+1+e) : False := by
  have h : 5*y = 3*x+2*z := by linarith
  omega

theorem inner134 {x y z e : ℤ}
    (hx : x = 13043 ∨ x = 13127) (hz : z = 29411 ∨ z = 29495 ∨ z = 29579)
    (l : 2*y = 3*x+1+e) (r : 2*z = 3*y+1+e) : False := by
  omega

theorem witnesses :
    (2*(19763:ℤ) = 3*13175+1) ∧ (2*(29609:ℤ) = 3*19739+1) ∧
    (2*(19763:ℤ) = 3*13175+1+0) ∧ (2*(29657:ℤ) = 3*19763+1+24) := by
  decide

theorem dual {I J : Type} [Fintype I] [Fintype J]
    (M : I → J → ℤ) (t : J → ℤ) (r lam : I → ℤ) (m : ℤ)
    (eq : ∀ i, r i = ∑ j, M i j * t j)
    (ker : ∀ j, m ∣ ∑ i, lam i * M i j) :
    m ∣ ∑ i, lam i * r i := by
  simp_rw [eq, Finset.mul_sum, ← mul_assoc]
  rw [Finset.sum_comm]
  apply Finset.dvd_sum
  intro j _
  rw [← Finset.sum_mul]
  exact dvd_mul_of_dvd_left (ker j) _

theorem twoRows {x y e f : ℤ}
    (_hx : x = 14611 ∨ x = 14623)
    (hy : y = 13163 ∨ y = 13175 ∨ y = 13187)
    (r : 128*x = 243*7699+251+183*e+68*f)
    (s : 512*56293 = 2187*y+2579+2127*e+452*f) : False := by
  have h : (128*x-(243*7699+251))*2 - 3*(512*56293-(2187*y+2579)) =
      5*(-1203*e-244*f) := by linear_combination 2*r - 3*s
  omega

theorem block {x u v y D e : ℤ} (a : 2*u = 3*x+1) (b : 2*v = 3*u+1)
    (d : D*y = 3*v+1+e) : 4*D*y = 27*x+19+4*e := by
  linear_combination 9*a + 6*b + 4*d

theorem four {x y z t u e : ℤ} (a : 16*y=27*x+19+4*e)
    (b : 16*z=27*y+19+4*e) (c : 16*t=27*z+19+4*e)
    (d : 16*u=27*t+19+4*e) : 5 ∣ u-x := by
  use 57+12*e-4*y-2*z-t+43*x-3*u
  linear_combination 8*a + 4*b + 2*c + d

theorem high {x y : ℤ} (a : 32*y = 27*x+19) : 5 ∣ y-x-2 := by omega

inductive Walk : ℤ → ℤ → ℕ → Prop where
  | nil (x : ℤ) : Walk x x 0
  | low {x y z : ℤ} {n : ℕ} : Walk x y n → 5 ∣ z-y → Walk x z n
  | up {x y z : ℤ} {n : ℕ} : Walk x y n → 32*z = 27*y+19 → Walk x z (n+1)

theorem accumulated {x y : ℤ} {n : ℕ} (h : Walk x y n) :
    5 ∣ y-x-2*(n:ℤ) := by
  induction h with
  | nil => simp
  | low _ _ ih => omega
  | up _ h ih => have := high h; omega

theorem closed {x : ℤ} {n : ℕ} (h : Walk x x n) : 5 ∣ n := by
  have := accumulated h
  omega

def geom (a : ℤ) : ℕ → ℤ
  | 0 => 0
  | n+1 => a * geom a n + 1

theorem repeatAffine (a b x : ℤ) (n : ℕ) :
    (fun t => a*t+b)^[n] x = a^n*x + geom a n*b := by
  induction n with
  | zero => simp [geom]
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih, geom, pow_succ]
    ring

theorem geometric (a : ℤ) (n : ℕ) : (a-1)*geom a n = a^n-1 := by
  induction n with
  | zero => simp [geom]
  | succ n ih =>
    rw [geom,pow_succ]
    linear_combination a*ih

theorem kill {a b c e x m : ℤ} {n : ℕ} (h : m ∣ geom a n) :
    m ∣ (fun t => a*t+(b+c*e))^[n] x - x := by
  rw [repeatAffine]
  obtain ⟨t,ht⟩ := h
  use t*((a-1)*x+(b+c*e))
  rw [← mul_assoc, ← ht]
  linear_combination -x * geometric a n

theorem minConflict {x y z : ℤ} (xl : 13158 ≤ x) (xu : x ≤ 13192)
    (xr : x % 18 = 17) (zl : 29605 ≤ z) (zu : z ≤ 29687)
    (zr : z % 24 = 17) (h : 5*y = 3*x+2*z) : False := by omega

theorem translateConflict {x y z e a b c : ℤ}
    (ab : 2*b = 3*a) (bc : 2*c = 3*b)
    (xl : 13158 ≤ x-a) (xu : x-a ≤ 13192) (xr : (x-a) % 18 = 17)
    (zl : 29605 ≤ z-c) (zu : z-c ≤ 29687) (zr : (z-c) % 24 = 17)
    (l : 2*y = 3*x+1+e) (r : 2*z = 3*y+1+e) : False := by
  exact inner40 (y := y-b) (e := e) xl xu xr zl zu zr (by linarith) (by linarith)

theorem identityNotSum : 5 ∣ (1:ℤ)^2-1 ∧ ¬ 5 ∣ geom 1 2 := by decide

theorem nextSum (a : ℕ → ℕ) (i : ℕ) : S a (i+1) = S a i + a i := by
  simp [S, Finset.sum_range_succ]

theorem forward {w : Word} (C : Cycle w) (hn : C.x 0 = 4991)
    (lo : ∀ i, 4991 ≤ C.x i) (i : ℕ) :
    3^i*4991 ≤ 2^S w.a i*C.x i ∧
    4991^i*(2^S w.a i*C.x i) ≤ 14974^i*4991 := by
  induction i with
  | zero => simp [S,hn]
  | succ i ih =>
    rw [nextSum, pow_add (2:ℕ), mul_assoc, C.step]
    constructor
    · rw [pow_succ]
      nlinarith only [ih.1, Nat.zero_le (2^S w.a i)]
    · calc
        _ = (4991^i*2^S w.a i)*(4991*(3*C.x i+1)) := by ring
        _ ≤ (4991^i*2^S w.a i)*(14974*C.x i) :=
          Nat.mul_le_mul_left _ (by have := lo i; omega)
        _ = 14974*(4991^i*(2^S w.a i*C.x i)) := by ring
        _ ≤ 14974*(14974^i*4991) := Nat.mul_le_mul_left _ ih.2
        _ = _ := by ring

set_option maxHeartbeats 800000 in
theorem cycle40 {w : Word} (C : Cycle w) (hn : C.x 0 = 4991)
    (lo : ∀ i, 4991 ≤ C.x i) (s : S w.a 40 = 62)
    (a : w.a 38 = 1) (b : w.a 39 = 1) (c : w.a 40 = 1)
    (d : w.a 41 = 1) (f : w.a 42 = 2) : False := by
  have hx := forward C hn lo 40
  have hz := forward C hn lo 42
  have s' : S w.a 42 = 64 := by
    rw [nextSum w.a 41, nextSum w.a 40]
    omega
  rw [s] at hx
  rw [s'] at hz
  norm_num at hx hz
  have ha := C.step 38
  have hb := C.step 39
  have hc := C.step 40
  have hd := C.step 41
  have hf := C.step 42
  rw [a] at ha
  rw [b] at hb
  rw [c] at hc
  rw [d] at hd
  rw [f] at hf
  norm_num at ha hb hc hd hf
  have ox := Nat.odd_iff.mp (C.odd 40)
  have ot := Nat.odd_iff.mp (C.odd 43)
  apply minConflict (x := C.x 40) (y := C.x 41) (z := C.x 42) <;> omega

theorem ascentCut {A D X Y Z e : ℤ}
    (l : D*Y = A*X+(A-D)*e) (r : D*Z = A*Y+(A-D)*e)
    (hx : D ∣ X) (hz : A ∣ Z) (cop : IsCoprime (A+D) (A*D)) :
    A*D ∣ Y := by
  obtain ⟨i,hi⟩ := hx
  obtain ⟨j,hj⟩ := hz
  obtain ⟨u,v,h⟩ := cop
  use u*(i+j)+v*Y
  linear_combination u*l - u*r + u*A*hi + u*D*hj - Y*h

theorem ascentImpossible {A D X Y Z e : ℤ}
    (l : D*Y = A*X+(A-D)*e) (r : D*Z = A*Y+(A-D)*e)
    (hx : D ∣ X) (hz : A ∣ Z) (cop : IsCoprime (A+D) (A*D))
    (p : 0 < Y) (q : Y < A*D) : False :=
  (not_le.mpr q) (Int.le_of_dvd p (ascentCut l r hx hz cop))

theorem splitErrors (A D : ℤ) :
    D*(4*A+2*D) = A*(6*D)+(A-D)*(-2*D) ∧
    D*(6*A) = A*(4*A+2*D)+(A-D)*(-4*A) := by
  constructor <;> ring

theorem lift25 {x y e : ℤ} (l : 16*y=27*x+19+4*e) (d : 5 ∣ e) :
    25 ∣ 5*y-5*(2*x+4) := by omega

theorem positiveJoin {x y z e : ℤ}
    (xl : 5139 ≤ x) (xu : x ≤ 5165) (xr : x % 12 = 11)
    (yl : 7709 ≤ y) (yu : y ≤ 7748) (yr : y % 12 = 11)
    (zl : 11563 ≤ z) (zu : z ≤ 11623) (zr : z % 12 = 11)
    (l : 2*y=3*x+1+e) (r : 2*z=3*y+1+e) :
    (x=5147 ∧ y=7715 ∧ z=11567 ∧ e= -12) ∨
    (x=5159 ∧ y=7727 ∧ z=11579 ∧ e= -24) := by
  have t : 5*y=3*x+2*z := by linarith
  omega

theorem positiveWitness :
    2*(7739:ℤ)=3*5159+1 ∧ 2*(11591:ℤ)=3*7727+1 ∧
    2*(7727:ℤ)=3*5147+1+12 ∧ 2*(11591:ℤ)=3*7727+1+0 ∧
    2*(7715:ℤ)=3*5147+1-12 ∧ 2*(11567:ℤ)=3*7715+1-12 ∧
    2*(7727:ℤ)=3*5159+1-24 ∧ 2*(11579:ℤ)=3*7727+1-24 := by decide

theorem positiveGrid {x y z e : ℤ}
    (xl : 5139 ≤ x) (xu : x ≤ 5165) (xr : x % 12 = 11)
    (yl : 7709 ≤ y) (yu : y ≤ 7748) (yr : y % 12 = 11)
    (zl : 11563 ≤ z) (zu : z ≤ 11623) (zr : z % 12 = 11)
    (l : 2*y=3*x+1+e) (r : 2*z=3*y+1+e) (h : 0 < 1+e) : False := by
  have := positiveJoin xl xu xr yl yu yr zl zu zr l r
  omega

end Collatz.R33
