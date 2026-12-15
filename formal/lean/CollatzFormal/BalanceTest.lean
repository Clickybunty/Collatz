import CollatzFormal.Hit
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.NormNum

namespace Collatz
noncomputable section

def budgetAt (n k : ℕ) := S (fun i => v (U^[i] n)) k

theorem nextBudget (n k : ℕ) :
    budgetAt n (k+1) = budgetAt n k + v (U^[k] n) :=
  Finset.sum_range_succ _ _

def reachesOne (n : ℕ) := ∃ t : ℕ, C^[t] n = 1

theorem pullback {n x : ℕ} (h : reachesOne n) {t : ℕ} (e : C^[t] x = n) :
    reachesOne x := by
  obtain ⟨s,hs⟩ := h
  exact ⟨s+t, by rw [Function.iterate_add_apply,e,hs]⟩

theorem doubles {n : ℕ} (h : reachesOne n) (r : ℕ) : reachesOne (2^r*n) :=
  pullback h (halvings r n)

theorem oddParent {x n : ℕ} (h : reachesOne n) (o : Odd x) (e : 3*x+1=n) :
    reachesOne x := by
  apply pullback h (t := 1)
  simp [C,Nat.odd_iff.mp o,e]

theorem oddAt {n : ℕ} (o : Odd n) (i : ℕ) : Odd (U^[i] n) := by
  cases i with
  | zero => exact o
  | succ i => rw [Function.iterate_succ_apply']; exact oddU _

theorem oddReach {n : ℕ} (o : Odd n) :
    reachesOne n ↔ ∃ k : ℕ, U^[k] n = 1 := by
  constructor
  · rintro ⟨t,h⟩
    induction t using Nat.strong_induction_on generalizing n with
    | ind t ih =>
      by_cases a : t < v n+1
      · by_cases z : t = 0
        · exact ⟨t,by simpa [z] using h⟩
        obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero z
        have g : C^[j+1] n = 2^(v n-j)*U n := by
          rw [Function.iterate_succ_apply,show C n = 3*n+1 by simp [C,Nat.odd_iff.mp o],← exactStep n]
          have b : 2^v n*U n = 2^j*(2^(v n-j)*U n) := by
            rw [← mul_assoc,← pow_add,Nat.add_sub_of_le (by omega)]
          rw [b,halvings]
        have d := dvd_mul_of_dvd_left (dvd_pow_self 2 (show v n-j ≠ 0 by omega)) (U n)
        rw [← g,h] at d
        omega
      obtain ⟨k,hk⟩ := ih (t-(v n+1)) (by omega) (oddU n) (by
        rw [← ordinary o,← Function.iterate_add_apply,Nat.sub_add_cancel (by omega),h])
      exact ⟨k+1,by rw [Function.iterate_succ_apply,hk]⟩
  · rintro ⟨k,h⟩
    induction k generalizing n with
    | zero => exact ⟨0,by simpa using h⟩
    | succ k ih =>
      rw [Function.iterate_succ_apply] at h
      exact pullback (ih (oddU n) h) (ordinary o)

theorem noHitBudget {n : ℕ} (o : Odd n) (k : ℕ)
    (miss : ∀ i < k, U^[i] n ≠ 1) :
    3^k * 2^budgetAt n k * U^[k] n ≤ 10^k*n := by
  induction k with
  | zero => simp [budgetAt,S]
  | succ k ih =>
    have prev := ih (fun i hi => miss i (by omega))
    have low : 3 ≤ U^[k] n := by
      have := Nat.odd_iff.mp (oddAt o k)
      have := miss k (by omega)
      omega
    have g : 3*(3*U^[k] n+1) ≤ 10*U^[k] n := by omega
    rw [nextBudget,pow_add,Function.iterate_succ_apply',pow_succ 3,pow_succ 10]
    calc
      _ = 3^k * 2^budgetAt n k * (3*(2^v (U^[k] n)*U (U^[k] n))) := by ring
      _ ≤ 3^k * 2^budgetAt n k * (10*U^[k] n) := by
        rw [exactStep]
        exact Nat.mul_le_mul_left _ g
      _ ≤ _ := by linarith only [prev]

theorem prefixTest {n : ℕ} (o : Odd n) (k : ℕ)
    (heavy : 10^k*n < 3^k * 2^budgetAt n k) :
    ∃ i < k, U^[i] n = 1 := by
  by_contra! h
  have p : 0 < U^[k] n := by have := Nat.odd_iff.mp (oddAt o k); omega
  exact (not_lt_of_ge ((Nat.le_mul_of_pos_right _ p).trans (noHitBudget o k h))) heavy

theorem reachTest {n : ℕ} (o : Odd n) :
    reachesOne n ↔ ∃ k : ℕ, 10^k*n < 3^k * 2^budgetAt n k := by
  rw [oddReach o]
  constructor
  · rintro ⟨i,hi⟩
    have h := uniqueStep (x := 1) (a := 2) (by decide : Odd 1) (by decide)
    have eq (j : ℕ) : U^[i+j] n = 1 ∧ budgetAt n (i+j) = budgetAt n i + 2*j := by
      induction j with
      | zero => simp [hi]
      | succ j ih =>
        rw [← Nat.add_assoc,Function.iterate_succ_apply',nextBudget,ih.1,ih.2,← h.1,← h.2]
        exact ⟨rfl,by omega⟩
    obtain ⟨j,hj⟩ := pow_unbounded_of_one_lt (10^i*(n:ℝ)) (by norm_num : (1:ℝ)<12/10)
    have a : 10^i*n*10^j < (12:ℕ)^j := by
      rw [div_pow,lt_div_iff₀ (by positivity)] at hj
      exact_mod_cast hj
    refine ⟨i+j,?_⟩
    rw [(eq j).2,pow_add,pow_add,pow_add,pow_mul]
    have b : 0 < 3^i*2^budgetAt n i := by positivity
    calc
      _ = 10^i*n*10^j := by ring
      _ < 12^j := a
      _ ≤ (3^i*2^budgetAt n i)*12^j := Nat.le_mul_of_pos_left _ b
      _ = _ := by rw [show (12:ℕ) = 3*2^2 by decide,mul_pow]; ring
  · rintro ⟨k,hk⟩
    obtain ⟨i,_,hi⟩ := prefixTest o k hk
    exact ⟨i,hi⟩

end
end Collatz
