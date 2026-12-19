import CollatzFormal.Synthesis42

namespace Collatz.R43
open R42
noncomputable section
set_option maxHeartbeats 3000000

def P (n : ℕ) := ∀ x, 0<x → x≤n → reachesOne x

theorem advance {n : ℕ} (p : P n) (h : reachesOne (n+1)) : P (n+1) := by
  intro x a b
  by_cases e : x=n+1
  · rwa [e]
  exact p x a (by omega)

theorem fromJoin {n : ℕ} (p : P (n-1)) (o : Odd n) (h : join n) : reachesOne n := by
  obtain ⟨z,oz,l,i,b,e⟩ := h
  rw [oddAlong o i,← e,← oddAlong oz b]
  have := Nat.odd_iff.mp oz
  exact p z (by omega) (by omega)

theorem ruleA (k : ℕ) (h : 0<k) : C (2*k)=k ∧ k<2*k := by
  unfold C
  split <;> omega

theorem ruleB (k : ℕ) (h : 0<k) :
    C^[3] (4*k+1)=3*k+1 ∧ 3*k+1<4*k+1 := by
  change C (C (C _))=_ ∧ _
  unfold C
  split_ifs <;> omega

theorem ruleC {n : ℕ} (o : Odd n) (h : n%3=2) : join n := smaller1 o h
theorem ruleD {n : ℕ} (o : Odd n) (h : n%9=4) : join n := smaller2 o h

theorem ruleE (k : ℕ) :
    C^[6] (16*k+3)=9*k+2 ∧ 9*k+2<16*k+3 := by
  have a : C (16*k+3)=48*k+10 := by unfold C; split <;> omega
  have b : C (48*k+10)=24*k+5 := by unfold C; split <;> omega
  have c : C (24*k+5)=72*k+16 := by unfold C; split <;> omega
  have d : C (72*k+16)=36*k+8 := by unfold C; split <;> omega
  have e : C (36*k+8)=18*k+4 := by unfold C; split <;> omega
  change C (C (C (C (C (C _)))))=_ ∧ _
  rw [a,b,c,d,e]
  unfold C
  split <;> omega

def left4 (n : ℕ) := n%2 ≠ 0 ∧ n%4 ≠ 1 ∧ n%3 ≠ 2 ∧ n%9 ≠ 4
def left5 (n : ℕ) := left4 n ∧ n%16 ≠ 3

theorem classify (n : ℕ) : left4 n ↔ n%36 ∈ ([3,7,15,19,27] : List ℕ) := by
  have f : ∀ i : Fin 36, (i.val%2 ≠ 0 ∧ i.val%4 ≠ 1 ∧ i.val%3 ≠ 2 ∧ i.val%9 ≠ 4) ↔
      i.val ∈ ([3,7,15,19,27] : List ℕ) := by decide +kernel
  have h := f ⟨n%36,Nat.mod_lt _ (by decide)⟩
  simpa only [left4,Nat.mod_mod_of_dvd n (by decide : 2 ∣ 36),
    Nat.mod_mod_of_dvd n (by decide : 4 ∣ 36),Nat.mod_mod_of_dvd n (by decide : 3 ∣ 36),
    Nat.mod_mod_of_dvd n (by decide : 9 ∣ 36)] using h

theorem countClasses :
    ((List.range 36).filter (fun n => decide (n%2 ≠ 0 ∧ n%4 ≠ 1 ∧ n%3 ≠ 2 ∧ n%9 ≠ 4))).length = 5 ∧
    ((List.range 144).filter (fun n => decide (n%2 ≠ 0 ∧ n%4 ≠ 1 ∧ n%3 ≠ 2 ∧ n%9 ≠ 4 ∧ n%16 ≠ 3))).length = 15 := by
  decide +kernel

