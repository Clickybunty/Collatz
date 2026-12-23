import Diff
namespace Collatz.S02
open Grain
set_option maxHeartbeats 3000000
theorem coreUnits (x : ℕ) (h : 0 < x) : Nat.Coprime 2 (C x) ∧ Nat.Coprime 3 (C x) := by
  obtain ⟨_,u,v,_⟩ := normal x x h le_rfl
  exact ⟨Nat.prime_two.coprime_iff_not_dvd.mpr u,Nat.prime_three.coprime_iff_not_dvd.mpr v⟩
theorem coreMul (x y : ℕ) (a : 0 < x) (b : 0 < y) : C (x*y) = C x*C y := by
  obtain ⟨u,v⟩ := coreUnits x a
  obtain ⟨w,z⟩ := coreUnits y b
  obtain ⟨l,r⟩ := coreUnits (x*y) (Nat.mul_pos a b)
  apply Nat.dvd_antisymm
  · have m : C (x*y) ∣ x*y := (normal _ _ (Nat.mul_pos a b) le_rfl).2.2.2
    have split (p q : ℕ) (h : C (x*y) ∣ p*q) : C (x*y) ∣ C p*q := by
      obtain ⟨i,j,f,g,e⟩ := Nat.dvd_mul.mp h
      rw [← e]
      exact Nat.mul_dvd_mul ((strip _ _ _ (l.of_dvd_right (by rw [← e];exact dvd_mul_right ..))
        (r.of_dvd_right (by rw [← e];exact dvd_mul_right ..))).mpr f) g
    rw [mul_comm (C x)]
    exact split y _ (by rw [mul_comm y];exact split x y m)
  · exact (strip _ _ _ (u.mul_right w) (v.mul_right z)).mpr
      (Nat.mul_dvd_mul (normal _ _ a le_rfl).2.2.2 (normal _ _ b le_rfl).2.2.2)
theorem idem (x : ℕ) (a : 0 < x) : C (C x) = C x := by
  obtain ⟨p,_,_,_⟩ := normal x x a le_rfl
  obtain ⟨u,v⟩ := coreUnits x a
  exact Nat.dvd_antisymm (normal _ _ p le_rfl).2.2.2 ((strip _ _ _ u v).mpr (dvd_refl _))

theorem block (s r : ℤ) (x : ℕ → ℤ) (h : ℕ) (cop : IsCoprime s r)
    (step : ∀ i < h, s*x (i+1) = r*x i) (even : 2 ∣ x h) (odd : IsCoprime 2 r)
    (ne : x 0 ≠ 0) : 2*s.natAbs^h ≤ (x 0).natAbs := by
  have iter (n : ℕ) (hn : n ≤ h) : s^n*x n = r^n*x 0 := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ,mul_assoc,step n hn,mul_left_comm,ih (by omega),pow_succ' r,mul_assoc]
  have dvd : 2*s^h ∣ x 0 := by
    apply ((odd.pow_right).mul_left (cop.pow_left.pow_right)).dvd_of_dvd_mul_left
    rw [← iter h le_rfl,mul_comm (2:ℤ)]
    exact mul_dvd_mul_left _ even
  have := Nat.le_of_dvd (Int.natAbs_pos.mpr ne) (Int.natAbs_dvd_natAbs.mpr dvd)
  simpa [Int.natAbs_mul,Int.natAbs_pow] using this

theorem swap (k i a b s : ℕ) :
    (3:ℤ)^(k-2-i)*2^(s+b)-3^(k-2-i)*2^(s+a) =
      3^(k-2-i)*2^s*(2^b-2^a) := by rw [pow_add,pow_add]; ring
