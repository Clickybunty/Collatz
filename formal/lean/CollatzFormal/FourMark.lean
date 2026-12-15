import CollatzFormal.Relative

namespace Collatz
noncomputable section
open Real Finset

def burst (n k : ℕ) := 3 * U^[k] n + 1
def miss (n k a : ℕ) : ℤ := (2:ℤ)^a*n - burst n k
def fourMiss (n k : ℕ) : ℤ := miss n k 2

theorem initialFour (n : ℕ) : fourMiss n 0 = (n:ℤ)-1 := by
  simp [fourMiss,miss,burst]
  ring

theorem initialRate (n : ℕ) :
    (fourMiss n 0 : ℝ)/(4*n) = ((n:ℝ)-1)/(4*n) := by
  rw [initialFour]
  push_cast
  rfl

theorem burstPath (n k : ℕ) :
    2^budgetAt n k * burst n k = 3^(k+1)*n + 3*orbitOffset n k + 2^budgetAt n k := by
  unfold burst
  rw [mul_add,mul_one,mul_left_comm,relPath,pow_succ]
  ring

theorem missScaled (n k a : ℕ) :
    (2:ℤ)^budgetAt n k * miss n k a =
    (2^a*(n:ℤ)-1)*2^budgetAt n k - 3^(k+1)*n - 3*orbitOffset n k := by
  have h : (2:ℤ)^budgetAt n k * burst n k =
      3^(k+1)*n + 3*orbitOffset n k + 2^budgetAt n k := by
    exact_mod_cast burstPath n k
  rw [miss,mul_sub,h]
  ring

theorem fourFormula (n k : ℕ) :
    (fourMiss n k : ℚ) = ((4*(n:ℚ)-1)*2^budgetAt n k -
      3^(k+1)*n - 3*orbitOffset n k)/2^budgetAt n k := by
  rw [eq_div_iff (by positivity),mul_comm]
  unfold fourMiss
  have h := missScaled n k 2
  norm_num at h
  exact_mod_cast h

