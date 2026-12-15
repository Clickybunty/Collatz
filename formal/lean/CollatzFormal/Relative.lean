import CollatzFormal.Blocks

namespace Collatz
noncomputable section
open Real Finset

def ratio (n k : ℕ) : ℝ := (U^[k] n : ℝ) / n
def err (n k : ℕ) := ratio n k - 1
def orbitOffset (n k : ℕ) := B (fun i => v (U^[i] n)) k

theorem relPath (n k : ℕ) :
    2^budgetAt n k * U^[k] n = 3^k*n + orbitOffset n k :=
  openPath (fun i => v (U^[i] n)) (fun i => U^[i] n) k
    (fun i _ => by rw [Function.iterate_succ_apply']; exact exactStep _)

theorem relSplit {n : ℕ} (p : 0 < n) (k : ℕ) :
    ratio n k = (3:ℝ)^k / 2^budgetAt n k + orbitOffset n k / ((2:ℝ)^budgetAt n k*n) := by
  have e : (2:ℝ)^budgetAt n k * U^[k] n = 3^k*n + orbitOffset n k := by
    exact_mod_cast relPath n k
  unfold ratio
  field_simp
  nlinarith only [e]

theorem errScaled {n : ℕ} (p : 0 < n) (k : ℕ) :
    (2:ℝ)^budgetAt n k*n*err n k =
      ((3:ℝ)^k-2^budgetAt n k)*n+orbitOffset n k := by
  rw [err,relSplit p]
  field_simp
  ring

theorem errZero {n : ℕ} (p : 0 < n) (k : ℕ) :
    err n k = 0 ↔ U^[k] n = n := by
  have hp : (n:ℝ) ≠ 0 := by positivity
  rw [err,sub_eq_zero,ratio,div_eq_iff hp,one_mul]
  norm_cast

theorem errGrid {n : ℕ} (o : Odd n) (k : ℕ) (h : U^[k] n ≠ n) :
    2 / (n:ℝ) ≤ |err n k| := by
  have a := Nat.odd_iff.mp o
  have b := Nat.odd_iff.mp (oddAt o k)
  have p : (0:ℝ) < n := by exact_mod_cast (show 0 < n by omega)
  rw [err,ratio,div_sub_one p.ne',abs_div,abs_of_pos p]
  apply div_le_div_of_nonneg_right _ p.le
  rcases lt_or_gt_of_ne h with h | h
  · have l : (U^[k] n:ℝ)+2 ≤ n := by exact_mod_cast (show U^[k] n + 2 ≤ n by omega)
    exact le_trans (by linarith : (2:ℝ) ≤ -((U^[k] n:ℝ)-n)) (neg_le_abs _)
  · have l : (n:ℝ)+2 ≤ U^[k] n := by exact_mod_cast (show n+2 ≤ U^[k] n by omega)
    exact le_trans (by linarith : (2:ℝ) ≤ (U^[k] n:ℝ)-n) (le_abs_self _)

theorem relLog {n : ℕ} (o : Odd n) (k : ℕ) :
    log (1+err n k) = gain n k + ∑ i ∈ range k, correction (U^[i] n) := by
  have a := Nat.odd_iff.mp o
  have b := Nat.odd_iff.mp (oddAt o k)
  have p : (0:ℝ) < n := by exact_mod_cast (show 0 < n by omega)
  have q : (0:ℝ) < U^[k] n := by exact_mod_cast (show 0 < U^[k] n by omega)
  rw [err,add_sub_cancel,ratio,log_div q.ne' p.ne']
  exact logBudget o k

theorem depthTwo {n : ℕ} (p : 1 < n) (a : v n = 2) :
    U n < n ∧ 4*(n-U n) = n-1 := by
  have e := exactStep n
  rw [a,show (2:ℕ)^2 = 4 by decide] at e
  omega

theorem depthOne {n : ℕ} (a : v n = 1) : n < U n ∧ 2*(U n-n) = n+1 := by
  have e := exactStep n
  rw [a,pow_one] at e
  omega

theorem deepLoss {n : ℕ} (p : 1 < n) (a : 2 ≤ v n) : U n < n := by
  have e := Nat.mul_le_mul_right (U n) (Nat.pow_le_pow_right (by decide : 0 < 2) a)
  rw [exactStep,show (2:ℕ)^2 = 4 by decide] at e
  omega

theorem correctionCost {n k : ℕ} (o : Odd n) (up : n < U^[k] n) :
    -gain n k < ∑ i ∈ range k, correction (U^[i] n) := by
  have p : 0 < n := by have := Nat.odd_iff.mp o; omega
  have h := Real.log_lt_log (by positivity : (0:ℝ) < n)
    (show (n:ℝ) < U^[k] n by exact_mod_cast up)
  have e := logBudget o k
  unfold gain
  linarith

theorem cycleWindow {n l k : ℕ} (ret : U^[k] n = n)
    (lt : l < k) (up : n < U^[l] n) :
    gain n k < gain n l := by
  have r : U^[k-l] (U^[l] n) = n := by
    rw [← Function.iterate_add_apply,Nat.sub_add_cancel lt.le,ret]
  have neg : gain (U^[l] n) (k-l) < 0 := by
    by_contra! h
    have := rising _ _ h
    rw [r] at this
    omega
  have h := gainAdd n l (k-l)
  rw [Nat.add_sub_of_le lt.le] at h
  linarith

theorem tiltedSum : HasSum (fun r : ℕ => (3:ℝ)/4^(r+1)) 1 := by
  have h := (hasSum_geometric_of_lt_one (by norm_num : (0:ℝ) ≤ 1/4)
    (by norm_num : (1:ℝ)/4 < 1)).mul_left (3/4)
  convert h using 1
  · ext r
    rw [pow_succ,div_pow,one_pow]
    ring
  · norm_num

theorem tiltedMoment : HasSum (fun r : ℕ => (r:ℝ)*(3/4^r)) (4/3) := by
  have h := (hasSum_coe_mul_geometric_of_norm_lt_one (r := (1/4:ℝ))
    (by norm_num)).mul_left 3
  convert h using 1
  · ext r
    rw [div_pow,one_pow]
    ring
  · norm_num

theorem switchA {x y : ℕ} (a : v x = 1) (b : v y = 1)
    (c : v (U x) = 1) (d : v (U y) = 2) :
    x % 8 = 7 ∧ y % 8 = 3 := by
  have e := exactStep x
  have f := exactStep y
  rw [a,pow_one] at e
  rw [b,pow_one] at f
  have g := (firstMask _).mp c
  have h : U y % 4 ≠ 3 := fun z => by have := (firstMask _).mpr z; omega
  have := Nat.odd_iff.mp (oddU y)
  omega

theorem switchB {x y : ℕ} (a : v x = 1) (b : v y = 2) :
    U x % 3 = 2 ∧ U y % 3 = 1 := by
  have e := exactStep x
  have f := exactStep y
  rw [a,pow_one] at e
  rw [b,show (2:ℕ)^2 = 4 by decide] at f
  omega

theorem modelA {x m t : ℕ} (h : x+1=4*m) (g : U x+1=4*t) (a : v x=1) :
    2*t=3*m ∧ m%2=0 := by
  have e := exactStep x
  rw [a,pow_one] at e
  omega

theorem modelB {x m t : ℕ} (h : x+1=4*m) (g : U (U x)+1=4*t)
    (a : v x=1) (b : v (U x)=2) :
    8*(t+1)=9*(m+1) ∧ m%8=7 := by
  have e := exactStep x
  have f := exactStep (U x)
  rw [a,pow_one] at e
  rw [b,show (2:ℕ)^2 = 4 by decide] at f
  omega

theorem firstTerms (s : Schedule) (k : ℕ) :
    5*3^k ≤ B s.a (k+2) := by
  induction k with
  | zero =>
    have h : 2 ≤ 2^S s.a 1 := by
      simpa using Nat.pow_le_pow_right (by decide : 0 < 2) (s.size 1)
    rw [B,B,B]
    simp only [pow_zero,mul_one, S,Finset.range_zero,Finset.sum_empty] at *
    omega
  | succ k ih =>
    rw [show k+1+2=k+2+1 by omega,B,pow_succ]
    have : 0 < 2^S s.a (k+2) := by positivity
    omega

theorem jumpDrop (s : Schedule) (light : s.Light) {k : ℕ} (hk : 2 ≤ k)
    (jump : s.rep k < s.rep (k+1)) :
    5*B s.a (k+1)*s.rep k < 12*B s.a k*s.rep (k+1) := by
  have dbl : 2*s.rep k < s.rep (k+1) := by
    obtain ⟨t,e⟩ := s.nested (Nat.le_succ k)
    change s.rep (k+1) = _ at e
    have pos : 0 < t := by
      by_contra! h
      rw [show t = 0 by omega,mul_zero,add_zero] at e
      omega
    have := Nat.le_mul_of_pos_right (s.modulus k) pos
    have := (s.repSpec k).2.1
    omega
  have bound : 5*2^S s.a k ≤ 9*B s.a k := by
    obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le hk
    rw [Nat.add_comm 2 j]
    have a := light (j+2)
    rw [pow_add,show (3:ℕ)^2 = 9 by decide] at a
    have := firstTerms s j
    omega
  have p : 0 < B s.a k := by
    have : 0 < 2^S s.a k := by positivity
    omega
  have a := Nat.mul_le_mul_right (s.rep k) bound
  have b := Nat.mul_lt_mul_of_pos_left dbl p
  rw [B]
  nlinarith only [a,b]

theorem premiumRise (s : Schedule) (light : s.Light) {k : ℕ} (hk : 2 ≤ k) :
    3*B s.a k*s.rep (k+1) < B s.a (k+1)*s.rep k ↔ s.rep (k+1) = s.rep k := by
  constructor
  · intro h
    by_contra ne
    have j := lt_of_le_of_ne (s.increasing (Nat.le_succ k)) (Ne.symm ne)
    have := jumpDrop s light hk j
    nlinarith
  · intro e
    rw [e,B]
    have p : 0 < s.rep k := by have := Nat.odd_iff.mp (s.repSpec k).1; omega
    have z : 0 < 2^S s.a k := by positivity
    exact Nat.mul_lt_mul_of_pos_right (by omega) p

theorem stablePremium (s : Schedule) (light : s.Light) :
    s.Stable ↔ ∃ K : ℕ, ∀ k ≥ K, 3*B s.a k*s.rep (k+1) < B s.a (k+1)*s.rep k := by
  constructor
  · rintro ⟨n,K,h⟩
    exact ⟨K+2,fun k hk => (premiumRise s light (by omega : 2 ≤ k)).mpr
      ((h (k+1) (by omega)).trans (h k (by omega)).symm)⟩
  · rintro ⟨K,h⟩
    by_contra hn
    obtain ⟨k,hk,j⟩ := s.jumpsIff.mpr hn (K+2)
    exact j.ne ((premiumRise s light (by omega : 2 ≤ k)).mp (h k (by omega))).symm

theorem velocity {n : ℕ} (o : Odd n) (j : ℕ) :
    2^j*(U^[j] n+1) ≤ 3^j*(n+1) := by
  induction j with
  | zero => simp
  | succ j ih =>
    let x := U^[j] n
    have h : 2 ≤ 2^v x := by
      simpa using Nat.pow_le_pow_right (by decide : 0 < 2)
        (show 1 ≤ v x from posV (oddAt o j))
    have d := Nat.mul_le_mul_right (U x) h
    rw [exactStep] at d
    have r : 2*(U x+1) ≤ 3*(x+1) := by omega
    rw [Function.iterate_succ_apply',pow_succ 2,pow_succ 3,mul_assoc]
    exact (Nat.mul_le_mul_left (2^j) r).trans (by
      change 2^j*(3*(U^[j] n+1)) ≤ _
      rw [mul_left_comm, mul_assoc (3^j), mul_left_comm (3^j)]
      exact Nat.mul_le_mul_left _ ih)

theorem speedAt {n : ℕ} (o : Odd n) {i j : ℕ} (h : i ≤ j) :
    2^j*(U^[i] n+1) ≤ 3^j*(n+1) := by
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le h
  rw [pow_add,pow_add,mul_comm (2^i),mul_comm (3^i),mul_assoc,mul_assoc]
  exact Nat.mul_le_mul (Nat.pow_le_pow_left (by decide : 2 ≤ 3) d) (velocity o i)

def localWord (n l i : ℕ) (u : Fin l) := v (U^[i+u.val] n)

theorem windowDistinct {n : ℕ} (o : Odd n) (f : Free n) (l j : ℕ)
    (small : 3^j*(n+1) ≤ 2^j*(2*2^l+1)) :
    Set.InjOn (localWord n l) (Set.Iic j) := by
  have bound (i : ℕ) (h : i ≤ j) : U^[i] n ≤ 2*2^l := by
    have e := (Nat.mul_le_mul_left_iff (show 0 < 2^j by positivity)).mp
      ((speedAt o h).trans small)
    omega
  intro i hi b hb eq
  let s : Schedule := ⟨fun u => v (U^[i+u] n),fun u => posV (oddAt o _)⟩
  have x : pattern s.a l (U^[i] n) := by
    intro u _
    rw [← Function.iterate_add_apply,Nat.add_comm u i]
  have y : pattern s.a l (U^[b] n) := by
    intro u hu
    rw [← Function.iterate_add_apply,Nat.add_comm u b]
    exact (congrFun eq ⟨u,hu⟩).symm
  have low : 2*2^l ≤ s.modulus l :=
    Nat.mul_le_mul_left 2 (Nat.pow_le_pow_right (by decide : 0 < 2) (s.size l))
  have p := Nat.odd_iff.mp (oddAt o i)
  have q := Nat.odd_iff.mp (oddAt o b)
  have bi := bound i hi
  have bb := bound b hb
  apply f
  change U^[i] n = U^[b] n
  rcases lt_trichotomy (U^[i] n) (U^[b] n) with lt | e | gt
  · have := (repeatGap s (oddAt o i) (oddAt o b) x y lt).1
    omega
  · exact e
  · have := (repeatGap s (oddAt o b) (oddAt o i) y x gt).1
    omega

theorem windowCount {n : ℕ} (o : Odd n) (f : Free n) (l j : ℕ)
    (small : 3^j*(n+1) ≤ 2^j*(2*2^l+1)) :
    ((range (j+1)).image (localWord n l)).card = j+1 := by
  rw [Finset.card_image_of_injOn,Finset.card_range]
  exact (windowDistinct o f l j small).mono (by
    intro i hi
    exact Nat.le_of_lt_succ (Finset.mem_range.mp hi))

theorem bernoulliNat (l : ℕ) :
    (l+3)*3^l ≤ 3*4^l := by
  induction l with
  | zero => decide
  | succ l ih =>
    rw [pow_succ 3,pow_succ 4]
    nlinarith [Nat.zero_le (l*3^l)]

theorem sparseImpossible {n : ℕ} (o : Odd n) {l : ℕ} (large : 3*(n+1) ≤ l)
    (few : ((range (l+2)).image (localWord n l)).card ≤ l+1) : ¬ Free n := by
  intro f
  have b : 3^(l+1)*(n+1) ≤ 2^(l+1)*(2*2^l+1) := by
    have e := Nat.mul_le_mul_right (3^l) large
    have h := bernoulliNat l
    rw [show (4:ℕ) = 2*2 by decide,mul_pow] at h
    rw [pow_succ 3,pow_succ 2]
    nlinarith [Nat.zero_le (2^l * 2^l),Nat.zero_le (3^l),Nat.zero_le (2^l)]
  have e := windowCount o f l (l+1) b
  rw [e] at few
  omega

theorem sparseJump (s : Schedule) (light : s.Light)
    (few : ∀ l : ℕ, ((range (l+2)).image
      (fun i (u : Fin l) => s.a (i+u.val))).card ≤ l+1) : s.Jumps := by
  apply s.jumpsIff.mpr
  intro st
  obtain ⟨n,o,p⟩ := s.stableIff.mp st
  have f := (criticalEscape o ((lightIff p).mp light)).2.1
  let l := 3*(n+1)
  apply sparseImpossible o (le_refl l) _ f
  have h : localWord n l = fun i (u : Fin l) => s.a (i+u.val) := by
    funext i u
    exact p _
  rw [h]
  exact few l

end
end Collatz
