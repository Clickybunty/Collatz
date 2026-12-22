import CollatzFormal.Dust50
import Mathlib.Tactic.FieldSimp
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue

namespace Collatz.R51
open Finset
set_option maxHeartbeats 1500000

theorem pair (a b z y n : ℕ) (e : 2^a*y=3*z+1) (f : 2^b*n=3*y+1) :
    2^(a+b)*n=9*z+2^a+3 := by
  rw [pow_add,mul_assoc,f]
  nlinarith

theorem split (q d a b z y n x : ℕ) (e : 2^a*y=3*z+1) (f : 2^b*n=3*y+1) :
    (2:ℤ)^(d+(a+b))*n-3^(q+2)*x =
    9*(2^d*z-3^q*x)+2^d*(2^a+3) := by
  have h : (2:ℤ)^(a+b)*n=9*z+2^a+3 := by exact_mod_cast pair a b z y n e f
  rw [pow_add,mul_assoc,h,pow_add]
  ring

theorem shift {α : Type} [AddCommGroup α] (u : ℕ → α) (k : ℕ) (h : u k=u 0) :
    ∑ i ∈ range k, u (i+1) = ∑ i ∈ range k, u i := by
  exact add_right_cancel ((sum_range_succ' u k).symm.trans ((sum_range_succ u k).trans (by rw [h])))

theorem cyclePrice {w : Word} (c : Cycle w) (p : ℕ → ℤ) :
    ∑ i ∈ range w.k, (p (c.x i)-p (U (c.x i))) = 0 := by
  have e : ∀ i, U (c.x i) = c.x (i+1) :=
    fun i => (uniqueStep (c.odd (i+1)) (c.step i)).2.symm
  simp_rw [e,sum_sub_distrib]
  exact sub_eq_zero.mpr (shift (fun i => p (c.x i)) w.k (by simp [show c.x w.k=c.x 0 by simpa using c.per 0])).symm

theorem oddCost (k : ℕ) (x y : ℕ → ℕ)
    (hx : ∀ i, Odd (x i)) (hy : ∀ i, Odd (y i)) :
    ∃ d : ℕ, (∑ i ∈ range k, |(x i : ℤ)-y i|) = 2*d := by
  induction k with
  | zero => exact ⟨0,by simp⟩
  | succ k ih =>
    obtain ⟨d,h⟩ := ih
    obtain ⟨a,ha⟩ := hx k
    obtain ⟨b,hb⟩ := hy k
    rw [sum_range_succ,h,ha,hb]
    push_cast
    by_cases t : a ≥ b
    · exact ⟨d+(a-b),by rw [abs_of_nonneg (by omega)]; omega⟩
    · exact ⟨d+(b-a),by rw [abs_of_nonpos (by omega)]; omega⟩

theorem edge (x y N a : ℕ) (l : 1<N) (h : N≤x) (o : Odd x) (p : Odd y)
    (e : 2^a*y=3*x+1) :
    (3/(y:ℚ)-2/x)*((3*(N:ℚ)+1)/y-4*N/x) ≥ 0 := by
  have hx : (0:ℚ)<x := by exact_mod_cast (show 0<x by omega)
  have hy : (0:ℚ)<y := by exact_mod_cast (show 0<y by obtain ⟨b,hb⟩ := p; omega)
  have hn : (1:ℚ)<N := by exact_mod_cast l
  have hh : (N:ℚ)≤x := by exact_mod_cast h
  have ha := posV o
  rw [← (uniqueStep p e).1] at ha
  by_cases t : a=1
  · rw [t,pow_one] at e
    have eq : 2*(y:ℚ)=3*x+1 := by exact_mod_cast e
    apply mul_nonneg_of_nonpos_of_nonpos
    · field_simp
      linarith
    · field_simp
      nlinarith [congrArg ((N:ℚ)*·) eq]
  · have g : 4*y ≤ 3*x+1 := by
      rw [← e]
      exact Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide : 0<2) (show 2≤a by omega))
    have eq : 4*(y:ℚ)≤3*x+1 := by exact_mod_cast g
    apply mul_nonneg
    · field_simp
      linarith
    · field_simp
      nlinarith [mul_le_mul_of_nonneg_left eq (show (0:ℚ)≤N by positivity)]

