import CollatzFormal.Band46

namespace Collatz.R46
set_option maxHeartbeats 6000000
set_option maxRecDepth 8000

theorem splice (a : ℕ → ℕ) (i d : ℕ) :
    total a 0 (i+d) = total a 0 i + total a i d := by
  induction d with
  | zero => simp [total]
  | succ d ih => rw [← Nat.add_assoc,total,ih,total]; simp [Nat.add_assoc]

/-- Over four units of the integer clock the first band value is strictly exceeded. -/
theorem four {x y N d s : ℕ} (pn : 0<N) (bx : Band N x) (by' : Band N y)
    (a : Leg x y d s) (h : 8*d=5*s+4) (l : 48≤d) (u : d≤68) : x<y := by
  have H := (limits pn bx by' a).2
  have inc : 2^s < 3^d := by
    have choices : d=48 ∧ s=76 ∨ d=53 ∧ s=84 ∨ d=58 ∧ s=92 ∨
        d=63 ∧ s=100 ∨ d=68 ∧ s=108 := by omega
    rcases choices with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · decide +kernel
    · decide +kernel
    all_goals exfalso; exact (by decide +kernel : ¬ _) H
  exact Nat.lt_of_mul_lt_mul_left ((Nat.mul_lt_mul_of_pos_right inc (pn.trans_le bx.1)).trans_le a.low)

def Edge (N x y : ℕ) : Prop :=
  Band N x ∧ Band N y ∧ ∃ d s, Leg x y d s ∧ 8*d=5*s+1 ∧ 12≤d ∧ d≤17

theorem extension {N : ℕ} (pn : 0<N) (X : Finset ℕ) (ne : X.Nonempty) :
    ∃ x ∈ X, ∀ y, Edge N x y → y ∉ X := by
  by_contra! h
  let x := X.max' ne
  obtain ⟨b,⟨ax,_,d1,s1,e1,f1,l1,u1⟩,hb⟩ := h x (X.max'_mem ne)
  obtain ⟨c,⟨_,_,d2,s2,e2,f2,l2,u2⟩,hc⟩ := h b hb
  obtain ⟨d,⟨_,_,d3,s3,e3,f3,l3,u3⟩,hd⟩ := h c hc
  obtain ⟨z,⟨_,az,d4,s4,e4,f4,l4,u4⟩,hz⟩ := h d hd
  have g := four pn ax az (((e1.append e2).append e3).append e4)
    (by omega) (by omega) (by omega)
  exact (not_lt_of_ge (Finset.le_max' X z hz)) g

theorem bill {t a : ℕ → ℕ} (m : ℕ) (t0 : t 0 = 0)
    (h : ∀ i<m, 5*total a 0 (t i)+8*t (i+1) ≥ 5*total a 0 (t (i+1))+8*t i+1) :
    5*total a 0 (t m)+m ≤ 8*t m ∧
    (5*total a 0 (t m)+m = 8*t m → ∀ i<m,
      5*total a 0 (t i)+8*t (i+1) = 5*total a 0 (t (i+1))+8*t i+1) := by
  induction m with
  | zero => simp [t0,total]
  | succ m ih =>
    obtain ⟨b,e⟩ := ih (fun i hi => h i (by omega))
    have f := h m (by omega)
    refine ⟨by omega,?_⟩
    intro tight i hi
    by_cases v : i=m
    · subst i; omega
    exact e (by omega) i (by omega)

/-- Applies even to a subset of visits, listed in time order with the return endpoint. -/
theorem strictBudget {w : Word} (C : Cycle w) {N m : ℕ}
    (big : 20000≤N) (mn : ∀ i, N≤C.x i) (t : ℕ → ℕ)
    (first : t 0=0) (last : t m=w.k)
    (inc : ∀ i<m, t i<t (i+1)) (band : ∀ i≤m, Band N (C.x (t i))) :
    5*total w.a 0 w.k + m < 8*w.k := by
  have pn : 0<N := by omega
  have pos : 0<m := by
    have := w.len
    by_contra! h
    have hm : m=0 := by omega
    rw [hm,first] at last
    omega
  have seg (i : ℕ) (hi : i<m) :
      let d := t (i+1)-t i
      let s := total w.a (t i) d
      Leg (C.x (t i)) (C.x (t (i+1))) d s ∧ 17*s≤27*d ∧ 19*d≤12*s ∧
      total w.a 0 (t (i+1))=total w.a 0 (t i)+s := by
    have step := inc i hi
    let d := t (i+1)-t i
    have eq : t i+d=t (i+1) := by unfold d; omega
    have a := path C (fun j => big.trans (mn j)) (t i) d
    rw [eq] at a
    have s := splice w.a (t i) d
    rw [eq] at s
    obtain ⟨l,u⟩ := limits pn (band i (by omega)) (band (i+1) hi) a
    obtain ⟨p,q⟩ := cone (by unfold d; omega : 0<d) l u
    exact ⟨a,p,q,s⟩
  have z := bill (a:=w.a) m first (by
    intro i hi
    have g := seg i hi
    dsimp only at g
    have := inc i hi
    omega)
  rw [← last]
  apply lt_of_le_of_ne z.1
  intro tight
  let X := (Finset.range m).image (fun i => C.x (t i))
  have mem (i : ℕ) (hi : i<m) : C.x (t i) ∈ X :=
    Finset.mem_image_of_mem _ (Finset.mem_range.mpr hi)
  obtain ⟨x,hx,stop⟩ := extension pn X ⟨_,mem 0 pos⟩
  obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hx
  have lt := Finset.mem_range.mp hi
  have g := seg i lt
  dsimp only at g
  have := z.2 tight i lt
  have ei := inc i lt
  apply stop (C.x (t (i+1))) ⟨band i (by omega),band (i+1) lt,_,_,g.1,
    by omega,by omega,by omega⟩
  by_cases less : i+1<m
  · exact mem _ less
  rw [show i+1=m by omega,last,← Nat.zero_add w.k,C.per]
  simpa only [first] using mem 0 pos

def drops (n : ℕ) : ℕ → ℕ → Bool
  | 0, _ => false
  | j+1, x => if x<n then true else drops n j (C x)

theorem small : ∀ i : Fin 5000, drops (4*i.val+3) 200 (4*i.val+3) = true := by
  decide +kernel

theorem minBound {w : Word} (c : Cycle w) (mn : ∀ i, c.x 0 ≤ c.x i) :
    20000 ≤ c.x 0 := by
  have safe (j i s : ℕ) : drops (c.x 0) j (2^s*c.x i) = false := by
    induction j generalizing i s with
    | zero => rfl
    | succ j ih =>
      rw [drops,ite_eq_right (not_lt.mpr ((mn i).trans (Nat.le_mul_of_pos_left _ (by positivity))))]
      cases s with
      | zero =>
        rw [pow_zero,one_mul,C,ite_eq_right (by have := Nat.odd_iff.mp (c.odd i); omega),← c.step]
        exact ih _ _
      | succ s =>
        rw [pow_succ',mul_assoc,C,ite_eq_left (by omega),Nat.mul_div_cancel_left _ (by decide : 0 < 2)]
        exact ih _ _
  have e := c.step 0
  have h := c.large 0
  have one : w.a 0 = 1 := by
    have := w.pos 0
    by_contra! hne
    have l := Nat.pow_le_pow_right (by decide : 0<2) (show 2≤w.a 0 by omega)
    have m := Nat.mul_le_mul_right (c.x (0+1)) l
    have := mn (0+1)
    omega
  rw [one,pow_one] at e
  have := Nat.odd_iff.mp (c.odd (0+1))
  by_contra! bad
  have t := small ⟨c.x 0/4,by omega⟩
  simp only [show 4*(c.x 0/4)+3=c.x 0 by omega] at t
  have s := safe 200 0 0
  simp [t] at s

theorem cycleBudget {w : Word} (c : Cycle w) {m : ℕ}
    (mn : ∀ i, c.x 0 ≤ c.x i) (t : ℕ → ℕ)
    (first : t 0=0) (last : t m=w.k)
    (inc : ∀ i<m, t i<t (i+1)) (band : ∀ i≤m, 20*c.x (t i) ≤ 21*c.x 0) :
    5*total w.a 0 w.k + m < 8*w.k :=
  strictBudget c (minBound c mn) mn t first last inc (fun i hi => ⟨mn _,band i hi⟩)

end Collatz.R46
