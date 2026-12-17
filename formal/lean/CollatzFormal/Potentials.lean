import CollatzFormal.ShiftRuns
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Data.ZMod.Basic

open Finset Module
noncomputable section
namespace Collatz.R31

def gap (z : ℕ → ℤ) (i s : ℕ) := z (i+s) - z i

theorem two (z : ℕ → ℤ) (i : ℕ) : gap z i 2 = gap z i 1 + gap z (i+1) 1 := by
  simp only [gap, Nat.add_assoc]
  ring

theorem chords (z : ℕ → ℤ) (i s : ℕ) :
    gap z i s = ∑ j ∈ range s, gap z (i+j) 1 := by
  simpa [gap, Nat.add_assoc] using (sum_range_sub (fun j => z (i+j)) s).symm

theorem potential (d : ℕ → ℤ) (k : ℕ) (per : ∀ i, d (i+k) = d i)
    (zero : ∑ i ∈ range k, d i = 0) (ev : ∀ i, Even (d i)) :
    ∃! z : ℕ → ℤ, z 0 = 0 ∧ (∀ i, Even (z i)) ∧ (∀ i, z (i+k) = z i) ∧
      ∀ i s, gap z i s = ∑ j ∈ range s, d (i+j) := by
  let z := fun i => ∑ j ∈ range i, d j
  have step (i : ℕ) : z (i+1) = z i + d i := sum_range_succ d i
  have base : z 0 = 0 := by simp [z]
  refine ⟨z,⟨base,?_,?_,?_⟩,?_⟩
  · intro i
    induction i with
    | zero => simp [base]
    | succ i ih => rw [step]; exact ih.add (ev i)
  · intro i
    induction i with
    | zero => simpa [z] using zero
    | succ i ih => rw [Nat.succ_add,step,ih,per,step]
  · intro i s
    rw [chords]
    exact sum_congr rfl fun j _ => by simp [gap, step]
  · intro y h
    funext i
    have e := h.2.2.2 0 i
    simpa [gap,h.1,z] using e

theorem project (z : ℕ → ℤ) (b t l r : ℕ) (A : ℕ → ℕ → ℤ) (n : ℕ → ℤ)
    (closed : z (b+l*t) = z b)
    (part : ∀ i < l, (∑ j ∈ range t, gap z (b+i*t+j) 1) = ∑ j ∈ range r, A i j*n j) :
    ∑ j ∈ range r, (∑ i ∈ range l, A i j)*n j = 0 := by
  apply R30.coupled z b t l r A n closed
  intro i hi
  exact (chords z (b+i*t) t).trans (part i hi)

theorem runChords {w : Word} (c : Cycle w) (b t L : ℕ)
    (same : ∀ i < L, w.a (b+i) = w.a (b+t+i))
    (diff : w.a (b+L) ≠ w.a (b+t+L)) :
    ∃ n : ℤ, Odd n ∧ ∀ i ≤ L,
      (∑ j ∈ range t, gap (fun p => c.x p) (b+i+j) 1) =
      2^(min (w.a (b+L)) (w.a (b+t+L))+S (w.rot b) L-S (w.rot b) i)*3^i*n := by
  obtain ⟨n,o,h⟩ := R30.cycleRun c b t L same diff
  refine ⟨n,o,fun i hi => ?_⟩
  rw [← chords,gap,show b+i+t = b+t+i by omega]
  exact h i hi

variable {k : ℕ} [NeZero k]

def defect (a : ZMod k → ℕ) : (ZMod k → ℚ) →ₗ[ℚ] (ZMod k → ℚ) where
  toFun z i := 2^a i*z (i+1)-3*z i
  map_add' x y := by funext i; simp; ring
  map_smul' t x := by funext i; simp; ring

omit [NeZero k] in
theorem edge (a : ZMod k → ℕ) (z : ZMod k → ℚ) (i j : ZMod k) (h : a i = a j) :
    defect a z j = defect a z i ↔
      2^a i*(z (j+1)-z (i+1)) = 3*(z j-z i) := by
  simp [defect,h]
  constructor <;> intro e <;> linarith

def total (a : ZMod k → ℕ) (n : ℕ) := ∑ j ∈ range n, a j

