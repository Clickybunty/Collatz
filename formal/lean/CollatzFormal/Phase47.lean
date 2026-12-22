import CollatzFormal.Split47
open Finset
namespace Collatz.R47
open R46
open scoped Classical
noncomputable section
set_option maxHeartbeats 8000000
set_option maxRecDepth 8000

def tight {n : ℕ} (f : Strip n) :=
  ∀ i, 4000000*2^f.a i*f.y (i+1)≤12000001*f.y i

theorem up665 {n : ℕ} {f : Strip n} (hi : tight f) (i d : ℕ) :
    (10000^d*2^(665*total f.a i d))*f.y (i+d)^665 ≤
    (10001^d*2^(1054*d))*f.y i^665 := by
  induction d with
  | zero => simp [total]
  | succ d ih =>
    let j := i+d
    have step : 10000*2^(665*f.a j)*f.y (j+1)^665 ≤
        10001*2^1054*f.y j^665 := by
      have l := Nat.pow_le_pow_left (hi j) 665
      rw [mul_pow,mul_pow,mul_pow,← pow_mul,Nat.mul_comm (f.a j)] at l
      have m := Nat.mul_le_mul_right (f.y j^665)
        (by decide +kernel : 10000*12000001^665 ≤ 4000000^665*(10001*2^1054))
      apply Nat.le_of_mul_le_mul_left _ (by positivity : 0<4000000^665)
      rw [mul_assoc 10000] at m
      have h := (Nat.mul_le_mul_left 10000 l).trans m
      simpa only [mul_assoc,mul_comm,mul_left_comm] using h
    rw [total,Nat.mul_add,pow_add 2,← Nat.add_assoc,Nat.mul_succ 1054,pow_add 2,pow_succ 10000,pow_succ 10001]
    unfold j at step
    have h := Nat.mul_le_mul_left (10000^d*2^(665*total f.a i d)) step
    have e := Nat.mul_le_mul_left (10001*2^1054) ih
    simp only [mul_assoc,mul_comm,mul_left_comm] at h e ⊢
    exact h.trans e

theorem widthPower {a b r : ℕ}
    (cap : a^665*10001^665 < b^665*2^r*10000^665)
    {d : ℕ} (hd : d≤665) :
    a^665*10001^d < b^665*2^r*10000^d := by
  apply Nat.lt_of_mul_lt_mul_right (a:=10001^(665-d))
  have p := Nat.pow_le_pow_left (by decide : 10000≤10001) (665-d)
  have e : d+(665-d)=665 := by omega
  rw [mul_assoc,← pow_add,e]
  exact cap.trans_le (by
    conv_lhs => rhs; rw [← e,pow_add]
    rw [← mul_assoc]
    exact Nat.mul_le_mul_left _ p)

theorem width {n a b r i d : ℕ} {f : Strip n} (pn : 0<n)
    (hi : tight f) (hd : d≤665) (ab : 0<b)
    (cap : a^665*10001^665 < b^665*2^r*10000^665)
    (xy : b*f.y i≤a*f.y (i+d)) (yx : b*f.y (i+d)≤a*f.y i) :
    1054*d < 665*total f.a i d+r ∧ 665*total f.a i d < 1054*d+r := by
  have cmp := widthPower cap hd
  have px := pn.trans_le (f.lo i)
  have py := pn.trans_le (f.lo (i+d))
  have h := up665 hi i d
  have l := Nat.pow_le_pow_left (f.leg i d).low 665
  rw [mul_pow,mul_pow,← pow_mul,← pow_mul,mul_comm d 665,mul_comm (total f.a i d) 665,
    pow_mul 3] at l
  have lower := (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left
    (by decide +kernel : 2^1054 ≤ 3^665) d)).trans l
  rw [← pow_mul] at lower
  have e := Nat.pow_le_pow_left xy 665
  have g := Nat.pow_le_pow_left yx 665
  rw [mul_pow,mul_pow] at e g
  constructor
  · have c : a^665 < b^665*2^r := by
      apply Nat.lt_of_mul_lt_mul_right
      exact (Nat.mul_le_mul_left (a^665) (Nat.pow_le_pow_left (by decide : 10000≤10001) d)).trans_lt cmp
    by_contra! p
    have z := Nat.pow_le_pow_right (by decide : 0<2) p
    rw [pow_add] at z
    have r1 := (Nat.mul_le_mul_right (f.y i^665) z).trans lower
    have r2 := Nat.mul_le_mul_left (2^(665*total f.a i d)) g
    have r3 := Nat.mul_lt_mul_of_pos_left c (by positivity : 0<2^(665*total f.a i d)*f.y i^665)
    nlinarith only [Nat.mul_le_mul_left (b^665) r1,r2,r3]
  · by_contra! p
    have z := Nat.pow_le_pow_right (by decide : 0<2) p
    rw [pow_add] at z
    have r1 := (Nat.mul_le_mul_right (f.y (i+d)^665) (Nat.mul_le_mul_left (10000^d) z)).trans h
    have r2 := Nat.mul_le_mul_left (10001^d*2^(1054*d)) e
    have r3 := Nat.mul_lt_mul_of_pos_left cmp (by positivity : 0<2^(1054*d)*f.y (i+d)^665)
    nlinarith only [Nat.mul_le_mul_left (b^665) r1,r2,r3]


def phase (a : ℕ → ℕ) (i t : ℕ) : ℤ := 1054*(t:ℤ)-665*(total a i t:ℤ)