theorem spread (u : ℕ → ℚ) (k : ℕ) (N m : ℚ) (l : 1<N) (per : u k=u 0)
    (avg : ∑ i ∈ range k, u i = k*m)
    (gap : ∀ i, (3*u (i+1)-2*u i)*((3*N+1)*u (i+1)-4*N*u i) ≥ 0) :
    (N-1)*k*m^2 ≤ 5*(7*N+1)*∑ i ∈ range k, (u i-m)^2 := by
  have h := sum_nonneg (s := range k) (fun i _ =>
    add_nonneg (mul_nonneg (by norm_num : (0:ℚ)≤2) (gap i))
      (mul_nonneg (show 0≤18*N+2 by linarith) (sq_nonneg (u i+u (i+1)-2*m))))
  have g : ∑ i ∈ range k, u (i+1)^2 = ∑ i ∈ range k, u i^2 :=
    shift (fun i => u i^2) k (by simp [per])
  simp only [show ∀ x y : ℚ, 2*((3*y-2*x)*((3*N+1)*y-4*N*x))+(18*N+2)*(x+y-2*m)^2 =
    (34*N+2)*x^2+(36*N+8)*y^2-(72*N+8)*m*x-(72*N+8)*m*y+(72*N+8)*m^2 by intros; ring,
    sum_add_distrib,sum_sub_distrib,← mul_sum,g,shift u k per,avg,sum_const,card_range,nsmul_eq_mul] at h
  simp only [sub_sq,sum_sub_distrib,sum_add_distrib,← sum_mul,← mul_sum,avg,sum_const,card_range,nsmul_eq_mul]
  linarith only [h]

theorem cycleSpread {w : Word} (c : Cycle w) (N : ℕ) (m : ℚ)
    (l : 1<N) (h : ∀ i, N≤c.x i)
    (avg : ∑ i ∈ range w.k, 1/(c.x i:ℚ) = w.k*m) :
    ((N:ℚ)-1)*w.k*m^2 ≤ 5*(7*(N:ℚ)+1)*∑ i ∈ range w.k, (1/(c.x i:ℚ)-m)^2 := by
  apply spread (fun i => 1/(c.x i:ℚ)) _ _ _ (by exact_mod_cast l) _ avg
  · intro i
    simpa only [← mul_div_assoc,mul_one] using edge _ _ N _ l (h i) (c.odd i) (c.odd (i+1)) (c.step i)
  · simp [show c.x w.k=c.x 0 by simpa using c.per 0]

def cut (t x : ℕ) : ℤ := if x ≤ t then 1 else 0

theorem area (x H : ℕ) (h : x≤H) :
    ∑ t ∈ range H, cut t x = (H:ℤ)-x := by
  induction H, h using Nat.le_induction with
  | base =>
    rw [sub_self]
    exact sum_eq_zero fun t ht => ite_eq_right (not_le.mpr (mem_range.mp ht))
  | succ H h ih =>
    rw [sum_range_succ,ih,cut,ite_eq_left h]
    omega

theorem modulus (s : Finset ℕ) (f : ℕ → ℤ)
    (h : ∀ i ∈ s, ∀ j ∈ s, f i ≤ 0 ∨ 0 ≤ f j) :
    |∑ i ∈ s, f i| = ∑ i ∈ s, |f i| := by
  by_cases a : ∀ i ∈ s, f i ≤ 0
  · rw [abs_of_nonpos (sum_nonpos a),← sum_neg_distrib]
    exact sum_congr rfl fun i hi => (abs_of_nonpos (a i hi)).symm
  push Not at a
  obtain ⟨i,hi,fi⟩ := a
  have b : ∀ j ∈ s, 0 ≤ f j := fun j hj => (h i hi j hj).resolve_left (not_le.mpr fi)
  rw [abs_of_nonneg (sum_nonneg b)]
  exact sum_congr rfl fun j hj => (abs_of_nonneg (b j hj)).symm

theorem sortedArea (x y : ℕ → ℕ) (H k : ℕ) (hx : Monotone x) (hy : Monotone y)
    (b : ∀ i < k, x i ≤ H ∧ y i ≤ H) :
    ∑ t ∈ range H, |∑ i ∈ range k, (cut t (x i)-cut t (y i))| =
    ∑ i ∈ range k, |(x i:ℤ)-y i| := by
  have h : ∀ t, |∑ i ∈ range k, (cut t (x i)-cut t (y i))| =
      ∑ i ∈ range k, |cut t (x i)-cut t (y i)| := by
    intro t
    apply modulus
    intro i _ j _
    unfold cut
    rcases le_total i j with g|g
    · have := hy g
      split_ifs <;> omega
    · have := hx g
      split_ifs <;> omega
  simp_rw [h]
  rw [sum_comm]
  refine sum_congr rfl fun i hi => ?_
  obtain ⟨a,c⟩ := b i (mem_range.mp hi)
  rw [← modulus (range H) (fun t => cut t (x i)-cut t (y i)),sum_sub_distrib,area _ _ a,area _ _ c]
  · rw [show (H:ℤ)-x i-(H-y i) = -((x i:ℤ)-y i) by ring,abs_neg]
  · intro j _ l _
    unfold cut
    split_ifs <;> omega

