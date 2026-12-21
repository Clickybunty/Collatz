import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Data.Nat.Log
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.BigOperators.Ring.Finset

noncomputable section
namespace Collatz

def C (n : ℕ) := if n % 2 = 0 then n / 2 else 3*n+1
def v (n : ℕ) := multiplicity 2 (3*n+1)
def U (n : ℕ) := (3*n+1) / 2^v n

theorem exactStep (x : ℕ) : 2^v x * U x = 3*x+1 :=
  Nat.mul_div_cancel' (pow_multiplicity_dvd 2 (3*x+1))

theorem oddU (x : ℕ) : Odd (U x) := by
  rw [Nat.odd_iff]
  have h : ¬ 2 ∣ U x := by
    intro hd
    apply pow_succ_multiplicity_not_dvd (p := 2) (n := 3*x+1) (by omega)
    rw [pow_succ]
    exact dvd_trans (Nat.mul_dvd_mul_left (2^v x) hd) (dvd_of_eq (exactStep x))
  omega

theorem posV {x : ℕ} (h : Odd x) : 0 < v x := by
  have e := exactStep x
  have o := oddU x
  rw [Nat.odd_iff] at h o
  by_contra! h0
  rw [show v x = 0 by omega, pow_zero, one_mul] at e
  omega

theorem uniqueStep {x a y : ℕ} (o : Odd y) (e : 2^a*y = 3*x+1) :
    a = v x ∧ y = U x := by
  have aux : ∀ {i j m n : ℕ}, Odd m → 2^i*m = 2^j*n → j ≤ i := by
    intro i j m n hm he
    by_contra! h
    obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le (show i+1 ≤ j by omega)
    rw [hd,pow_add,pow_succ,mul_assoc,mul_assoc] at he
    have := Nat.mul_left_cancel (by positivity) he
    rw [Nat.odd_iff] at hm
    omega
  have eq := e.trans (exactStep x).symm
  have h := le_antisymm (aux (oddU x) eq.symm) (aux o eq)
  subst a
  exact ⟨rfl,Nat.mul_left_cancel (by positivity) eq⟩

theorem ordinary {x : ℕ} (h : Odd x) : C^[v x + 1] x = U x := by
  have half (a y : ℕ) : C^[a] (2^a*y) = y := by
    induction a with
    | zero => simp
    | succ i ih =>
      rw [Function.iterate_succ_apply, pow_succ, mul_right_comm]
      simpa [C] using ih
  rw [Function.iterate_succ_apply, show C x = 3*x+1 by simp [C,Nat.odd_iff.mp h]]
  simpa only [exactStep] using half (v x) (U x)

structure Word where
  k : ℕ
  a : ℕ → ℕ
  len : 1 < k
  pos : ∀ i, 0 < a i
  per : ∀ i, a (i+k) = a i

def Primitive (w : Word) : Prop :=
  ∀ i j, i < w.k → j < w.k → (∀ n, w.a (i+n) = w.a (j+n)) → i = j

structure Cycle (w : Word) where
  x : ℕ → ℕ
  large : ∀ i, 1 < x i
  odd : ∀ i, Odd (x i)
  step : ∀ i, 2^w.a i*x (i+1) = 3*x i+1
  per : ∀ i, x (i+w.k) = x i
  inj : ∀ i j, i < w.k → j < w.k → x i = x j → i = j

structure Loop (w : Word) where
  x : ℕ → ℚ
  pos : ∀ i, 0 < x i
  step : ∀ i, 2^w.a i*x (i+1) = 3*x i+1
  per : ∀ i, x (i+w.k) = x i

theorem extrema {α : Type} [LinearOrder α] (x : ℕ → α) {k : ℕ} (hk : 1 < k) :
    ∃ i < k, ∃ j < k, ∀ n < k, x i ≤ x n ∧ x n ≤ x j := by
  let s := (Finset.range k).image x
  have mem (n : ℕ) (h : n < k) : x n ∈ s := Finset.mem_image_of_mem x (Finset.mem_range.mpr h)
  have ne : s.Nonempty := ⟨_,mem 0 (by omega)⟩
  obtain ⟨i,hi,ei⟩ := Finset.mem_image.mp (s.min'_mem ne)
  obtain ⟨j,hj,ej⟩ := Finset.mem_image.mp (s.max'_mem ne)
  refine ⟨i,Finset.mem_range.mp hi,j,Finset.mem_range.mp hj,?_⟩
  intro n hn
  rw [ei,ej]
  exact ⟨s.min'_le _ (mem n hn),s.le_max' _ (mem n hn)⟩
end Collatz
