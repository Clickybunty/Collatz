import CollatzFormal.Phase47
import CollatzFormal.Rank47
open Finset
namespace Collatz.R48
open R47 R46
open scoped Classical
noncomputable section
set_option maxHeartbeats 6000000
variable {w : Word} (C : Cycle w) (N : ℕ)

def top (i : ℕ) := 29*N ≤ 10*C.x i ∧ C.x i < 3*N
def high (i : ℕ) := 2*N ≤ C.x i
def rise (i : ℕ) := C.x i < 2*N ∧ 2*N ≤ C.x (i+1)

theorem topCount (big : 4000000≤N) (mn : ∀ i,N≤C.x i) :
    665*count (top C N) 0 w.k ≤ 33*w.k := by
  obtain ⟨M,f,_,sc,_,hi⟩ := normalize C (by omega : 20000≤N) mn
  have h : tight f := by
    intro i
    have p := f.mul i
    have q := hi i
    have := Nat.mul_le_mul_left (N-4000000) p
    have l : N=4000000+(N-4000000) := by omega
    conv at q => lhs; lhs; lhs; rw [l]
    conv at q => rhs; lhs; lhs; rhs; rw [l]
    nlinarith only [q,this]
  have scale (i : ℕ) (u : top C N i) : f.y i*2=2^M*C.x i := by
    unfold top at u
    have e : lev N (C.x i)=1 := by
      unfold lev
      have g : 2≤C.x i/N := (Nat.le_div_iff_mul_le (by omega)).mpr (by omega)
      have t : C.x i/N<3 := (Nat.div_lt_iff_lt_mul (by omega)).mpr (by omega)
      rw [show C.x i/N=2 by omega]
      decide
    simpa [e] using sc i
  have b (i : ℕ) : count (top C N) i 665 ≤ 33 := by
    have eq : count (top C N) i 665 =
        ((range 665).filter fun j => top C N (i+j)).card := by simp [count]
    rw [eq]
    apply sparse (f:=f) (a:=30) (b:=29) (by positivity) h (by decide)
      (by decide +kernel) i _ (filter_subset _ _)
    intro s hs t ht
    have u := (mem_filter.mp hs).2
    have v := (mem_filter.mp ht).2
    have g := scale _ u
    have l := scale _ v
    unfold top at u v
    have r := Nat.mul_le_mul_left (2^M) (show 29*C.x (i+s) ≤ 30*C.x (i+t) by omega)
    linarith only [g,l,r]
  have cyc : ∀ i, top C N (i+w.k) ↔ top C N i := by intro i; unfold top; rw [C.per]
  rw [← cyclicSum cyc]
  simpa [mul_comm] using sum_le_sum (s:=range w.k) (fun i _ => b i)

theorem runCover (b : ℕ) (mn : ∀ i,N≤C.x i) :
    w.k ≤ b+1+(N-1)/(2*3^b)+count (high C N) 0 w.k+b*count (rise C N) 0 w.k := by
  have localStep (i j : ℕ) (a : C.x i<2*N) (z : count (rise C N) i j=0) :
      C.x (i+j)<2*N := by
    induction j with
    | zero => exact a
    | succ j ih =>
      rw [join] at z
      have k := ih (by omega)
      by_contra! no
      have yes : rise C N (i+j) := ⟨k,by rwa [Nat.add_assoc]⟩
      simp [count,yes] at z
  have step (i : ℕ) : 1 ≤ (if good C N b i then 1 else 0) +
      (if high C N i then 1 else 0) + count (rise C N) i b := by
    by_cases u : high C N i
    · simp [u]; omega
    by_cases l : count (rise C N) i b=0
    · have yes : good C N b i := by
        intro j hj
        have m := join (rise C N) i j (b-j)
        rw [Nat.add_sub_of_le hj] at m
        exact ⟨mn _,localStep i j (lt_of_not_ge u) (by omega)⟩
      simp [yes]; omega
    omega
  have t := sum_le_sum (s:=range w.k) (fun i _ => step i)
  have cyc : ∀ i, rise C N (i+w.k) ↔ rise C N i := by
    intro i; unfold rise; rw [C.per,Nat.add_right_comm i w.k 1,C.per]
  rw [sum_const,card_range,smul_eq_mul,mul_one,sum_add_distrib,sum_add_distrib,
      cyclicSum cyc] at t
  have e : (∑ i ∈ range w.k, if good C N b i then 1 else 0) =
      ((range w.k).filter (good C N b)).card := by simp
  have m := rankPack C _ (filter_subset (good C N b) (range w.k))
    (fun _ h => (mem_filter.mp h).2)
  rw [e] at t
  have eq : count (high C N) 0 w.k = ∑ i ∈ range w.k, if high C N i then 1 else 0 := by
    simp [count]
  rw [eq]
  omega

