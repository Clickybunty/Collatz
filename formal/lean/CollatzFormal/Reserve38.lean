import CollatzFormal.Cover36
namespace Collatz.R38
open R36 Finset

def completion (w : Word) (X : ℕ → Set ℕ) (x : ℕ → ℕ) (u v : ℕ) (y : ℕ → ℕ) :=
  Set.InjOn y (range w.k) ∧ y w.k=y 0 ∧ (∀ i ≤ w.k, y i ∈ X i) ∧
  ∀ i ∈ Icc u v, y i=x i

noncomputable def price (w : Word) (x : ℕ → ℕ) : ℝ :=
  ∏ i ∈ range w.k, (1+1/(3*(x i:ℝ)))

def reserved (w : Word) (X : ℕ → Set ℕ) (x : ℕ → ℕ) (u v : ℕ) :=
  ∃ l r, completion w X x u v l ∧ completion w X x u v r ∧
    price w l ≤ (2:ℝ)^S w.a w.k/3^w.k ∧ (2:ℝ)^S w.a w.k/3^w.k ≤ price w r

theorem reserve {w : Word} (C : Cycle w) (X : ℕ → Set ℕ)
    (lo : ∀ i, C.x 0 ≤ C.x i) (mem : ∀ i ≤ w.k, C.x i ∈ X i) (u v : ℕ) :
    reserved w X C.x u v := by
  have B := cycleBudget C lo
  have g : completion w X C.x u v C.x :=
    ⟨B.2.1,by simpa using C.per 0,mem,fun _ _ => rfl⟩
  exact ⟨C.x,C.x,g,g,B.2.2.2.symm.le,B.2.2.2.le⟩

theorem strengthen (w : Word) (X Y : ℕ → Set ℕ) (u v : ℕ)
    (fail : ¬∃ x, (∀ i ∈ Icc u v, x i ∈ Y i) ∧ intervalOK w x u v) :
    ¬∃ x, (∀ i ∈ Icc u v, x i ∈ Y i) ∧ intervalOK w x u v ∧ reserved w X x u v := by
  rintro ⟨x,g,t,_⟩
  exact fail ⟨x,g,t⟩

def JointCover :=
  ∀ (w : Word) (N : ℕ), Primitive w → 1<N → Odd N → ¬3 ∣ N →
    3^w.k < 2^S w.a w.k → N^w.k*2^S w.a w.k ≤ (3*N+1)^w.k →
    ∃ X Y : ℕ → Set ℕ, (∀ x, budget w N x → ∀ i ≤ w.k, x i ∈ Y i) ∧
    (∀ x, budget w N x → ∀ i ≤ w.k, x i ∈ X i) ∧
    ((∃ i ≤ w.k, Y i=∅) ∨ ∃ u v, w.k/8≤u ∧ u<v ∧ v≤w.k-w.k/8 ∧
      v-u≤min (Nat.sqrt (w.k-1)+1) (w.k-2*(w.k/8)-1) ∧
      ¬∃ x, (∀ i ∈ Icc u v, x i ∈ Y i) ∧ intervalOK w x u v ∧ reserved w X x u v)

theorem coverToJoint (h : Cover) : JointCover := by
  intro w N p n o f l r
  obtain ⟨Y,g,bad⟩ := h w N p n o f l r
  refine ⟨Y,Y,g,g,?_⟩
  rcases bad with t|⟨u,v,a,b,c,d,e⟩
  · exact Or.inl t
  · exact Or.inr ⟨u,v,a,b,c,d,strengthen w Y Y u v e⟩

theorem jointExcludes (H : JointCover) {w : Word} (C : Cycle w) : False := by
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
  obtain ⟨X,Y,good,gx,fail⟩ := H (turn w s) _ D.primitive large (D.odd 0) free
    (by omega) upper
  have ok := good D.x (cycleBudget D lo)
  rcases fail with ⟨i,hi,e⟩ | ⟨u,v,_,_,hv,span,no⟩
  · have := ok i hi
    rw [e] at this
    exact this
  · have len := (turn w s).len
    refine no ⟨D.x,fun i hi => ok i (by have := (mem_Icc.mp hi).2; omega),
      ⟨?_,fun i j _ _ _ _ _ => (R34.exactStep D i).trans (R34.exactStep D j).symm,
      fun j _ => sum_eq_zero fun i _ => R34.exactStep D i⟩,reserve D X lo (gx D.x (cycleBudget D lo)) u v⟩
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

end Collatz.R38
