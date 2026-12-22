import CollatzFormal.Band46
open Finset
namespace Collatz.R47
open R46
set_option maxHeartbeats 6000000

def good {w : Word} (C : Cycle w) (N b i : ℕ) :=
  ∀ s≤b, N ≤ C.x (i+s) ∧ C.x (i+s)<2*N

theorem order {w : Word} {C : Cycle w} {N b i j : ℕ}
    (u : good C N b i) (v : good C N b j) (xy : C.x i<C.x j) (s : ℕ) (hs : s≤b) :
    total w.a i s ≤ total w.a j s ∧ total w.a j s ≤ total w.a i s + 1 := by
  have aux (t : ℕ) (ht : t≤b) :
      2^(total w.a i t)*C.x (i+t) < 2^(total w.a j t)*C.x (j+t) ∧
      2^(total w.a j t)*C.x (j+t) < 2*(2^(total w.a i t)*C.x (i+t)) →
      total w.a i t ≤ total w.a j t ∧ total w.a j t ≤ total w.a i t + 1 := by
    rintro ⟨a,c⟩
    obtain ⟨xi,yi⟩ := u t ht
    obtain ⟨xj,yj⟩ := v t ht
    constructor
    · by_contra! h
      have l := Nat.pow_le_pow_right (by decide : 0<2)
        (show total w.a j t+1≤total w.a i t by omega)
      rw [pow_succ] at l
      nlinarith only [a,Nat.mul_le_mul_right (C.x (i+t)) l,
        Nat.mul_le_mul_left (2^(total w.a j t)) (show C.x (j+t)≤2*C.x (i+t) by omega)]
    · by_contra! h
      have l := Nat.pow_le_pow_right (by decide : 0<2)
        (show total w.a i t+2≤total w.a j t by omega)
      rw [pow_add] at l
      nlinarith only [c,Nat.mul_le_mul_right (C.x (j+t)) l,
        Nat.mul_le_mul_left (2^(total w.a i t)) (show C.x (i+t)≤2*C.x (j+t) by omega)]
  apply aux s hs
  induction s with
  | zero =>
    have := u 0 (by omega)
    have := v 0 (by omega)
    simp only [Nat.add_zero,total,pow_zero,one_mul] at *
    omega
  | succ s ih =>
    obtain ⟨l,r⟩ := aux s (by omega) (ih (by omega))
    have L := Nat.pow_le_pow_right (by decide : 0<2) l
    have H := Nat.pow_le_pow_right (by decide : 0<2) r
    rw [pow_succ] at H
    obtain ⟨p,q⟩ := ih (by omega)
    rw [total,total,pow_add,pow_add,← Nat.add_assoc,← Nat.add_assoc j,
      mul_assoc (2^(total w.a j s)),mul_assoc (2^(total w.a i s)),C.step,C.step]
    constructor <;> nlinarith only [p,q,L,H]

def score (a : ℕ → ℕ) (b i : ℕ) := ∑ s ∈ range b, total a i (s+1)

theorem spread {w : Word} {C : Cycle w} {N b i j : ℕ}
    (u : good C N b i) (v : good C N b j) (xy : C.x i<C.x j) :
    score w.a b i ≤ score w.a b j ∧ score w.a b j ≤ score w.a b i+b ∧
    (score w.a b i=score w.a b j → ∀ s<b, w.a (i+s)=w.a (j+s)) := by
  have cmp (s) (h : s ∈ range b) := order u v xy (s+1) (mem_range.mp h)
  refine ⟨sum_le_sum (fun s h => (cmp s h).1),?_,?_⟩
  · simpa [score,sum_add_distrib] using sum_le_sum (fun s h => (cmp s h).2)
  · intro e s hs
    have eq (t : ℕ) (ht : t≤b) : total w.a i t=total w.a j t := by
      cases t with
      | zero => rfl
      | succ t =>
        by_contra ne
        have g : score w.a b i < score w.a b j := sum_lt_sum
          (fun r h => (cmp r h).1)
          ⟨t,mem_range.mpr ht,lt_of_le_of_ne (order u v xy _ ht).1 ne⟩
        omega
    have := eq (s+1) hs
    rw [total,total,eq s hs.le] at this
    omega

