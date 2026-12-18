import CollatzFormal.Bridge39
import CollatzFormal.Mask

namespace Collatz.R42
noncomputable section

def stage : ℕ → ℕ → Prop
  | 0, x => x = 1
  | j+1, x => stage j x ∨ (∃ n, stage j n ∧ x = 2*n) ∨
      ∃ n, stage j n ∧ n%6=4 ∧ x=(n-1)/3

def R (n : ℕ) := ∃ j, stage j n
def F (n : ℕ) := 0<n ∧ ¬R n
def full := ∀ n : ℕ, 0<n → reachesOne n
def join (n : ℕ) := ∃ z, Odd z ∧ z<n ∧ ∃ i b : ℕ, U^[b] z = U^[i] n
def joins := ∀ n, Odd n → 1<n → join n

theorem level (j x : ℕ) : stage j x ↔ ∃ i≤j, C^[i] x=1 := by
  induction j generalizing x with
  | zero => simp [stage]
  | succ j ih =>
    have h : stage (j+1) x ↔ stage j x ∨ stage j (C x) := by
      rw [stage]
      apply or_congr_right
      unfold C
      split
      · constructor
        · rintro (⟨n,h,e⟩|⟨n,_,a,b⟩)
          · rwa [show x/2=n by omega]
          · omega
        · exact fun h => Or.inl ⟨_,h,by omega⟩
      · constructor
        · rintro (⟨n,_,e⟩|⟨n,h,a,b⟩)
          · omega
          · rwa [show 3*x+1=n by omega]
        · exact fun h => Or.inr ⟨_,h,by omega,by omega⟩
    rw [h,ih,ih]
    constructor
    · rintro (⟨i,a,b⟩|⟨i,a,b⟩)
      · exact ⟨i,by omega,b⟩
      · exact ⟨i+1,by omega,by rwa [Function.iterate_succ_apply]⟩
    · rintro ⟨i,a,b⟩
      cases i with
      | zero => exact Or.inl ⟨0,by omega,b⟩
      | succ i => exact Or.inr ⟨i,by omega,by rwa [Function.iterate_succ_apply] at b⟩

theorem reach (x : ℕ) : R x ↔ reachesOne x := by
  constructor
  · rintro ⟨j,h⟩
    obtain ⟨i,_,e⟩ := (level j x).mp h
    exact ⟨i,e⟩
  · rintro ⟨i,h⟩
    exact ⟨i,(level i x).mpr ⟨i,le_rfl,h⟩⟩

theorem cover : (∀ x, R x ↔ 0<x) ↔ full := by
  constructor
  · exact fun h x p => (reach x).mp ((h x).mpr p)
  · intro h x
    rw [reach]
    refine ⟨?_,h x⟩
    rintro ⟨t,e⟩
    by_contra! a
    have z : C^[t] 0=0 := Function.iterate_fixed (show C 0=0 by decide) t
    rw [show x=0 by omega,z] at e
    omega

theorem stable (x : ℕ) : reachesOne x ↔ reachesOne (C x) := by
  constructor
  · rintro ⟨t,e⟩
    cases t with
    | zero =>
      change x=1 at e
      subst x
      exact ⟨2,by decide⟩
    | succ t => exact ⟨t,by rwa [Function.iterate_succ_apply] at e⟩
  · exact fun h => pullback h (t:=1) rfl

theorem excluded (x : ℕ) : F x ↔ F (C x) := by
  unfold F
  rw [reach,reach,stable x]
  have aux : 0<x ↔ 0<C x := by unfold C; split <;> omega
  rw [aux]

theorem along (x i : ℕ) : reachesOne x ↔ reachesOne (C^[i] x) := by
  induction i with
  | zero => rfl
  | succ i ih => rw [Function.iterate_succ_apply']; exact ih.trans (stable _)

theorem oddAlong {x : ℕ} (o : Odd x) (i : ℕ) :
    reachesOne x ↔ reachesOne (U^[i] x) := by
  rw [← R39.expand o i]
  exact along _ _

theorem joinIff : joins ↔ full := by
  constructor
  · intro a n
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      intro p
      by_cases o : Odd n
      · by_cases s : n=1
        · exact ⟨0,s⟩
        obtain ⟨z,oz,l,i,b,e⟩ := a n o (by omega)
        have := Nat.odd_iff.mp oz
        rw [oddAlong o i,← e,← oddAlong oz b]
        exact ih z l (by omega)
      · have e : C n = n/2 := by rw [Nat.odd_iff] at o; simp [C,show n%2=0 by omega]
        rw [stable,e]
        rw [Nat.odd_iff] at o
        exact ih _ (by omega) (by omega)
  · intro h n o l
    obtain ⟨i,e⟩ := (oddReach o).mp (h n (by omega))
    exact ⟨1,by decide,l,i,0,e.symm⟩

theorem minimum {n : ℕ} (o : Odd n) (bad : F n) (lo : ∀ z, F z → n≤z) : ¬join n := by
  rintro ⟨z,oz,l,i,b,e⟩
  have := Nat.odd_iff.mp oz
  apply not_le.mpr l (lo z ⟨by omega,?_⟩)
  rw [reach,oddAlong oz b,e,← oddAlong o i,← reach]
  exact bad.2

theorem smaller1 {n : ℕ} (o : Odd n) (h : n%3=2) : join n := by
  let z := (2*n-1)/3
  have eq : 2^1*n=3*z+1 := by unfold z; norm_num; omega
  exact ⟨z,Nat.odd_iff.mpr (by unfold z; omega),by unfold z; omega,0,1,(uniqueStep o eq).2.symm⟩

theorem smaller2 {n : ℕ} (o : Odd n) (h : n%9=4) : join n := by
  let x := (4*n-1)/3
  let z := (8*n-5)/9
  have ox := Nat.odd_iff.mpr (show x%2=1 by unfold x; omega)
  have e : 2^1*x=3*z+1 := by unfold x z; norm_num; omega
  have f : 2^2*n=3*x+1 := by unfold x; norm_num; omega
  refine ⟨z,Nat.odd_iff.mpr (by unfold z; omega),by unfold z; omega,0,2,?_⟩
  change U (U z) = n
  rw [← (uniqueStep ox e).2,← (uniqueStep o f).2]

theorem sibling (x : ℕ) : U (4*x+1)=U x ∧ v (4*x+1)=v x+2 := by
  have e : 2^(v x+2)*U x=3*(4*x+1)+1 := by
    rw [pow_add,mul_right_comm,exactStep]; ring
  have t := uniqueStep (oddU x) e
  exact ⟨t.2.symm,t.1.symm⟩

theorem inverseWord (a : ℕ → ℕ) (n i b z : ℕ) (o : Odd n) (oz : Odd z)
    (pa : ∀ j<b, 0<a j) :
    2^S a b*U^[i] n = 3^b*z+B a b ↔
    U^[b] z=U^[i] n ∧ ∀ j<b, v (U^[j] z)=a j :=
  maskIff a z b _ oz (oddAt o i) pa

theorem affine (A D u w n y z B G : ℕ) (f : A*y=u*n+B) (p : 0<A) :
    D*y=w*z+G ↔ A*w*z+A*G=D*u*n+D*B := by
  have t := congrArg (fun t => D*t) f
  change D*(A*y)=D*(u*n+B) at t
  constructor
  · intro e
    rw [show A*w*z = A*(w*z) by ring]
    have g : A*(D*y)=A*(w*z+G) := congrArg _ e
    linarith only [t,g]
  · intro e
    apply Nat.eq_of_mul_eq_mul_left p
    linarith only [t,e]

end
end Collatz.R42
