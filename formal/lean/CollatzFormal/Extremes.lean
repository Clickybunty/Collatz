import CollatzFormal.Words

namespace Collatz
namespace Cycle
variable {w : Word} (c : Cycle w)

theorem pred (n : ℕ) : ∃ t, c.x (t+1) = c.x n := by
  have := w.len
  exact ⟨n+w.k-1, by rw [Nat.sub_add_cancel (by omega),c.per]⟩

theorem limits : ∃ i j, ∀ n, c.x i ≤ c.x n ∧ c.x n ≤ c.x j := by
  obtain ⟨i,_,j,_,h⟩ := extrema c.x w.len
  refine ⟨i,j,?_⟩
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    by_cases hn : n < w.k
    · exact h n hn
    · have hk := w.len
      have e := c.per (n-w.k)
      rw [Nat.sub_add_cancel (by omega)] at e
      rw [e]
      exact ih _ (by omega)

private theorem impossible (s n d : ℕ) (hs : 3 ≤ s) (hd : 0 < d)
    (e : 2^s*d = 3^(n+1)*(3*d+1)) : False := by
  have cp := ((show Nat.Coprime 3 2 by decide).pow_left (n+1)).pow_right s
  have h : 3^(n+1) ∣ d := cp.dvd_of_dvd_mul_left (by rw [e]; exact dvd_mul_right ..)
  have f : d ∣ 3^(n+1) := by
    have eq : 2^s*d = (3^(n+1)*3)*d + 3^(n+1) := by rw [e]; ring
    exact (Nat.dvd_add_iff_right (dvd_mul_left d (3^(n+1)*3))).mpr
      (eq ▸ (dvd_mul_left d (2^s)))
  have eq := Nat.dvd_antisymm f h
  rw [← eq] at e
  have t := Nat.mul_right_cancel hd (e.trans (Nat.mul_comm ..))
  have mod3 (j : ℕ) : 3^j % 8 = 1 ∨ 3^j % 8 = 3 := by
    induction j with
    | zero => simp
    | succ j ih => rw [pow_succ]; omega
  have p := mod3 (n+1)
  have dv : 8 ∣ 2^s := pow_dvd_pow 2 hs
  omega

/-- Adjacent ranks are followed forward up to their first wrap. -/
theorem J06 (u v : ℕ) (b : ∀ n, c.x u ≤ c.x n ∧ c.x n ≤ c.x v) :
    2*c.x u + 3 ≤ c.x v := by
  have hu := c.large u
  have hv := c.large v
  have ou := Nat.odd_iff.mp (c.odd u)
  have ov := Nat.odd_iff.mp (c.odd v)
  have mx := (b (v+1)).2
  have mn := (b (u+1)).1
  have bad : c.x v ≠ 2*c.x u+1 := by
    intro eq
    have e := c.step v
    have p := w.pos v
    by_cases h : w.a v = 1
    · rw [h,pow_one] at e
      omega
    · have dv : 4 ∣ 3*c.x v+1 := by
        rw [← e]
        exact dvd_mul_of_dvd_left (pow_dvd_pow 2 (show 2 ≤ w.a v by omega)) _
      omega
  by_contra! h
  have narrow : c.x v < 2*c.x u := by omega
  have form (i : ℕ) : 2*c.x (i+1) = 3*c.x i+1 ∨ 4*c.x (i+1) = 3*c.x i+1 := by
    have e := c.step i
    have p := w.pos i
    have le : w.a i < 3 := by
      by_contra! l
      have t := Nat.mul_le_mul_right (c.x (i+1)) (Nat.pow_le_pow_right (by decide : 0 < 2) l)
      norm_num at t
      have := b i
      have := b (i+1)
      omega
    rcases (show w.a i = 1 ∨ w.a i = 2 by omega) with g|g <;> rw [g] at e <;> norm_num at e <;> omega
  have up : 2*c.x (u+1) = 3*c.x u+1 := by have := form u; omega
  have dn : 4*c.x (v+1) = 3*c.x v+1 := by have := form v; omega
  let d := 2*c.x u-c.x v
  have hd : 0 < d := by unfold d; omega
  have h0 : c.x (v+1) < c.x (u+1) := by omega
  have near (n : ℕ) : c.x n ≤ c.x (v+1) ∨ c.x (u+1) ≤ c.x n := by
    obtain ⟨t,ht⟩ := c.pred n
    have := b t
    have := form t
    omega
  have walk (r : ℕ) (i j : ℕ) (lt : c.x i < c.x j)
      (adj : ∀ n, c.x n ≤ c.x i ∨ c.x j ≤ c.x n)
      (rev : c.x (j+r) ≤ c.x (i+r)) :
      ∃ s n : ℕ, 1 ≤ s ∧ 2^s*d = 3^(n+1)*(c.x j-c.x i) := by
    induction r generalizing i j with
    | zero => simp at rev; omega
    | succ r ih =>
      rw [← Nat.add_assoc,← Nat.add_assoc i,Nat.add_right_comm j,Nat.add_right_comm i] at rev
      have a := form i
      have g := form j
      have bi := b (i+1)
      have bj := b (j+1)
      by_cases l : c.x (i+1) < c.x (j+1)
      · have next (n : ℕ) : c.x n ≤ c.x (i+1) ∨ c.x (j+1) ≤ c.x n := by
          obtain ⟨t,ht⟩ := c.pred n
          have := adj t
          have := form t
          have := b t
          have := b n
          have := b i
          have := b j
          omega
        obtain ⟨s,n,hs,e⟩ := ih _ _ l next rev
        have := b i
        have := b j
        have ratio : ∃ a : ℕ, 2^a*(c.x (j+1)-c.x (i+1)) = 3*(c.x j-c.x i) := by
          by_cases p : 2*c.x (i+1) = 3*c.x i+1
          · exact ⟨1,by norm_num; omega⟩
          · exact ⟨2,by norm_num; omega⟩
        obtain ⟨m,hm⟩ := ratio
        refine ⟨m+s,n+1,by omega,?_⟩
        rw [pow_add,mul_assoc,e,mul_left_comm,hm,pow_succ 3 (n+1),mul_assoc]
      · have wrap (n : ℕ) : c.x (j+1) ≤ c.x n ∧ c.x n ≤ c.x (i+1) := by
          obtain ⟨t,ht⟩ := c.pred n
          have := adj t
          have := form t
          have := b t
          have := b n
          have := b i
          have := b j
          omega
        have := wrap u
        have := wrap v
        refine ⟨1,0,by decide,?_⟩
        unfold d
        norm_num
        omega
  have ret : c.x (u+1+(w.k-1)) ≤ c.x (v+1+(w.k-1)) := by
    have := w.len
    rw [show u+1+(w.k-1) = u+w.k by omega,show v+1+(w.k-1) = v+w.k by omega,c.per,c.per]
    exact (b v).1
  obtain ⟨s,n,hs,e⟩ := walk _ _ _ h0 near ret
  have q : 3*d+1 = 4*(c.x (u+1)-c.x (v+1)) := by unfold d; omega
  apply impossible (s+2) n d (by omega) hd
  rw [pow_add,mul_right_comm,e,q]
  ring
end Cycle
end Collatz
