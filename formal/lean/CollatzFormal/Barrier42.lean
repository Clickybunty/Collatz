import CollatzFormal.Potential41
import CollatzFormal.BalanceTest

namespace Collatz.R42
set_option maxHeartbeats 1500000

theorem bandStep {x y m : ℕ} (a : v x=1) (o : Odd y) (p : 0<m)
    (l : m*U x ≤ U y) (u : U y < m*(U x+1)) :
    ∃ d : ℕ, 0<d ∧ d*x ≤ y ∧ y < d*(x+1) := by
  obtain ⟨j,h⟩ := Nat.exists_eq_succ_of_ne_zero (posV o).ne'
  have e := exactStep x
  rw [a,pow_one] at e
  have f := exactStep y
  rw [h,pow_succ] at f
  have g : 0<2^j*m := by positivity
  have k := Nat.mul_le_mul_left (2^j*2) l
  have r := Nat.mul_lt_mul_of_pos_left u (show 0<2^j*2 by positivity)
  have t : 2^j*m*(2*U x)=2^j*m*(3*x+1) := congrArg _ e
  exact ⟨_,g,by linarith only [t,k,f,g],by linarith only [t,r,f]⟩

theorem excess {n z K : ℕ} (r : ℕ) (o : Odd z)
    (div : 3^r ∣ K) (l : K < U^[r] z)
    (u : n*U^[r] z < (n+1)*K) : n<z := by
  induction r generalizing K with
  | zero =>
    change K<z at l
    change n*z<(n+1)*K at u
    nlinarith
  | succ r ih =>
    let y := U^[r] z
    rw [Function.iterate_succ_apply'] at l u
    change K < U y at l
    change n*U y < (n+1)*K at u
    obtain ⟨w,hw⟩ := div
    let d := 3^r*w
    have e : K=3*d := by rw [hw,pow_succ]; unfold d; ring
    rw [e] at l u
    have f := exactStep y
    have two : 2≤2^v y := Nat.pow_le_pow_right (by decide : 0<2) (posV (oddAt o r))
    apply ih (K:=2^v y*d)
    · exact dvd_mul_of_dvd_right (dvd_mul_right _ _) _
    · change 2^v y*d<y
      have g := Nat.mul_le_mul_left (2^v y) (show 3*d+1≤U y by omega)
      linarith only [two,f,g]
    · change n*y < (n+1)*(2^v y*d)
      have g := Nat.mul_lt_mul_of_pos_left u (show 0<2^v y by positivity)
      have t : n*(2^v y*U y)=n*(3*y+1) := congrArg _ f
      linarith only [g,t,Nat.zero_le n]

theorem barrier {n z m : ℕ} (i b : ℕ) (o : Odd z)
    (run : ∀ j< i, v (U^[j] n)=1) (div : 3^(b-i) ∣ n)
    (pn : 0<n) (p : 0<m) (l : m*U^[i] n ≤ U^[b] z) (u : U^[b] z < m*(U^[i] n+1)) : n≤z := by
  induction i generalizing b m with
  | zero =>
    simp only [Function.iterate_zero_apply,Nat.sub_zero] at l u div
    cases b with
    | zero => exact le_trans (Nat.le_mul_of_pos_left n p) l
    | succ b =>
      have d : 3^(b+1) ∣ m*n := dvd_mul_of_dvd_right div _
      have h : m*n < U^[b+1] z := by
        have dd : 3 ∣ m*n := dvd_trans (dvd_pow_self _ (Nat.succ_ne_zero b)) d
        by_contra! e
        have eq := le_antisymm e l
        rw [← eq,Function.iterate_succ_apply'] at dd
        have bad := dvd_mul_of_dvd_right dd (2^v (U^[b] z))
        rw [exactStep] at bad
        omega
      apply le_of_lt
      apply excess (n:=n) (b+1) o d h
      have g := Nat.mul_lt_mul_of_pos_left u pn
      linarith only [g]
  | succ i ih =>
    have e := exactStep (U^[i] n)
    rw [run i (by omega),pow_one] at e
    rw [Function.iterate_succ_apply' U i n] at l u
    cases b with
    | zero =>
      have grow (j : ℕ) (hj : j≤ i) : n ≤ U^[j] n := by
        induction j with
        | zero => exact le_rfl
        | succ j ind =>
          have g := exactStep (U^[j] n)
          rw [run j (by omega),pow_one] at g
          rw [Function.iterate_succ_apply']
          have := ind (by omega)
          omega
      exact le_trans (show n ≤ U (U^[i] n) by have := grow i le_rfl; omega)
        (le_trans (Nat.le_mul_of_pos_left _ p) l)
    | succ b =>
      rw [Function.iterate_succ_apply' U b z] at l u
      obtain ⟨d,pd,ld,ud⟩ := bandStep (run i (by omega)) (oddAt o b) p l u
      exact ih (m:=d) b (fun j hj => run j (by omega)) (by simpa using div) pd ld ud

theorem noShortJoin {n z : ℕ} (pn : 0<n) (i b : ℕ) (o : Odd z)
    (run : ∀ j< i, v (U^[j] n)=1) (div : 3^(b-i) ∣ n)
    (e : U^[b] z=U^[i] n) : n≤z :=
  barrier i b o run div pn (m:=1) (by decide) (by rw [e,one_mul]) (by rw [e,one_mul];omega)

theorem initial {n : ℕ} (i : ℕ) (h : 2^(i+1) ∣ n+1) :
    ∀ j< i, v (U^[j] n)=1 := by
  induction i generalizing n with
  | zero => simp
  | succ i ih =>
    have d : 4 ∣ n+1 := dvd_trans (pow_dvd_pow 2 (show 2≤ i+1+1 by omega)) h
    have a := (firstMask n).mpr (by omega)
    have g : 2^(i+1) ∣ U n+1 := by
      obtain ⟨w,e⟩ := h
      rw [pow_succ 2 (i+1)] at e
      have f := exactStep n
      rw [a,pow_one] at f
      exact ⟨3*w,by linarith⟩
    intro j hj
    cases j with
    | zero => exact a
    | succ j => rw [Function.iterate_succ_apply]; exact ih g _ (by omega)

theorem unbounded (I R L : ℕ) :
    ∃ n : ℕ, L<n ∧ Odd n ∧ ∀ i≤I, ∀ b≤ i+R, ∀ z<n, Odd z → U^[b] z≠U^[i] n := by
  obtain ⟨h,t,p,e⟩ := R41.oddMultiple (3^R) (Odd.pow (by decide : Odd (3:ℕ)))
  have hp : 0<h := by
    by_contra! g
    rw [show h=0 by omega,pow_zero] at e
    have : 0<3^R*t := by positivity
    omega
  let k := I+L+2
  have a : I+1≤h*k := le_trans (by unfold k; omega : I+1≤k) (Nat.le_mul_of_pos_left _ hp)
  have v : L+1<2^(h*k) := lt_of_le_of_lt (by
    have := Nat.le_mul_of_pos_left k hp
    unfold k at *; omega) (Nat.lt_two_pow_self)
  have d : 3^R ∣ 2^(h*k)-1 := by
    have q : 2^h ≡ 1 [MOD 3^R] := (Nat.modEq_iff_dvd' (show 1≤2^h by exact Nat.succ_le_of_lt (by positivity))).mpr
      ⟨t,by omega⟩ |>.symm
    have g := q.pow k
    rw [← pow_mul,one_pow] at g
    exact (Nat.modEq_iff_dvd' (show 1≤2^(h*k) by exact Nat.succ_le_of_lt (by positivity))).mp g.symm
  have s : 2^(h*k)-1+1=2^(h*k) := by omega
  have g : 2^(I+1) ∣ 2^(h*k)-1+1 := by rw [s];exact pow_dvd_pow _ a
  have two : 2 ∣ 2^(h*k)-1+1 := dvd_trans (dvd_pow_self _ (by omega : I+1≠0)) g
  refine ⟨2^(h*k)-1,by omega,Nat.odd_iff.mpr (by omega),?_⟩
  intro i hi b hb z l o e
  exact not_le.mpr l (noShortJoin (by omega) i b o (fun j hj => initial I g j (by omega))
    (dvd_trans (pow_dvd_pow 3 (by omega : b-i≤R)) d) e)

end Collatz.R42