theorem invertible (a : ZMod k → ℕ) (G : (3:ℚ)^k < 2^total a k) :
    Function.Bijective (defect a) := by
  suffices hi : Function.Injective (defect a) from
    ⟨hi,LinearMap.injective_iff_surjective.mp hi⟩
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro z hz
  have st (i : ZMod k) : (2:ℚ)^a i*z (i+1) = 3*z i :=
    sub_eq_zero.mp (congrFun hz i)
  have path (n : ℕ) : (2:ℚ)^total a n*z n = 3^n*z 0 := by
    induction n with
    | zero => simp [total]
    | succ n ih =>
      rw [show total a (n+1) = total a n + a n from sum_range_succ _ _,
        pow_add, Nat.cast_succ, mul_assoc,st,mul_left_comm,ih,pow_succ]
      ring
  have e := path k
  rw [ZMod.natCast_self] at e
  have h : z 0 = 0 := by
    by_contra hn
    exact G.ne' (mul_right_cancel₀ hn e)
  funext i
  have p := path i.val
  rw [ZMod.natCast_zmod_val,h,mul_zero] at p
  exact (mul_eq_zero.mp p).resolve_left (by positivity)

variable {C : Type} [Fintype C]

def liftB (p : ZMod k → C) : (C → ℚ) →ₗ[ℚ] (ZMod k → ℚ) where
  toFun f i := f (p i)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def solve (p : ZMod k → C) (a : ZMod k → ℕ) (G : (3:ℚ)^k < 2^total a k) :=
  (LinearEquiv.ofBijective (defect a) (invertible a G)).symm.toLinearMap.comp (liftB p)

omit [Fintype C] in
theorem solved (p : ZMod k → C) (a : ZMod k → ℕ) (G : (3:ℚ)^k < 2^total a k)
    (f : C → ℚ) : defect a (solve p a G f) = liftB p f := by
  exact (LinearEquiv.ofBijective (defect a) (invertible a G)).apply_symm_apply _

theorem dimension (p : ZMod k → C) (α : C → ℕ)
    (G : (3:ℚ)^k < 2^total (α ∘ p) k) :
    finrank ℚ (LinearMap.ker ((LinearMap.proj (R := ℚ) (φ := fun _ : ZMod k => ℚ) (0 : ZMod k)).comp (solve p (α ∘ p) G))) =
      Fintype.card C - 1 := by
  let E : (C → ℚ) →ₗ[ℚ] ℚ := (LinearMap.proj (R := ℚ) (φ := fun _ : ZMod k => ℚ) (0 : ZMod k)).comp (solve p (α ∘ p) G)
  have sur : Function.Surjective E := by
    intro t
    let f : C → ℚ := fun j => 2^α j*t-3*t
    have e : solve p (α ∘ p) G f = fun _ => t := by
      apply (invertible _ G).1
      rw [solved]
      rfl
    exact ⟨f,congrFun e 0⟩
  have r := E.finrank_range_add_finrank_ker
  rw [LinearMap.range_eq_top.mpr sur,finrank_top,finrank_self,finrank_pi] at r
  change finrank ℚ (LinearMap.ker E) = _
  omega
omit [Fintype C] in
theorem faithful (p : ZMod k → C) (hp : Function.Surjective p) (a : ZMod k → ℕ)
    (G : (3:ℚ)^k < 2^total a k) : Function.Injective (solve p a G) := by
  intro f g h
  have e := congrArg (defect a) h
  rw [solved,solved] at e
  funext j
  obtain ⟨i,rfl⟩ := hp j
  exact congrFun e i

variable {w : Word} (c : Cycle w)

theorem dominance (i j : ℕ)
    (le : ∀ t < w.k, S (w.rot i) t ≤ S (w.rot j) t)
    (lt : ∃ t < w.k, S (w.rot i) t < S (w.rot j) t) :
    c.x i < c.x j := by
  have h : B (w.rot i) w.k < B (w.rot j) w.k := by
    rw [weighted,weighted]
    apply sum_lt_sum
    · intro t ht
      exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide) (le t (mem_range.mp ht)))
    obtain ⟨t,ht,hs⟩ := lt
    exact ⟨t,mem_range.mpr ht,Nat.mul_lt_mul_of_pos_left
      (Nat.pow_lt_pow_right (by decide) hs) (by positivity)⟩
  rw [R29.close c,R29.close c] at h
  exact lt_of_not_ge fun e => h.not_ge (Nat.mul_le_mul_left _ e)

theorem envelope (u i : ℕ) (hi : i ≤ w.k) (mn : c.x u ≤ c.x (u+i)) :
    max 1 ((3:ℚ)^i / 2^S (w.rot u) i) * c.x u ≤ c.x (u+i) ∧
    (c.x (u+i):ℚ) ≤ (2:ℚ)^S w.a w.k / (3^(w.k-i)*2^S (w.rot u) i) * c.x u := by
  constructor
  · rw [max_mul_of_nonneg _ _ (by positivity),one_mul,div_mul_eq_mul_div]
    refine max_le (by exact_mod_cast mn) ((div_le_iff₀ (by positivity)).mpr ?_)
    rw [mul_comm (c.x (u+i):ℚ)]
    exact_mod_cast (show 3^i*c.x u ≤ 2^S (w.rot u) i*c.x (u+i) by
      rw [R29.path c]; omega)
  · rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity),mul_comm (c.x (u+i):ℚ),mul_assoc]
    exact_mod_cast R29.prefixCap c u i hi

