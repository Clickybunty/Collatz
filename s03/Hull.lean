import Bridge
namespace Collatz.S03
set_option maxHeartbeats 6000000
theorem cyclicLower (f : ℕ → ℤ) (n : ℕ) (p : 0<n) (close : f n=f 0)
    (step : ∀ i<n, ∃ s r : ℤ, 0≤r ∧ r<s ∧ r*f i ≤ s*f (i+1)) :
    0 ≤ f 0 := by
  by_contra! h
  have move (i : ℕ) (l : i≤n) : f 0≤f i ∧ (0 < i → f 0<f i) := by
    induction i with
    | zero => simp
    | succ i ih =>
      obtain ⟨s,r,a,b,c⟩ := step i l
      have u := mul_le_mul_of_nonneg_left (ih (by omega)).1 a
      have v : f 0 < f (i+1) := by
        apply lt_of_mul_lt_mul_left _ (show 0≤s by omega)
        nlinarith
      exact ⟨v.le,fun _ => v⟩
  have := (move n le_rfl).2 p
  omega
theorem hull (x : ℕ → ℤ) (n : ℕ) (p : 0<n) (close : x n=x 0)
    (q den lo hi : ℤ) (qp : 0≤q)
    (steps : ∀ i<n, ∃ s r a : ℤ, 0≤r ∧ r<s ∧ s*x (i+1)=r*x i+q*a ∧
       (s-r)*lo ≤ den*a ∧ den*a ≤ (s-r)*hi) :
    q*lo ≤ den*x 0 ∧ den*x 0 ≤ q*hi := by
  constructor
  · apply sub_nonneg.mp
    apply cyclicLower (fun i => den*x i-q*lo) n p (by rw [close])
    intro i l
    obtain ⟨s,r,a,u,v,e,g,_⟩ := steps i l
    refine ⟨s,r,u,v,?_⟩
    have := mul_le_mul_of_nonneg_left g qp
    linear_combination this - den*e
  · apply sub_nonneg.mp
    apply cyclicLower (fun i => q*hi-den*x i) n p (by rw [close])
    intro i l
    obtain ⟨s,r,a,u,v,e,_,g⟩ := steps i l
    refine ⟨s,r,u,v,?_⟩
    have := mul_le_mul_of_nonneg_left g qp
    linear_combination this + den*e
theorem blockPrice (x : ℕ → ℤ) (n : ℕ) (p : 0<n) (close : x n=x 0)
    (q den lo hi b c : ℤ) (qp : 0≤q) (dp : 0<den) (bp : 0<b)
    (steps : ∀ i<n, ∃ s r a : ℤ, 0≤r ∧ r<s ∧ s*x (i+1)=r*x i+q*a ∧
       (s-r)*lo ≤ den*a ∧ den*a ≤ (s-r)*hi)
    (s r a : ℤ) (h : ℕ) (run : ∀ i<h, s*x (i+1)=r*x i+q*a)
    (fix : (s-r)*c=b*a) (cl : b*lo ≤ den*c) (ch : den*c ≤ b*hi)
    (cop : IsCoprime s r) (odd : IsCoprime 2 r)
    (even : 2 ∣ b*x h-q*c) (ne : b*x 0-q*c ≠ 0) :
    (2:ℤ)*|s|^h*den ≤ q*b*(hi-lo) := by
  have eq (i : ℕ) (l : i<h) : s*(b*x (i+1)-q*c)=r*(b*x i-q*c) := by
    linear_combination b*run i l - q*fix
  have z := S02.block s r (fun i => b*x i-q*c) h cop eq even odd ne
  have zz : (2:ℤ)*|s|^h ≤ |b*x 0-q*c| := by
    simpa using (Int.ofNat_le.mpr z)
  obtain ⟨u,v⟩ := hull x n p close q den lo hi qp steps
  apply le_trans (mul_le_mul_of_nonneg_right zz dp.le)
  rw [← abs_of_pos dp,← abs_mul]
  apply abs_le.mpr
  constructor
  · linear_combination (mul_le_mul_of_nonneg_left u bp.le) + (mul_le_mul_of_nonneg_left ch qp)
  · linear_combination (mul_le_mul_of_nonneg_left v bp.le) + (mul_le_mul_of_nonneg_left cl qp)
end Collatz.S03