theorem markHit {n : ℕ} (o : Odd n) (k a : ℕ) :
    miss n k a = 0 ↔ v (U^[k] n) = a ∧ U^[k+1] n = n := by
  rw [miss,sub_eq_zero,Function.iterate_succ_apply']
  have eq : (2:ℤ)^a*n = burst n k ↔ 2^a*n = 3*U^[k] n+1 := by
    unfold burst
    norm_cast
  rw [eq]
  constructor
  · intro h
    have e := uniqueStep o h
    exact ⟨e.1.symm,e.2.symm⟩
  · rintro ⟨h,g⟩
    have e := exactStep (U^[k] n)
    rwa [h,g] at e

theorem markChain (n k r s : ℕ) (h : v (U^[k] n) = r+s) :
    C^[r] (burst n k) = 2^s * U^[k+1] n := by
  rw [Function.iterate_succ_apply',burst,← exactStep,h,pow_add,mul_assoc,halvings]

theorem logFour {n : ℕ} (o : Odd n) (k : ℕ) :
    log ((burst n k:ℝ)/(4*n)) =
    (k+1:ℝ)*log 3 - (budgetAt n k+2:ℝ)*log 2 +
      ∑ i ∈ range (k+1), correction (U^[i] n) := by
  have p : 0 < n := by have := Nat.odd_iff.mp o; omega
  have q : 0 < U^[k+1] n := by have := Nat.odd_iff.mp (oddAt o (k+1)); omega
  have b : (burst n k:ℝ) = 2^v (U^[k] n)*(U^[k+1] n:ℝ) := by
    exact_mod_cast (show burst n k = 2^v (U^[k] n)*U^[k+1] n by
      rw [Function.iterate_succ_apply',exactStep]; rfl)
  have e := logBudget o (k+1)
  rw [nextBudget] at e
  push_cast at e
  rw [b,log_div (by positivity) (by positivity),
    log_mul (by positivity) (by positivity),log_pow,
    log_mul (by norm_num : (4:ℝ) ≠ 0) (by positivity),
    show (4:ℝ) = 2^2 by norm_num,log_pow]
  push_cast
  linarith only [e]

theorem twoRises {n : ℕ} (a : v n = 1) (b : v (U n) = 1) :
    n % 8 = 7 ∧ 4 * U (U n) = 9*n+5 ∧ 4*fourMiss n 2 = -(11*(n:ℤ)+19) := by
  have e := exactStep n
  have f := exactStep (U n)
  rw [a,pow_one] at e
  rw [b,pow_one] at f
  have := Nat.odd_iff.mp (oddU (U n))
  simp [fourMiss,miss,burst,Function.iterate_succ_apply']
  omega

theorem runMark {n : ℕ} (r : ℕ) (h : ∀ i < r, v (U^[i] n) = 1) :
    2^r * (burst n r + 2) = 3^(r+1)*(n+1) := by
  have e := longRise r h
  unfold burst
  rw [show 3 * U^[r] n + 1 + 2 = 3 * (U^[r] n + 1) by ring,mul_left_comm,e,pow_succ]
  ring

theorem markResidue {n : ℕ} (o : Odd n) (k : ℕ) :
    fourMiss n k % 6 = (4*(n:ℤ)-4)%6 := by
  have := Nat.odd_iff.mp (oddAt o k)
  norm_num [fourMiss,miss,burst]
  omega

theorem markNine (n k : ℕ) :
    burst n (k+1) % 18 = 4 ∨ burst n (k+1) % 18 = 16 := by
  let x := U^[k] n
  have e := exactStep x
  have z : ¬ 3 ∣ U x := by
    intro h
    have t := dvd_mul_of_dvd_right h (2^v x)
    rw [e] at t
    omega
  have := Nat.odd_iff.mp (oddU x)
  rw [burst,Function.iterate_succ_apply']
  change (3*U x+1)%18 = 4 ∨ (3*U x+1)%18 = 16
  omega

theorem markGap {n : ℕ} (o : Odd n) (k : ℕ) (h : fourMiss n k ≠ 0) :
    2 ≤ |fourMiss n k| ∧ (n%3=1 → 6 ≤ |fourMiss n k|) := by
  have r := markResidue o k
  rw [le_abs, le_abs]
  omega

theorem nearBack {n m x p q r t : ℕ} (big : 19963 ≤ n) (tight : 4*m < 9*n+5)
    (lo : 4*n < 3*x+1+810) (hi : 3*x+1 < 4*n+4374)
    (a : n ≤ p) (b : q ≤ m) (d : n ≤ r)
    (i : 2*x=3*p+1 ∨ 4*x=3*p+1) (j : 2*p=3*q+1 ∨ 4*p=3*q+1)
    (l : 2*q=3*r+1 ∨ 4*q=3*r+1) (src : 128*n=81*t+119) :
    ∃ h : ℤ, 4*(n:ℤ)-(3*x+1)=81*h := by
  have e : 4*x=3*p+1 := i.resolve_left (by intro h; linarith only [h,hi,a,big])
  have f : 2*p=3*q+1 := j.resolve_right (by intro h; linarith only [h,e,lo,b,big,tight])
  have g : 4*q=3*r+1 := l.resolve_left (by intro h; linarith only [h,e,f,hi,d,big])
  have h : 32*(4*(n:ℤ)-(3*x+1))=81*((t:ℤ)-r) := by
    zify at e f g src
    linarith only [e,f,g,src]
  exact ⟨38*((t:ℤ)-r)-15*(4*(n:ℤ)-(3*x+1)), by linarith only [h]⟩

theorem nearFront {n m x z v s : ℕ} (big : 19963 ≤ n) (tight : 4*m < 9*n+5)
    (cl : n%2592=1819) (lo : 4*n < 3*x+1+810) (hi : 3*x+1 < 4*n+4374)
    (a : n ≤ z) (b : n ≤ v ∧ v ≤ m) (d : s ≤ m)
    (i : 2*z=3*x+1 ∨ 4*z=3*x+1) (j : 2*v=3*z+1 ∨ 4*v=3*z+1)
    (l : 2*s=3*v+1 ∨ 4*s=3*v+1) (o : v%2=1) (u : s%2=1) :
    let D := 4*(n:ℤ)-(3*x+1)
    (0 < D ∧ D%16=10) ∨ (D ≤ 0 ∧ (D%64=42 ∨ D%64=0)) := by
  dsimp
  have cn : n%16=11 := by omega
  rcases i with i|i
  · have f : 4*v=3*z+1 := by omega
    by_cases h : 3*x+1 < 4*n
    · left; omega
    · have g : 4*s=3*v+1 := by omega
      right; omega
  · have f : 2*v=3*z+1 := by omega
    have g : 4*s=3*v+1 := by omega
    right; omega

theorem nearCRT (D h : ℤ) (e : D=81*h) (lo : D < 810) (hi : -4374 < D)
    (r : (0 < D ∧ D%16=10) ∨ (D ≤ 0 ∧ (D%64=42 ∨ D%64=0))) : D=0 := by
  have f : h=49*D-64*62*h := by linarith
  rcases r with r|⟨_,r|r⟩
  · have : h%16=10 := by omega
    omega
  · have : h%64=10 := by omega
    omega
  · have : h%64=0 := by omega
    omega

namespace Cycle
variable {w : Word} (c : Cycle w)

theorem tightGap (u m i : ℕ) (b : ∀ j, c.x u ≤ c.x j ∧ c.x j ≤ c.x m)
    (tight : 4*c.x m < 9*c.x u + 5) :
    3*c.x i+1+810 ≤ 4*c.x u ∨ 3*c.x i+1=4*c.x u ∨ 4*c.x u+4374 ≤ 3*c.x i+1 := by
  by_cases lo : 4*c.x u < 3*c.x i+1+810
  swap; · omega
  by_cases hi : 3*c.x i+1 < 4*c.x u+4374
  swap; · omega
  have low := c.lowOfTight u m b tight
  obtain ⟨cl,big⟩ := c.narrowMinimumClass u m b tight
  obtain ⟨t,src⟩ := c.lowerSource u m b low
  have edge (j : ℕ) : 2*c.x (j+1)=3*c.x j+1 ∨ 4*c.x (j+1)=3*c.x j+1 := by
    have f := c.step j
    rcases c.binaryOfLow u m b low j with a|a <;> rw [a] at f <;> norm_num at f <;> omega
  obtain ⟨p,hp⟩ := c.pred i
  obtain ⟨q,hq⟩ := c.pred p
  obtain ⟨r,hr⟩ := c.pred q
  have ep := edge p
  have eq := edge q
  have er := edge r
  rw [hp] at ep
  rw [hq] at eq
  rw [hr] at er
  obtain ⟨h,e⟩ := nearBack big tight lo hi (b p).1 (b q).2 (b r).1 ep eq er src
  have f := nearFront big tight cl lo hi (b (i+1)).1 (b (i+1+1)) (b (i+1+1+1)).2
    (edge i) (edge (i+1)) (edge (i+1+1)) (Nat.odd_iff.mp (c.odd _)) (Nat.odd_iff.mp (c.odd _))
  have := nearCRT _ h e (by omega) (by omega) f
  omega
end Cycle

theorem offsetBounds {n : ℕ} (o : Odd n) (k : ℕ) :
    k ≤ budgetAt n k ∧ 3^k ≤ orbitOffset n k + 2^k ∧
    2^k * (orbitOffset n k + 2^budgetAt n k) ≤ 3^k * 2^budgetAt n k := by
  induction k with
  | zero => simp [orbitOffset,B]
  | succ k ih =>
    obtain ⟨le,low,high⟩ := ih
    have pos := posV (oddAt o k)
    have m := Nat.pow_le_pow_right (by decide : 0 < 2) le
    have t := Nat.pow_le_pow_right (by decide : 0 < 2)
      (show budgetAt n k + 1 ≤ budgetAt n (k+1) by rw [nextBudget]; omega)
    rw [pow_succ] at t
    have e : orbitOffset n (k+1) = 3*orbitOffset n k + 2^budgetAt n k := rfl
    refine ⟨by rw [nextBudget]; omega, ?_, ?_⟩
    · rw [e,pow_succ,pow_succ]
      omega
    · have l := Nat.pow_le_pow_left (by decide : 2 ≤ 3) k
      have g := Nat.mul_le_mul_right (2^budgetAt n (k+1)-2^budgetAt n k*2)
        (show 2^k*2 ≤ 3^k*3 by omega)
      rw [Nat.mul_sub,Nat.mul_sub] at g
      rw [e,pow_succ,pow_succ]
      have h := Nat.mul_le_mul_left (2^k*2) t
      have j := Nat.mul_le_mul_left (3^k*3) t
      zify [h,j] at g
      zify at high ⊢
      linarith only [high,g]

theorem splitForecast (n k T S₀ h : ℕ)
    (below : ∀ s, k ≤ s → s < S₀ → (T+h)*2^s+3*2^k ≤ 2^s+3^(k+1)*n+3*3^k)
    (above : ∀ s, k ≤ s → S₀ ≤ s →
      2^k*(3^(k+1)*n+h*2^s)+3*3^k*2^s ≤ 2^k*((T+2)*2^s))
    (o : Odd n) : T+h ≤ burst n k ∨ burst n k+h ≤ T := by
  obtain ⟨a,b,c⟩ := offsetBounds o k
  have e := burstPath n k
  rcases lt_or_ge (budgetAt n k) S₀ with g|g
  · left
    apply Nat.le_of_mul_le_mul_left _ (show 0 < 2^budgetAt n k by positivity)
    linarith only [e,b,below _ a g]
  · right
    apply Nat.le_of_mul_le_mul_left _ (show 0 < 2^budgetAt n k by positivity)
    apply Nat.le_of_mul_le_mul_left _ (show 0 < 2^k by positivity)
    linarith only [congrArg (fun z : ℕ => 2^k*z) e,c,above _ a g]

theorem twoPointForecast (n k T j h : ℕ) (o : Odd n)
    (left : (T+h)*2^j ≤ 3^(k+1)*n)
    (right : 2^k*(3^(k+1)*n+h*2^(j+1))+3*3^k*2^(j+1) ≤ 2^k*((T+2)*2^(j+1))) :
    T+h ≤ burst n k ∨ burst n k+h ≤ T := by
  apply splitForecast n k T (j+1) h _ _ o
  · intro s _ g
    have l := Nat.mul_le_mul_left (T+h)
      (Nat.pow_le_pow_right (by decide : 0 < 2) (show s ≤ j by omega))
    have m := Nat.pow_le_pow_left (by decide : 2 ≤ 3) k
    linarith only [m,l,left,Nat.zero_le (2^s)]
  · intro s _ g
    have m := Nat.mul_le_mul_left (2^k*(3^(k+1)*n))
      (Nat.pow_le_pow_right (by decide : 0 < 2) g)
    apply Nat.le_of_mul_le_mul_left _ (show 0 < 2^(j+1) by positivity)
    linarith only [m,Nat.mul_le_mul_left (2^s) right]

end
end Collatz