theorem charge (k P u g T R Q : ℕ)
    (gu : g≤u) (win : k ≤ P+u+11*g) (cap : 665*T≤33*k)
    (cost : (21*u+9*g)*R ≤ 87*Q+T*R) :
    665*30*k*R ≤ 665*30*P*R+665*12*87*Q+12*33*k*R := by
  have c := Nat.mul_le_mul_right R gu
  have a := Nat.mul_le_mul_right R win
  have b := Nat.mul_le_mul_right R cap
  rw [add_mul,add_mul,mul_assoc] at a
  rw [add_mul,mul_assoc,mul_assoc] at cost
  simp only [mul_assoc] at b ⊢
  omega
theorem oneCost {R x q h : ℕ} (pn : 0<N) (hi : 2*N≤x)
    (level : x<2^(h+1)*N) (eq : q*x=R*N*(2^h-1)) :
    21*R≤87*q ∧ (x<3*N → 29*R≤87*q) ∧ (10*x≤29*N → 30*R≤87*q) := by
  have two : 2≤2^h := by
    rw [pow_succ] at level
    by_contra! bad
    have := Nat.mul_le_mul_right N (show 2^h*2≤2 from by omega)
    omega
  have xp : x>0 := by omega
  have low : R*N≤q*x := by
    rw [eq]
    exact Nat.le_mul_of_pos_right _ (by omega)
  have e : x≤4*(2^h-1)*N := by
    rw [pow_succ] at level
    exact level.le.trans (Nat.mul_le_mul_right N (by omega))
  constructor
  · apply Nat.le_of_mul_le_mul_right _ xp
    have := Nat.mul_le_mul_left R e
    nlinarith only [this,eq,show 0≤q*x by omega]
  constructor
  · intro l
    apply Nat.le_of_mul_le_mul_right _ xp
    nlinarith only [low,Nat.mul_le_mul_left R l.le]
  · intro l
    apply Nat.le_of_mul_le_mul_right _ xp
    nlinarith only [low,Nat.mul_le_mul_left R l]

theorem scaledCharge (big : 4000000≤N) (mn : ∀ i,N≤C.x i) (R : ℕ) (q : ℕ → ℕ)
    (price : ∀ i, q i*C.x (i+1)=R*N*(2^lev N (C.x (i+1))-1)) :
    665*30*w.k*R ≤ 665*30*(12+(N-1)/(2*3^11))*R+
      665*12*87*(∑ i ∈ range w.k,q i)+12*33*w.k*R := by
  have hp (i : ℕ) : high C N (i+w.k) ↔ high C N i := by unfold high; rw [C.per]
  have tp (i : ℕ) : top C N (i+w.k) ↔ top C N i := by unfold top; rw [C.per]
  have gu : count (rise C N) 0 w.k ≤ count (high C N) 0 w.k := by
    rw [← shifted hp 1]
    unfold count
    apply sum_le_sum
    intro i _
    simp only [zero_add,add_comm 1 i]
    split
    · rename_i h; rw [if_pos (show high C N (i+1) from h.2)]
    · omega
  apply charge _ _ _ _ _ _ _ gu (runCover C N 11 mn) (topCount C N big mn)
  rw [← shifted hp 1,← shifted tp 1]
  unfold count
  rw [Finset.mul_sum,Finset.mul_sum,← sum_add_distrib,Finset.sum_mul,Finset.mul_sum,
      Finset.sum_mul,← sum_add_distrib]
  apply sum_le_sum
  intro i _
  simp only [zero_add,add_comm 1 i]
  by_cases a : high C N (i+1)
  · have l := oneCost N (by omega) a (levelBounds (by omega : 0<N) (mn (i+1))).2 (price i)
    rw [if_pos a]
    by_cases b : rise C N i
    · have h := C.step i
      have p := w.pos i
      have m := Nat.mul_le_mul_right (C.x (i+1))
        (Nat.pow_le_pow_right (by decide : 0<2) (show 1≤w.a i by omega))
      have lower := b.1
      norm_num at m
      have t : C.x (i+1)<3*N := by omega
      rw [if_pos b]
      by_cases c : top C N (i+1)
      · rw [if_pos c]; norm_num; have := l.2.1 t; omega
      · rw [if_neg c]; norm_num; unfold top at c; have := l.2.2 (by omega); omega
    · rw [if_neg b]; norm_num; omega
  · have b : ¬rise C N i := fun e => a e.2
    rw [if_neg a,if_neg b]; simp
end
end Collatz.R48
