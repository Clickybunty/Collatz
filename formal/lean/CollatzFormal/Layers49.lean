import CollatzFormal.Phase47
import CollatzFormal.Rank47
open Finset
namespace Collatz.R49
open R47 R46
open scoped Classical
noncomputable section
set_option maxHeartbeats 6000000
variable {w : Word} (C : Cycle w) (N : ℕ)

variable (d z : ℕ)
def top (i : ℕ) := z*N ≤ d*C.x i ∧ C.x i < 3*N
def high (i : ℕ) := 2*N ≤ C.x i
def rise (i : ℕ) := C.x i < 2*N ∧ 2*N ≤ C.x (i+1)

theorem layers (r : ℕ) (pd : 0 < d) (lo : 2*d ≤ z)
    (cap : (3*d)^665*10001^665 < z^665*2^r*10000^665) (big : 4000000≤N) (mn : ∀ i,N≤C.x i) :
    665*count (top C N d z) 0 w.k ≤ r*w.k := by
  obtain ⟨M,f,_,sc,_,hi⟩ := normalize C (by omega : 20000≤N) mn
  have h : tight f := by
    intro i
    have p := f.mul i
    have q := hi i
    have := Nat.mul_le_mul_left (N-4000000) p
    have l : N=4000000+(N-4000000) := by omega
    conv at q => lhs; lhs; lhs; rw [l]
    conv at q => rhs; lhs; lhs; rhs; rw [l]
    nlinarith only [q,this]
  have scale (i : ℕ) (u : top C N d z i) : f.y i*2=2^M*C.x i := by
    unfold top at u
    have bot : 2*N ≤ C.x i := by
      apply le_of_mul_le_mul_left _ pd
      nlinarith only [Nat.mul_le_mul_right N lo,u.1]
    have e : lev N (C.x i)=1 := by
      unfold lev
      have g : 2≤C.x i/N := (Nat.le_div_iff_mul_le (by omega)).mpr (by omega)
      have t : C.x i/N<3 := (Nat.div_lt_iff_lt_mul (by omega)).mpr (by omega)
      rw [show C.x i/N=2 by omega]
      decide
    simpa [e] using sc i
  have b (i : ℕ) : count (top C N d z) i 665 ≤ r := by
    have eq : count (top C N d z) i 665 =
        ((range 665).filter fun j => top C N d z (i+j)).card := by simp [count]
    rw [eq]
    apply sparse (f:=f) (a:=3*d) (b:=z) (by positivity) h (by omega)
      cap i _ (filter_subset _ _)
    intro s hs t ht
    have u := (mem_filter.mp hs).2
    have v := (mem_filter.mp ht).2
    have g := scale _ u
    have l := scale _ v
    unfold top at u v
    have m : z*C.x (i+s) ≤ 3*d*C.x (i+t) := by
      nlinarith only [Nat.mul_le_mul_left z u.2.le,Nat.mul_le_mul_left 3 v.1]
    nlinarith only [Nat.mul_le_mul_left (2^M) m,congrArg (z*·) g,congrArg (3*d*·) l]
  have cyc : ∀ i, top C N d z (i+w.k) ↔ top C N d z i := by intro i; unfold top; rw [C.per]
  rw [← cyclicSum cyc]
  simpa [mul_comm] using sum_le_sum (s:=range w.k) (fun i _ => b i)

theorem seventeen (big : 4000000≤N) (mn : ∀ i,N≤C.x i) :
    665*count (top C N 20 59) 0 w.k ≤ 17*w.k :=
  layers C N 20 59 17 (by decide) (by decide) (by decide +kernel) big mn
end
end Collatz.R49
