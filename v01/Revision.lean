import CollatzFormal.Quota47
import Mathlib.Logic.Function.Iterate
namespace Revision
open Collatz

theorem back (n : ℕ) (h : C n % 3 = 0) : n % 3 = 0 ∧ n = 2 * C n := by
  unfold C at *
  by_cases q : n % 2 = 0
  · rw [ite_eq_left q] at h ⊢
    omega
  · rw [ite_eq_right q] at h
    omega

theorem chain (n j : ℕ) (h : C^[j] n % 3 = 0) :
    n % 3 = 0 ∧ n = 2^j * C^[j] n := by
  induction j with
  | zero => simpa
  | succ j ih =>
    rw [Function.iterate_succ_apply'] at *
    obtain ⟨h₁,h₂⟩ := back _ h
    obtain ⟨h₃,h₄⟩ := ih h₁
    exact ⟨h₃, by rw [pow_succ, mul_assoc, ← h₂]; exact h₄⟩

theorem noThree (n j : ℕ) (a : 0 < n) (b : 0 < j) (r : C^[j] n = n) :
    n % 3 ≠ 0 := by
  intro e
  have f := (chain n j (by rwa [r])).2
  rw [r] at f
  have g : 1 < 2^j := Nat.one_lt_two_pow b.ne'
  have := Nat.mul_lt_mul_of_pos_right g a
  rw [one_mul] at this
  omega

theorem oddImage (n : ℕ) : U n % 3 ≠ 0 := by
  intro h
  have k : 3 ∣ 2^v n * U n := dvd_mul_of_dvd_right (Nat.dvd_of_mod_eq_zero h) _
  rw [exactStep] at k
  omega

theorem lastDepth {N y a : ℕ} (gt : N < y) (e : 3*y+1 = 2^a*N) :
    2 ≤ a := by
  by_contra! h
  rcases (show a=0 ∨ a=1 by omega) with rfl|rfl <;> norm_num at e <;> omega

theorem fall (n a : ℕ) : C^[a] (2^a*n) = n := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [Function.iterate_succ_apply, pow_succ', mul_assoc]
    have h : ∀ t, C (2*t) = t := by intro t; unfold C; split <;> omega
    rw [h, ih]

theorem four {N y a : ℕ} (gt : N < y) (e : 3*y+1 = 2^a*N) :
    ∃ b, C^[b] (3*y+1) = 4*N := by
  have h := lastDepth gt e
  obtain ⟨b,hb⟩ := Nat.exists_eq_add_of_le h
  refine ⟨b, ?_⟩
  rw [e,hb,add_comm,pow_add,mul_assoc]
  exact fall (4*N) b

theorem newPredecessor {x N a : ℕ} (h : 3*x+1 = 2^a*N) (t : x % 3 = 0) :
    3*(64*x+21)+1 = 2^(a+6)*N ∧ (64*x+21)%3=0 ∧ (64*x+21)%2=1 ∧ x<64*x+21 := by
  refine ⟨?_,by omega,by omega,by omega⟩
  rw [pow_add,mul_right_comm,← h]
  ring

theorem knownFour : C^[3] 4 = 4 := by decide

open Collatz.R47 Collatz.R46
set_option maxHeartbeats 6000000 in
theorem threshold {w : Word} (c : Cycle w) (mn : ∀ i, c.x 0 ≤ c.x i)
    (big : 1500000000 ≤ c.x 0) : 79335 ≤ w.k ∧ 358 ≤ excess c ∧ 141 ≤ excess c := by
  have l : 2^50508 < 3^31867 := by decide +kernel
  have h : (3*1500000000+1)^47468 < 2^75235*1500000000^47468 := by decide +kernel
  have m := fun i => big.trans (mn i)
  have a := (sector c m (by decide) (by decide : 0<31867) (Or.inl l)).1 l
  have b := (sector c m (by decide) (by decide : 0<47468) (Or.inr h)).2 h
  have z := (relative c mn (by omega)).1
  have eq : w.k+47468*(50508*w.k)+31867*(47468*total w.a 0 w.k)=
      47468*(31867*total w.a 0 w.k)+31867*(75235*w.k) := by ring
  omega
end Revision
#print axioms Revision.back
#print axioms Revision.chain
#print axioms Revision.noThree
#print axioms Revision.oddImage
#print axioms Revision.lastDepth
#print axioms Revision.fall
#print axioms Revision.four
#print axioms Revision.newPredecessor
#print axioms Revision.knownFour
#print axioms Revision.threshold
