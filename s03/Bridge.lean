import Lattice
import Cases
namespace Collatz.S03
open Grain
set_option maxHeartbeats 5000000
theorem segment (t : Tape) (hd : 0 < d t) (i n : ℕ) :
    2^S (rot t i) n * Grain.z t (i+n) =
    3^n * Grain.z t i+B (rot t i) n*q t := by
  induction n with
  | zero => simp [B,S]
  | succ n ih =>
    have h : S (rot t i) (n+1)=S (rot t i) n+t.a (i+n) := Finset.sum_range_succ _ _
    rw [h,pow_add,← Nat.add_assoc,mul_assoc,(Grain.reduced t hd (i+n)).2.2.2.2.2,
        B,pow_succ]
    linear_combination 3*ih
def fits (a : ℕ → ℕ) (n : ℕ) :=
  let s := 2^S a n
  let r := 3^n
  r<s ∧ 24*(s-r)<B a n ∧ B a n<29*(s-r)
theorem cutFamily (t : Tape) (hd : 0 < d t) (i : ℕ)
    (a : t.a i=2) (b : t.a (i+1)=1) (c : t.a (i+2)=2)
    (cut : ℕ → ℕ) (n : ℕ) (p : 0<n) (init : cut 0=i+1) (last : cut n=i+1+t.k)
    (seq : ∀ j<n, cut j < cut (j+1) ∧ fits (rot t (cut j)) (cut (j+1)-cut j)) :
    11 ≤ q t ∧ ¬ d t ∣ top t 0 := by
  apply familyBound t hd i a b c (fun j => Grain.z t (cut j)) n p
  · rw [init]
  · simp [last,init,Grain.z,periodic]
  · intro j hj
    obtain ⟨le,u,v,h⟩ := seq j hj
    have e := segment t hd (cut j) (cut (j+1)-cut j)
    rw [Nat.add_sub_of_le le.le] at e
    exact ⟨_,_,_,u,v,h,e⟩
theorem modelSudoku :
    let t := decode 0x110 3 (by decide)
    d t=5 ∧ lin t [(2,0),(-1,1),(-1,2)] 0 = -20 ∧
    lin t [(1,0),(2,1),(-3,2)] 0 = 10 ∧
    ¬ ∃ x y z : ℤ, 2*x-y-z= -4 ∧ x+2*y-3*z=2 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  omega
theorem matrixObstruction (t : Tape) (hd : 0 < d t)
    (a : lin t [(2,0),(-1,1),(-1,2)] 0 = -4*(d t:ℤ))
    (b : lin t [(1,0),(2,1),(-3,2)] 0 = 2*(d t:ℤ)) : ¬ d t ∣ top t 0 := by
  intro u
  obtain ⟨x,hx⟩ := S02.allDiv t hd u 0
  obtain ⟨y,hy⟩ := S02.allDiv t hd u 1
  obtain ⟨z,hz⟩ := S02.allDiv t hd u 2
  simp only [lin,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,Nat.add_zero,hx,hy,hz] at a b
  have e : (d t:ℤ) ≠ 0 := by omega
  have f : 2*x-y-z= -4 := by
    apply mul_left_cancel₀ e
    linear_combination a
  have g : x+2*y-3*z=2 := by
    apply mul_left_cancel₀ e
    linear_combination b
  omega
end Collatz.S03
