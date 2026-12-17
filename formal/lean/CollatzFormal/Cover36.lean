import CollatzFormal.Balances
import CollatzFormal.Phase

namespace Collatz.R36
open Finset
def turn (w : Word) (s : ℕ) : Word where
  k := w.k
  a j := w.a (s+j)
  len := w.len
  pos j := w.pos _
  per j := by rw [← Nat.add_assoc,w.per]

theorem modCycle {w : Word} (C : Cycle w) (i : ℕ) : C.x i=C.x (i%w.k) := by
  have aux (j : ℕ) : C.x (i%w.k+w.k*j) = C.x (i%w.k) := by
    induction j with
    | zero => simp
    | succ j ih => rw [Nat.mul_succ,← Nat.add_assoc,C.per,ih]
  simpa only [Nat.mod_add_div] using aux (i/w.k)

def move {w : Word} (C : Cycle w) (s : ℕ) : Cycle (turn w s) where
  x j := C.x (s+j)
  large j := C.large _
  odd j := C.odd _
  step j := by simpa [turn,Nat.add_assoc] using C.step (s+j)
  per j := by simp only [turn,← Nat.add_assoc,C.per]
  inj := by
    intro i j hi hj e
    change i<w.k at hi
    change j<w.k at hj
    have p : 0<w.k := by have := w.len; omega
    rw [modCycle C (s+i),modCycle C (s+j)] at e
    have z : i ≡ j [MOD w.k] := Nat.ModEq.add_left_cancel' s
      (C.inj _ _ (Nat.mod_lt _ p) (Nat.mod_lt _ p) e)
    simpa [Nat.ModEq,Nat.mod_eq_of_lt hi,Nat.mod_eq_of_lt hj] using z

def band (w : Word) (N : ℕ) (x : ℕ → ℕ) (p d : ℕ) :=
  3^d*x p ≤ 2^S (fun i => w.a (p+i)) d * x (p+d) ∧
  N^d*(2^S (fun i => w.a (p+i)) d*x (p+d)) ≤ (3*N+1)^d*x p

def err (w : Word) (x : ℕ → ℕ) (i : ℕ) : ℤ :=
  (2:ℤ)^w.a i*x (i+1)-3*x i-1

def boxes (w : Word) (N : ℕ) (x : ℕ → ℕ) :=
  let h := w.k/8
  let q := w.k-h
  x 0=N ∧ x w.k=N ∧
  (∀ i < w.k, Odd (x i) ∧ (0 < i → N+2 ≤ x i) ∧
    (3 ∣ 2^w.a i*x (i+1)-1) ∧
    (3*x i+1)%(2^(w.a i+1))=2^w.a i ∧
    (i<h ∨ q ≤ i → err w x i=0) ∧ band w N x 0 i) ∧
  (∀ i, h < i → i<q → band w N x h (i-h) ∧ band w N x i (q-i))

def budget (w : Word) (N : ℕ) (x : ℕ → ℕ) :=
  boxes w N x ∧ Set.InjOn x (range w.k) ∧
  (∑ i ∈ range w.k, ((x i:ℤ)-1)) =
    (∑ i ∈ range w.k, (4-(2:ℤ)^w.a i)*x (i+1)) ∧
  (2:ℝ)^S w.a w.k/3^w.k = ∏ i ∈ range w.k, (1+1/(3*(x i:ℝ)))

def intervalOK (w : Word) (x : ℕ → ℕ) (u v : ℕ) :=
  Set.InjOn x (Icc u v) ∧
  (∀ i j, u ≤ i → i<j → j<v → j ≤ i+3 → w.a i=w.a j → err w x i=err w x j) ∧
  (∀ j, u+4*j<v → ∑ i ∈ Ico (u+4*j) (min v (u+4*j+4)), err w x i=0)

