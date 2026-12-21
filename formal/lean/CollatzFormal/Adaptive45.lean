import CollatzFormal.Copy45
import CollatzFormal.Prefix45

namespace Collatz.R45

set_option maxHeartbeats 1500000

def Witness (n z i b : ℕ) : Prop :=
  0<z ∧ Odd z ∧ z<n ∧ U^[b] z=U^[i] n

def Window (n I R : ℕ) : Prop :=
  ∃ z i b, i≤I ∧ b≤i+R ∧ Witness n z i b

noncomputable def uval (n : ℕ) := multiplicity 2 (n+1)
noncomputable def rval (n : ℕ) := multiplicity 3 n

def Adaptive (C : ℕ) : Prop :=
  ∀ n : ℕ, 1<n → Odd n → Window n (uval n+C) (rval n+C)

def slack (u i : ℕ) := if i<u then 2 else 1

theorem alignment {n u I z : ℕ} (H : Pattern n u I) (o : Odd z)
    (i b k : ℕ) (hi : i≤I)
    (lo : 2^k*U^[i] n ≤ U^[b] z)
    (up : U^[b] z < 2^k*(U^[i] n + slack u i)) :
    n ≤ z ∨ ∃ j : ℕ, 2^j*n ≤ U^[b-i] z ∧ U^[b-i] z < 2^j*(n+2) := by
  induction i generalizing b k with
  | zero =>
    simp only [Function.iterate_zero_apply] at lo up
    right
    rw [Nat.sub_zero]
    exact ⟨k,lo,lt_of_lt_of_le up (Nat.mul_le_mul_left _ (Nat.add_le_add_left
      (show slack u 0 ≤ 2 by unfold slack; split <;> omega) _))⟩
  | succ i ih =>
    cases b with
    | zero =>
      left
      exact (H.2 _ hi).trans ((Nat.le_mul_of_pos_left _ (by positivity : 0<2^k)).trans lo)
    | succ b =>
      let x := U^[i] n
      let w := U^[b] z
      rw [Function.iterate_succ_apply' U i n,Function.iterate_succ_apply' U b z] at lo up
      change 2^k*U x ≤ U w at lo
      change U w < 2^k*(U x + slack u (i+1)) at up
      have ex : 2^v x*U x=3*x+1 := exactStep x
      have vx : v x = if i+1=u then 2 else 1 := H.1 i hi
      have pw : 0<v w := posV (oddIter o b)
      have cost : v x ≤ v w+k := by
        by_contra! h
        have h1 : v w=1 := by split at vx <;> omega
        have h2 : v x=2 := by split at vx <;> omega
        have h0 : k=0 := by omega
        have sl : slack u (i+1)=1 := by
          unfold slack
          split at vx <;> split <;> omega
        rw [sl,h0,pow_zero,one_mul] at up
        rw [h0,pow_zero,one_mul] at lo
        have ew := exactStep w
        rw [h1,pow_one] at ew
        rw [h2,show (2:ℕ)^2=4 by decide] at ex
        omega
      let j := v w+k-v x
      have eq : 2^v w*2^k=2^j*2^v x := by
        rw [← pow_add,← pow_add,show j+v x=v w+k by unfold j; omega]
      have ft : 2^v x*slack u (i+1) ≤ 3*slack u i-1 := by
        rw [vx]; unfold slack
        split_ifs <;> omega
      have ta : slack u (i+1) ≤ slack u i := by unfold slack; split_ifs <;> omega
      obtain ⟨a,c⟩ := pull ex ft ta lo up eq
      rw [Nat.succ_sub_succ_eq_sub]
      exact ih b j (by omega) a c

theorem blocked {n u I R : ℕ} (hn : 1<n) (on' : Odd n) (H : Pattern n u I)
    (div : 3^R ∣ n-1) : ¬ Window n I R := by
  rintro ⟨z,i,b,hi,hb,_,oz,lt,e⟩
  have m : 0<slack u i := by unfold slack; split <;> omega
  have pair := alignment H oz i b 0 hi (by simp [e]) (by simp only [e,pow_zero,one_mul]; omega)
  rcases pair with h|⟨j,l,g⟩
  · omega
  let c := b-i
  let X := U^[c] z
  let M := 2^j
  have p : 0<M := by unfold M; positivity
  change M*n ≤ X at l
  change X < M*(n+2) at g
  let D := M*(n-1)
  have dn : D+M=M*n := by
    unfold D
    rw [← mul_add_one, Nat.sub_add_cancel (by omega)]
  have dvd : 3^c ∣ D := dvd_mul_of_dvd_right
    (dvd_trans (pow_dvd_pow _ (show c≤R by unfold c; omega)) div) M
  obtain ⟨K,hK⟩ := dvd
  have evenD : 2 ∣ D := dvd_mul_of_dvd_right
    (show 2 ∣ n-1 by have := Nat.odd_iff.mp on'; omega) M
  have ox : X%2=1 := Nat.odd_iff.mp (oddIter oz c)
  let h := X-D
  have pos : 0<h := by unfold h; omega
  have small : h<3*M := by unfold h; rw [mul_add] at g; omega
  have high := Nat.mul_lt_mul_of_pos_right small (show 0<n-1 by omega)
  rw [mul_assoc,show M*(n-1)=D by rfl,hK] at high
  have t := copyBack (N:=n-1) oz c (K:=K) (h:=h)
    (show X=3^c*K+h by unfold h; omega) pos (by unfold h; omega)
    (by rw [← hK]; exact Nat.le_mul_of_pos_left _ p) high
  have := t.1
  omega

theorem obstruction (u I R L : ℕ) (hu : 2≤u) :
    ∃ n : ℕ, L<n ∧ 1<n ∧ Odd n ∧ multiplicity 2 (n+1)=u ∧
      multiplicity 3 n=0 ∧ ¬ Window n I R := by
  obtain ⟨n,l,h,o,e,f,d,g⟩ := starts u I R L hu
  exact ⟨n,l,h,o,e,f,blocked h o g d⟩

theorem fixedPair (I R L : ℕ) :
    ∃ n : ℕ, L<n ∧ 1<n ∧ Odd n ∧ multiplicity 2 (n+1)=2 ∧ multiplicity 3 n=0 ∧
    ∀ i≤I, ∀ b≤i+R, ∀ z : ℕ, 0<z → Odd z → z<n → U^[b] z ≠ U^[i] n := by
  obtain ⟨n,l,h,o,e,f,bad⟩ := obstruction 2 I R L le_rfl
  exact ⟨n,l,h,o,e,f,fun i hi b hb z p q t g => bad ⟨z,i,b,hi,hb,p,q,t,g⟩⟩

theorem noFunctions (F G : ℕ → ℕ → ℕ) :
    ¬∀ n : ℕ, 1<n → Odd n → Window n (F (uval n) (rval n)) (G (uval n) (rval n)) := by
  intro h
  obtain ⟨n,_,p,o,a,b,c⟩ := obstruction 2 (F 2 0) (G 2 0) 0 le_rfl
  apply c
  simpa only [uval,rval,a,b] using h n p o

theorem noAdaptive : ¬∃ C : ℕ, Adaptive C := by
  rintro ⟨C,h⟩
  exact noFunctions (fun u _ => u+C) (fun _ r => r+C) h

end Collatz.R45
