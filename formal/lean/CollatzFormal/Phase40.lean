import CollatzFormal.FourMark
import CollatzFormal.Bridge39
import Mathlib.Algebra.Order.Round
import Mathlib.NumberTheory.Chebyshev

noncomputable section
namespace Collatz.R40
open Real Finset
set_option maxHeartbeats 1500000

def d (x : ℝ) := (x-1)/(3*x)
def q (x : ℝ) := (3*x+1)/(4*x)
def turn (x : ℝ) := -log (q x)/log 2
def distZ (x : ℝ) := |x - (round x : ℝ)|
def theta (n k : ℕ) := ∑ i ∈ range k, turn (U^[i] n)
def Q (n k : ℕ) := ∏ i ∈ range k, q (U^[i] n)
def F (n k : ℕ) := ∑ i ∈ range k, d (U^[i] n)

theorem reciprocal {n x : ℚ} (p : 0<n) (h : 0<x) (a : ℕ) :
    n/((3*x+1)/2^a) = 2^a*(n/x)/(3+(n/x)/n) := by
  field_simp

theorem quarter {x : ℚ} (p : 1<x) :
    x/(3*x+1)-1/4 = (x-1)/(4*(3*x+1)) ∧
    0 < (x-1)/(4*(3*x+1)) ∧ (x-1)/(4*(3*x+1)) < 1/12 := by
  have : 0<x := by linarith
  refine ⟨?_,by positivity,?_⟩ <;> field_simp <;> linarith

theorem localLoss {x : ℝ} (p : 1<x) :
    q x = 1-3/4*d x ∧ 0 < d x ∧ d x < 1/3 ∧ 3/4 < q x ∧ q x < 1 := by
  have : 0<x := by linarith
  unfold q d
  refine ⟨?_,by positivity,?_,?_,?_⟩ <;> field_simp <;> linarith

theorem turnPos {x : ℝ} (p : 1<x) : 0 < turn x := by
  obtain ⟨_,_,_,l,u⟩ := localLoss p
  exact div_pos (neg_pos.mpr (log_neg (by linarith) u)) (log_pos (by norm_num))

theorem accum {n k : ℕ} (p : 1 < U^[k] n) (o : Odd n) :
    F n k < F n (k+1) ∧ theta n k < theta n (k+1) ∧ Q n (k+1) < Q n k := by
  have l : (1:ℝ) < U^[k] n := by exact_mod_cast p
  have b : 0 < Q n k := by
    apply prod_pos
    intro i _
    have a := Nat.odd_iff.mp (oddAt o i)
    have : 0 < U^[i] n := by omega
    unfold q
    positivity
  unfold F theta Q
  rw [sum_range_succ,sum_range_succ,prod_range_succ]
  exact ⟨lt_add_of_pos_right _ (localLoss l).2.1,lt_add_of_pos_right _ (turnPos l),
    mul_lt_of_lt_one_right b (localLoss l).2.2.2.2⟩

theorem productPath {n : ℕ} (o : Odd n) (k : ℕ) :
    4^k*(n:ℝ)*Q n k = 2^budgetAt n k*(U^[k] n:ℝ) := by
  induction k with
  | zero => simp [Q,budgetAt,S]
  | succ k ih =>
    have a := Nat.odd_iff.mp (oddAt o k)
    have h : 0 < U^[k] n := by omega
    have e : (2:ℝ)^v (U^[k] n)*U (U^[k] n) = 3*U^[k] n+1 := by
      exact_mod_cast exactStep (U^[k] n)
    rw [show Q n (k+1) = Q n k*q (U^[k] n) from prod_range_succ _ _,
      show budgetAt n (k+1)=budgetAt n k+v (U^[k] n) from sum_range_succ _ _,
      pow_add (2:ℝ),mul_assoc (2^budgetAt n k : ℝ),Function.iterate_succ_apply',e,pow_succ']
    calc
      _ = 4*(4^k*(n:ℝ)*Q n k)*q (U^[k] n) := by ring
      _ = _ := by rw [ih,q]; field_simp

