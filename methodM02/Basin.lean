import Mathlib.Tactic.Ring
import Mathlib.Logic.Function.Iterate

namespace Basin

def edge (x y a : ℕ) := 3*x+1 = 2^a*y

theorem lift {x y a : ℕ} (h : edge x y a) : edge (4*x+1) y (a+2) := by
  unfold edge at *
  rw [pow_add, mul_right_comm, ← h]
  ring

theorem family {x y a : ℕ} (h : edge x y a) (j : ℕ) :
    edge ((fun z => 4*z+1)^[j] x) y (a+2*j) := by
  induction j with
  | zero => simpa
  | succ j ih =>
    rw [Function.iterate_succ_apply', Nat.mul_succ, ← Nat.add_assoc]
    exact lift ih

theorem compatible {f : ℕ → ℕ} {a b : ℕ} (h : f a = f b) :
    f (f a) = f (f b) := congrArg f h

theorem pulled {f : ℕ → ℕ} {P : ℕ → Prop} (h : ∀ n, P (f n) ↔ P n)
    (n j : ℕ) : P (f^[j] n) ↔ P n := by
  induction j with
  | zero => rfl
  | succ j ih => rw [Function.iterate_succ_apply', h, ih]

theorem separate {f : ℕ → ℕ} {P Q : ℕ → Prop}
    (h : ∀ n, P (f n) ↔ P n) (dis : ∀ n, Q n → ¬P n)
    {x j : ℕ} (hit : Q (f^[j] x)) : ¬P x :=
  fun hx => dis _ hit ((pulled h x j).mpr hx)

def closed (B : ℕ → Prop) := ∀ x y a : ℕ, x%2=1 → y%2=1 → 0<a →
  edge x y a → B y → B x

theorem twoBack {B : ℕ → Prop} (h : closed B) (t : ℕ)
    (hy : B (18*t+13)) : B (16*t+11) := by
  have hp : B (24*t+17) :=
    h _ _ 2 (by omega) (by omega) (by decide) (by unfold edge; ring) hy
  exact h _ _ 1 (by omega) (by omega) (by decide) (by unfold edge; ring) hp

theorem minimal {B : ℕ → Prop} (h : closed B) {m : ℕ} (hm : B m)
    (lo : ∀ x, B x → m ≤ x) : m%18 ≠ 13 ∧ m%6 ≠ 5 := by
  constructor
  · intro e
    have hh := twoBack h (m/18) (by rwa [show 18*(m/18)+13=m by omega])
    have := lo _ hh
    omega
  · intro e
    have hh : B (4*(m/6)+3) := h _ m 1 (by omega) (by omega) (by decide)
      (by unfold edge; norm_num; omega) hm
    have := lo _ hh
    omega

def code (b : ℕ) : List ℕ → ℕ
  | [] => 0
  | x :: xs => x + b * code b xs

theorem unique (b : ℕ) (hb : 1 < b) (xs ys : List ℕ)
    (l : xs.length = ys.length) (hx : ∀ x ∈ xs, x < b)
    (hy : ∀ y ∈ ys, y < b) (eq : code b xs = code b ys) : xs = ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all
  | cons x xs ih =>
    cases ys with
    | nil => simp at l
    | cons y ys =>
      simp only [List.length_cons, Nat.succ.injEq] at l
      simp only [List.forall_mem_cons] at hx hy
      simp only [code] at eq
      have e := congrArg (fun z => z % b) eq
      simp only [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hx.1, Nat.mod_eq_of_lt hy.1] at e
      subst y
      have t := Nat.eq_of_mul_eq_mul_left (by omega : 0 < b) (Nat.add_left_cancel eq)
      rw [ih ys l hx.2 hy.2 t]

theorem oneSided (b : ℕ) (hb : 1 < b) (xs ys : List ℕ)
    (l : xs.length = ys.length) (hx : ∀ x ∈ xs, x < b)
    (mass : ys.sum ≤ xs.sum) (eq : code b xs = code b ys) : xs = ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all
  | cons x xs ih =>
    cases ys with
    | nil => simp at l
    | cons y ys =>
      simp only [List.length_cons, Nat.succ.injEq] at l
      simp only [List.forall_mem_cons] at hx
      simp only [List.sum_cons] at mass
      simp only [code] at eq
      have e := congrArg (fun z => z % b) eq
      simp only [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hx.1] at e
      have hq : y = x + b * (y / b) := by rw [e, Nat.mod_add_div]
      have tail : code b xs = y / b + code b ys := by
        apply Nat.eq_of_mul_eq_mul_left (by omega : 0 < b)
        rw [Nat.mul_add]
        omega
      by_cases h : y / b = 0
      · rw [h, Nat.mul_zero, Nat.add_zero] at hq
        rw [h, Nat.zero_add] at tail
        subst y
        rw [ih ys l hx.2 (by omega) tail]
      · have grow : y / b < b * (y / b) := by
          simpa using Nat.mul_lt_mul_of_pos_right hb (Nat.pos_of_ne_zero h)
        cases ys with
        | nil =>
          cases xs with
          | nil => simp [code] at tail; omega
          | cons => simp at l
        | cons z zs =>
          have he : code b xs = code b ((y/b+z)::zs) := by
            simp only [code] at tail ⊢
            omega
          simp only [List.sum_cons] at mass
          have same := ih ((y/b+z)::zs) l hx.2 (by simp only [List.sum_cons]; omega) he
          have sm := congrArg List.sum same
          simp only [List.sum_cons] at sm
          omega

end Basin
#print axioms Basin.lift
#print axioms Basin.family
#print axioms Basin.compatible
#print axioms Basin.pulled
#print axioms Basin.separate
#print axioms Basin.twoBack
#print axioms Basin.minimal
#print axioms Basin.unique
#print axioms Basin.oneSided
