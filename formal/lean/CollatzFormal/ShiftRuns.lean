import CollatzFormal.Neutral

open Finset
namespace Collatz.R30

theorem terminal {x y X Y : ℤ} {a b : ℕ} (lt : a < b)
    (sx : 2^a*X = 3*x+1) (sy : 2^b*Y = 3*y+1) (ox : Odd X) :
    ∃ n : ℤ, Odd n ∧ y-x = 2^a*n := by
  obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le (show a+1 ≤ b by omega)
  rw [hd,pow_add,pow_succ] at sy
  have eq : 3*(y-x) = 2^a*(2*(2^d*Y)-X) := by linarith
  have cp : IsCoprime ((2:ℤ)^a) 3 := IsCoprime.pow_left (by exact ⟨-1,1,by norm_num⟩)
  obtain ⟨n,e⟩ := cp.dvd_of_dvd_mul_left (show (2:ℤ)^a ∣ 3*(y-x) from ⟨_,eq⟩)
  rw [e,mul_left_comm] at eq
  have f := mul_left_cancel₀ (by positivity : (2:ℤ)^a ≠ 0) eq
  obtain ⟨m,hm⟩ := ox
  exact ⟨n,⟨_,show n = 2*(2^d*Y-m-n-1)+1 by omega⟩,e⟩

theorem runFactor (D : ℕ → ℤ) (a : ℕ → ℕ) (L m : ℕ)
    (step : ∀ i < L, 2^a i*D (i+1) = 3*D i)
    (last : ∃ n : ℤ, Odd n ∧ D L = 2^m*n) :
    ∃ n : ℤ, Odd n ∧ ∀ i ≤ L, D i = 2^(m+S a L-S a i)*3^i*n := by
  have path (i : ℕ) (h : i ≤ L) : 2^S a i*D i = 3^i*D 0 := by
    induction i with
    | zero => simp [S]
    | succ i ih =>
      rw [show S a (i+1) = S a i+a i from sum_range_succ a _,pow_add,mul_assoc,
        step i h, mul_left_comm, ih (by omega),pow_succ 3]
      ring
  obtain ⟨z,oz,ez⟩ := last
  have e := (path L le_rfl).symm
  rw [ez,← mul_assoc,← pow_add,add_comm] at e
  have cp : IsCoprime ((2:ℤ)^(m+S a L)) (3^L) :=
    IsCoprime.pow_left (IsCoprime.pow_right (by exact ⟨-1,1,by norm_num⟩))
  obtain ⟨n,en⟩ := cp.dvd_of_dvd_mul_left (show (2:ℤ)^(m+S a L) ∣ 3^L*D 0 from ⟨_,e⟩)
  rw [en,mul_left_comm] at e
  have hz := mul_left_cancel₀ (by positivity : (2:ℤ)^(m+S a L) ≠ 0) e
  rw [← hz] at oz
  refine ⟨n,(Int.odd_mul.mp oz).2,?_⟩
  intro i hi
  have h : S a i ≤ S a L := sum_le_sum_of_subset (range_mono hi)
  apply mul_left_cancel₀ (by positivity : (2:ℤ)^S a i ≠ 0)
  rw [path i hi,en,← mul_assoc,← mul_assoc,← mul_assoc,← pow_add,Nat.add_sub_of_le (by omega : S a i ≤ m+S a L)]
  ring

theorem orbitZero (x : ℕ → ℤ) (b t l : ℕ) (closed : x (b+l*t) = x b) :
    ∑ i ∈ range l, (x (b+i*t+t)-x (b+i*t)) = 0 := by
  have e := sum_range_sub (fun i => x (b+i*t)) l
  simpa only [Nat.succ_mul,← Nat.add_assoc,zero_mul,add_zero,closed,sub_self] using e

