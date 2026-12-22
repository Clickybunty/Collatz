import CollatzFormal.VisitCover
import Mathlib.FieldTheory.Finite.Basic
namespace Collatz.R50
set_option maxHeartbeats 3000000

def coef (r : ℕ) := 3^r-2^(r+2)
def reserve (r n : ℕ) := coef r*n+(3^r-2^r)
def gate (n : ℕ) := n%27=20

theorem expanding {r : ℕ} (h : 4 ≤ r) : 2^(r+2)<3^r := by
  induction r, h using Nat.le_induction with
  | base => decide
  | succ n _ ih =>
    rw [show n+1+2=n+2+1 by omega,pow_succ 2 (n+2),pow_succ 3 n]
    omega

theorem rising {r n y : ℕ} (e : 3^r*(n+1)=2^r*(y+1)) :
    shortStep^[r] n=y ∧ (3 ∣ n+1 → ∀ i, 0 < i → i≤r → ¬gate (shortStep^[i] n)) := by
  induction r generalizing n with
  | zero => simp at e; exact ⟨by simpa using e,by omega⟩
  | succ r ih =>
    have p : 2 ∣ n+1 := by
      apply ((show Nat.Coprime 2 3 by decide).pow_right (r+1)).dvd_of_dvd_mul_left
      rw [e,pow_succ']
      exact dvd_mul_of_dvd_left (dvd_mul_right _ _) _
    have a : 2*(shortStep n+1)=3*(n+1) := by
      rw [shortStep,ite_eq_right (by omega)]
      omega
    have m : 3^r*(shortStep n+1)=2^r*(y+1) := by
      rw [pow_succ,pow_succ] at e
      nlinarith only [e,congrArg ((3:ℕ)^r * ·) a]
    obtain ⟨b,c⟩ := ih m
    refine ⟨by rw [Function.iterate_succ_apply,b],?_⟩
    intro d i ip hi
    have l : 9 ∣ shortStep n+1 := by omega
    cases i with
    | zero => omega
    | succ i =>
      rw [Function.iterate_succ_apply]
      by_cases z : i=0
      · subst i; simp only [Function.iterate_zero_apply,gate]; omega
      exact c (by omega) i (by omega) (by omega)

theorem jump {r n q : ℕ} (h : 4≤r) (e : reserve r n=2^(r+2)*q) :
    n<n+q ∧ shortStep^[r+2] n=n+q ∧ gate (n+q) ∧
    reserve r (n+q)=3^r*q ∧
    (gate n → ∀ i, 0 < i → i<r+2 → ¬gate (shortStep^[i] n)) := by
  have g := expanding h
  have h1 : coef r + 2^(r+2)=3^r := by unfold coef; omega
  have h2 : (2:ℕ)^(r+2)=4*2^r := by ring
  have b : 3^r-2^r+2^r=3^r := by omega
  unfold reserve at e
  have m : 3^r*(n+1)=2^r*(4*(n+q)+1) := by
    nlinarith only [b,e,congrArg (· * n) h1,congrArg (· * (n+q)) h2]
  obtain ⟨a,c⟩ := rising m
  have l : 27 ∣ 4*(n+q)+1 := by
    apply ((show Nat.Coprime 27 2 by decide).pow_right r).dvd_of_dvd_mul_left
    rw [← m]
    exact dvd_mul_of_dvd_left (pow_dvd_pow 3 (show 3≤r by omega)) _
  have half : shortStep (4*(n+q))=2*(n+q) := by rw [shortStep,ite_eq_left (by omega)]; omega
  refine ⟨?_,?_,by unfold gate; omega,?_,?_⟩
  · by_contra! no
    rw [show q=0 by omega,mul_zero] at e
    omega
  · rw [Function.iterate_succ_apply',Function.iterate_succ_apply',a,half]
    simp [shortStep]
  · unfold reserve
    nlinarith only [e,congrArg (· * q) h1]
  · intro hn i ip hi
    unfold gate at hn
    by_cases z : i≤r
    · exact c (by omega) i ip z
    rw [show i=r+1 by omega,Function.iterate_succ_apply',a,half]
    unfold gate
    omega

theorem seed {d m : ℕ} (cp : Nat.Coprime d m) (hm : 0<m) (b H : ℕ) :
    ∃ n : ℕ, H<n ∧ m ∣ d*n+b := by
  have e := Nat.ModEq.pow_totient cp
  obtain ⟨j,hj⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.totient_pos.mpr hm).ne'
  rw [hj,pow_succ'] at e
  let z := d^j*((m-1)*b)
  refine ⟨z+m*(H+1),?_,?_⟩
  · have := Nat.mul_le_mul_right (H+1) (show 1≤m by omega)
    omega
  have t : d*(z+m*(H+1))+b=d*d^j*((m-1)*b)+d*(m*(H+1))+b := by unfold z; ring
  rw [t]
  have u := ((e.mul_right ((m-1)*b)).add_right (d*(m*(H+1)))).add_right b
  rw [one_mul,show (m-1)*b+d*(m*(H+1))+b=m*(b+d*(H+1)) by
    nlinarith only [congrArg (· * b) (show m-1+1=m by omega)]] at u
  exact Nat.dvd_of_mod_eq_zero (u.trans (by simp [Nat.ModEq] : m*(b+d*(H+1)) ≡ 0 [MOD m]))


def visits (r : ℕ) (n : ℕ) := shortStep^[r+2] n

theorem many {r m : ℕ} (h : 4≤r) (pm : 0<m) (cp : Nat.Coprime (coef r) m)
    (J H : ℕ) :
    ∃ n : ℕ, H<n ∧ (∀ i ≤ J, gate ((visits r)^[i] n) ∧ m ∣ reserve r ((visits r)^[i] n)) ∧
    ∀ i < J, (visits r)^[i] n < (visits r)^[i+1] n ∧
      ∀ j, 0 < j → j < r+2 → ¬gate (shortStep^[j] ((visits r)^[i] n)) := by
  have g := expanding h
  have odd : Odd (coef r) := by
    have d := Nat.odd_iff.mp (show Odd ((3:ℕ)^r) from (show Odd (3:ℕ) by decide).pow)
    have z : 2^(r+2)=4*2^r := by ring
    rw [Nat.odd_iff,coef]; omega
  have c := cp.mul_right ((Nat.coprime_two_left.mpr odd).symm.pow_right ((J+1)*(r+2)))
  obtain ⟨x,hx,u⟩ := seed c (by positivity) (3^r-2^r) H
  have go (k a : ℕ) (d : m*2^((k+1)*(r+2)) ∣ reserve r a) :
      a < visits r a ∧ gate (visits r a) ∧
      m*2^(k*(r+2)) ∣ reserve r (visits r a) ∧
      (gate a → ∀ j, 0 < j → j < r+2 → ¬gate (shortStep^[j] a)) := by
    obtain ⟨l,hl⟩ := d
    rw [Nat.succ_mul,pow_add] at hl
    have eq : reserve r a=2^(r+2)*(m*2^(k*(r+2))*l) := by rw [hl]; ring
    obtain ⟨l1,l2,l3,l4,l5⟩ := jump h eq
    unfold visits
    rw [l2,l4]
    exact ⟨l1,l3,⟨3^r*l,by ring⟩,l5⟩
  obtain ⟨a,b,c',_⟩ := go J x u
  let n := visits r x
  have step (i : ℕ) (hi : i ≤ J) :
      gate ((visits r)^[i] n) ∧ m*2^((J-i)*(r+2)) ∣ reserve r ((visits r)^[i] n) := by
    induction i with
    | zero => exact ⟨b,c'⟩
    | succ i ih =>
      have d := (ih (by omega)).2
      rw [show J-i=J-(i+1)+1 by omega] at d
      have z := go _ _ d
      rw [Function.iterate_succ_apply']
      exact ⟨z.2.1,z.2.2.1⟩
  refine ⟨n,hx.trans a,fun i hi => ⟨(step i hi).1,dvd_trans (dvd_mul_right _ _) (step i hi).2⟩,?_⟩
  intro i hi
  obtain ⟨e,d⟩ := step i hi.le
  rw [show J-i=J-(i+1)+1 by omega] at d
  have z := go _ _ d
  rw [Function.iterate_succ_apply']
  exact ⟨z.1,z.2.2.2 e⟩


theorem obstruction {r m : ℕ} (h : 4≤r) (pm : 0<m) (cp : Nat.Coprime (coef r) m)
    (W : ℕ → ℤ) (J H : ℕ)
    (mono : ∀ x y, H<x → x≤y → gate x → gate y →
      m ∣ reserve r x → m ∣ reserve r y → W x ≤ W y) :
    ∃ n, H<n ∧ gate n ∧ m ∣ reserve r n ∧
      (∀ i ≤ J, W n ≤ W ((visits r)^[i] n)) ∧
      ∀ i < J, ∀ j, 0 < j → j < r+2 → ¬gate (shortStep^[j] ((visits r)^[i] n)) := by
  obtain ⟨n,l,a,b⟩ := many h pm cp J H
  have z := a 0 (Nat.zero_le _)
  refine ⟨n,l,z.1,z.2,?_,fun i hi => (b i hi).2⟩
  intro i hi
  apply mono _ _ l _ z.1 (a i hi).1 z.2 (a i hi).2
  induction i with
  | zero => exact le_rfl
  | succ i ih => exact (ih (by omega)).trans (b i hi).1.le

theorem switchLaw (r s n : ℕ) (a : 4≤r) (b : 4≤s) :
    coef s * reserve r n + 3*2^s*3^r = coef r * reserve s n + 3*2^r*3^s := by
  have z (u : ℕ) (h : 4≤u) : 3^u-2^u=coef u+3*2^u := by
    have p := expanding h
    have q : 2^(u+2)=4*2^u := by ring
    unfold coef; omega
  have t (u : ℕ) (h : 4≤u) : 3^u=coef u+4*2^u := by
    have p := expanding h
    have q : 2^(u+2)=4*2^u := by ring
    unfold coef; omega
  unfold reserve
  rw [z r a,z s b,t r a,t s b]
  ring

end Collatz.R50