theorem telescope {n : ℕ} (o : Odd n) (k : ℕ) :
    theta n k = 2*k-(budgetAt n k:ℝ)-log (ratio n k)/log 2 := by
  have a := Nat.odd_iff.mp o
  have b := Nat.odd_iff.mp (oddAt o k)
  have hn : 0<n := by omega
  have hx : 0<U^[k] n := by omega
  have hp (i : ℕ) : 0 < q (U^[i] n) := by
    have z := Nat.odd_iff.mp (oddAt o i)
    have : 0<U^[i] n := by omega
    unfold q
    positivity
  have hq : 0<Q n k := prod_pos fun i _ => hp i
  have e := congrArg log (productPath o k)
  rw [log_mul (by positivity) hq.ne',log_mul (by positivity) (by positivity),
    log_mul (by positivity) (by positivity),log_pow,log_pow,
    show log 4 = 2*log 2 by rw [show (4:ℝ)=2^2 by norm_num,log_pow]; norm_num] at e
  unfold Q at e
  rw [log_prod (fun i _ => (hp i).ne')] at e
  unfold theta turn ratio
  rw [← sum_div,sum_neg_distrib,log_div (by positivity) (by positivity)]
  have l := log_pos (by norm_num : (1:ℝ)<2)
  field_simp
  linarith

theorem oddLog {x n : ℕ} (ox : Odd x) (on' : Odd n) (m : ℕ)
    (e : log ((x:ℝ)/n) = m*log 2) : x=n := by
  have a := Nat.odd_iff.mp ox
  have b := Nat.odd_iff.mp on'
  have hn : 0<n := by omega
  have hx : 0<x := by omega
  rw [← log_pow] at e
  have f := log_injOn_pos (by exact_mod_cast (show (0:ℝ)<x/n by positivity) : (x:ℝ)/n ∈ Set.Ioi (0:ℝ))
    (show (2:ℝ)^m ∈ Set.Ioi (0:ℝ) from by change (0:ℝ)<2^m; positivity) e
  rw [div_eq_iff (by positivity)] at f
  have g : x=2^m*n := by exact_mod_cast f
  cases m with
  | zero => simpa using g
  | succ i => rw [pow_succ',mul_assoc] at g; omega

theorem phaseZero {n : ℕ} (o : Odd n) (k : ℕ) :
    distZ (theta n k) = 0 ↔ U^[k] n = n := by
  have a := Nat.odd_iff.mp o
  have b := Nat.odd_iff.mp (oddAt o k)
  have hn : 0<n := by omega
  have hx : 0<U^[k] n := by omega
  have l := log_pos (by norm_num : (1:ℝ)<2)
  rw [distZ,abs_eq_zero,sub_eq_zero]
  constructor
  · intro h
    let m : ℤ := 2*(k:ℤ)-budgetAt n k-round (theta n k)
    have e : log (ratio n k) = (m:ℝ)*log 2 := by
      have f := telescope o k
      rw [h] at f
      field_simp at f
      unfold m
      push_cast
      linarith
    unfold ratio at e
    by_cases t : 0 ≤ m
    · apply oddLog (oddAt o k) o m.toNat
      rw [← Int.cast_natCast m.toNat,Int.toNat_of_nonneg t]
      exact e
    · apply Eq.symm
      apply oddLog o (oddAt o k) (-m).toNat
      rw [log_div (by positivity) (by positivity)] at e ⊢
      rw [← Int.cast_natCast (-m).toNat,Int.toNat_of_nonneg (by omega : 0 ≤ -m),Int.cast_neg]
      linarith
  · intro h
    rw [telescope o,ratio,h,div_self (by positivity),log_one,zero_div,sub_zero]
    rw [show 2*(k:ℝ)-budgetAt n k = ((2*(k:ℤ)-budgetAt n k:ℤ):ℝ) by push_cast; ring]
    rw [round_intCast]

theorem dust {x n : ℕ} (a : Odd x) (b : Odd n) (h : x ≠ n) :
    (2:ℚ)/x ≤ |(n:ℚ)/x-1| := by
  rw [Nat.odd_iff] at a b
  have p : (0:ℚ)<x := by exact_mod_cast (show 0<x by omega)
  rw [div_sub_one p.ne',abs_div,abs_of_pos p]
  apply div_le_div_of_nonneg_right _ p.le
  rcases lt_or_gt_of_ne h with t|t
  · have : (x:ℚ)+2≤n := by exact_mod_cast (show x+2≤n by omega)
    exact le_trans (by linarith : (2:ℚ)≤n-x) (le_abs_self _)
  · have : (n:ℚ)+2≤x := by exact_mod_cast (show n+2≤x by omega)
    exact le_trans (by linarith : (2:ℚ)≤-((n:ℚ)-x)) (neg_le_abs _)

theorem propagated (n k : ℕ) (hn : 0<n) :
    4^k*n = 2^budgetAt n k*U^[k] n +
      ∑ i ∈ range k, 4^(k-1-i)*2^budgetAt n i*(U^[i] n-1) := by
  induction k with
  | zero => simp [budgetAt,S]
  | succ k ih =>
    have t : 4*(∑ i ∈ range k, 4^(k-1-i)*2^budgetAt n i*(U^[i] n-1)) =
        ∑ i ∈ range k, 4^(k+1-1-i)*2^budgetAt n i*(U^[i] n-1) := by
      rw [mul_sum]
      apply sum_congr rfl
      intro i hi
      rw [mem_range] at hi
      rw [show k+1-1-i=k-1-i+1 by omega,pow_succ']
      ring
    have pos : 1 ≤ U^[k] n := by
      cases k with
      | zero => exact hn
      | succ j =>
        rw [Function.iterate_succ_apply']
        have := Nat.odd_iff.mp (oddU (U^[j] n))
        omega
    rw [pow_succ',mul_assoc,ih,mul_add,t,sum_range_succ,
      show budgetAt n (k+1)=budgetAt n k+v (U^[k] n) from sum_range_succ _ _,
      pow_add (2:ℕ),mul_assoc (2^budgetAt n k),Function.iterate_succ_apply',exactStep,
      show k+1-1-k=0 by omega,pow_zero,one_mul]
    have u : 3*U^[k] n+1+(U^[k] n-1)=4*U^[k] n := by omega
    rw [add_left_comm,← mul_add,u]
    ring

def gap (y x : ℕ) := y-x+(x-y)

theorem reconstruct {k b : ℕ} (size : 7 ≤ b*k) (x : ℕ → ℕ) (y : ℕ)
    (small : ∀ i < k, gap y (x i) < 2^b)
    (even : 2^(Nat.log 2 (b*k)) ∣ ∏ i ∈ range k, gap y (x i))
    (hit : ∀ p : ℕ, p.Prime → p ≠ 2 → ∃ i < k, p^(Nat.log p (b*k)) ∣ gap y (x i)) :
    ∃ i < k, y = x i := by
  by_contra! h
  let D := ∏ i ∈ range k, gap y (x i)
  have pos : 0<D := by
    apply prod_pos
    intro i hi
    have := h i (mem_range.mp hi)
    unfold gap
    omega
  have dvd : Nat.lcmUpto (b*k) ∣ D := by
    apply (Nat.factorization_prime_le_iff_dvd (Nat.lcmUpto_ne_zero _) pos.ne').mp
    intro p hp
    rw [Nat.factorization_lcmUpto _ hp,← hp.pow_dvd_iff_le_factorization pos.ne']
    by_cases e : p = 2
    · subst p; exact even
    obtain ⟨i,hi,d⟩ := hit p hp e
    exact dvd_trans d (dvd_prod_of_mem (fun j => gap y (x j)) (mem_range.mpr hi))
  have lt : D < ∏ _i ∈ range k, (2:ℕ)^b := by
    apply prod_lt_prod_of_nonempty₀
    · intro i hi
      have := h i (mem_range.mp hi)
      unfold gap
      omega
    · exact fun i hi => small i (mem_range.mp hi)
    · exact nonempty_range_iff.mpr (by intro e; simp [e] at size)
  rw [prod_const,card_range,← pow_mul] at lt
  exact (not_lt.mpr ((Chebyshev.two_pow_le_lcmUpto size).trans (Nat.le_of_dvd pos dvd))) lt

theorem supportCycle {k b : ℕ} (size : 7 ≤ b*k) (x : ℕ → ℕ)
    (ok : ∀ i < k, Odd (x i) ∧ 1 < x i)
    (small : ∀ i < k, ∀ j < k, gap (U (x i)) (x j) < 2^b)
    (even : ∀ i < k, 2^(Nat.log 2 (b*k)) ∣ ∏ j ∈ range k, gap (U (x i)) (x j))
    (hit : ∀ i < k, ∀ p : ℕ, p.Prime → p ≠ 2 →
      ∃ j < k, p^(Nat.log p (b*k)) ∣ gap (U (x i)) (x j)) : ¬ R39.ClassicalGoal := by
  intro g
  have orbit (t : ℕ) : ∃ j : Fin k, U^[t] (x 0) = x j := by
    induction t with
    | zero => exact ⟨⟨0,by by_contra! h; simp [show k=0 by omega] at size⟩,rfl⟩
    | succ t ih =>
      obtain ⟨i,e⟩ := ih
      obtain ⟨j,hj,f⟩ := reconstruct size x _ (small i i.isLt) (even i i.isLt) (hit i i.isLt)
      exact ⟨⟨j,hj⟩,by rw [Function.iterate_succ_apply',e]; exact f⟩
  choose f hf using orbit
  have no (i j : ℕ) (l : i < j) (eq : f i = f j) : False := by
    have a := ok (f i) (f i).isLt
    apply R39.classicalIff.mp g _ (j-i) a.1 a.2 (by omega)
    rw [← hf i,← Function.iterate_add_apply,Nat.sub_add_cancel l.le,hf j,hf i,eq]
  obtain ⟨i,j,h,e⟩ := Finite.exists_ne_map_eq_of_infinite f
  rcases lt_or_gt_of_ne h with t|t
  · exact no i j t e
  · exact no j i t e.symm

theorem floorTurn {n k : ℕ} (hn : 1<n) (mn : ∀ i < k, n ≤ U^[i] n) :
    k * turn n ≤ theta n k ∧ k * d n ≤ F n k := by
  have p : (1:ℝ)<n := by exact_mod_cast hn
  have bound (i : ℕ) (hi : i ∈ range k) :
      turn n ≤ turn (U^[i] n) ∧ d n ≤ d (U^[i] n) := by
    have h : (n:ℝ)≤U^[i] n := by exact_mod_cast mn i (mem_range.mp hi)
    have pn : (0:ℝ)<n := by linarith
    have px : (0:ℝ)<U^[i] n := by linarith
    constructor
    · apply div_le_div_of_nonneg_right _ (log_pos (by norm_num : (1:ℝ)<2)).le
      apply neg_le_neg
      apply log_le_log (by unfold q; positivity)
      unfold q
      field_simp
      linarith
    · unfold d
      field_simp
      linarith
  constructor
  · simpa [theta] using sum_le_sum (s:=range k) (fun i hi => (bound i hi).1)
  · simpa [F] using sum_le_sum (s:=range k) (fun i hi => (bound i hi).2)

end Collatz.R40