-- The soundness premise abstracts the choice of global cuts.
def Cover :=
  ∀ (w : Word) (N : ℕ), Primitive w → 1<N → Odd N → ¬3 ∣ N →
    3^w.k < 2^S w.a w.k → N^w.k*2^S w.a w.k ≤ (3*N+1)^w.k →
    ∃ Y : ℕ → Set ℕ, (∀ x, budget w N x → ∀ i ≤ w.k, x i ∈ Y i) ∧
    ((∃ i ≤ w.k, Y i=∅) ∨ ∃ u v, w.k/8≤u ∧ u<v ∧ v≤w.k-w.k/8 ∧
      v-u≤min (Nat.sqrt (w.k-1)+1) (w.k-2*(w.k/8)-1) ∧
      ¬∃ x, (∀ i ∈ Icc u v, x i ∈ Y i) ∧ intervalOK w x u v)

theorem cycleBudget {w : Word} (C : Cycle w) (lo : ∀ i, C.x 0 ≤ C.x i) :
    budget w (C.x 0) C.x := by
  refine ⟨?_,fun i hi j hj => C.inj i j (mem_range.mp hi) (mem_range.mp hj),
    R35.cycleMass C,C.product⟩
  refine ⟨rfl,by simpa using C.per 0,?_,fun i _ _ =>
    ⟨R35.anchor C _ _ _ lo,R35.anchor C _ _ _ lo⟩⟩
  intro i hi
  refine ⟨C.odd i,?_,?_,?_,fun _ => R34.exactStep C i,R35.anchor C _ _ _ lo⟩
  · intro pi
    have ne : C.x 0 ≠ C.x i := fun e => (Nat.ne_of_lt pi) (C.inj 0 i (by omega) hi e)
    have := lo i
    have a := Nat.odd_iff.mp (C.odd 0)
    have b := Nat.odd_iff.mp (C.odd i)
    omega
  · rw [C.step,Nat.add_sub_cancel]
    exact dvd_mul_right _ _
  · rw [← C.step,pow_succ,Nat.mul_mod_mul_left,Nat.odd_iff.mp (C.odd (i+1)),mul_one]

theorem coverExcludes (H : Cover) {w : Word} (C : Cycle w) : False := by
  obtain ⟨s,_,hs⟩ := exists_min_image (range w.k) C.x
    (nonempty_range_iff.mpr (by have := w.len; omega))
  let D := move C s
  have lo (i : ℕ) : D.x 0 ≤ D.x i := by
    change C.x (s+0) ≤ C.x (s+i)
    rw [add_zero,modCycle C (s+i)]
    exact hs _ (mem_range.mpr (Nat.mod_lt _ (by have := w.len; omega)))
  have large := D.large 0
  have per := D.per 0
  rw [zero_add] at per
  have free : ¬3 ∣ D.x 0 := by
    intro e
    have b := (turn w s).len
    have a := D.step ((turn w s).k-1)
    rw [Nat.sub_add_cancel (by omega),per] at a
    have h := dvd_mul_of_dvd_right e (2^(turn w s).a ((turn w s).k-1))
    rw [a] at h
    omega
  have z := (R35.anchor D _ 0 (turn w s).k lo).2
  simp only [zero_add,per] at z
  rw [← mul_assoc] at z
  have upper := Nat.le_of_mul_le_mul_right z (show 0<D.x 0 by omega)
  have lower := (canonical D.loop 0).1
  unfold Word.d at lower
  obtain ⟨Y,good,fail⟩ := H (turn w s) _ D.primitive large (D.odd 0) free
    (by omega) upper
  have ok := good D.x (cycleBudget D lo)
  rcases fail with ⟨i,hi,e⟩ | ⟨u,v,_,_,hv,span,no⟩
  · have := ok i hi
    rw [e] at this
    exact this
  · have len := (turn w s).len
    refine no ⟨D.x,fun i hi => ok i (by have := (mem_Icc.mp hi).2; omega),
      ?_,fun i j _ _ _ _ _ => (R34.exactStep D i).trans (R34.exactStep D j).symm,
      fun j _ => sum_eq_zero fun i _ => R34.exactStep D i⟩
    intro i hi j hj he
    rw [modCycle D i,modCycle D j] at he
    have eq := D.inj _ _ (Nat.mod_lt _ (by omega)) (Nat.mod_lt _ (by omega)) he
    change i ∈ Icc u v at hi
    change j ∈ Icc u v at hj
    rw [mem_Icc] at hi hj
    rcases lt_or_eq_of_le (show i ≤ (turn w s).k by omega) with li|li
    · rw [Nat.mod_eq_of_lt li] at eq
      rcases lt_or_eq_of_le (show j ≤ (turn w s).k by omega) with lj|lj
      · rwa [Nat.mod_eq_of_lt lj] at eq
      · rw [lj,Nat.mod_self] at eq
        omega
    · rw [li,Nat.mod_self] at eq
      rcases lt_or_eq_of_le (show j ≤ (turn w s).k by omega) with lj|lj
      · rw [Nat.mod_eq_of_lt lj] at eq
        omega
      · exact li.trans lj.symm

