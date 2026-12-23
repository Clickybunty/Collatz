import More
namespace Collatz.S02
open Grain
set_option maxHeartbeats 3000000
theorem single (t : Tape) (i j l : ℕ) (hl : l < t.k)
    (change : S (rot t j) l = S (rot t i) l + 1)
    (same : ∀ n < t.k, n ≠ l → S (rot t j) n = S (rot t i) n) :
    top t j = top t i + 3^(t.k-1-l)*2^S (rot t i) l := by
  let f (a n : ℕ) := 3^(t.k-1-n)*2^S (rot t a) n
  have e : ∑ n ∈ Finset.range t.k, f j n =
      ∑ n ∈ Finset.range t.k, (f i n + if n=l then f i l else 0) := by
    refine Finset.sum_congr rfl fun n hn => ?_
    by_cases h : n=l
    · subst n
      simp only [f,ite_true,change,pow_succ]
      ring
    simp [f,h,same n (Finset.mem_range.mp hn) h]
  rw [Finset.sum_add_distrib,Finset.sum_ite_eq',ite_eq_left (Finset.mem_range.mpr hl)] at e
  rw [top,top,weighted,weighted]
  exact e

theorem singleG (t : Tape) (hd : 0 < d t) (i j l : ℕ) (hl : l < t.k)
    (change : S (rot t j) l = S (rot t i) l + 1)
    (same : ∀ n < t.k, n ≠ l → S (rot t j) n = S (rot t i) n) : g t = 1 := by
  have a (k : ℕ) : g t ∣ top t k := by
    rw [← gcdAll t hd k]; exact Nat.gcd_dvd_left ..
  have b := a j
  rw [single t i j l hl change same,Nat.dvd_add_right (a i)] at b
  obtain ⟨u,v⟩ := units t hd
  have gd : g t ∣ d t := Nat.gcd_dvd_right ..
  have cp := ((v.of_dvd_right gd).pow_left (t.k-1-l)).mul_left
    ((u.of_dvd_right gd).pow_left (S (rot t i) l))
  exact (Nat.gcd_eq_right_iff_dvd.mpr b).symm.trans cp

theorem four (t : Tape) (hd : 0 < d t) (i j k l : ℕ)
    (p : 0 < C ((top t i:ℤ)+top t j-top t k-top t l).natAbs)
    (s : C ((top t i:ℤ)+top t j-top t k-top t l).natAbs < d t) :
    ¬ d t ∣ top t 0 := by
  intro a
  have e := allDiv t hd a
  obtain ⟨u,v⟩ := units t hd
  exact s.not_ge (Nat.le_of_dvd p ((strip _ _ _ u v).mpr
    (by simpa using Int.natAbs_dvd_natAbs.mpr (dvd_sub (dvd_sub (dvd_add (e i) (e j)) (e k)) (e l)))))
end Collatz.S02
