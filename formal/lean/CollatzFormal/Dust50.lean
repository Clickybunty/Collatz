import CollatzFormal.Words
import CollatzFormal.Edge48
namespace Collatz.R50
open Finset
noncomputable section
set_option maxHeartbeats 3000000

theorem deviation (a x : ℕ → ℕ) (k : ℕ)
    (e : ∀ i < k, 2^a i*x (i+1) = 3*x i+1) :
    (B a k : ℤ)-D a k*x 0 = 2^S a k*((x k : ℤ)-x 0) := by
  have h : (2:ℤ)^S a k*x k = 3^k*x 0+B a k := by exact_mod_cast openPath a x k e
  unfold D
  linarith only [h]

theorem budgetStep (x y N a t s : ℕ) (e : 2^a*y=3*x+1) :
    (2:ℤ)^a*(2^s*N-3^t*y) = 2^(s+a)*N-3^(t+1)*x-3^t := by
  have h : (2:ℤ)^a*y=3*x+1 := by exact_mod_cast e
  rw [pow_add,pow_succ]
  nlinarith only [congrArg ((3:ℤ)^t * ·) h]

def fiber (W : Finset ℤ) (R M : ℤ) := W.filter fun z => M ∣ R-z

theorem joint (W : Finset ℤ) (R : ℤ) (b p : ℕ) :
    fiber W R (2^b*3^p) = fiber W R (2^b) ∩ fiber W R (3^p) := by
  ext x
  simp only [fiber,mem_filter,mem_inter]
  constructor
  · rintro ⟨a,h⟩
    exact ⟨⟨a,dvd_trans (dvd_mul_right _ _) h⟩,a,dvd_trans (dvd_mul_left _ _) h⟩
  · rintro ⟨⟨a,h⟩,_,j⟩
    exact ⟨a,(R48.cop b p).mul_dvd h j⟩

theorem nested {X Y : Finset ℤ} (sub : X ⊆ Y) (ne : X.Nonempty) :
    Y.min' (ne.mono sub) ≤ X.min' ne ∧ X.max' ne ≤ Y.max' (ne.mono sub) :=
  ⟨min'_le _ _ (sub (min'_mem _ _)),le_max' _ _ (sub (max'_mem _ _))⟩

theorem mesh {W : Finset ℤ} {R M x : ℤ} (h : x ∈ fiber W R M) (ne : x ≠ R) :
    M ≤ |R-x| := by
  have d := (mem_filter.mp h).2
  by_contra! a
  exact ne (sub_eq_zero.mp (R48.forced d (abs_lt.mp a).1 (abs_lt.mp a).2)).symm

theorem bracket {W : Finset ℤ} {R M : ℤ} (h : R ∈ W) :
    ∃ hn : (fiber W R M).Nonempty,
      (fiber W R M).min' hn ≤ R ∧ R ≤ (fiber W R M).max' hn := by
  have f : R ∈ fiber W R M := by simp [fiber,h]
  exact ⟨⟨R,f⟩,min'_le _ _ f,le_max' _ _ f⟩

theorem thin {W : Finset ℤ} {R M : ℤ} (h : (fiber W R M).Nonempty)
    (a : (fiber W R M).min' h ≤ R) (b : R ≤ (fiber W R M).max' h)
    (w : (fiber W R M).max' h - (fiber W R M).min' h < M) : R ∈ W := by
  have f := min'_mem (fiber W R M) h
  by_cases e : (fiber W R M).min' h = R
  · exact e ▸ (mem_filter.mp f).1
  have g := mesh f e
  rw [abs_of_nonneg (sub_nonneg.mpr a)] at g
  omega

theorem cycleBracket {w : Word} (C : Cycle w) (W : Finset ℤ)
    (inc : (B w.a w.k : ℤ) ∈ W) (M : ℤ) :
    let R := D w.a w.k*C.x 0
    ∃ hn : (fiber W R M).Nonempty,
      (fiber W R M).min' hn ≤ R ∧ R ≤ (fiber W R M).max' hn := by
  apply bracket
  rw [(closure w.a C.x w.k (fun i _ => C.step i)).mp (by simpa using C.per 0)]
  exact inc

theorem translated (N x t s j : ℤ) :
    s*(N+t*j)-t*(x+s*j) = s*N-t*x := by ring

def gap : ℕ → ℕ → ℕ → ℕ
  | 0,d,c => 3 + 2^d*c
  | n+1,d,c => 3^(n+2)+4*gap n d c

theorem strip {a b x y : ℕ} (u : Odd x) (v : Odd y) (e : 2^a*x=2^b*y) :
    x=y := by
  have cmp {m n i j : ℕ} (o : Odd m) (t : 2^i*m=2^j*n) : j≤i := by
    by_contra! h
    obtain ⟨z,l⟩ := Nat.exists_eq_add_of_le (show i+1≤j by omega)
    rw [l,pow_add,pow_succ,mul_assoc,mul_assoc] at t
    have := Nat.mul_left_cancel (by positivity) t
    rw [Nat.odd_iff] at o
    omega
  have q := le_antisymm (cmp v e.symm) (cmp u e)
  subst b
  exact Nat.mul_left_cancel (by positivity) e

theorem oddOffset (w : Word) (i n : ℕ) : Odd (B (w.rot i) (n+1)) := by
  rw [w.headB]
  have z : 2 ∣ 2^w.a i*B (w.rot (i+1)) n :=
    dvd_mul_of_dvd_left (dvd_pow_self _ (w.pos i).ne') _
  have := Nat.odd_iff.mp (show Odd ((3:ℕ)^n) from (show Odd (3:ℕ) by decide).pow)
  rw [Nat.odd_iff]
  omega

theorem oddGap (n d c : ℕ) (pd : 0<d) : Odd (gap n d c) := by
  rw [Nat.odd_iff]
  cases n with
  | zero =>
    have : 2 ∣ 2^d*c := dvd_mul_of_dvd_left (dvd_pow_self _ pd.ne') _
    rw [gap]; omega
  | succ n =>
    have := Nat.odd_iff.mp (show Odd ((3:ℕ)^(n+2)) from (show Odd (3:ℕ) by decide).pow)
    rw [gap]; omega

theorem hole (w : Word) (i n d c : ℕ) (pd : 0<d) (oc : Odd c) (nc : 1<c) :
    B (w.rot i) (n+2) ≠ gap n d c := by
  induction n generalizing i with
  | zero =>
    intro h
    rw [w.headB,gap] at h
    have e : 2^w.a i*1=2^d*c := by
      have g : B (w.rot (i+1)) 1 = 1 := by simp [B,S]
      rw [g] at h
      omega
    have := strip (by decide : Odd 1) oc e
    omega
  | succ n ih =>
    intro h
    rw [w.headB,gap] at h
    apply ih (i+1)
    apply strip (a:=w.a i) (b:=2) (oddOffset w (i+1) (n+1)) (oddGap n d c pd)
    exact Nat.add_left_cancel h

theorem gapSlope (n d c : ℕ) :
    gap n d c + 2^(2*n+d) = gap n d 1 + 2^(2*n+d)*c := by
  induction n with
  | zero => rw [gap,gap]; ring
  | succ n ih =>
    rw [gap,gap,show 2*(n+1)+d=2*n+d+2 by omega,pow_add 2 (2*n+d) 2]
    nlinarith only [ih]

end
end Collatz.R50
