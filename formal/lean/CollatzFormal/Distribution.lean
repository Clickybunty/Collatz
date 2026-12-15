import CollatzFormal.Mask
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic.FieldSimp

open Filter Finset Topology
noncomputable section
namespace Collatz

def pattern (a : ℕ → ℕ) (k n : ℕ) := ∀ i < k, v (U^[i] n) = a i

theorem halfParity (n : ℕ) (o : Odd n) :
    ((3*n+1)/2 % 2 = 0 ↔ n%4 = 1) ∧ ((3*n+1)/2 % 2 = 1 ↔ n%4 = 3) := by
  rw [Nat.odd_iff] at o
  omega

private theorem affinePerm (m c b y : ℕ) (p : 0 < m) (cp : Nat.Coprime m c) :
    ∃ r < m, ∀ j : ℕ, (c*j+b)%m = y%m ↔ j%m = r := by
  let f : Fin m → Fin m := fun j => ⟨(c*j.val+b)%m,Nat.mod_lt _ p⟩
  have cancel {i j : ℕ} (h : c*i+b ≡ c*j+b [MOD m]) : i%m = j%m :=
    Nat.ModEq.cancel_left_of_coprime cp (Nat.ModEq.add_right_cancel' b h)
  have inj : Function.Injective f := by
    intro i j h
    have e := cancel (i := i.val) (j := j.val) (congrArg Fin.val h)
    rw [Nat.mod_eq_of_lt i.isLt,Nat.mod_eq_of_lt j.isLt] at e
    exact Fin.ext e
  obtain ⟨r,hr⟩ := Finite.surjective_of_injective inj ⟨y%m,Nat.mod_lt _ p⟩
  have er : (c*r.val+b)%m = y%m := congrArg Fin.val hr
  refine ⟨r.val,r.isLt,fun j => ?_⟩
  rw [← er]
  constructor
  · intro h
    simpa [Nat.mod_eq_of_lt r.isLt] using cancel (i := j) (j := r.val) h
  · intro h
    have t : j ≡ r.val [MOD m] := by simpa [Nat.ModEq,Nat.mod_eq_of_lt r.isLt] using h
    exact (t.mul_left c).add_right b

private theorem evenBase (a : ℕ → ℕ) (k : ℕ) (hk : 0 < k) (p : ∀ i < k, 0 < a i) :
    2 ∣ 3^k+B a k := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : k = 0
    · simp [h,B,S]
    have g := ih (by omega) fun i hi => p i (by omega)
    have l : 0 < S a k := Finset.sum_pos (fun i hi => p i (by have := Finset.mem_range.mp hi; omega))
      (Finset.nonempty_range_iff.mpr h)
    have e : 2 ∣ 2^S a k := dvd_pow_self _ l.ne'
    rw [pow_succ,B]
    omega

theorem patternClass (a : ℕ → ℕ) (k : ℕ) (p : ∀ i < k, 0 < a i) :
    ∃ r < 2^S a k, ∀ j : ℕ, pattern a k (2*j+1) ↔ j % 2^S a k = r := by
  by_cases hk : k = 0
  · subst k
    exact ⟨0,by simp [S],by simp [pattern,S,Nat.mod_one]⟩
  obtain ⟨b,hb⟩ := evenBase a k (by omega) p
  let m := 2^S a k
  have mp : 0 < m := by unfold m; positivity
  have sp : 0 < S a k := Finset.sum_pos (fun i hi => p i (by simpa using hi))
    (Finset.nonempty_range_iff.mpr hk)
  obtain ⟨y,hy⟩ : 2 ∣ m := dvd_pow_self _ sp.ne'
  obtain ⟨r,hr,he⟩ := affinePerm m (3^k) b y mp
    (((show Nat.Coprime 2 3 by decide).pow_left _).pow_right _)
  refine ⟨r,hr,fun j => ?_⟩
  change pattern a k (2*j+1) ↔ j%m = r
  rw [← he, Nat.mod_eq_of_lt (show y < m by omega)]
  have eq : 3^k*(2*j+1)+B a k = 2*(3^k*j+b) := by linarith only [hb]
  have o : Odd (2*j+1) := ⟨j,rfl⟩
  constructor
  · intro h
    have u : Odd (U^[k] (2*j+1)) := by
      cases k with
      | zero => exact o
      | succ i => rw [Function.iterate_succ_apply']; exact oddU _
    have e := (maskIff a _ k _ o u p).mpr ⟨rfl,h⟩
    obtain ⟨t,ht⟩ := u
    rw [ht,eq] at e
    have l : 3^k*j+b = y+m*t := by
      change m*(2*t+1) = _ at e
      linarith only [e,hy]
    rw [l,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (by omega : y < m)]
  · intro h
    have e := Nat.mod_add_div (3^k*j+b) m
    rw [h] at e
    let t := (3^k*j+b)/m
    apply ((maskIff a _ k (2*t+1) o ⟨t,rfl⟩ p).mp _).2
    rw [eq]
    change m*(2*t+1) = _
    change y+m*t = _ at e
    linarith only [e,hy]

def oddCount (P : ℕ → Prop) (n : ℕ) : ℕ := by
  classical
  exact ∑ j ∈ range n, if P (2*j+1) then 1 else 0

def OddDensity (P : ℕ → Prop) (d : ℝ) :=
  Tendsto (fun n : ℕ => (oddCount P n : ℝ)/n) atTop (𝓝 d)

theorem classCount (P : ℕ → Prop) {m r : ℕ} (hr : r < m)
    (e : ∀ j : ℕ, P (2*j+1) ↔ j%m = r) (n : ℕ) :
    m * oddCount P n + n%m = n + if r < n%m then m else 0 := by
  classical
  induction n with
  | zero => simp [oddCount]
  | succ n ih =>
    have h : oddCount P (n+1) = oddCount P n + if n%m = r then 1 else 0 := by
      simp only [oddCount,sum_range_succ,e]
    rw [h,mul_add, Nat.add_mod]
    have l := Nat.mod_lt n (show 0 < m by omega)
    by_cases hm : m = 1
    · subst m; have er : r = 0 := by omega
      simp [Nat.mod_one,er] at ih ⊢
      omega
    rw [Nat.mod_eq_of_lt (by omega : 1 < m)]
    by_cases hm' : n%m+1 = m
    · rw [hm',Nat.mod_self]
      split_ifs at * <;> simp only [mul_zero,mul_one] at * <;> omega
    rw [Nat.mod_eq_of_lt (by omega : n%m+1 < m)]
    split_ifs at * <;> simp only [mul_zero,mul_one] at * <;> omega

theorem classDensity (P : ℕ → Prop) {m r : ℕ} (hr : r < m)
    (e : ∀ j : ℕ, P (2*j+1) ↔ j%m = r) : OddDensity P (1/m) := by
  have p : 0 < (m : ℝ) := by exact_mod_cast (show 0 < m by omega)
  have l := tendsto_const_div_atTop_nhds_zero_nat (𝕜 := ℝ) 1
  unfold OddDensity
  have lo := (tendsto_const_nhds (x := 1/(m:ℝ))).sub l
  have hi := (tendsto_const_nhds (x := 1/(m:ℝ))).add l
  rw [sub_zero] at lo
  rw [add_zero] at hi
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' lo hi ?_ ?_ <;>
    filter_upwards [eventually_gt_atTop 0] with n hn
  all_goals
    have q : 0 < (n : ℝ) := by positivity
    have b := classCount P hr e n
    have a := Nat.mod_lt n (show 0 < m by omega)
    have b₁ : (n : ℝ) ≤ m * (oddCount P n : ℝ) + m := by
      exact_mod_cast (show n ≤ m * oddCount P n + m by split at b <;> omega)
    have b₂ : m * (oddCount P n : ℝ) ≤ (n : ℝ) + m := by
      exact_mod_cast (show m * oddCount P n ≤ n + m by split at b <;> omega)
    field_simp
    linarith

theorem patternDensity (a : ℕ → ℕ) (k : ℕ) (p : ∀ i < k, 0 < a i) :
    OddDensity (pattern a k) (1/(2:ℝ)^S a k) := by
  obtain ⟨_,hr,he⟩ := patternClass a k p
  simpa using classDensity _ hr he

theorem depthDensity (r : ℕ) (p : 0 < r) :
    OddDensity (fun n => v n = r) (1/(2:ℝ)^r) := by
  have h : pattern (fun _ => r) 1 = (fun n => v n = r) := by
    funext n
    simp [pattern]
  simpa [h,S] using patternDensity (fun _ => r) 1 (fun _ _ => p)

theorem depthMean : HasSum (fun r : ℕ => (r:ℝ)*(1/2:ℝ)^r) 2 := by
  convert hasSum_coe_mul_geometric_of_norm_lt_one (r := (1/2:ℝ)) (by norm_num) using 1
  norm_num

theorem depthSecond : HasSum (fun r : ℕ => (r:ℝ)^2*(1/2:ℝ)^r) 6 := by
  convert hasSum_sq_mul_geometric_of_norm_lt_one (r := (1/2:ℝ)) (by norm_num) using 1
  norm_num
end Collatz