theorem family (m : ℕ) (p : 0 < m) (a : ℕ → ℕ)
    (rep : ∀ i < m, a (3*i) = 1 ∧ a (3*i+1) = 1 ∧ a (3*i+2) = 3)
    (last : a (3*m) = 2) :
    D a (3*m+1) = 4*32^m-3*27^m ∧
    5*(B a (3*m+1):ℤ)-19*D a (3*m+1) = -14*32^m ∧
    ¬ D a (3*m+1) ∣ (B a (3*m+1):ℤ) := by
  have pre (n : ℕ) (hn : n ≤ m) : S a (3*n) = 5*n ∧
      5*B a (3*n)+19*27^n = 19*32^n := by
    induction n with
    | zero => simp [B,S]
    | succ n ih =>
      obtain ⟨e,f⟩ := ih (by omega)
      obtain ⟨x,y,z⟩ := rep n hn
      rw [Nat.mul_succ,(cat a (3*n) 3).1,(cat a (3*n) 3).2,e,pow_mul]
      have l : S (fun j => a (3*n+j)) 3 = 5 := by
        simp [S,Finset.sum_range_succ,x,y,z]
      have t : B (fun j => a (3*n+j)) 3 = 19 := by
        simp [B,S,Finset.sum_range_succ,x,y]
      rw [l,t,pow_succ 27,pow_succ 32,show (2:ℕ)^5=32 by decide]
      constructor <;> nlinarith
  obtain ⟨e,f⟩ := pre m le_rfl
  have de : D a (3*m+1) = 4*32^m-3*27^m := by
    rw [D,show S a (3*m+1) = 5*m+2 by rw [S,Finset.sum_range_succ,last,← S,e],
      pow_add,pow_mul,pow_succ (3:ℤ),pow_mul (3:ℤ)]
    ring
  have eq : 5*(B a (3*m+1):ℤ)-19*D a (3*m+1) = -14*32^m := by
    have ff : 5*(B a (3*m):ℤ)+19*27^m = 19*32^m := by exact_mod_cast f
    rw [B,e,pow_mul,de]
    push_cast
    linear_combination 3*ff
  refine ⟨de,eq,?_⟩
  intro b
  have dv : D a (3*m+1) ∣ -14*32^m := by
    rw [← eq]; exact dvd_sub (dvd_mul_of_dvd_right b _) (dvd_mul_left ..)
  have cp : IsCoprime (D a (3*m+1)) 2 := by
    obtain ⟨j,hj⟩ := (show Odd (27:ℤ) from ⟨13,by decide⟩).pow (n:=m)
    refine ⟨-1,2*32^m-3*j-1,?_⟩
    rw [de,hj]
    ring
  have cp' : IsCoprime (D a (3*m+1)) (32^m) := by
    exact (show IsCoprime (D a (3*m+1)) (2^5) from cp.pow_right).pow_right
  have z := Int.le_of_dvd (show (0:ℤ)<14 by decide)
    (show D a (3*m+1) ∣ 14 by simpa using dvd_neg.mpr (cp'.dvd_of_dvd_mul_right dv))
  have a1 : (32:ℤ)^1 ≤ 32^m := pow_le_pow_right₀ (by decide) p
  have a2 : (27:ℤ)^m ≤ 32^m := pow_le_pow_left₀ (by decide) (by decide) _
  linarith
theorem parityTest (t : Tape) (hd : 0 < d t) (i j h : ℕ)
    (a : L t i j h ≠ 0) (b : (L t i j h).natAbs < 2*d t) : ¬ d t ∣ top t 0 := by
  intro u
  have v := Nat.le_of_dvd (Int.natAbs_pos.mpr a)
    (Int.natAbs_dvd_natAbs.mpr (L6b t hd i j h u))
  exact b.not_ge (by simpa [Int.natAbs_mul] using v)

theorem blockBound (s r : ℤ) (x : ℕ → ℤ) (h : ℕ) (cop : IsCoprime s r)
    (step : ∀ i < h, s*x (i+1) = r*x i) (even : 2 ∣ x h) (odd : IsCoprime 2 r)
    (ne : x 0 ≠ 0) (q b R den : ℕ) (hull : (x 0).natAbs * den ≤ q*b*R) :
    2*s.natAbs^h*den ≤ q*b*R :=
  le_trans (Nat.mul_le_mul_right den (block s r x h cop step even odd ne)) hull
end Collatz.S02