theorem eliminate {n : ℕ} (l : 1<n) (p : P (n-1)) (h : ¬left5 n) : reachesOne n := by
  have down (i y : ℕ) (e : C^[i] n=y) (a : 0<y) (b : y<n) : reachesOne n :=
    pullback (p y a (by omega)) e
  by_cases a : n%2=0
  · obtain ⟨e,b⟩ := ruleA (n/2) (by omega)
    rw [show 2*(n/2)=n by omega] at e b
    exact down 1 _ e (by omega) b
  by_cases b : n%4=1
  · obtain ⟨e,t⟩ := ruleB (n/4) (by omega)
    rw [show 4*(n/4)+1=n by omega] at e t
    exact down 3 _ e (by omega) t
  have o := Nat.odd_iff.mpr (show n%2=1 by omega)
  by_cases c : n%3=2
  · exact fromJoin p o (ruleC o c)
  by_cases d : n%9=4
  · exact fromJoin p o (ruleD o d)
  have f : n%16=3 := by by_contra g; exact h ⟨⟨a,b,c,d⟩,g⟩
  obtain ⟨e,t⟩ := ruleE (n/16)
  rw [show 16*(n/16)+3=n by omega] at e t
  exact down 6 _ e (by omega) t

theorem irreversible {n : ℕ} (h : ¬3 ∣ n) : ¬3 ∣ C n := by
  unfold C
  split <;> omega

theorem classC {n : ℕ} (h : n%3=2) : C n%3=1 := by
  unfold C
  split <;> omega

theorem backwards {x : ℕ} (k : ℕ) (h : 3 ∣ C^[k] x) :
    3 ∣ x ∧ 2^k*C^[k] x=x := by
  induction k with
  | zero => exact ⟨h,by simp⟩
  | succ k ih =>
    rw [Function.iterate_succ_apply'] at h ⊢
    have d : 3 ∣ C^[k] x := by by_contra g; exact irreversible g h
    have e : 2*C (C^[k] x)=C^[k] x := by unfold C at *; split_ifs at * <;> omega
    exact ⟨(ih d).1,by rw [pow_succ,mul_assoc,e,(ih d).2]⟩

theorem cycleFree {x k : ℕ} (p : 0<x) (q : 0<k) (e : C^[k] x=x) (j : ℕ) :
    ¬3 ∣ C^[j] x := by
  intro h
  have d := (backwards j h).1
  have t := (backwards (x:=x) k (by rwa [e])).2
  rw [e] at t
  have a : 2≤2^k := Nat.pow_le_pow_right (by decide : 0<2) q
  nlinarith

theorem affineTest {a b c d n z : ℕ} (p : 0<a) (e : a*z+b=c*n+d) :
    z<n ↔ c*n+d<a*n+b := by
  rw [← e,Nat.add_lt_add_iff_right,Nat.mul_lt_mul_left p]

def K (j n : ℕ) := 1<n ∧ Odd n ∧
  ¬∃ z, Odd z ∧ z<n ∧ ∃ i≤j, ∃ b≤j, U^[b] z=U^[i] n

theorem nested {j k n : ℕ} (l : j≤k) (h : K k n) : K j n := by
  refine ⟨h.1,h.2.1,?_⟩
  rintro ⟨z,o,t,i,a,b,d,e⟩
  exact h.2.2 ⟨z,o,t,i,a.trans l,b,d.trans l,e⟩

theorem intersection : (∀ n, ¬∀ j, K j n) ↔ full := by
  rw [← joinIff]
  constructor
  · intro h n o p
    by_contra g
    apply h n
    intro j
    refine ⟨p,o,?_⟩
    rintro ⟨z,u,l,i,_,b,_,e⟩
    exact g ⟨z,u,l,i,b,e⟩
  · intro h n g
    obtain ⟨z,u,l,i,b,e⟩ := h n (g 0).2.1 (g 0).1
    exact (g (max i b)).2.2 ⟨z,u,l,i,le_max_left _ _,b,le_max_right _ _,e⟩

theorem escape (h : ∀ L : ℕ, ∃ j, ∀ n, K j n → L<n) : full := by
  apply intersection.mp
  intro n g
  obtain ⟨j,t⟩ := h n
  exact lt_irrefl n (t n (g j))

end
end Collatz.R43
