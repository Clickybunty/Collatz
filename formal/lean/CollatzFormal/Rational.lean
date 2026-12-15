import CollatzFormal.IntegerClosure
import Mathlib.Tactic.FieldSimp

namespace Collatz
namespace Word
variable (w : Word)
theorem qp (hd : 0 < w.d) : 0 < w.q := by
  by_contra! h
  have t := w.gq
  rw [show w.q = 0 by omega,mul_zero] at t
  omega

theorem zp (hd : 0 < w.d) (i : ℕ) : 0 < w.z i := by
  have := Nat.odd_iff.mp (w.oddZ hd i)
  omega

theorem zper (i : ℕ) : w.z (i+w.k) = w.z i := by simp [z,perTop]

def rational (hd : 0 < w.d) : Loop w where
  x i := (w.z i : ℚ)/w.q
  pos i := div_pos (by exact_mod_cast w.zp hd i) (by exact_mod_cast w.qp hd)
  per i := by rw [zper]
  step i := by
    have hq : (w.q : ℚ) ≠ 0 := by exact_mod_cast (w.qp hd).ne'
    field_simp
    exact_mod_cast w.normalized hd i

theorem zInj (hd : 0 < w.d) (pr : Primitive w)
    (i j : ℕ) (hi : i < w.k) (hj : j < w.k) (h : w.z i = w.z j) : i = j := by
  have aux {a b x y : ℕ} (o : Odd x) (e : 2^a*x = 2^b*y) : b ≤ a := by
    by_contra! t
    obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le (show a+1 ≤ b by omega)
    rw [pow_add,pow_succ,mul_assoc,mul_assoc] at e
    have := Nat.mul_left_cancel (by positivity) e
    rw [Nat.odd_iff] at o
    omega
  have det (u v : ℕ) (e : w.z u = w.z v) :
      w.a u = w.a v ∧ w.z (u+1) = w.z (v+1) := by
    have r := w.normalized hd u
    rw [e,← w.normalized hd v] at r
    have eq := le_antisymm (aux (w.oddZ hd _) r.symm) (aux (w.oddZ hd _) r)
    rw [eq] at r
    exact ⟨eq,Nat.mul_left_cancel (by positivity) r⟩
  apply pr i j hi hj
  intro n
  apply (det _ _ _).1
  induction n with
  | zero => exact h
  | succ n ih => exact (det _ _ ih).2
end Word

theorem canonical {w : Word} (r : Loop w) (i : ℕ) :
    0 < w.d ∧ r.x i = (w.z i : ℚ)/w.q := by
  have p (n : ℕ) : (2:ℚ)^S (w.rot i) n*r.x (i+n) =
      3^n*r.x i+B (w.rot i) n := by
    induction n with
    | zero => simp [S,B]
    | succ n ih =>
      rw [B, show S (w.rot i) (n+1) = S (w.rot i) n + w.a (i+n) from
          Finset.sum_range_succ _ _,pow_add,mul_assoc,← Nat.add_assoc,r.step,pow_succ]
      push_cast
      linarith
  have h := p w.k
  rw [w.rotS,r.per] at h
  have o := Nat.odd_iff.mp (w.oddTop i)
  have hp : (0:ℚ) < w.top i := by exact_mod_cast (show 0 < w.top i by omega)
  change _ = _ + (w.top i : ℚ) at h
  have hd : 0 < w.d := by
    apply Nat.sub_pos_of_lt
    have hh : (3:ℚ)^w.k < 2^S w.a w.k :=
      lt_of_mul_lt_mul_right (by linarith : (3:ℚ)^w.k*r.x i < 2^S w.a w.k*r.x i) (r.pos i).le
    exact_mod_cast hh
  refine ⟨hd, (eq_div_iff (by exact_mod_cast (w.qp hd).ne')).mpr ?_⟩
  have he : (w.g:ℚ)*w.q + 3^w.k = 2^S w.a w.k := by
    have ht := w.gq
    unfold Word.d at ht hd
    exact_mod_cast (show w.g*w.q+3^w.k = 2^S w.a w.k by omega)
  have hz : (w.g:ℚ)*w.z i = w.top i := by exact_mod_cast w.gz hd i
  apply mul_left_cancel₀ (show (w.g:ℚ) ≠ 0 by exact_mod_cast (w.gp hd).ne')
  rw [← he] at h
  linarith
end Collatz
