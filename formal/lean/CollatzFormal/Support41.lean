import CollatzFormal.Phase40
import CollatzFormal.Length39

namespace Collatz.R41
open Finset
set_option maxHeartbeats 1500000

theorem bandHeight {w : Word} {N : ℕ} {x : ℕ → ℕ} (b : R36.boxes w N x)
    (n : 7000 ≤ N) (len : 10*(Nat.log 2 N+1)<w.k) (i : ℕ) (hi : i<w.k) :
    x i < 2^w.k ∧ U (x i) < 2^w.k := by
  obtain ⟨start,_,cells,_⟩ := b
  obtain ⟨odd,lo,_,_,_,_,up⟩ := cells i hi
  simp only [zero_add,start] at up
  have lower : 3≤x i := by
    by_cases h : i=0
    · rw [h,start]; omega
    · have := lo (by omega); omega
  have su : i ≤ S w.a i := by
    simpa [S] using sum_le_sum (s:=range i) (f:=fun _ => 1) (g:=w.a) (fun j _ => w.pos j)
  have g : (2*N)^i*x i ≤ (3*N+1)^i*N := by
    rw [mul_pow,mul_comm (2^i),mul_assoc]
    exact le_trans (Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) su))) up
  have bound : 3^i*x i ≤ 5^i*N := by
    apply le_of_mul_le_mul_left _ (show 0<(2*N)^i by positivity)
    calc
      _ = 3^i*((2*N)^i*x i) := by ring
      _ ≤ 3^i*((3*N+1)^i*N) := Nat.mul_le_mul_left _ g
      _ = (3*(3*N+1))^i*N := by rw [mul_pow,mul_assoc]
      _ ≤ (2*N*5)^i*N := Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (by omega) _)
      _ = _ := by rw [mul_pow,mul_assoc]
  have small : N^4 < 2^w.k := by
    have := Nat.pow_lt_pow_left (Nat.lt_pow_succ_log_self (by decide : 1<2) N) (by decide : (4:ℕ)≠0)
    rw [← pow_mul] at this
    exact this.trans_le (Nat.pow_le_pow_right (by decide) (by omega))
  have aux (j y : ℕ) (hj : j≤w.k) (z : 3^j*y≤5^j*N) : y<2^w.k := by
    have e : y^4 < (2^w.k)^4 := by
      apply lt_of_mul_lt_mul_left' (a:= (3^j)^4)
      calc
        _ = (3^j*y)^4 := (mul_pow _ _ _).symm
        _ ≤ (5^j*N)^4 := Nat.pow_le_pow_left z _
        _ = (5^4)^j*N^4 := by rw [mul_pow,← pow_mul,← pow_mul,mul_comm j]
        _ ≤ (3^4*2^3)^j*N^4 := Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (by decide) j)
        _ = (3^j)^4*(2^(3*j)*N^4) := by rw [mul_pow,← pow_mul,← pow_mul,← pow_mul,mul_comm 4 j,mul_assoc]
        _ < (3^j)^4*(2^(3*j)*2^w.k) := by gcongr
        _ ≤ _ := by
          rw [← pow_add,← pow_mul 2 w.k 4]
          exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide : 0<2) (by omega))
    exact lt_of_not_ge (fun h => (not_le_of_gt e) (Nat.pow_le_pow_left h _))
  have u := Nat.mul_le_mul_right (U (x i)) (Nat.pow_le_pow_right (by decide : 0<2) (posV odd))
  rw [exactStep,pow_one] at u
  refine ⟨aux i _ hi.le bound,aux (i+1) _ hi ?_⟩
  rw [pow_succ,pow_succ]
  linarith only [Nat.mul_le_mul_left (3^i) (show 3*U (x i)≤5*x i by omega),
    Nat.mul_le_mul_left 5 bound]