theorem cycleRun {w : Word} (c : Cycle w) (b t L : ℕ)
    (same : ∀ i < L, w.a (b+i) = w.a (b+t+i))
    (diff : w.a (b+L) ≠ w.a (b+t+L)) :
    ∃ n : ℤ, Odd n ∧ ∀ i ≤ L, (c.x (b+t+i):ℤ)-c.x (b+i) =
      2^(min (w.a (b+L)) (w.a (b+t+L))+S (w.rot b) L-S (w.rot b) i)*3^i*n := by
  have st (i : ℕ) : (2:ℤ)^w.a i*c.x (i+1) = 3*c.x i+1 := by exact_mod_cast c.step i
  have od (i : ℕ) : Odd (c.x i:ℤ) := by exact_mod_cast c.odd i
  apply runFactor (fun i => (c.x (b+t+i):ℤ)-c.x (b+i)) (w.rot b) L
  · intro i hi
    have e := st (b+t+i)
    rw [← same i hi] at e
    simp only [Word.rot,← Nat.add_assoc,mul_sub]
    linarith only [e, st (b+i)]
  rcases diff.lt_or_gt with h|h
  · rw [min_eq_left h.le]
    exact terminal h (st _) (st _) (od _)
  rw [min_eq_right h.le]
  obtain ⟨n,o,e⟩ := terminal h (st _) (st _) (od _)
  exact ⟨-n, o.neg, by rw [mul_neg,← e]; ring⟩

theorem coupled (x : ℕ → ℤ) (b t l r : ℕ) (A : ℕ → ℕ → ℤ) (n : ℕ → ℤ)
    (closed : x (b+l*t) = x b)
    (partition : ∀ i < l, x (b+i*t+t)-x (b+i*t) = ∑ j ∈ range r, A i j*n j) :
    ∑ j ∈ range r, (∑ i ∈ range l, A i j)*n j = 0 := by
  simp only [sum_mul]
  rw [sum_comm]
  exact (sum_congr rfl (fun i hi => (partition i (mem_range.mp hi)).symm)).trans
    (orbitZero x b t l closed)

theorem widthEight {a b d e f W : ℤ} (hb : b < 0) (hd : d < 0) (he : e < 0)
    (pa : 2*a ≤ W) (pf : 2*f ≤ W)
    (row : 2*a + 2*b + 20*d + 46*e + 2*f = 0) : 34 ≤ W := by
  omega

theorem intervalCap (x : ℕ → ℤ) (b t l : ℕ) (W : ℤ)
    (width : x (b+l*t) ≤ x b+W) (C : ℕ → ℤ)
    (sign : ∀ i < l, C i ≤ x (b+i*t+t)-x (b+i*t)) :
    ∑ i ∈ range l, C i ≤ W := by
  have e := sum_range_sub (fun i => x (b+i*t)) l
  simp only [Nat.succ_mul,← Nat.add_assoc,zero_mul,add_zero] at e
  exact (sum_le_sum (fun i hi => sign i (mem_range.mp hi))).trans (e.le.trans (by omega))

theorem widthTen {a b c d e W : ℤ}
    (pa : 0 < a) (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (pe : 0 < e)
    (oa : Odd a) (ob : Odd b) (oc : Odd c) (od : Odd d) (oe : Odd e)
    (ba : 18*a ≤ W) (bb : 24*b ≤ W) (bc : 4*c ≤ W) (bd : 8*d ≤ W) (be : 2*e ≤ W)
    (even : 26*a+24*b = 4*c+6*d) (odd : 12*a+34*b+2*e = 8*d) :
    88 ≤ W := by
  obtain ⟨_,_⟩ := oa
  obtain ⟨_,_⟩ := ob
  obtain ⟨_,_⟩ := oc
  obtain ⟨_,_⟩ := od
  obtain ⟨_,_⟩ := oe
  by_contra! h
  have ha : a = 1 ∨ a = 3 := by omega
  have hb : b = 1 := by omega
  have hd : d = 7 ∨ d = 9 := by omega
  rcases ha with ha|ha <;> rcases hd with hd|hd <;> omega

end Collatz.R30