theorem seam14 (a b c d f g h i j : ℤ)
    (l : -3*a+4*b+3*d-2*f= -2) (m : -6*b+14*c-4*d=4)
    (n : -3*a-2*b+2*c+d+2*f=0) (o : -3*f+4*g+3*i-2*j=1)
    (p : -6*g+14*h-4*i=0) (q : -3*f-2*g+2*h+i+2*j= -1)
    (span : -22 ≤ 2*b-d ∧ 2*b-d ≤ 40) : False := by
  have eq : 2*(2*b-d+27) = 168*(-a-b+2*c+2*f+g-4*h) := by
    linear_combination -7*l - 17*m - 49*n + 42*o + 42*p + 42*q
  omega

theorem chainCut {α : Type} (R S T : α → α → Prop)
    (bad : ∀ b c, S b c → (∃ a, R a b) → ¬∃ d, T c d) :
    ¬ ∃ a b c d, R a b ∧ S b c ∧ T c d := by
  rintro ⟨a,b,c,d,r,s,t⟩
  exact bad b c s ⟨a,r⟩ ⟨d,t⟩

set_option maxHeartbeats 1500000 in
theorem widePhase (a b c d f g h i j : ℤ)
    (l : -12*a+8*b+12*c-8*d= -8) (m : -3*b+8*c+3*d-2*f= -4)
    (n : -12*a+5*b-4*c+5*d+2*f=2) (o : -3*f+16*g+3*i-2*j= -7)
    (p : -24*g+152*h-16*i=0) (q : -3*f-8*g+104*h+13*i+2*j= -21) :
    (b-80*f-631)%228=0 ∧ (f-1104*j+11998)%3400=0 := by
  have L : 2*(b-80*f-631) = 456*(-7*a+4*b+4*c-2*d) := by
    linear_combination -175*l - 11*m - 91*n
  have R : 2*(f-1104*j+11998) = 6800*(f-11*g+40*h-7*i) := by
    linear_combination 1685*o - 2187*p + 581*q
  constructor
  · rw [show b-80*f-631=228*(-7*a+4*b+4*c-2*d) by clear * - L; omega]
    simp
  · rw [show f-1104*j+11998=3400*(f-11*g+40*h-7*i) by clear * - R; omega]
    simp

theorem wideGap (b f j : ℤ) (hb : 0 ≤ b ∧ b ≤ 209)
    (hf : 0 ≤ f ∧ f ≤ 176) (hj : 0 ≤ j ∧ j ≤ 13)
    (phase : (b-80*f-631)%228=0 ∧ (f-1104*j+11998)%3400=0) : False := by
  obtain ⟨hl,hu⟩ := hj
  interval_cases j <;> omega

end Collatz.R36
