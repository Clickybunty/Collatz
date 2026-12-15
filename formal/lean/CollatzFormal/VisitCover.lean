import CollatzFormal.Lifts
import Mathlib.Data.Finset.Card

namespace Collatz
open Finset Classical Filter
noncomputable section

def shortStep (x : ℕ) := if x % 2 = 0 then x / 2 else (3*x+1)/2
def massBits (n b : ℕ) := ∑ i ∈ range b, shortStep^[i] n % 2

theorem shortHalf (r z : ℕ) : shortStep^[r] (2^r*z) = z := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [Function.iterate_succ_apply,pow_succ,mul_right_comm]
    simpa [shortStep] using ih

theorem shortOdd {x : ℕ} (o : Odd x) : shortStep^[v x] x = U x := by
  obtain ⟨r,h⟩ := Nat.exists_eq_succ_of_ne_zero (posV o).ne'
  have e := exactStep x
  rw [h,pow_succ,mul_right_comm] at e
  rw [h,Function.iterate_succ_apply]
  have z : shortStep x = 2^r*U x := by
    simp only [shortStep,Nat.odd_iff.mp o,one_ne_zero,↓reduceIte]
    omega
  rw [z,shortHalf]

theorem shortClock {n : ℕ} (o : Odd n) (k : ℕ) :
    shortStep^[budgetAt n k] n = U^[k] n := by
  induction k with
  | zero => simp [budgetAt,S]
  | succ k ih =>
    rw [nextBudget,add_comm,Function.iterate_add_apply,ih,shortOdd (oddAt o k),
      Function.iterate_succ_apply']

theorem shortExact (x : ℕ) : 2*shortStep x = 3^(x%2)*x+x%2 := by
  unfold shortStep
  by_cases e : x%2=0
  · simp [e]; omega
  · rw [show x%2=1 by omega]
    simp
    omega

theorem shortBound (n b L : ℕ) (h : ∀ i < b, L ≤ shortStep^[i] n) :
    2^b * L^b * shortStep^[b] n ≤ 3^massBits n b * (L+1)^b * n := by
  induction b with
  | zero => simp [massBits]
  | succ b ih =>
    let x := shortStep^[b] n
    have low : L ≤ x := h b (by omega)
    have one : L*(2*shortStep x) ≤ 3^(x%2)*(L+1)*x := by
      rw [shortExact]
      by_cases e : x%2=0
      · rw [e,pow_zero]; nlinarith
      · rw [show x%2=1 by omega,pow_one]; nlinarith
    have prev := ih (fun i hi => h i (by omega))
    rw [show massBits n (b+1) = massBits n b+x%2 from sum_range_succ _ _,
      pow_add,pow_succ 2,pow_succ L,pow_succ (L+1),Function.iterate_succ_apply']
    calc
      _ = 2^b*L^b*(L*(2*shortStep x)) := by unfold x; ring
      _ ≤ 2^b*L^b*(3^(x%2)*(L+1)*x) := Nat.mul_le_mul_left _ one
      _ = (2^b*L^b*x)*(3^(x%2)*(L+1)) := by ring
      _ ≤ (3^massBits n b*(L+1)^b*n)*(3^(x%2)*(L+1)) := Nat.mul_le_mul_right _ prev
      _ = _ := by ring

/-- A common parity mask forces a full dyadic congruence. -/
theorem shortClass (x y b : ℕ)
    (h : ∀ i < b, shortStep^[i] x%2 = shortStep^[i] y%2) :
    x ≡ y [MOD 2^b] := by
  induction b generalizing x y with
  | zero => simp [Nat.ModEq,Nat.mod_one]
  | succ b ih =>
    have e : x%2=y%2 := h 0 (by omega)
    have d := ih (shortStep x) (shortStep y) (fun i hi => by
      simpa only [Function.iterate_succ_apply] using h (i+1) (by omega))
    have l := d.mul_left' 2
    rw [shortExact,shortExact,e,← pow_succ'] at l
    exact Nat.ModEq.cancel_left_of_coprime
      (((show Nat.Coprime 2 3 by decide).pow_left _).pow_right _)
      (Nat.ModEq.add_right_cancel' _ l)

theorem freeShort {n : ℕ} (o : Odd n)
    (inj : Function.Injective (fun i : ℕ => U^[i] n)) :
    Function.Injective (fun i : ℕ => shortStep^[i] n) := by
  have no (i j : ℕ) (ij : i < j) (e : shortStep^[i] n = shortStep^[j] n) : False := by
    let B := ∑ t ∈ range j, shortStep^[t] n
    have le (k : ℕ) : shortStep^[k] n ≤ B := by
      induction k using Nat.strong_induction_on with
      | ind k ih =>
        by_cases h : k < j
        · exact single_le_sum (f := fun t => shortStep^[t] n)
            (fun _ _ => Nat.zero_le _) (mem_range.mpr h)
        have g := ih (k-j+i) (by omega)
        rw [Function.iterate_add_apply,e,← Function.iterate_add_apply,
          Nat.sub_add_cancel (by omega)] at g
        exact g
    obtain ⟨k,hk⟩ := ((escape inj).eventually (eventually_gt_atTop B)).exists
    have l := le (budgetAt n k)
    rw [shortClock o] at l
    exact l.not_gt hk
  intro i j h
  rcases lt_trichotomy i j with l|e|l
  · exact (no i j l h).elim
  · exact e
  · exact (no j i l h.symm).elim

/-- Counting in a finite set with injective forward shifts. -/
theorem visitCover (V : Finset ℕ) (f : ℕ → ℕ) (b : ℕ) (cut : ℕ → ℕ)
    (inj : ∀ j ≤ b, Set.InjOn (f^[j]) (V : Set ℕ))
    (W : ℕ → Finset ℕ) (target : ∀ j ≤ b, ∀ x ∈ V, f^[j] x ≤ cut j → f^[j] x ∈ W j) :
    V.card ≤ (V.filter (fun x => ∀ j : ℕ, j ≤ b → cut j < f^[j] x)).card +
      ∑ j ∈ range (b+1), (W j).card := by
  let g := V.filter (fun x => ∀ j : ℕ, j ≤ b → cut j < f^[j] x)
  let bad (j : ℕ) := V.filter (fun x => f^[j] x ≤ cut j)
  have sub : V ⊆ g ∪ (range (b+1)).biUnion bad := by
    intro x hx
    by_cases h : ∀ j : ℕ, j ≤ b → cut j < f^[j] x
    · exact mem_union_left _ (mem_filter.mpr ⟨hx,h⟩)
    push Not at h
    obtain ⟨j,hj,e⟩ := h
    exact mem_union_right _ (mem_biUnion.mpr ⟨j,mem_range.mpr (by omega),mem_filter.mpr ⟨hx,e⟩⟩)
  apply (card_le_card sub).trans
  apply (card_union_le _ _).trans
  apply Nat.add_le_add_left
  apply card_biUnion_le.trans
  refine sum_le_sum (fun j hj => ?_)
  have l : j ≤ b := by simpa using hj
  apply card_le_card_of_injOn (f^[j])
  · intro x hx
    have e := mem_filter.mp hx
    exact target j l x e.1 e.2
  exact (inj j l).mono (show (bad j : Set ℕ) ⊆ V from fun _ hx => (mem_filter.mp hx).1)

end
end Collatz
