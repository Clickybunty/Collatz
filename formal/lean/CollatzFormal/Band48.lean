import CollatzFormal.Definitions
open Finset
namespace Collatz.R48

theorem siblingGap {x y : ℕ} (lt : x < y) (eq : U x = U y) : 4*x+1 ≤ y := by
  have a := exactStep x
  have b := exactStep y
  rw [eq] at a
  have l : v x < v y := by
    by_contra! h
    have := Nat.mul_le_mul_right (U y) (Nat.pow_le_pow_right (by decide : 0<2) h)
    omega
  have l2 : v x+2 ≤ v y := by
    by_contra! h
    rw [show v y = v x+1 by omega,pow_succ,mul_right_comm,a] at b
    omega
  have e := Nat.mul_le_mul_right (U y) (Nat.pow_le_pow_right (by decide : 0<2) l2)
  rw [pow_add,mul_right_comm,a,b] at e
  norm_num at e
  omega

theorem narrow {L H x y : ℕ} (ratio : H ≤ 4*L) (xl : L ≤ x) (xh : x ≤ H)
    (yl : L ≤ y) (yh : y ≤ H) (eq : U x = U y) : x=y := by
  rcases lt_trichotomy x y with h|h|h
  · have := siblingGap h eq; omega
  · exact h
  · have := siblingGap h eq.symm; omega

theorem bandImage (s : Finset ℕ) (N : ℕ)
    (band : ∀ x ∈ s, N ≤ x ∧ 20*x ≤ 21*N) : (s.image U).card=s.card := by
  apply card_image_of_injOn
  intro x hx y hy e
  have a := band x hx
  have b := band y hy
  exact narrow (L:=N) (H:=4*N) le_rfl a.1 (by omega) b.1 (by omega) e

theorem pathInj {x y : ℕ} (d : ℕ)
    (close : ∀ i < d, U^[i] x ≤ 4*U^[i] y ∧ U^[i] y ≤ 4*U^[i] x)
    (e : U^[d] x=U^[d] y) : x=y := by
  induction d with
  | zero => exact e
  | succ d ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply'] at e
    apply ih (fun i h => close i (by omega))
    have := close d (by omega)
    exact narrow (L:=min (U^[d] x) (U^[d] y)) (H:=max (U^[d] x) (U^[d] y))
      (by omega) (by omega) (by omega) (by omega) (by omega) e
end Collatz.R48
