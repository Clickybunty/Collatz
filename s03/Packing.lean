import Intervals
import CollatzFormal.Occupy48
namespace Collatz.S03
open Grain Finset R47
set_option maxHeartbeats 3000000
theorem sumCapacity (x : ℕ → ℕ) (u d n : ℕ) (cp : Nat.Coprime u d)
    (div : ∀ i ≤ n, d ∣ x i)
    (inc : ∀ i < n, x i < x (i+1))
    (res : ∀ i < n, u ∣ x (i+1)-x i) :
    n*(u*d) ≤ x n-x 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have prev := ih (fun i h => div i (by omega)) (fun i h => inc i (by omega))
      (fun i h => res i (by omega))
    have l := inc n (by omega)
    have h := Nat.le_of_dvd (Nat.sub_pos_of_lt l) (cp.mul_dvd_of_dvd_of_dvd
      (res n (by omega)) (Nat.dvd_sub (div (n+1) le_rfl) (div n (by omega))))
    have xn : x 0 ≤ x n := by
      have aux (i : ℕ) (hi : i ≤ n) : x 0 ≤ x i := by
        induction i with
        | zero => exact le_rfl
        | succ i e => exact (e (by omega)).trans (inc i (by omega)).le
      exact aux n le_rfl
    rw [Nat.succ_mul]
    omega
theorem pairCapacity (t : Tape) (hd : 0 < d t) (h : d t ∣ top t 0)
    (i j : ℕ → ℕ) (u n : ℕ) (cp : Nat.Coprime u (d t))
    (inc : ∀ k < n, top t (i k)+top t (j k) < top t (i (k+1))+top t (j (k+1)))
    (res : ∀ k < n, u ∣ top t (i (k+1))+top t (j (k+1))-(top t (i k)+top t (j k))) :
    n*(u*d t) ≤ top t (i n)+top t (j n)-(top t (i 0)+top t (j 0)) := by
  have a (k : ℕ) := Nat.dvd_of_mod_eq_zero ((residue t hd k).2.mpr (Nat.mod_eq_zero_of_dvd h))
  exact sumCapacity (fun k => top t (i k)+top t (j k)) u _ n cp
    (fun k _ => dvd_add (a _) (a _)) inc res
theorem edgeDeficit (E A R : Finset ℕ) (bad : ℕ → Finset ℕ) (K b : ℕ)
    (active : A.card ≤ K) (degree : ∀ i ∈ R, (bad i).card ≤ b)
    (cover : E ⊆ A ∪ R.biUnion bad) : E.card ≤ K + b*R.card := by
  have s := card_le_card cover
  have h := card_union_le A (R.biUnion bad)
  have f : (R.biUnion bad).card ≤ b*R.card := by
    refine le_trans card_biUnion_le ?_
    have m := sum_le_sum degree
    simpa [mul_comm] using m
  omega
theorem transfer {w : Word} (c : Cycle w) (b : ℕ) (δ : ℕ → ℕ)
    (localBound : ∀ s < w.k, δ s ≤ count (missed c) s b) :
    ∑ s ∈ range w.k, δ s ≤ b*count (missed c) 0 w.k := by
  have p (i : ℕ) : missed c (i+w.k) ↔ missed c i := by
    unfold missed virtualVisit realVisit
    rw [c.per]
  rw [← cyclicSum p]
  exact sum_le_sum (fun i hi => localBound i (mem_range.mp hi))
theorem energy (S : Finset ℕ) (r : ℕ → ℕ) (K : ℕ) (cap : S.card ≤ K) :
    (∑ i ∈ S, r i)^2 ≤ K * ∑ i ∈ S, (r i)^2 := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq S (fun _ => (1:ℕ)) r
  simp at h
  exact h.trans (Nat.mul_le_mul_right _ cap)
end Collatz.S03
