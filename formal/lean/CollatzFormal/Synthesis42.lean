import CollatzFormal.Inverse42
import CollatzFormal.Barrier42
import CollatzFormal.Window42
import CollatzFormal.Shell42
import CollatzFormal.Relative

namespace Collatz.R42
open Finset
noncomputable section
set_option maxHeartbeats 2000000

theorem parents {y a : ℕ} (o : Odd y) (p : 0<a) :
    (∃ x, Odd x ∧ v x=a ∧ U x=y) ↔ (2^a*y)%3=1 := by
  constructor
  · rintro ⟨x,_,rfl,rfl⟩
    rw [exactStep];omega
  · intro h
    let x := (2^a*y-1)/3
    have d := dvd_mul_of_dvd_left (dvd_pow_self 2 p.ne') y
    have e : 2^a*y=3*x+1 := by unfold x;omega
    have t := uniqueStep o e
    exact ⟨x,Nat.odd_iff.mpr (by omega),t.1.symm,t.2.symm⟩

theorem certificate {n : ℕ} (o : Odd n) :
    join n ↔ ∃ (i b : ℕ) (a : ℕ → ℕ), (∀ j<b, 0<a j) ∧
      B a b < 2^S a b*U^[i] n ∧ 2^S a b*U^[i] n < 3^b*n+B a b ∧
      3^b ∣ 2^S a b*U^[i] n-B a b := by
  constructor
  · rintro ⟨z,oz,l,i,b,e⟩
    let a := fun j => v (U^[j] z)
    have p (j : ℕ) (_ : j<b) : 0<a j := posV (oddAt oz j)
    have h := (inverseWord a n i b z o oz p).mpr ⟨e,fun _ _ => rfl⟩
    have zp : 0<z := by have := Nat.odd_iff.mp oz;omega
    refine ⟨i,b,a,p,?_⟩
    rw [h,Nat.add_sub_cancel]
    exact ⟨Nat.lt_add_of_pos_left (by positivity),
      Nat.add_lt_add_right (Nat.mul_lt_mul_of_pos_left l (by positivity)) _,dvd_mul_right _ _⟩
  · rintro ⟨i,b,a,p,l,u,z,d⟩
    have e : 2^S a b*U^[i] n=3^b*z+B a b := by omega
    have lt : z<n := by rw [e] at u; exact Nat.lt_of_mul_lt_mul_left (by omega : 3^b*z<3^b*n)
    have oz : Odd z := by
      cases b with
      | zero =>
        simp [S,B] at e
        rw [← e];exact oddAt o _
      | succ b =>
        have s : 0<S a (b+1) := by
          unfold S;rw [sum_range_succ];exact Nat.add_pos_right _ (p b (by omega))
        have ev := dvd_mul_of_dvd_left (dvd_pow_self 2 s.ne') (U^[i] n)
        rw [e] at ev
        have oddB (k : ℕ) (lk : k≤b) : Odd (B a (k+1)) := by
          induction k with
          | zero => simp [B,S]
          | succ k ih =>
            have sp : 0<S a (k+1) := by
              unfold S;rw [sum_range_succ]; exact Nat.add_pos_right _ (p k (by omega))
            rw [B]
            exact (Odd.mul (by decide : Odd (3:ℕ)) (ih (by omega))).add_even
              (even_iff_two_dvd.mpr (dvd_pow_self _ sp.ne'))
        have ev' := even_iff_two_dvd.mpr ev
        by_contra h
        have eo := Nat.not_odd_iff_even.mp h
        exact (Nat.not_odd_iff_even.mpr ev') ((eo.mul_left _).add_odd (oddB b le_rfl))
    exact ⟨z,oz,lt,i,b,((inverseWord a n i b z o oz p).mp e).1⟩

theorem splitFull : full ↔ R39.ClassicalGoal ∧ (∀ s : Schedule, s.Light → s.Jumps) := by
  rw [R39.classicalIff,← jumps]
  constructor
  · intro g
    constructor
    · intro n k o l p h
      obtain ⟨j,e⟩ := (oddReach o).mp (g n (by omega))
      have drop : ∀ t≥j, U^[t] n=1 := by
        intro t ht
        rw [← Nat.sub_add_cancel ht,Function.iterate_add_apply,e,Function.iterate_fixed U_one]
      have r (b : ℕ) : U^[k*b] n=n := by
        induction b with
        | zero => simp
        | succ b ih => rw [Nat.mul_succ,Function.iterate_add_apply,h,ih]
      have := drop _ (Nat.le_mul_of_pos_left j p)
      rw [r] at this
      omega
    · intro n o f
      have pn : 0<n := by have := Nat.odd_iff.mp o;omega
      obtain ⟨j,e⟩ := (oddReach o).mp (g n pn)
      have : j+1=j := f (by
        change U^[j+1] n=U^[j] n
        rw [Function.iterate_succ_apply',e,U_one])
      omega
  · rintro ⟨c,f⟩
    apply joinIff.mp
    intro n o l
    have h := f n o
    unfold Free Function.Injective at h
    push Not at h
    obtain ⟨i,j,e,ne⟩ := h
    have hit (a b : ℕ) (lt : a<b) (r : U^[a] n=U^[b] n) : join n := by
      have oo := oddAt o a
      have ret : U^[b-a] (U^[a] n)=U^[a] n := by
        rw [← Function.iterate_add_apply,Nat.sub_add_cancel lt.le,r]
      have v : U^[a] n=1 := by
        have := Nat.odd_iff.mp oo
        by_contra bad
        exact c _ _ oo (by omega) (by omega) ret
      exact ⟨1,by decide,l,a,0,v.symm⟩
    rcases lt_or_gt_of_ne ne with a|a
    · exact hit i j a e
    · exact hit j i a e.symm

theorem inverseSplit :
    (∀ x, R x ↔ 0<x) ↔ R39.WordGoal ∧ (∀ s : Schedule, s.Light → s.Jumps) := by
  rw [cover,splitFull,R39.target]

theorem finiteComp {n : ℕ} (o : Odd n) (k J : ℕ)
    (distinct : Set.InjOn (fun i => U^[i] n) (range k))
    (lo : ∀ i<k, 32^J≤U^[i] n) :
    1+(orbitOffset n k:ℝ)/(3^k*n) ≤ Real.exp ((tail J+edgeCost J)/3) := by
  have pos (i : ℕ) : 0<(U^[i] n:ℝ) := by
    have := Nat.odd_iff.mp (oddAt o i)
    exact_mod_cast (show 0<U^[i] n by omega)
  have np : 0<(n:ℝ) := pos 0
  have p (b : ℕ) : (2:ℝ)^budgetAt n b*(U^[b] n:ℝ)=
      3^b*n*∏ i∈range b, (1+1/(3*(U^[i] n:ℝ))) := by
    induction b with
    | zero => simp [budgetAt,S]
    | succ b ih =>
      have e : (2:ℝ)^v (U^[b] n)*(U (U^[b] n):ℝ)=3*(U^[b] n:ℝ)+1 := by
        exact_mod_cast exactStep _
      have t : 3*(U^[b] n:ℝ)+1=(U^[b] n:ℝ)*(3*(1+1/(3*(U^[b] n:ℝ)))) := by
        have := pos b;field_simp
      rw [nextBudget,pow_add,mul_assoc,Function.iterate_succ_apply',e,t,← mul_assoc,ih,
        prod_range_succ,pow_succ]
      ring
  have f : (2:ℝ)^budgetAt n k*(U^[k] n:ℝ)=3^k*n+orbitOffset n k := by
    exact_mod_cast relPath n k
  rw [p] at f
  have h := finitePath o k J distinct lo
  calc
    _ = ∏ i∈range k, (1+1/(3*(U^[i] n:ℝ))) := by
      apply mul_left_cancel₀ (show (3:ℝ)^k*n≠0 by positivity)
      rw [mul_add,mul_one,mul_div_cancel₀ _ (by positivity : (3:ℝ)^k*n≠0),f]
    _ ≤ ∏ i∈range k, Real.exp ((1/(U^[i] n:ℝ))/3) := by
      apply prod_le_prod₀ (by intros;positivity)
      intro i _
      rw [show 1+1/(3*(U^[i] n:ℝ))=1/(U^[i] n:ℝ)/3+1 by ring]
      exact Real.add_one_le_exp _
    _ ≤ _ := by rw [← Real.exp_sum,← sum_div];exact Real.exp_le_exp.mpr (by linarith)
theorem uniquePower {n k : ℕ} (o : Odd n) (above : n≤U^[k] n)
    (cut : 3^k < 2^budgetAt n k)
    (mass : (∑ i∈range k, (1:ℝ)/U^[i] n) ≤ 2) :
    budgetAt n k = Nat.log 2 (3^k)+1 := by
  have pos : 0<(n:ℝ) := by
    have := Nat.odd_iff.mp o
    exact_mod_cast (show 0<n by omega)
  have m : (∑ i∈range k, correction (U^[i] n)) ≤ (2:ℝ)/3 := by
    apply le_trans _ (div_le_div_of_nonneg_right mass (by norm_num : (0:ℝ)≤3))
    rw [sum_div]
    refine sum_le_sum fun i _ => ?_
    unfold correction
    have h := Real.log_le_sub_one_of_pos (show (0:ℝ)<1+1/(3*(U^[i] n:ℝ)) by positivity)
    convert h using 1
    ring
  have z := Real.log_le_log pos (show (n:ℝ)≤U^[k] n by exact_mod_cast above)
  have q : (2:ℝ)^budgetAt n k < 2*3^k := by
    rw [← Real.log_lt_log_iff (by positivity) (by positivity),Real.log_mul (by norm_num)
      (by positivity),Real.log_pow,Real.log_pow]
    linarith only [Real.log_two_gt_d9,logBudget o k,z,m]
  have lt : 2^budgetAt n k < 2*3^k := by exact_mod_cast q
  have lower := Nat.log_lt_of_lt_pow (by positivity : 3^k≠0) cut
  have d := Nat.lt_pow_succ_log_self (by decide : 1<2) (3^k)
  by_contra ne
  have h := Nat.pow_le_pow_right (by decide : 0<2)
    (show Nat.log 2 (3^k)+1+1 ≤ budgetAt n k by omega)
  rw [pow_succ 2 (Nat.log 2 (3^k)+1)] at h
  omega

end
end Collatz.R42
