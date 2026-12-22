import CollatzFormal.Edge48
namespace Collatz.R49
theorem overlap {p t f s : ℕ} {x y u v z w b c L : ℤ}
    (px : 2^t*x=3^p*u+b) (py : 2^t*y=3^p*v+b)
    (fx : 3^f*x+c=2^s*z) (fy : 3^f*y+c=2^s*w) (oz : Odd z) (ow : Odd w)
    (ne : u ≠ v) (lx : L ≤ x) (ly : L ≤ y) (hx : x < 2*L) (hy : y < 2*L) :
    (2:ℤ)^(s+1)*3^p < L := by
  by_contra! h
  have e := R48.forced (R48.masks px py fx fy oz ow) (by omega) (by omega)
  apply ne
  exact mul_left_cancel₀ (show (3:ℤ)^p ≠ 0 by positivity)
    (show (3:ℤ)^p*u = 3^p*v by rw [sub_eq_zero.mp e] at px; linarith only [px,py])

theorem lifted {n x s e : ℕ} (less : s < e)
    (lo : 2^e*n ≤ 2^s*x) (hi : 20*(2^s*x) ≤ 21*(2^e*n)) :
    2*n ≤ x ∧ 2^(e-s)*n ≤ x ∧ 20*x ≤ 21*(2^(e-s)*n) := by
  have w : 2^e = 2^s*2^(e-s) := by rw [← pow_add,Nat.add_sub_of_le less.le]
  rw [w,mul_assoc] at lo hi
  have a := le_of_mul_le_mul_left lo (by positivity)
  have b : 2^1 ≤ (2:ℕ)^(e-s) := Nat.pow_le_pow_right (by decide) (by omega)
  refine ⟨le_trans (Nat.mul_le_mul_right n b) a,a,?_⟩
  apply le_of_mul_le_mul_left _ (show 0 < 2^s by positivity)
  nlinarith only [hi]
end Collatz.R49
