import CollatzFormal.Counting
import Mathlib.Data.Int.Interval
open Finset
noncomputable section
namespace Collatz

theorem grid {k A : ℕ} (hk : 0 < k) (s : Finset (Fin k)) (c a : ℝ)
    (ha : 0 ≤ a) (n : Fin k → ℤ)
    (h : ∀ i ∈ s, 0 ≤ (i.val:ℝ)*(A/k)+c-n i ∧ (i.val:ℝ)*(A/k)+c-n i ≤ a) :
    (s.card:ℝ) ≤ k*(a+1/((k/Nat.gcd A k : ℕ):ℝ)) := by
  let g := Nat.gcd A k
  let t := k/g
  let p := A/g
  have gp : 0 < g := Nat.gcd_pos_of_pos_right _ hk
  have kt : g*t = k := Nat.mul_div_cancel' (Nat.gcd_dvd_right ..)
  have ap : g*p = A := Nat.mul_div_cancel' (Nat.gcd_dvd_left ..)
  have tp : 0 < t := Nat.pos_of_mul_pos_left (show 0 < g*t by omega)
  have eq : (t:ℝ)*(A/k) = p := by
    rw [← ap,← kt]
    push_cast
    field_simp
  let z (i : Fin k) : ℤ := i.val * (p:ℤ) - (t:ℤ)*n i
  let I := Icc ⌈-(t:ℝ)*c⌉ ⌊(t:ℝ)*(a-c)⌋
  have bound (i : Fin k) (hi : i ∈ s) : z i ∈ I := by
    have e : (z i : ℝ) = t*((i.val:ℝ)*(A/k)+c-n i)-t*c := by
      unfold z
      push_cast
      rw [← eq]
      ring
    obtain ⟨hl,hu⟩ := h i hi
    have pos : (0:ℝ) < t := by positivity
    unfold I
    rw [mem_Icc,Int.ceil_le,Int.le_floor,e]
    constructor <;> nlinarith
  have small (i : Fin k) : i.val/t < g := by
    rw [Nat.div_lt_iff_lt_mul tp,kt]
    exact i.isLt
  have inj (i j : Fin k) (le : j.val ≤ i.val) (e : z i = z j)
      (b : i.val/t = j.val/t) : i = j := by
    have dv : (t:ℤ) ∣ ((i.val:ℤ)-j.val)*p := by
      refine ⟨n i-n j,?_⟩
      unfold z at e
      linarith
    rw [← Int.ofNat_sub le,← Nat.cast_mul,Int.natCast_dvd_natCast] at dv
    have dd := (Nat.coprime_div_gcd_div_gcd gp).symm.dvd_of_dvd_mul_right dv
    by_contra ne
    have d : 0 < i.val-j.val := by omega
    have l := Nat.le_of_dvd d dd
    change t ≤ _ at l
    have f := Nat.mod_add_div i.val t
    rw [b] at f
    have := Nat.mod_add_div j.val t
    have := Nat.mod_lt i.val tp
    omega
  have bd : s.card ≤ (I ×ˢ range g).card := by
    apply card_le_card_of_injOn (fun i : Fin k => (z i,i.val/t))
    · exact fun i hi => mem_product.mpr ⟨bound i hi,mem_range.mpr (small i)⟩
    · intro i _ j _ e
      obtain ⟨e,b⟩ := Prod.mk.inj e
      rcases le_total j.val i.val with l|l
      · exact inj i j l e b
      · exact (inj j i l e.symm b.symm).symm
  rw [card_product,card_range] at bd
  have ci : (I.card:ℝ) ≤ (t:ℝ)*a+1 := by
    unfold I
    rw [Int.card_Icc]
    by_cases nn : 0 ≤ ⌊(t:ℝ)*(a-c)⌋+1-⌈-(t:ℝ)*c⌉
    · rw [← Int.cast_natCast,Int.toNat_of_nonneg nn]
      push_cast
      linarith [Int.floor_le ((t:ℝ)*(a-c)),Int.le_ceil (-(t:ℝ)*c)]
    · rw [Int.toNat_of_nonpos (by omega),Nat.cast_zero]
      positivity
  calc
    _ ≤ (I.card:ℝ)*g := by exact_mod_cast bd
    _ ≤ ((t:ℝ)*a+1)*g := mul_le_mul_of_nonneg_right ci (by positivity)
    _ = (k:ℝ)*(a+1/(t:ℝ)) := by rw [← kt]; push_cast; field_simp
end Collatz