def support (w : Word) (x : ℕ → ℕ) :=
  ∀ i < w.k, ∀ p : ℕ, p.Prime → p≠2 → p ≤ w.k*w.k →
    ∃ j < w.k, U (x i) ≡ x j [MOD p^Nat.log p (w.k*w.k)]

def excludeSupport := ∀ w : Word, ∀ N x, 7000 ≤ N → 10*(Nat.log 2 N+1)<w.k →
  R36.boxes w N x → ¬ support w x

theorem fromBoxes {w : Word} {N : ℕ} {x : ℕ → ℕ} (b : R36.boxes w N x)
    (n : 7000 ≤ N) (len : 10*(Nat.log 2 N+1)<w.k) (s : support w x) :
    ¬ R39.ClassicalGoal := by
  have l : 7 ≤ w.k := by omega
  have sq : w.k*w.k < 2^w.k := by
    suffices ∀ k : ℕ, 7≤k → k*k<2^k from this _ l
    intro k hk
    induction k,hk using Nat.le_induction with
    | base => decide
    | succ k h ih => rw [pow_succ]; nlinarith
  have h := bandHeight b n len
  have odd (i) (hi : i<w.k) := (b.2.2.1 i hi).1
  apply R40.supportCycle (b:=w.k) (by nlinarith) x
  · intro i hi
    refine ⟨odd i hi,?_⟩
    by_cases z : i=0
    · rw [z,b.1]; omega
    · have := (b.2.2.1 i hi).2.1 (by omega); omega
  · intro i hi j hj
    have := (h i hi).2
    have := (h j hj).1
    unfold R40.gap
    omega
  · intro i hi
    have d : (∏ _j ∈ range w.k, 2:ℕ) ∣ ∏ j ∈ range w.k, R40.gap (U (x i)) (x j) := by
      apply prod_dvd_prod_of_dvd
      intro j hj
      have := Nat.odd_iff.mp (oddU (x i))
      have := Nat.odd_iff.mp (odd j (mem_range.mp hj))
      unfold R40.gap
      omega
    rw [prod_const,card_range] at d
    exact dvd_trans (pow_dvd_pow _ (Nat.log_lt_of_lt_pow' (by omega) sq).le) d
  · intro i hi p pp ne
    by_cases u : p ≤ w.k*w.k
    · obtain ⟨j,hj,t⟩ := s i hi p pp ne u
      refine ⟨j,hj,?_⟩
      unfold R40.gap
      rcases le_total (U (x i)) (x j) with a|a
      · rw [Nat.sub_eq_zero_of_le a,zero_add]; exact (Nat.modEq_iff_dvd' a).mp t
      · rw [Nat.sub_eq_zero_of_le a,add_zero]; exact (Nat.modEq_iff_dvd' a).mp t.symm
    · exact ⟨0,by omega,by rw [Nat.log_of_lt (by omega),pow_zero]; exact one_dvd _⟩

theorem supportTarget : R39.ClassicalGoal ↔ excludeSupport := by
  constructor
  · exact fun g _ _ _ n l b s => fromBoxes b n l s g
  intro g
  apply R39.target.mpr
  intro w _ c
  obtain ⟨i,_,m⟩ := exists_min_image (range w.k) c.x
    (nonempty_range_iff.mpr (by have := w.len; omega))
  let C := R36.move c i
  have lo (j) : C.x 0 ≤ C.x j := by
    change c.x (i+0) ≤ c.x (i+j)
    rw [Nat.add_zero,R36.modCycle c (i+j)]
    exact m _ (mem_range.mpr (Nat.mod_lt _ (by have := w.len; omega)))
  apply g _ _ _ (R39.min7000 C 0 lo) (R39.logBarrier C 0 lo) (R36.cycleBudget C lo).1
  intro j hj p _ _ _
  refine ⟨(j+1)%(R36.turn w i).k,Nat.mod_lt _ (by have := (R36.turn w i).len; omega),?_⟩
  rw [← (uniqueStep (C.odd _) (C.step j)).2,← R36.modCycle C (j+1)]

end Collatz.R41