theorem separate {w : Word} (C : Cycle w) {b i j : ℕ} (xy : C.x i<C.x j)
    (same : ∀ s<b, w.a (i+s)=w.a (j+s)) :
    C.x (i+b)+2*3^b ≤ C.x (j+b) := by
  have aux (s : ℕ) (hs : s≤b) : ∃ t, C.x (j+s)=C.x (i+s)+3^s*t ∧ 0<t := by
    induction s with
    | zero => exact ⟨C.x j-C.x i,by simp; omega,by omega⟩
    | succ s ih =>
      obtain ⟨t,e,p⟩ := ih (by omega)
      have a := C.step (i+s)
      have c := C.step (j+s)
      rw [← same s hs,e] at c
      have z : 2^w.a (i+s) * (C.x (j+s+1)-C.x (i+s+1))=3^(s+1)*t := by
        rw [Nat.mul_sub,c,a,pow_succ]
        apply Nat.sub_eq_of_eq_add
        ring
      have cop := ((show Nat.Coprime 3 2 by decide).pow_left (s+1)).pow_right (w.a (i+s))
      have dv := cop.dvd_of_dvd_mul_left (show 3^(s+1) ∣ 2^w.a (i+s) *
        (C.x (j+s+1)-C.x (i+s+1)) from ⟨t,z⟩)
      obtain ⟨d,hd⟩ := dv
      have pp : 0<3^(s+1)*t := by positivity
      have pl := Nat.pos_of_mul_pos_left (z.symm ▸ pp : 0<2^w.a (i+s) * (C.x (j+s+1)-C.x (i+s+1)))
      have pd := Nat.pos_of_mul_pos_left (hd ▸ pl : 0<3^(s+1)*d)
      exact ⟨d,by rw [← Nat.add_assoc,← Nat.add_assoc];omega,pd⟩
  obtain ⟨t,h,p⟩ := aux b le_rfl
  have hi := Nat.odd_iff.mp (C.odd (i+b))
  have hj := Nat.odd_iff.mp (C.odd (j+b))
  have l : 2 ≤ t := by
    by_contra! H
    rw [show t=1 by omega,mul_one] at h
    have := Nat.odd_iff.mp (show Odd (3^b) from (by decide : Odd (3:ℕ)).pow)
    omega
  nlinarith only [h,Nat.mul_le_mul_left (3^b) l]

theorem fiveCuts {N X Y : ℕ} (lo : N≤X) (hi : Y<2*N)
    (h : ∀ t : ℕ, t≤5 → ∃ s : ℕ, 3^t*N≤2^s*X ∧ 2^s*20000^t*Y≤60001^t*(2*N)) :
    128*(Y-X) ≤ 31*N := by
  have t1 : 3*N ≤ 2*X ∨ 2000*Y < 3002*N := by
    obtain ⟨s,a,b'⟩ := h 1 (by decide)
    by_cases v : s ≤ 1
    · have l := Nat.pow_le_pow_right (by decide : 0<2) v
      exact Or.inl (a.trans (Nat.mul_le_mul_right X l))
    · have l := Nat.pow_le_pow_right (by decide : 0<2) (show 2 ≤ s by omega)
      have := (Nat.mul_le_mul_right (20000^1*Y) l)
      norm_num [mul_assoc] at this b'
      omega
  have t2 : 9*N ≤ 8*X ∨ 8000*Y < 9008*N := by
    obtain ⟨s,a,b'⟩ := h 2 (by decide)
    by_cases v : s ≤ 3
    · have l := Nat.pow_le_pow_right (by decide : 0<2) v
      exact Or.inl (a.trans (Nat.mul_le_mul_right X l))
    · have l := Nat.pow_le_pow_right (by decide : 0<2) (show 4 ≤ s by omega)
      have := (Nat.mul_le_mul_right (20000^2*Y) l)
      norm_num [mul_assoc] at this b'
      omega
  have t3 : 27*N ≤ 16*X ∨ 16000*Y < 27016*N := by
    obtain ⟨s,a,b'⟩ := h 3 (by decide)
    by_cases v : s ≤ 4
    · have l := Nat.pow_le_pow_right (by decide : 0<2) v
      exact Or.inl (a.trans (Nat.mul_le_mul_right X l))
    · have l := Nat.pow_le_pow_right (by decide : 0<2) (show 5 ≤ s by omega)
      have := (Nat.mul_le_mul_right (20000^3*Y) l)
      norm_num [mul_assoc] at this b'
      omega
  have t4 : 81*N ≤ 64*X ∨ 64000*Y < 81064*N := by
    obtain ⟨s,a,b'⟩ := h 4 (by decide)
    by_cases v : s ≤ 6
    · have l := Nat.pow_le_pow_right (by decide : 0<2) v
      exact Or.inl (a.trans (Nat.mul_le_mul_right X l))
    · have l := Nat.pow_le_pow_right (by decide : 0<2) (show 7 ≤ s by omega)
      have := (Nat.mul_le_mul_right (20000^4*Y) l)
      norm_num [mul_assoc] at this b'
      omega
  have t5 : 243*N ≤ 128*X ∨ 128000*Y < 243128*N := by
    obtain ⟨s,a,b'⟩ := h 5 (by decide)
    by_cases v : s ≤ 7
    · have l := Nat.pow_le_pow_right (by decide : 0<2) v
      exact Or.inl (a.trans (Nat.mul_le_mul_right X l))
    · have l := Nat.pow_le_pow_right (by decide : 0<2) (show 8 ≤ s by omega)
      have := (Nat.mul_le_mul_right (20000^5*Y) l)
      norm_num [mul_assoc] at this b'
      omega
  omega

