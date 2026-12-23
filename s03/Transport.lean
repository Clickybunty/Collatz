import Intervals
namespace Collatz.S03
open Grain
set_option maxHeartbeats 5000000
def col (t : Tape) (w : Weights) (j : ℕ) : ℤ :=
 (w.map fun z => z.1 * (2:ℤ)^S (rot t z.2) j).sum
def F (t : Tape) (w : Weights) (j : ℕ) : ℤ :=
 (w.map fun z => z.1 * (2:ℤ)^S (rot t z.2) j * top t (z.2+j)).sum
variable (t : Tape) (w : Weights)
theorem weightedStep (j : ℕ) :
    F t w (j+1) = 3*F t w j+D t.a t.k*col t w j := by
  induction w with
  | nil => simp [F,col]
  | cons z w ih =>
    have h : S (rot t z.2) (j+1) = S (rot t z.2) j + t.a (z.2+j) :=
      Finset.sum_range_succ _ _
    simp only [F,col,List.map_cons,List.sum_cons] at *
    rw [h,pow_add,← Nat.add_assoc]
    linear_combination ih - z.1*(2:ℤ)^S (rot t z.2) j * shift t (z.2+j)
theorem initial : F t w 0 = lin t w 0 := by simp [F,S,lin]
theorem multi (m : ℕ) : F t w m = 3^m*lin t w 0 + D t.a t.k *
    ∑ j ∈ Finset.range m, (3:ℤ)^(m-1-j)*col t w j := by
  induction m with
  | zero => simp [initial]
  | succ m ih =>
    rw [weightedStep,ih,Finset.sum_range_succ]
    have eq : ∑ j ∈ Finset.range m, (3:ℤ)^(m+1-1-j)*col t w j =
        3*∑ j ∈ Finset.range m, (3:ℤ)^(m-1-j)*col t w j := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun j hj => ?_
      have := Finset.mem_range.mp hj
      rw [show m+1-1-j=m-1-j+1 by omega,pow_succ']
      ring
    rw [eq,show m+1-1-m=0 by omega,pow_zero,pow_succ]
    ring
theorem balanced (m : ℕ) (h : ∀ j < m, col t w j = 0) : F t w m = 3^m*lin t w 0 := by
  rw [multi,Finset.sum_eq_zero (fun j hj => by rw [h j (Finset.mem_range.mp hj),mul_zero])]
  ring
theorem columnTransfer (m s : ℕ) (h : ∀ j < m, col t w j = 0)
    (endpt : ∀ z ∈ w, S (rot t z.2) m = s) :
    (2:ℤ)^s*lin t w m = 3^m*lin t w 0 := by
  rw [← balanced t w m h]
  clear h
  induction w with
  | nil => simp [F,lin]
  | cons z w ih =>
    specialize ih (fun a ha => endpt a (List.mem_cons_of_mem _ ha))
    simp only [F,lin,List.map_cons,List.sum_cons] at *
    rw [endpt z (by simp)]
    linear_combination ih
def edge (t : Tape) (w : Weights) (m e : ℕ) : ℤ :=
 (w.map fun z => if S (rot t z.2) m = e then z.1 else 0).sum
theorem boundaryEq (m e : ℕ) (low : ∀ z ∈ w, e ≤ S (rot t z.2) m) :
    ∃ a : ℤ, F t w m = 2^e*(edge t w m e+2*a) := by
  induction w with
  | nil => exact ⟨0,by simp [F,edge]⟩
  | cons z w ih =>
    obtain ⟨a,ha⟩ := ih (fun b hb => low b (List.mem_cons_of_mem _ hb))
    have l := low z (by simp)
    simp only [F,edge,List.map_cons,List.sum_cons] at ha ⊢
    rw [ha]
    split
    · rename_i h
      obtain ⟨n,hn⟩ := Grain.odd t (z.2+m)
      refine ⟨a+z.1*n,?_⟩
      rw [h,hn]; push_cast; ring
    · rename_i h
      refine ⟨a+z.1*2^(S (rot t z.2) m-e-1)*top t (z.2+m),?_⟩
      conv_lhs =>
        lhs
        rw [show S (rot t z.2) m = e+(S (rot t z.2) m-e-1)+1 by omega,pow_succ,pow_add]
      ring
theorem oddBoundary (m e : ℕ) (h : ∀ j < m, col t w j = 0)
    (low : ∀ z ∈ w, e ≤ S (rot t z.2) m) (odd : ¬ 2 ∣ edge t w m e) :
    lin t w 0 ≠ 0 ∧ (2:ℤ)^e ∣ lin t w 0 ∧ ¬ (2:ℤ)^(e+1) ∣ lin t w 0 := by
  obtain ⟨a,ha⟩ := boundaryEq t w m e low
  rw [balanced t w m h] at ha
  have bad : ¬ (2:ℤ)^(e+1) ∣ lin t w 0 := by
    rintro ⟨b,hb⟩
    rw [hb,pow_succ] at ha
    have eq : edge t w m e+2*a = 2*(3^m*b) := by
      apply mul_left_cancel₀ (show (2:ℤ)^e ≠ 0 by positivity)
      rw [← ha]; ring
    exact odd ⟨3^m*b-a,by linarith⟩
  refine ⟨fun z => bad (z.symm ▸ dvd_zero _),?_,bad⟩
  have cp : IsCoprime (2:ℤ) 3 := ⟨-1,1,by decide⟩
  exact (show IsCoprime ((2:ℤ)^e) (3^m) from cp.pow_left.pow_right).dvd_of_dvd_mul_left
    ⟨_,ha⟩
def tail (t : Tape) (w : Weights) (n : ℕ) : ℤ :=
 (w.map fun z => z.1 * (2:ℤ)^S (rot t z.2) (t.k-n) *
   B (fun i => rot t z.2 (t.k-n+i)) n).sum
theorem backwardResidue (n : ℕ) (h : n ≤ t.k) :
    (3:ℤ)^n ∣ lin t w 0 - tail t w n := by
  induction w with
  | nil => simp [lin,tail]
  | cons z w ih =>
    have a := (cat (rot t z.2) (t.k-n) n).2
    rw [Nat.sub_add_cancel h] at a
    obtain ⟨b,hb⟩ := ih
    refine ⟨z.1*B (rot t z.2) (t.k-n)+b,?_⟩
    change (z.1*(top t (z.2+0):ℤ)+lin t w 0) - (_ + tail t w n) = _
    rw [Nat.add_zero,top,a]; push_cast
    linear_combination hb
end Collatz.S03
