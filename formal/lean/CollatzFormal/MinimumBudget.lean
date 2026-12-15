import CollatzFormal.Lifts

namespace Collatz
noncomputable section

def Ground (n : ℕ) := ∀ i : ℕ, n ≤ U^[i] n

theorem affineGround (n k : ℕ) :
    n ≤ U^[k] n ↔ 2^budgetAt n k*n ≤ 3^k*n + B (fun i => v (U^[i] n)) k := by
  have e := openPath (fun i => v (U^[i] n)) (fun i => U^[i] n) k
    (fun i _ => by rw [Function.iterate_succ_apply']; exact exactStep _)
  change 2^budgetAt n k*U^[k] n = 3^k*n + _ at e
  rw [← e,Nat.mul_le_mul_left_iff (by positivity)]

theorem groundProduct {n : ℕ} (h : Ground n) (k : ℕ) :
    n^k * 2^budgetAt n k * U^[k] n ≤ (3*n+1)^k*n := by
  induction k with
  | zero => simp [budgetAt,S]
  | succ k ih =>
    have e : n*(3*U^[k] n+1) ≤ (3*n+1)*U^[k] n := by linarith only [h k]
    rw [nextBudget,Function.iterate_succ_apply',pow_succ n,pow_add,pow_succ (3*n+1)]
    calc
      _ = n^k * 2^budgetAt n k * (n*(2^v (U^[k] n)*U (U^[k] n))) := by ring
      _ ≤ n^k * 2^budgetAt n k * ((3*n+1)*U^[k] n) := by
        rw [exactStep]
        exact Nat.mul_le_mul_left _ e
      _ = (n^k * 2^budgetAt n k * U^[k] n)*(3*n+1) := by ring
      _ ≤ _ := by
        rw [mul_right_comm ((3*n+1)^k)]
        exact Nat.mul_le_mul_right _ ih

theorem groundBudget {n : ℕ} (p : 0 < n) (h : Ground n) (k : ℕ) :
    n^k * 2^budgetAt n k ≤ (3*n+1)^k := by
  exact (Nat.mul_le_mul_right_iff p).mp
    ((Nat.mul_le_mul_left _ (h k)).trans (groundProduct h k))

theorem globalToLocal {n k : ℕ} (p : 3 ≤ n)
    (hi : 10^k < 3^k * 2^budgetAt n k) :
    (3*n+1)^k < n^k * 2^budgetAt n k := by
  apply (mul_lt_mul_iff_right₀ (show 0 < 3^k by positivity)).mp
  calc
    _ = (3*(3*n+1))^k := (mul_pow _ _ _).symm
    _ ≤ (10*n)^k := Nat.pow_le_pow_left (by omega) _
    _ = 10^k * n^k := mul_pow _ _ _
    _ < 3^k * 2^budgetAt n k * n^k := Nat.mul_lt_mul_of_pos_right hi (by positivity)
    _ = _ := by ring

theorem groundExceptional {n : ℕ} (o : Odd n) (p : 1 < n) (h : Ground n) :
    Exceptional n := by
  refine ⟨o,p,fun k => ?_⟩
  by_contra! hi
  have := Nat.odd_iff.mp o
  exact (groundBudget (by omega : 0 < n) h k).not_gt (globalToLocal (by omega) hi)

theorem localBalance :
    (∀ n : ℕ, 0 < n → reachesOne n) ↔
      ∀ n : ℕ, Odd n → 1 < n → ∃ k : ℕ, (3*n+1)^k < n^k * 2^budgetAt n k := by
  constructor
  · intro all n o p
    obtain ⟨k,hk⟩ := universalBalance.mp all n o p
    exact ⟨k,globalToLocal (by have := Nat.odd_iff.mp o; omega) hk⟩
  intro test n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro p
    by_cases h : n%2 = 0
    · apply pullback (ih (n/2) (by omega) (by omega)) (t := 1)
      simp [C,h]
    have o : Odd n := Nat.odd_iff.mpr (by omega)
    by_cases z : n = 1
    · exact ⟨0,z⟩
    obtain ⟨k,hk⟩ := test n o (by omega)
    have ng : ¬ Ground n := fun g => (groundBudget p g k).not_gt hk
    unfold Ground at ng
    push Not at ng
    obtain ⟨i,hi⟩ := ng
    have r := ih _ hi (by have := Nat.odd_iff.mp (oddAt o i); omega)
    obtain ⟨j,hj⟩ := (oddReach (oddAt o i)).mp r
    exact (oddReach o).mpr ⟨j+i,by rw [Function.iterate_add_apply,hj]⟩

theorem Cycle.atMinimum {w : Word} (c : Cycle w) (u : ℕ)
    (h : ∀ i, c.x u ≤ c.x i) : Exceptional (c.x u) ∧
    ∀ k, (c.x u)^k * 2^S (w.rot u) k ≤ (3*c.x u+1)^k := by
  have eq (i : ℕ) : U^[i] (c.x u) = c.x (u+i) := by
    induction i with
    | zero => simp
    | succ i ih =>
      rw [Function.iterate_succ_apply',ih,← Nat.add_assoc]
      exact (uniqueStep (c.odd _) (c.step _)).2.symm
  have g : Ground (c.x u) := fun i => by rw [eq]; exact h _
  refine ⟨groundExceptional (c.odd u) (c.large u) g,fun k => ?_⟩
  have path : (fun i => v (U^[i] (c.x u))) = w.rot u := by
    funext i
    rw [eq]
    exact (uniqueStep (c.odd _) (c.step _)).1.symm
  have b := groundBudget (Nat.zero_lt_of_lt (c.large u)) g k
  unfold budgetAt at b
  rw [path] at b
  exact b

theorem exceptionalFirst {n : ℕ} (e : Exceptional n) :
    v n = 1 ∧ n % 4 = 3 := by
  have h := e.2.2 1
  simp [budgetAt,S] at h
  have p := posV e.1
  have z : v n = 1 := by
    by_contra ne
    have b : 2^2 ≤ 2^v n := Nat.pow_le_pow_right (by decide) (by omega)
    omega
  have f := exactStep n
  rw [z,pow_one] at f
  have := Nat.odd_iff.mp (oddU n)
  omega

end
end Collatz
