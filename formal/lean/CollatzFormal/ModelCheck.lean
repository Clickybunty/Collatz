import CollatzFormal.Budget
import Mathlib.Data.Rat.Lemmas

namespace Collatz
noncomputable section

theorem denominator {w : Word} (r : Loop w) (i : ℕ) : (r.x i).den = w.q := by
  obtain ⟨hd,h⟩ := canonical r i
  rw [h]
  have e := Rat.den_div_eq_of_coprime (a := (w.z i:ℤ)) (b := (w.q:ℤ))
    (by exact_mod_cast w.qp hd) (by simpa using (w.coprime hd i).symm)
  simpa using e

theorem directions {x y a : ℕ} (p : 1 < x) (q : 0 < a) (e : 2^a*y = 3*x+1) :
    (x < y ↔ a = 1) ∧ (y < x ↔ 2 ≤ a) := by
  by_cases h : a = 1
  · rw [h,pow_one] at e
    omega
  · have l := Nat.mul_le_mul_right y (Nat.pow_le_pow_right (by decide : 0 < 2)
        (show 2 ≤ a by omega))
    norm_num at l
    omega

theorem v_one : v 1 = 2 := (uniqueStep (a := 2) (x := 1) (y := 1) (by decide) (by decide)).1.symm
theorem U_one : U 1 = 1 := (uniqueStep (a := 2) (x := 1) (y := 1) (by decide) (by decide)).2.symm
theorem fixed {x : ℕ} (o : Odd x) : U x = x ↔ x = 1 ∧ v x = 2 := by
  by_cases e : x = 1
  · simp [e,U_one,v_one]
  have h := Nat.odd_iff.mp o
  have t := directions (show 1 < x by omega) (posV o) (exactStep x)
  have := posV o
  omega

theorem posU (x : ℕ) : 0 < U x := by have := Nat.odd_iff.mp (oddU x); omega

