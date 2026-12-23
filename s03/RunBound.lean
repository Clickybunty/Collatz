import Hull
namespace Collatz.S03
open Grain
set_option maxHeartbeats 6000000
theorem runBound (x : ℕ → ℤ) (n : ℕ) (p : 0<n) (close : x n=x 0)
    (q den lo hi b c : ℤ) (qp : 0≤q) (dp : 0<den) (bp : 0<b)
    (steps : ∀ i<n, ∃ s r a : ℤ, 0≤r ∧ r<s ∧ s*x (i+1)=r*x i+q*a ∧
       (s-r)*lo ≤ den*a ∧ den*a ≤ (s-r)*hi)
    (s r a : ℤ) (h : ℕ) (hp : 0<h) (sp : 0<s) (run : ∀ i<h, s*x (i+1)=r*x i+q*a)
    (fix : (s-r)*c=b*a) (cl : b*lo ≤ den*c) (ch : den*c ≤ b*hi)
    (cop : IsCoprime s r) (odd : IsCoprime 2 r)
    (bo : Odd b) (co : Odd c) (qo : Odd q) (xo : Odd (x h)) (different : x 0 ≠ x 1) :
    (2:ℤ)*|s|^h*den ≤ q*b*(hi-lo) := by
  apply blockPrice x n p close q den lo hi b c qp dp bp steps s r a h run fix cl ch cop odd
  · obtain ⟨i,u⟩ := bo.mul xo
    obtain ⟨j,v⟩ := qo.mul co
    exact ⟨i-j,by linarith⟩
  · intro eq
    apply different
    apply mul_left_cancel₀ (mul_pos bp sp).ne'
    linear_combination -b*run 0 hp + (s-r)*eq + q*fix

theorem equalRun (x : ℕ → ℤ) (n : ℕ) (p : 0<n) (close : x n=x 0)
    (q s r lo hi : ℤ) (qp : 0≤q) (rp : 0≤r) (rs : r<s)
    (steps : ∀ i<n, ∃ a : ℤ, s*x (i+1)=r*x i+q*a ∧ lo ≤ a ∧ a ≤ hi)
    (c : ℤ) (h : ℕ) (hp : 0<h) (run : ∀ i<h, s*x (i+1)=r*x i+q*c)
    (cl : lo ≤ c) (ch : c ≤ hi)
    (cop : IsCoprime s r) (odd : IsCoprime 2 r)
    (bo : Odd (s-r)) (co : Odd c) (qo : Odd q) (xo : Odd (x h)) (different : x 0 ≠ x 1) :
    (2:ℤ)*s^h ≤ q*(hi-lo) := by
  have b : 0 < s-r := by omega
  have step (i : ℕ) (l : i<n) : ∃ S R A : ℤ, 0≤R ∧ R<S ∧ S*x (i+1)=R*x i+q*A ∧
       (S-R)*lo ≤ (s-r)*A ∧ (s-r)*A ≤ (S-R)*hi := by
    obtain ⟨a,e,u,v⟩ := steps i l
    exact ⟨s,r,a,rp,rs,e,mul_le_mul_of_nonneg_left u b.le,mul_le_mul_of_nonneg_left v b.le⟩
  have z := runBound x n p close q (s-r) lo hi (s-r) c qp b b step s r c h hp
    (by omega) run rfl (mul_le_mul_of_nonneg_left cl b.le) (mul_le_mul_of_nonneg_left ch b.le)
    cop odd bo co qo xo different
  rw [abs_of_pos (show 0<s by omega),mul_right_comm q] at z
  exact (mul_le_mul_iff_left₀ b).mp z
end Collatz.S03
