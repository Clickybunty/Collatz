import CollatzFormal.Phase47
open Finset
namespace Collatz.R48
open R47
open scoped Classical
noncomputable section
variable {w : Word} (C : Cycle w)

theorem modPoint (i : ℕ) : C.x i = C.x (i%w.k) := by
  have aux (j : ℕ) : C.x (i%w.k+w.k*j) = C.x (i%w.k) := by
    induction j with
    | zero => simp
    | succ j ih => rw [Nat.mul_succ,← Nat.add_assoc,C.per,ih]
  simpa only [Nat.mod_add_div] using aux (i/w.k)

theorem indexInj (s i j : ℕ) (hi : i<w.k) (hj : j<w.k)
    (e : C.x (s+i)=C.x (s+j)) : i=j := by
  have p := w.len
  rw [modPoint C (s+i),modPoint C (s+j)] at e
  have h := C.inj _ _ (Nat.mod_lt _ (by omega)) (Nat.mod_lt _ (by omega)) e
  have m := congrArg (fun x => (x+(w.k-s%w.k))%w.k) h
  have l := Nat.mod_lt s (show 0<w.k by omega)
  simp only [Nat.mod_add_mod,add_comm s,add_assoc] at m
  have a : (s+(w.k-s%w.k))%w.k=0 := by
    rw [← Nat.mod_add_mod, Nat.add_sub_of_le l.le, Nat.mod_self]
  rwa [← Nat.add_mod_mod i,← Nat.add_mod_mod j,add_comm (w.k-s%w.k) s,a,add_zero,add_zero,
       Nat.mod_eq_of_lt hi,Nat.mod_eq_of_lt hj] at m

theorem orbit (i d : ℕ) : U^[d] (C.x i)=C.x (i+d) := by
  induction d with
  | zero => rfl
  | succ d ih =>
    rw [Function.iterate_succ_apply',ih,← Nat.add_assoc]
    exact (uniqueStep (C.odd _) (C.step _)).2.symm

theorem localHall {s b d : ℕ} (size : b≤w.k) (I : Finset ℕ) (A : ℕ → Finset ℕ)
    (sub : I ⊆ range b) (virt : ∀ i ∈ I, virtualVisit C (s+i))
    (cover : ∀ i ∈ I, realVisit C (s+i) → C.x (s+i) ∈ A i) :
    I.card - (I.biUnion fun i => (A i).image (U^[d])).card ≤ count (missed C) s b := by
  let P := fun i => realVisit C (s+i)
  have f : (I.filter P).card ≤ (I.biUnion fun i => (A i).image (U^[d])).card := by
    let g := fun i => C.x (s+d+i)
    have inj : Set.InjOn g ↑(I.filter P) := by
      intro i hi j hj e
      exact indexInj C _ _ _ ((mem_range.mp (sub (mem_filter.mp hi).1)).trans_le size)
        ((mem_range.mp (sub (mem_filter.mp hj).1)).trans_le size) e
    rw [← card_image_of_injOn inj]
    apply card_le_card
    intro x h
    obtain ⟨i,hi,rfl⟩ := mem_image.mp h
    obtain ⟨hI,hP⟩ := mem_filter.mp hi
    exact mem_biUnion.mpr ⟨i,hI,mem_image.mpr ⟨_,cover i hI hP,by
      rw [orbit]; unfold g; rw [Nat.add_right_comm]⟩⟩
  have m : (I.filter fun i => ¬P i).card ≤ count (missed C) s b := by
    have e : count (missed C) s b = ((range b).filter fun i => missed C (s+i)).card := by
      simp [count]
    rw [e]
    apply card_le_card
    intro i hi
    obtain ⟨h,n⟩ := mem_filter.mp hi
    exact mem_filter.mpr ⟨sub h,virt i h,n⟩
  have := card_filter_add_card_filter_not (s:=I) P
  omega

theorem deficit {b : ℕ} (size : b≤w.k) (D : ℕ → ℕ)
    (cert : ∀ s < w.k, ∃ (I : Finset ℕ) (A : ℕ → Finset ℕ) (d : ℕ),
      I ⊆ range b ∧ (∀ i ∈ I, virtualVisit C (s+i)) ∧
      (∀ i ∈ I, realVisit C (s+i) → C.x (s+i) ∈ A i) ∧
      D s ≤ I.card - (I.biUnion fun i => (A i).image (U^[d])).card) :
    ∑ s ∈ range w.k, D s ≤ b*count (missed C) 0 w.k := by
  have p (i : ℕ) : missed C (i+w.k) ↔ missed C i := by
    unfold missed virtualVisit realVisit
    rw [C.per]
  rw [← cyclicSum p]
  apply sum_le_sum
  intro s h
  obtain ⟨I,A,d,t,v,c,e⟩ := cert s (mem_range.mp h)
  exact e.trans (localHall C size I A t v c)

theorem price (J : Finset ℕ) (cost : ℕ → ℤ) (low : ℕ → ℤ) (fee : ℕ → ℕ → ℤ)
    (cap : ℕ → ℤ) (Z : ℕ → Finset ℕ)
    (pos : ∀ d ∈ J, ∀ z ∈ Z d, 0 ≤ fee d z)
    (support : ∀ d ∈ J, ∀ i<w.k, U^[d] (C.x i) ∈ Z d)
    (bound : ∀ d ∈ J, ∑ z ∈ Z d, fee d z ≤ cap d)
    (row : ∀ i<w.k, low i ≤ cost (C.x i) + ∑ d ∈ J, fee d (U^[d] (C.x i))) :
    ∑ i ∈ range w.k, low i ≤ (∑ i ∈ range w.k, cost (C.x i)) + ∑ d ∈ J, cap d := by
  have e := sum_le_sum (s:=range w.k) (fun i h => row i (mem_range.mp h))
  rw [sum_add_distrib,sum_comm (s:=range w.k) (t:=J)] at e
  refine e.trans (add_le_add le_rfl (sum_le_sum ?_))
  intro d hd
  let g := fun i => U^[d] (C.x i)
  have inj : Set.InjOn g ↑(range w.k) := by
    intro i hi j hj h
    unfold g at h
    rw [orbit,orbit,add_comm i,add_comm j] at h
    exact indexInj C d i j (mem_range.mp hi) (mem_range.mp hj) h
  have sub : (range w.k).image g ⊆ Z d := by
    intro z hz
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hz
    exact support d hd i (mem_range.mp hi)
  have h := sum_le_sum_of_subset_of_nonneg sub (fun i hi _ => pos d hd i hi)
  rw [sum_image inj] at h
  exact h.trans (bound d hd)
end
end Collatz.R48
