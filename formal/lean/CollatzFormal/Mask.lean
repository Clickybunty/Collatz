import CollatzFormal.Hit

namespace Collatz
noncomputable section

/-- Last odd quotient determines all preceding valuations. -/
theorem maskIff (a : ℕ → ℕ) (n k y : ℕ) (_on' : Odd n) (oy : Odd y)
    (pa : ∀ i < k, 0 < a i) :
    2^S a k*y = 3^k*n + B a k ↔
      U^[k] n = y ∧ ∀ i < k, v (U^[i] n) = a i := by
  constructor
  · induction k generalizing y with
    | zero => simp [S,B]; omega
    | succ k ih =>
      intro e
      rw [B,show S a (k+1) = S a k+a k from Finset.sum_range_succ _ _,
        pow_add 2,pow_succ 3] at e
      have g : 2^S a k * (2^a k*y) = 3*(3^k*n+B a k)+2^S a k := by
        linarith only [e]
      have h : 2^S a k ∣ 3*(3^k*n+B a k) :=
        (Nat.dvd_add_iff_left (dvd_refl _)).mpr (g ▸ dvd_mul_right _ _)
      obtain ⟨z,hz⟩ := ((show Nat.Coprime 3 2 by decide).symm.pow_left
        (S a k)).dvd_of_dvd_mul_left h
      rw [hz] at g
      have f : 2^a k*y = 3*z+1 := by
        apply Nat.mul_left_cancel (show 0 < 2^S a k by positivity)
        linarith only [g]
      have oz : Odd z := by
        have d : 2 ∣ 3*z+1 := by
          rw [← f]
          exact dvd_mul_of_dvd_left (dvd_pow_self _ (pa k (by omega)).ne') _
        rw [Nat.odd_iff]
        omega
      obtain ⟨p,q⟩ := ih z oz (fun i hi => pa i (by omega)) hz.symm
      have r := uniqueStep oy f
      refine ⟨by rw [Function.iterate_succ_apply',p,r.2],?_⟩
      intro i hi
      by_cases t : i = k
      · rw [t,p,r.1]
      exact q i (by omega)
  · rintro ⟨rfl,hs⟩
    exact openPath a (fun i => U^[i] n) k
      (fun i hi => by rw [← hs i hi,Function.iterate_succ_apply']; exact exactStep _)

/-- Exact ordinary time, with the exponent schedule included in both directions. -/
theorem timedMask (a : ℕ → ℕ) (n k y : ℕ) (on' : Odd n) (oy : Odd y)
    (pa : ∀ i < k, 0 < a i) (hk : 0 < k) :
    2^S a k*y = 3^k*n + B a k ↔
      C^[clockAt a k - 1] n = 2*y ∧ ∀ i < k, v (U^[i] n) = a i := by
  rw [maskIff a n k y on' oy pa]
  have z : 1 ≤ clockAt a k := by unfold clockAt; omega
  suffices ∀ h : ∀ i < k, v (U^[i] n) = a i, C^[clockAt a k] n = U^[k] n by
    have e : C^[clockAt a k - 1] n = 2*y ↔ C^[clockAt a k] n = y := by
      have f := hitNext (z := C^[clockAt a k - 1] n) oy
      unfold offset at f
      rw [← Function.iterate_succ_apply' C,Nat.succ_eq_add_one,Nat.sub_add_cancel z] at f
      omega
    rw [e]
    exact and_congr_left fun h => by rw [this h]
  intro h
  have o (i : ℕ) : Odd (U^[i] n) := by
    cases i with
    | zero => exact on'
    | succ i => rw [Function.iterate_succ_apply']; exact oddU _
  have aux (i : ℕ) (hi : i ≤ k) : C^[clockAt a i] n = U^[i] n := by
    induction i with
    | zero => simp [clockAt,S]
    | succ i ih =>
      rw [clockNext,show clockAt a i+1+a i = v (U^[i] n)+1+clockAt a i by rw [h i hi]; omega,
        Function.iterate_add_apply,ih (by omega),ordinary (o i),Function.iterate_succ_apply']
  exact aux k le_rfl
end
end Collatz
