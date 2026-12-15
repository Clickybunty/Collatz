import CollatzFormal.Grid

open Real Finset
noncomputable section
namespace Collatz

theorem groupCount {k J L A : ℕ} (hk : 0 < k) (hj : 0 < J)
    (b : Fin k → Fin J) (n : Fin k → Fin L → ℤ)
    (inj : ∀ i j, b i = b j → n i = n j → i = j)
    (u : Fin J → Fin L → ℝ) (w : ℝ) (hw : 0 ≤ w) (hw' : w < 1)
    (span : ∀ i j, u (b i) j - (1+w) ≤ n i j ∧ (n i j:ℝ) ≤ u (b i) j)
    (c : Fin L → ℝ) (off : Fin k → ℤ)
    (shift : ∀ i j, 0 ≤ (i.val:ℝ)*(A/k)+c j-off i-u (b i) j ∧
        (i.val:ℝ)*(A/k)+c j-off i-u (b i) j ≤ 1/J) :
    log ((k:ℝ)/J)/log 2 ≤ L*(w+1/J+1/((k/Nat.gcd A k : ℕ):ℝ)) := by
  let d (g : Fin J) := univ.filter (fun j => u g j - ⌊u g j⌋ ≤ w)
  let fiber (g : Fin J) := univ.filter (fun i => b i = g)
  have size (g) : (fiber g).card ≤ 2^(d g).card := by
    let enc : ↥(fiber g) → ↥(d g) → Bool := fun i j => decide (n i.val j.val = ⌊u g j.val⌋)
    have he (i : ↥(fiber g)) := (mem_filter.mp i.property).2
    have hh (i : ↥(fiber g)) (j : Fin L) :
        n i.val j = ⌊u g j⌋ ∨ (n i.val j = ⌊u g j⌋-1 ∧ j ∈ d g) := by
      have h := twoChoices _ w hw' _ (span i.val j).1 (span i.val j).2
      simpa only [he i,d,mem_filter,mem_univ,true_and] using h
    have ei : Function.Injective enc := by
      intro i i' e
      apply Subtype.ext
      apply inj _ _ ((he i).trans (he i').symm)
      funext j
      have x := hh i j
      have y := hh i' j
      by_cases h : j ∈ d g
      · have z := congrFun e ⟨j,h⟩
        simp [enc] at z
        omega
      · grind
    simpa [Fintype.card_fun] using Fintype.card_le_of_injective enc ei
  apply T01_mean hk (fun i => (d (b i)).card) _ _ (by positivity)
  · rw [← sum_fiberwise univ b]
    calc
      _ ≤ ∑ _ : Fin J, (1:ℝ) := by
        apply sum_le_sum
        intro g _
        change ∑ i ∈ fiber g, _ ≤ _
        have eq (i) (hi : i ∈ fiber g) := (mem_filter.mp hi).2
        have ee : ∀ i ∈ fiber g, ((2:ℝ)^(d (b i)).card)⁻¹ = ((2:ℝ)^(d g).card)⁻¹ :=
          fun i hi => by rw [eq i hi]
        rw [sum_congr rfl ee]
        rw [sum_const,nsmul_eq_mul,← div_eq_mul_inv,div_le_iff₀ (by positivity),one_mul]
        exact_mod_cast size g
      _ = J := by simp
  · have eq (i) : ((d (b i)).card:ℝ) = ∑ j : Fin L, if j ∈ d (b i) then (1:ℝ) else 0 := by simp
    simp only [eq]
    rw [sum_comm]
    let t := k/Nat.gcd A k
    calc
      _ ≤ ∑ _ : Fin L, (k:ℝ)*(w+1/J+1/(t:ℝ)) := by
        refine sum_le_sum fun j _ => ?_
        rw [sum_boole]
        apply grid (A := A) hk _ (c j) (w+1/J) (by positivity)
          (fun i => off i+⌊u (b i) j⌋)
        intro i hi
        have h := (mem_filter.mp (mem_filter.mp hi).2).2
        have s := shift i j
        push_cast
        constructor <;> linarith [Int.floor_le (u (b i) j)]
      _ = _ := by simp [t]; ring
end Collatz
