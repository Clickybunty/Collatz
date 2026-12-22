import CollatzFormal.Height47
open Finset
namespace Collatz.R47
open R46
set_option maxHeartbeats 6000000

def tag (a : ℕ → ℕ) (b i : ℕ) : ℤ :=
  (score a b i : ℤ) - (b+1:ℤ)*total a i b

theorem turn {w : Word} {C : Cycle w} {N b i j : ℕ}
    (u : good C N b i) (v : good C N b j) (xy : C.x i<C.x j) :
    (tag w.a b i ≤ tag w.a b j ∧ tag w.a b j ≤ tag w.a b i + b ∧
      C.x (i+b)<C.x (j+b) ∧ (tag w.a b i=tag w.a b j →
      C.x (i+b)+2*3^b≤C.x (j+b))) ∨
    (tag w.a b j < tag w.a b i ∧ tag w.a b i ≤ tag w.a b j + b ∧ C.x (j+b)<C.x (i+b)) := by
  have lift (s : ℕ) (hs : s≤b) :
      2^(total w.a i s)*C.x (i+s) < 2^(total w.a j s)*C.x (j+s) ∧
      2^(total w.a j s)*C.x (j+s) < 2*(2^(total w.a i s)*C.x (i+s)) := by
    induction s with
    | zero =>
      have := u 0 (by omega)
      have := v 0 (by omega)
      simp only [Nat.add_zero,total,pow_zero,one_mul] at *
      omega
    | succ s ih =>
      obtain ⟨l,r⟩ := order u v xy s (by omega)
      have L := Nat.pow_le_pow_right (by decide : 0<2) l
      have H := Nat.pow_le_pow_right (by decide : 0<2) r
      rw [pow_succ] at H
      obtain ⟨p,q⟩ := ih (by omega)
      rw [total,total,pow_add,pow_add,← Nat.add_assoc,← Nat.add_assoc j,
        mul_assoc (2^(total w.a j s)),mul_assoc (2^(total w.a i s)),C.step,C.step]
      constructor <;> nlinarith only [p,q,L,H]
  obtain ⟨h,g,eq⟩ := spread u v xy
  obtain ⟨l,r⟩ := order u v xy b le_rfl
  obtain ⟨a,c⟩ := lift b le_rfl
  by_cases e : total w.a i b=total w.a j b
  · rw [e] at a
    left
    unfold tag
    rw [e]
    refine ⟨by omega,by omega,Nat.lt_of_mul_lt_mul_left a,?_⟩
    intro same
    exact separate C xy (eq (by omega))
  · have z : total w.a j b=total w.a i b+1 := by omega
    have lt : score w.a b i<score w.a b j := by
      by_contra! h'
      have wds := eq (by omega)
      have t (s) (hs : s≤b) : total w.a i s=total w.a j s := by
        induction s with
        | zero => rfl
        | succ s ih => rw [total,total,ih (by omega),wds _ hs]
      exact e (t _ le_rfl)
    rw [z,pow_succ',mul_assoc] at c
    right
    unfold tag
    rw [z,Nat.cast_add,Nat.cast_one,mul_add,mul_one]
    exact ⟨by omega,by omega,Nat.lt_of_mul_lt_mul_left (Nat.lt_of_mul_lt_mul_left c)⟩

theorem rankPack {w : Word} (C : Cycle w) {N b : ℕ} (P : Finset ℕ)
    (sub : P ⊆ range w.k) (ok : ∀ i∈P, good C N b i) :
    P.card≤b+1+(N-1)/(2*3^b) := by
  let D := 2*3^b
  let bin := fun i => (C.x (i+b)-N)/D
  let z := fun i => tag w.a b i + (bin i : ℤ)
  have pd : 0<D := by unfold D;positivity
  have cmp (i) (hi : i∈P) (j) (hj : j∈P) (xy : C.x i<C.x j) :
      z i≠z j ∧ z i≤z j+b+((N-1)/D:ℕ) ∧ z j≤z i+b+((N-1)/D:ℕ) := by
    have l := ok i hi b le_rfl
    have r := ok j hj b le_rfl
    have h : bin i ≤ (N-1)/D := Nat.div_le_div_right (by omega)
    have g : bin j ≤ (N-1)/D := Nat.div_le_div_right (by omega)
    unfold z
    rcases turn (ok i hi) (ok j hj) xy with ⟨p,q,e,t⟩|⟨p,q,e⟩
    · have a : bin i≤bin j := Nat.div_le_div_right (by omega)
      have ne : tag w.a b i=tag w.a b j → bin i<bin j := by
        intro same
        have gap : C.x (i+b)+D≤C.x (j+b) := t same
        have d : (C.x (i+b)-N+D)/D≤(C.x (j+b)-N)/D := Nat.div_le_div_right (show C.x (i+b)-N+D≤C.x (j+b)-N by omega)
        rw [Nat.add_div_right _ pd] at d
        exact d
      omega
    · have a : bin j≤bin i := Nat.div_le_div_right (by omega)
      omega
  by_cases ne : P.Nonempty
  · obtain ⟨i,hi,least⟩ := exists_min_image P z ne
    let val := fun s => (z s-z i).toNat
    have uniq : Set.InjOn val P := by
      intro x hx y hy e
      have := least x hx
      have := least y hy
      unfold val at e
      rcases lt_trichotomy (C.x x) (C.x y) with l|l|l
      · exact False.elim ((cmp x hx y hy l).1 (by omega))
      · exact C.inj x y (mem_range.mp (sub hx)) (mem_range.mp (sub hy)) l
      · exact False.elim ((cmp y hy x hx l).1 (by omega))
    have cover : P.image val ⊆ range (b+1+(N-1)/D) := by
      intro x hx
      obtain ⟨j,hj,rfl⟩ := mem_image.mp hx
      apply mem_range.mpr
      have pos : (0:ℤ) ≤ (((N-1)/D:ℕ):ℤ) := by positivity
      unfold val
      rcases lt_trichotomy (C.x i) (C.x j) with l|l|l
      · have := (cmp i hi j hj l).2.2;omega
      · have e := C.inj i j (mem_range.mp (sub hi)) (mem_range.mp (sub hj)) l
        subst j;omega
      · have := (cmp j hj i hi l).2.1;omega
    have v := card_le_card cover
    rw [card_range,card_image_of_injOn uniq] at v
    exact v
  · simp [not_nonempty_iff_eq_empty.mp ne]

theorem rankedHeight {w : Word} (C : Cycle w) {N b : ℕ} 
    (mn : ∀ i,N≤C.x i)  :
    w.k ≤ (b+1)*((highs C N).card+1) + (N-1)/(2*3^b) := by
  classical
  let P := (range w.k).filter (good C N b)
  let Q := ((range (b+1)) ×ˢ highs C N).image (fun t => (t.2+(w.k-t.1%w.k))%w.k)
  have bound := rankPack C P (filter_subset _ _)
    (fun _ h => (mem_filter.mp h).2)
  have cover : range w.k ⊆ P ∪ Q := by
    intro i hi
    by_cases h : good C N b i
    · exact mem_union_left _ (mem_filter.mpr ⟨hi,h⟩)
    unfold good at h
    push Not at h
    obtain ⟨s,hs,hh⟩ := h
    have pk : 0<w.k := by have := w.len;omega
    have mem : (i+s)%w.k ∈ highs C N := by
      refine mem_filter.mpr ⟨mem_range.mpr (Nat.mod_lt _ pk),?_⟩
      rw [periodic C.per]
      exact hh (mn _)
    refine mem_union_right _ (mem_image.mpr ⟨(s,(i+s)%w.k),
      mem_product.mpr ⟨mem_range.mpr (by omega),mem⟩,?_⟩)
    dsimp
    rw [← Nat.add_mod_mod i s w.k,Nat.mod_add_mod,Nat.add_assoc,
      Nat.add_sub_of_le (Nat.mod_lt _ pk).le,Nat.add_mod_right,Nat.mod_eq_of_lt (mem_range.mp hi)]
  have t := (card_le_card cover).trans (card_union_le P Q)
  have q : Q.card≤(b+1)*(highs C N).card := by
    unfold Q
    exact card_image_le.trans (by rw [card_product,card_range])
  rw [card_range] at t
  rw [Nat.mul_add,mul_one]
  omega

end Collatz.R47