theorem firstReturn {k n : ℕ} (hk : 1 < k) (odd : Odd n) :
    (U^[k] n = n ∧ ∀ j, 0 < j → j < k → U^[j] n ≠ n) ↔
      ∃ (w : Word) (c : Cycle w), w.k = k ∧ c.x 0 = n := by
  constructor
  · rintro ⟨ret,first⟩
    let x (i : ℕ) := U^[i] n
    have per (i : ℕ) : x (i+k) = x i := by simp [x,Function.iterate_add_apply,ret]
    have o (i : ℕ) : Odd (x i) := by
      cases i with
      | zero => exact odd
      | succ i => unfold x; rw [Function.iterate_succ_apply']; exact oddU _
    have large (i : ℕ) : 1 < x i := by
      have h := Nat.odd_iff.mp (o i)
      by_contra! hle
      have e : U^[i] n = 1 := show x i = 1 by omega
      have far : U^[k*i] n = n := by
        clear e h hle
        induction i with
        | zero => simp
        | succ j ih => rw [Nat.mul_succ,Function.iterate_add_apply,ret]; exact ih
      have ge : i ≤ k*i := by nlinarith
      have eq : n = 1 := by
        calc
          n = U^[k*i-i+i] n := by rw [Nat.sub_add_cancel ge,far]
          _ = 1 := by rw [Function.iterate_add_apply,e,Function.iterate_fixed U_one]
      exact first 1 (by decide) hk (by rw [eq]; exact U_one)
    have no (i j : ℕ) (lt : i < j) (hj : j < k) (e : x i = x j) : False := by
      apply first (j-i) (by omega) (by omega)
      calc
        _ = U^[j-i+k] n := by rw [Function.iterate_add_apply,ret]
        _ = U^[k-i] (x j) := by rw [show j-i+k = k-i+j by omega,Function.iterate_add_apply]
        _ = n := by rw [← e]; unfold x; rw [← Function.iterate_add_apply,Nat.sub_add_cancel (by omega),ret]
    let w : Word := ⟨k,fun i => v (x i),hk,fun i => posV (o i),fun i => by rw [per]⟩
    have step (i : ℕ) : 2^w.a i*x (i+1) = 3*x i+1 := by
      rw [show x (i+1) = U (x i) from Function.iterate_succ_apply' ..]
      exact exactStep _
    have inj (i j : ℕ) (hi : i < k) (hj : j < k) (e : x i = x j) : i = j := by
      rcases lt_trichotomy i j with l|l|l
      · exact False.elim (no _ _ l hj e)
      · exact l
      · exact False.elim (no _ _ l hi e.symm)
    exact ⟨w,⟨x,large,o,step,per,inj⟩,rfl,rfl⟩
  · rintro ⟨w,c,rfl,rfl⟩
    have e (i : ℕ) : U^[i] (c.x 0) = c.x i := by
      induction i with
      | zero => rfl
      | succ j ih =>
        rw [Function.iterate_succ_apply',ih]
        exact (uniqueStep (c.odd _) (c.step j)).2.symm
    refine ⟨by rw [e]; simpa using c.per 0,?_⟩
    intro j p l t
    rw [e] at t
    exact p.ne' (c.inj _ _ l (by omega) t)

namespace Cycle
variable {w : Word} (c : Cycle w)
theorem minimum (i : ℕ) (h : ∀ j, c.x i ≤ c.x j) :
    w.a i = 1 ∧ c.x i % 4 = 3 ∧ c.x (i+1) = (3*c.x i+1)/2 := by
  have e := c.step i
  have u := directions (c.large i) (w.pos i) e
  have := h (i+1)
  have a : w.a i = 1 := by have := w.pos i; omega
  rw [a,pow_one] at e
  have := Nat.odd_iff.mp (c.odd (i+1))
  omega

theorem maximum (i : ℕ) (h : ∀ j, c.x j ≤ c.x i) :
    2 ≤ w.a i ∧ ∃ t, c.x (t+1) = c.x i ∧ w.a t = 1 ∧ c.x t = (2*c.x i-1)/3 := by
  obtain ⟨t,ht⟩ := c.pred i
  have a := directions (c.large i) (w.pos i) (c.step i)
  have b := directions (c.large t) (w.pos t) (c.step t)
  have := h (i+1)
  have := h t
  have eq : w.a t = 1 := by have := w.pos t; omega
  have e := c.step t
  rw [eq,pow_one] at e
  exact ⟨by have := w.pos i; omega,t,ht,eq,by omega⟩

theorem maxPower (u v : ℕ) (b : ∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x v) (i : ℕ) :
    2^w.a i*c.x u ≤ 3*c.x v+1 := by
  apply le_trans (Nat.mul_le_mul_left _ (b (i+1)).1)
  rw [c.step]
  have := b i
  omega
end Cycle

theorem wordRealization (w : Word) (pr : Primitive w) :
    (0 < D w.a w.k ∧ D w.a w.k ∣ (B w.a w.k : ℤ)) ↔
    ∃ n : ℕ, Odd n ∧ 1 < n ∧ U^[w.k] n = n ∧
      (∀ j, 0 < j → j < w.k → U^[j] n ≠ n) ∧ (∀ i, v (U^[i] n) = w.a i) := by
  constructor
  · intro h
    obtain ⟨c⟩ := (w.G03 pr).mpr h
    have r := (firstReturn w.len (c.odd 0)).mpr ⟨w,c,rfl,rfl⟩
    refine ⟨_,c.odd 0,c.large 0,r.1,r.2,?_⟩
    intro i
    have a : U^[i] (c.x 0) = c.x i := by
      induction i with
      | zero => rfl
      | succ j ih =>
        rw [Function.iterate_succ_apply',ih]
        exact (uniqueStep (c.odd _) (c.step j)).2.symm
    rw [a]
    exact (uniqueStep (c.odd _) (c.step i)).1.symm
  · rintro ⟨n,o,_,r,h,e⟩
    obtain ⟨y,c,l,t⟩ := (firstReturn w.len o).mp ⟨r,h⟩
    have eq : y.a = w.a := by
      funext i
      have a : U^[i] n = c.x i := by
        induction i with
        | zero => exact t.symm
        | succ j ih =>
          rw [Function.iterate_succ_apply',ih]
          exact (uniqueStep (c.odd _) (c.step j)).2.symm
      rw [← e i,a]
      exact (uniqueStep (c.odd _) (c.step i)).1
    have same : y = w := by cases y; cases w; simp_all
    subst y
    exact (w.G03 pr).mp ⟨c⟩
end
end Collatz