theorem hallLoss (I : Finset ℕ) (T : ℕ → ℕ) (B : Finset ℕ)
    (inj : Set.InjOn T ↑I) (sub : I.image T ⊆ B) : I.card ≤ B.card :=
  (card_image_of_injOn inj).symm.le.trans (card_le_card sub)

theorem tangent (x m B : ℝ) (hx : 0<x) (hm : 0<m) (a : x≤B) (b : m≤B) (ne : x≠m) :
    Real.log x < Real.log m + (x-m)/m - (x-m)^2/(2*B^2) := by
  have hb : 0<B := lt_of_lt_of_le hx a
  let F := fun t : ℝ => Real.log t - (t-m)/m + (t-m)^2/(2*B^2)
  let G := fun t : ℝ => (m-t)*(B^2-m*t)/(t*m*B^2)
  have der : ∀ t : ℝ, 0<t → HasDerivAt F (G t) t := by
    intro t ht
    have h := (hasDerivAt_id' t).sub_const m
    have e := ((Real.hasDerivAt_log ht.ne').sub (h.div_const m)).add ((h.pow 2).div_const (2*B^2))
    convert e using 1
    unfold G
    field_simp
    ring
  have aux : ∀ u v : ℝ, 0<u → u<v → ∃ t ∈ Set.Ioo u v, G t = (F v-F u)/(v-u) := by
    intro u v hu huv
    exact exists_hasDerivAt_eq_slope F G huv
      (fun t ht => (der t (hu.trans_le ht.1)).continuousAt.continuousWithinAt)
      (fun t ht => der t (hu.trans ht.1))
  have lt : F x < F m := by
    rcases lt_or_gt_of_ne ne with h|h
    · obtain ⟨t,⟨l,r⟩,e⟩ := aux x m hx h
      have ht := hx.trans l
      have z : 0 < G t := by
        have j : m*t<B^2 := by nlinarith [mul_lt_mul_of_pos_left r hm]
        exact div_pos (mul_pos (sub_pos.mpr r) (sub_pos.mpr j)) (by positivity)
      rw [e] at z
      rw [lt_div_iff₀ (by linarith : 0<m-x)] at z
      linarith
    · obtain ⟨t,⟨l,r⟩,e⟩ := aux m x hm h
      have ht := hm.trans l
      have z : G t < 0 := by
        have j : m*t<B^2 := by nlinarith [mul_lt_mul_of_pos_right l ht]
        exact div_neg_of_neg_of_pos (mul_neg_of_neg_of_pos (sub_neg.mpr l) (sub_pos.mpr j)) (by positivity)
      rw [e,div_lt_iff₀ (by linarith : 0<x-m)] at z
      linarith
  simp [F] at lt
  linarith

theorem jensen (u : ℕ → ℝ) (k : ℕ) (m B : ℝ) (hm : 0<m) (b : m≤B)
    (h : ∀ i < k, 0<u i ∧ u i≤B) (avg : ∑ i ∈ range k, u i = k*m)
    (ne : ∃ i < k, u i ≠ m) :
    ∑ i ∈ range k, Real.log (u i) < k*Real.log m - (∑ i ∈ range k, (u i-m)^2)/(2*B^2) := by
  let f := fun i => Real.log m + (u i-m)/m - (u i-m)^2/(2*B^2)
  have lt : ∑ i ∈ range k, Real.log (u i) < ∑ i ∈ range k, f i := by
    apply sum_lt_sum
    · intro i hi
      obtain ⟨a,c⟩ := h i (mem_range.mp hi)
      by_cases e : u i=m
      · simp [f,e]
      exact (tangent _ _ _ a hm c b e).le
    · obtain ⟨i,hi,e⟩ := ne
      exact ⟨i,mem_range.mpr hi,tangent _ _ _ (h i hi).1 hm (h i hi).2 b e⟩
  simpa [f,sum_sub_distrib,sum_add_distrib,div_eq_mul_inv,← sum_mul,avg] using lt
end Collatz.R51