theorem capacity {N H U L x y C' : ℚ} {n : ℕ} (pos : 0 < N) (cap : N ≤ H)
    (lo : L*N ≤ x) (hi : y ≤ U*N) (lt : x < y) (cp : 0 < C') (eq : y-x = C'*n) :
    L < U ∧ n ≤ ⌊H*(U-L)/C'⌋₊ := by
  have h : L < U := lt_of_mul_lt_mul_right (lo.trans_lt (lt.trans_le hi)) pos.le
  refine ⟨h,Nat.le_floor ((le_div_iff₀ cp).mpr ?_)⟩
  have e := mul_le_mul_of_nonneg_right cap (sub_nonneg.mpr h.le)
  linarith

theorem grid (x N : ℕ) (hn : 0 < N) (ox : Odd x) (on' : Odd N) (lt : N < x) :
    ∃ t : ℕ, 0 < t ∧ (x:ℚ)/N = 1 + 2*t/N := by
  obtain ⟨i,hi⟩ := ox
  obtain ⟨j,hj⟩ := on'
  refine ⟨i-j,by omega,?_⟩
  have e : (x:ℚ) = N + 2*((i-j:ℕ):ℚ) := by
    exact_mod_cast (show x = N + 2*(i-j) by omega)
  rw [e,add_div,div_self (by positivity : (N:ℚ) ≠ 0)]

theorem normalized (u i : ℕ) :
    2^w.a i*((c.x (i+1):ℚ)/c.x u) = 3*((c.x i:ℚ)/c.x u)+1/(c.x u:ℚ) := by
  rw [← mul_div_assoc,← mul_div_assoc,← add_div]
  exact congrArg (fun t : ℚ => t / c.x u)
    (show (2:ℚ)^w.a i*c.x (i+1) = 3*c.x i+1 by exact_mod_cast c.step i)

theorem returnGap {N y a : ℕ} (hn : 1 < N) (lt : N < y)
    (st : 2^a*N = 3*y+1) :
    2 ≤ a ∧ (1-1/(N:ℚ))/3 ≤ (y:ℚ)/N-1 := by
  have ha : 2 ≤ a := by
    by_contra h
    have e : a = 0 ∨ a = 1 := by omega
    rcases e with e|e <;> subst a <;> simp at st <;> omega
  have h := Nat.mul_le_mul_right N (Nat.pow_le_pow_right (by decide : 0 < 2) ha)
  have he : 4*(N:ℚ) ≤ 3*y+1 := by exact_mod_cast (show 4*N ≤ 3*y+1 by omega)
  refine ⟨ha,?_⟩
  apply le_of_mul_le_mul_right _ (by positivity : (0:ℚ) < N)
  rw [div_mul_eq_mul_div,sub_mul,sub_mul,div_mul_cancel₀ _ (by positivity),
    div_mul_cancel₀ _ (by positivity)]
  linarith

theorem residue {x y X Y a b q : ℤ} (sx : a*X = 3*x+q) (sy : b*Y = 3*y+q) :
    a*b*(Y-X) = 3*(a*y-b*x)+(a-b)*q := by
  have h := congrArg (fun t => a*t) sy
  have g := congrArg (fun t => b*t) sx
  linarith only [h,g]

theorem parityCut {a b d : ℤ}
    (e : 4*a+4*b = 8*d) (hd : Odd d) : ¬ 4 ∣ a+b := by
  obtain ⟨m,hm⟩ := hd
  rintro ⟨t,ht⟩
  omega

-- Local obstruction in 12113 or 12115, with the incoming residue fixed.
theorem fiveCut {b c e : ℤ} (neg : b < 0) (pos : 0 < c) (rise : 0 < e)
    (odd : Odd c) (res : 4*c % 3 = 1) (triangle : b+4*c = 6*e)
    (width : 4*c+6*c < 54) : False := by
  obtain ⟨i,hi⟩ := odd
  omega

-- The two equal-depth pairs at 5 and 8 and the shift-two pair at 6.
theorem seventeenCut {a b d f g h : ℤ}
    (cut : a = 5 ∨ a = 11) (odd : Odd b)
    (t3 : 162+d = 4*a) (t4 : d+4*b = 6*a)
    (t6 : 6*b+f = 4*g) (t7 : f+4*h = 6*g)
    (pos : 0 < g) (cap : 4*h+6*h ≤ 571) : False := by
  obtain ⟨i,hi⟩ := odd
  omega

end Collatz.R31