def Enough (N b : ℕ) := N≤2*3^b ∨ (5≤b ∧ 31*N<256*3^b)

theorem distinguish {w : Word} {C : Cycle w} {N b i j : ℕ}
    (mn : ∀ i,20000≤C.x i) (en : Enough N b)
    (u : good C N b i) (v : good C N b j) (xy : C.x i<C.x j)
    (same : ∀ s<b, w.a (i+s)=w.a (j+s)) : False := by
  have g := separate C xy same
  have l := (u b le_rfl).1
  have h := (v b le_rfl).2
  rcases en with e|⟨lb,cap⟩
  · omega
  have z := fiveCuts l h (by
    intro t ht
    let r := b-t
    have rb : r+t=b := by unfold r; omega
    have eq (s : ℕ) (hs : s≤t) : total w.a (i+r) s = total w.a (j+r) s := by
      induction s with
      | zero => rfl
      | succ s ih =>
        rw [total,total,ih (by omega),Nat.add_assoc,Nat.add_assoc j,same _ (by omega)]
    have a := (path C mn (i+r) t).low
    have c := (path C mn (j+r) t).high
    rw [Nat.add_assoc,rb] at a
    rw [Nat.add_assoc,rb,← eq t le_rfl] at c
    exact ⟨_,(Nat.mul_le_mul_left _ (u r (by omega)).1).trans a,
      c.trans (Nat.mul_le_mul_left _ (v r (by omega)).2.le)⟩)
  omega

theorem packed {w : Word} (C : Cycle w) {N b : ℕ}
    (mn : ∀ i,20000≤C.x i) (en : Enough N b) (P : Finset ℕ)
    (sub : P ⊆ range w.k) (ok : ∀ i∈P, good C N b i) :
    P.card≤b+1 := by
  have lt {i j} (hi : i∈P) (hj : j∈P) (xy : C.x i<C.x j) :
      score w.a b i<score w.a b j := by
    obtain ⟨h,_,eq⟩ := spread (ok i hi) (ok j hj) xy
    exact lt_of_le_of_ne h (fun e => distinguish mn en (ok i hi) (ok j hj) xy (eq e))
  have unique : Set.InjOn (score w.a b) P := by
    intro i hi j hj e
    apply C.inj i j (mem_range.mp (sub hi)) (mem_range.mp (sub hj))
    rcases lt_trichotomy (C.x i) (C.x j) with l|l|l
    · exact False.elim ((lt hi hj l).ne e)
    · exact l
    · exact False.elim ((lt hj hi l).ne e.symm)
  by_cases ne : P.Nonempty
  · obtain ⟨i,hi,least⟩ := exists_min_image P C.x ne
    have s : P.image (score w.a b) ⊆ Icc (score w.a b i) (score w.a b i+b) := by
      intro z hz
      obtain ⟨j,hj,rfl⟩ := mem_image.mp hz
      rcases (least j hj).eq_or_lt with l|l
      · have := C.inj i j (mem_range.mp (sub hi)) (mem_range.mp (sub hj)) l
        subst j; simp
      obtain ⟨a,c,_⟩ := spread (ok i hi) (ok j hj) l
      exact mem_Icc.mpr ⟨a,c⟩
    have t := card_le_card s
    rw [card_image_of_injOn unique,Nat.card_Icc] at t
    omega
  · simp [not_nonempty_iff_eq_empty.mp ne]

theorem periodic {f : ℕ → ℕ} {k : ℕ} (p : ∀ i, f (i+k)=f i) (i : ℕ) :
    f (i%k)=f i := by
  have h (n : ℕ) : f (i%k+k*n)=f (i%k) := by
    induction n with
    | zero => simp
    | succ n ih => rw [Nat.mul_succ,← Nat.add_assoc,p,ih]
  simpa only [Nat.mod_add_div] using (h (i/k)).symm

def highs {w : Word} (C : Cycle w) (N : ℕ) :=
  (range w.k).filter (fun i => 2*N≤C.x i)

theorem heightBound {w : Word} (C : Cycle w) {N b : ℕ} (big : 20000≤N)
    (mn : ∀ i,N≤C.x i) (en : Enough N b) :
    w.k ≤ (b+1)*((highs C N).card+1) := by
  classical
  let P := (range w.k).filter (good C N b)
  let Q := ((range (b+1)) ×ˢ highs C N).image (fun t => (t.2+(w.k-t.1%w.k))%w.k)
  have bound := packed C (fun i => big.trans (mn i)) en P (filter_subset _ _)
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