theorem sparse {n a b r : ℕ} {f : Strip n} (pn : 0<n)
    (hi : tight f) (ab : 0<b)
    (cap : a^665*10001^665 < b^665*2^r*10000^665)
    (i : ℕ) (P : Finset ℕ) (sub : P ⊆ range 665)
    (ratio : ∀ s ∈ P, ∀ t ∈ P, b*f.y (i+s) ≤ a*f.y (i+t)) :
    P.card ≤ r := by
  let z := phase f.a i
  have cmp (s) (hs : s ∈ P) (t) (ht : t ∈ P) (h : s≤t) :
      z s < z t + r ∧ z t < z s + r := by
    have e : i+s+(t-s)=i+t := by omega
    have d := width (i:=i+s) (d:=t-s) pn hi (by have := mem_range.mp (sub ht);omega)
      ab cap (by rw [e];exact ratio s hs t ht) (by rw [e];exact ratio t ht s hs)
    have l := spliceLocal f.a i s (t-s)
    rw [Nat.add_sub_of_le h] at l
    unfold z phase
    omega
  have uniq : Set.InjOn z P := by
    intro x hx y hy eq
    have p := mem_range.mp (sub hx)
    have q := mem_range.mp (sub hy)
    unfold z phase at eq
    have h : (x:ℤ)-y=665*(485*((x:ℤ)-y)-306*((total f.a i x:ℤ)-total f.a i y)) := by
      linarith
    omega
  by_cases ne : P.Nonempty
  · obtain ⟨j,hj,minj⟩ := exists_min_image P z ne
    let v := fun s => (z s-z j).toNat
    have h : P.image v ⊆ range r := by
      intro value hv
      obtain ⟨s,hs,rfl⟩ := mem_image.mp hv
      apply mem_range.mpr
      change (z s-z j).toNat < r
      have := minj s hs
      rcases le_total j s with l|l
      · have := (cmp j hj s hs l).2; omega
      · have := (cmp s hs j hj l).1; omega
    have l := card_le_card h
    have vu : Set.InjOn v P := by
      intro x hx y hy eq
      have := minj x hx
      have := minj y hy
      unfold v at eq
      apply uniq hx hy
      omega
    rw [card_image_of_injOn vu,card_range] at l
    omega
  · simp [not_nonempty_iff_eq_empty.mp ne]

theorem block {n : ℕ} {f : Strip n} (pn : 0<n) (hi : tight f) (i : ℕ) :
    46 ≤ count (hit f) i 665 ∧ count (hit f) i 665 ≤ 47 := by
  let P (t : ℕ) := hit f (i+t)
  have l := sparse (a:=21) (b:=20) (r:=47) pn hi (by decide)
    (by decide +kernel) i ((range 665).filter P) (filter_subset _ _) (by
      intro s hs t _
      have h : 20*f.y (i+s) ≤ 21*n := (mem_filter.mp hs).2
      exact h.trans (Nat.mul_le_mul_left _ (f.lo _)))
  have g := sparse (a:=40) (b:=21) (r:=619) pn hi (by decide)
    (by decide +kernel) i ((range 665).filter (fun t => ¬P t)) (filter_subset _ _) (by
      intro s _ t ht
      have h : ¬20*f.y (i+t) ≤ 21*n := (mem_filter.mp ht).2
      have := f.hi (i+s)
      omega)
  have := card_filter_add_card_filter_not (s:=range 665) P
  rw [card_range] at this
  have e : count (hit f) i 665 = ((range 665).filter P).card := by simp [count,P]
  omega


theorem shifted {P : ℕ → Prop} {k : ℕ} (p : ∀ i,P (i+k)↔P i) (i : ℕ) :
    count P i k=count P 0 k := by
  induction i with
  | zero => rfl
  | succ i ih =>
    have h := join P i k 1
    have g := join P i 1 k
    rw [add_comm 1 k, h] at g
    simp only [count,range_one,sum_singleton,Nat.add_zero,p] at g
    unfold count at ih ⊢
    omega

theorem cyclicSum {P : ℕ → Prop} {k : ℕ} (p : ∀ i,P (i+k)↔P i) (d : ℕ) :
    ∑ i ∈ range k, count P i d=d*count P 0 k := by
  unfold count
  rw [sum_comm]
  have z (t : ℕ) : (∑ i ∈ range k, if P (i+t) then 1 else 0)=count P 0 k := by
    simp_rw [Nat.add_comm _ t]
    exact shifted p t
  simp_rw [z]
  simp [count]

theorem phaseBound {w : Word} (C : Cycle w) (mn : ∀ i,C.x 0≤C.x i)
    (big : 4000000≤C.x 0) :
    46*w.k≤665*count (virtualVisit C) 0 w.k ∧
    665*count (virtualVisit C) 0 w.k≤47*w.k := by
  obtain ⟨M,f,_,sc,eq,hi⟩ := normalize C (by omega : 20000≤C.x 0) mn
  have id := virtual_eq C sc
  have h : tight f := by
    intro i
    have p := f.mul i
    have q := hi i
    have := Nat.mul_le_mul_left (C.x 0-4000000) p
    have l : C.x 0=4000000+(C.x 0-4000000) := by omega
    conv at q => lhs; lhs; lhs; rw [l]
    conv at q => rhs; lhs; lhs; rhs; rw [l]
    nlinarith only [q,this]
  have pn : 0<C.x 0 := by omega
  have b := block (by positivity : 0<2^M*C.x 0) h
  have cyc : ∀ i,virtualVisit C (i+w.k) ↔ virtualVisit C i := by
    intro i;unfold virtualVisit;rw [C.per]
  have z := cyclicSum cyc 665
  rw [id] at z ⊢
  have l := sum_le_sum (s:=range w.k) (fun i _ => (b i).1)
  have u := sum_le_sum (s:=range w.k) (fun i _ => (b i).2)
  rw [sum_const,card_range,smul_eq_mul] at l u
  omega

end
end Collatz.R47
