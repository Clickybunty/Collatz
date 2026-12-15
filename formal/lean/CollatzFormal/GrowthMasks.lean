import CollatzFormal.EscapeTest

open Filter Real Finset
noncomputable section
namespace Collatz

def Schedule.Light (s : Schedule) := ∀ k, 2^S s.a k ≤ 3^k
def Cap (n : ℕ) := ∃ b : ℝ, ∀ k, (∑ i ∈ range k, correction (U^[i] n)) ≤ b

theorem lightIff {s : Schedule} {n : ℕ} (p : ∀ i, v (U^[i] n) = s.a i) :
    s.Light ↔ Critical n := by
  unfold Schedule.Light Critical gain budgetAt
  rw [show (fun i => v (U^[i] n)) = s.a from funext p]
  apply forall_congr'
  intro k
  rw [sub_nonneg,← log_pow,← log_pow,log_le_log_iff (by positivity) (by positivity)]
  norm_cast

theorem lightStable {s : Schedule} (h : s.Light) (st : s.Stable) :
    ∃ n, Odd n ∧ Critical n ∧ Ground n ∧ Free n := by
  obtain ⟨n,o,p⟩ := s.stableIff.mp st
  have g := (lightIff p).mp h
  have a := criticalEscape o g
  exact ⟨n,o,g,a.1,a.2.1⟩

theorem criticalTails {n : ℕ} (o : Odd n) (inj : Free n) (cap : Cap n) (K : ℕ) :
    ∃ i ≥ K, Critical (U^[i] n) := by
  obtain ⟨b,hb⟩ := cap
  exact tailCritical (gainEscape o inj b hb) K

theorem growthJumps (cap : ∀ n : ℕ, Odd n → Free n → Cap n) :
    (∀ n : ℕ, Odd n → ¬ Free n) ↔ ∀ s : Schedule, s.Light → s.Jumps := by
  constructor
  · intro no s l
    apply s.jumpsIff.mpr
    intro st
    obtain ⟨n,o,_,_,f⟩ := lightStable l st
    exact no n o f
  · intro jumps n o f
    obtain ⟨i,_,h⟩ := criticalTails o f (cap n o f) 0
    let x := U^[i] n
    have ox : Odd x := oddAt o i
    let s : Schedule := ⟨fun j => v (U^[j] x),fun j => posV (oddAt ox j)⟩
    have p : ∀ j, v (U^[j] x) = s.a j := fun _ => rfl
    exact (s.jumpsIff.mp (jumps s ((lightIff p).mpr h))) (s.stableIff.mpr ⟨x,ox,p⟩)

theorem repeatGap (s : Schedule) {x y k : ℕ} (ox : Odd x) (oy : Odd y)
    (px : pattern s.a k x) (py : pattern s.a k y) (lt : x < y) :
    x + s.modulus k ≤ y ∧
    U^[k] x + 2*3^k ≤ U^[k] y := by
  obtain ⟨a,ha⟩ := (s.classIff x k ox).mp px
  obtain ⟨b,hb⟩ := (s.classIff y k oy).mp py
  have l : a < b := by
    by_contra! h
    have := Nat.mul_le_mul_left (s.modulus k) h
    omega
  have ge := Nat.mul_le_mul_left (s.modulus k) (show a+1 ≤ b from l)
  rw [Nat.mul_succ] at ge
  have gap : x+s.modulus k ≤ y := by omega
  refine ⟨gap,?_⟩
  have ex := (maskIff s.a x k _ ox (oddAt ox k) (fun i _ => s.pos i)).mpr ⟨rfl,px⟩
  have ey := (maskIff s.a y k _ oy (oddAt oy k) (fun i _ => s.pos i)).mpr ⟨rfl,py⟩
  apply (Nat.mul_le_mul_left_iff (show 0 < 2^S s.a k by positivity)).mp
  rw [mul_add,ex,ey]
  unfold Schedule.modulus at gap
  linarith only [Nat.mul_le_mul_left (3^k) gap]

theorem longRise {n : ℕ} (l : ℕ) (ones : ∀ i < l, v (U^[i] n) = 1) :
    2^l * (U^[l] n+1) = 3^l*(n+1) := by
  induction l with
  | zero => simp
  | succ l ih =>
    have e := exactStep (U^[l] n)
    rw [ones l (by omega),pow_one] at e
    rw [Function.iterate_succ_apply',pow_succ 2,pow_succ 3]
    have a : 2*(U (U^[l] n)+1) = 3*(U^[l] n+1) := by omega
    rw [mul_assoc,a,mul_left_comm,ih (fun i hi => ones i (by omega))]
    ring

theorem riseClass {n : ℕ} (o : Odd n) (l : ℕ) (ones : ∀ i < l, v (U^[i] n) = 1) :
    2^(l+1) ∣ n+1 ∧ 3^l ∣ U^[l] n+1 := by
  have e := longRise l ones
  have cp := ((show Nat.Coprime 2 3 by decide).pow_left l).pow_right l
  have a : 2 ∣ U^[l] n+1 := by have := Nat.odd_iff.mp (oddAt o l); omega
  constructor
  · apply (((show Nat.Coprime 2 3 by decide).pow_left (l+1)).pow_right l).dvd_of_dvd_mul_left
    rw [← e,pow_succ]
    exact Nat.mul_dvd_mul_left _ a
  · exact cp.symm.dvd_of_dvd_mul_left (by rw [e]; exact dvd_mul_right _ _)

theorem depthLedger {n : ℕ} (o : Odd n) (k : ℕ) :
    budgetAt n k + (∑ i ∈ range k, if v (U^[i] n) = 1 then 1 else 0) =
      2*k + ∑ i ∈ range k, (v (U^[i] n)-2) := by
  induction k with
  | zero => simp [budgetAt,S]
  | succ k ih =>
    rw [nextBudget,sum_range_succ,sum_range_succ]
    have := posV (oddAt o k)
    split <;> omega

theorem heightWindow {n : ℕ} (o : Odd n) (k : ℕ) (b : ℝ)
    (cap : (∑ i ∈ range k, correction (U^[i] n)) ≤ b) :
    gain n k ≤ log (U^[k] n) - log n ∧ log (U^[k] n) - log n ≤ gain n k + b := by
  have pos : 0 ≤ ∑ i ∈ range k, correction (U^[i] n) := by
    refine sum_nonneg (fun i _ => ?_)
    exact log_nonneg (le_add_of_nonneg_right (by positivity))
  rw [logBudget o]
  unfold gain
  exact ⟨le_add_of_nonneg_right pos,add_le_add_right cap _⟩

end Collatz
