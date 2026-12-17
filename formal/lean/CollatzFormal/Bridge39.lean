import CollatzFormal.BalanceTest
import CollatzFormal.Cover36

namespace Collatz.R39

def small (n : ℕ) := n = 1 ∨ n = 2 ∨ n = 4
def ClassicalGoal := ∀ n m : ℕ, 0 < n → 0 < m → C^[m] n = n → small n
def OddGoal := ∀ n k : ℕ, Odd n → 1 < n → 0 < k → U^[k] n ≠ n
def WordGoal := ∀ (w : Word), Primitive w → Cycle w → False

theorem expand {x : ℕ} (o : Odd x) (k : ℕ) :
    C^[k + budgetAt x k] x = U^[k] x := by
  induction k with
  | zero => simp [budgetAt,S]
  | succ k ih =>
    rw [nextBudget,show k+1+(budgetAt x k+v (U^[k] x)) =
      v (U^[k] x)+1+(k+budgetAt x k) by omega,Function.iterate_add_apply,ih,
      ordinary (oddAt o k),Function.iterate_succ_apply']

theorem compress {x : ℕ} (o : Odd x) (m : ℕ) (target : Odd (C^[m] x)) :
    ∃ k, (0 < m → 0 < k) ∧ U^[k] x = C^[m] x := by
  induction m using Nat.strong_induction_on generalizing x with
  | ind m ih =>
    by_cases z : m = 0
    · exact ⟨0,by omega,by simp [z]⟩
    have a : v x+1 ≤ m := by
      by_contra! h
      obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero z
      have g : C^[j+1] x = 2^(v x-j)*U x := by
        rw [Function.iterate_succ_apply,show C x = 3*x+1 by simp [C,Nat.odd_iff.mp o],← exactStep x]
        have b : 2^v x*U x = 2^j*(2^(v x-j)*U x) := by
          rw [← mul_assoc,← pow_add,Nat.add_sub_of_le (by omega)]
        rw [b,halvings]
      have d := dvd_mul_of_dvd_left (dvd_pow_self 2 (show v x-j ≠ 0 by omega)) (U x)
      rw [← g] at d
      have ht : (C^[j+1] x)%2=1 := Nat.odd_iff.mp target
      omega
    have r : C^[m-(v x+1)] (U x) = C^[m] x := by
      rw [← ordinary o,← Function.iterate_add_apply,Nat.sub_add_cancel a]
    obtain ⟨k,_,e⟩ := ih _ (show m-(v x+1)<m by omega) (oddU x) (by rwa [r])
    exact ⟨k+1,by omega,by rw [Function.iterate_succ_apply,e,r]⟩

theorem closed {n : ℕ} (h : small n) (m : ℕ) : small (C^[m] n) := by
  induction m with
  | zero => exact h
  | succ m ih =>
    rw [Function.iterate_succ_apply']
    generalize C^[m] n = t at *
    rcases ih with rfl|rfl|rfl <;> unfold small <;> decide

theorem classicalIff : ClassicalGoal ↔ OddGoal := by
  constructor
  · intro g n k o l p h
    have s := g n _ (by omega) (by exact Nat.add_pos_left p _) ((expand o k).trans h)
    have := Nat.odd_iff.mp o
    unfold small at s
    omega
  · intro g n
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      intro m hn hm ret
      by_cases o : Odd n
      · obtain ⟨k,p,e⟩ := compress o m (by rwa [ret])
        exact Or.inl (by by_contra h; exact g n k o (by omega) (p hm) (e.trans ret))
      have even : n%2=0 := by rw [Nat.odd_iff] at o; omega
      have b : C n = n/2 := by simp [C,even]
      have s : small (C n) := ih (C n) (by omega) m (by omega) hm (by
        rw [← Function.iterate_succ_apply,Function.iterate_succ_apply',ret])
      obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hm.ne'
      rw [Function.iterate_succ_apply] at ret
      exact ret ▸ closed s j

theorem wordIff : OddGoal ↔ WordGoal := by
  classical
  constructor
  · intro g w _ c
    exact g _ _ (c.odd 0) (c.large 0) (lt_trans (by decide) w.len)
      ((firstReturn w.len (c.odd 0)).mpr ⟨w,c,rfl,rfl⟩).1
  · intro g n k o l p h
    have ex : ∃ j, 0 < j ∧ U^[j] n = n := ⟨k,p,h⟩
    have spec := Nat.find_spec ex
    have len : 1 < Nat.find ex := by
      by_contra! b
      have e := spec.2
      rw [show Nat.find ex = 1 by omega,Function.iterate_one] at e
      have := ((fixed o).mp e).1
      omega
    obtain ⟨w,c,_,_⟩ := (firstReturn len o).mp
      ⟨spec.2,fun j pos lt eq => Nat.find_min ex lt ⟨pos,eq⟩⟩
    exact g w c.primitive c

theorem target : ClassicalGoal ↔ WordGoal := classicalIff.trans wordIff

end Collatz.R39
