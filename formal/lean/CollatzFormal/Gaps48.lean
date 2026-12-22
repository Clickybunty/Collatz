import CollatzFormal.Load48
open Finset
namespace Collatz.R48
open R47 R46
open scoped Classical
noncomputable section
set_option maxHeartbeats 6000000
variable {w : Word} (C : Cycle w)

theorem gapCharge {i d : ℕ} (p : 2≤d) (cap : d≤29)
    (u : virtualVisit C i) :
    count (high C (C.x 0)) i d ≤
    27*count (rise C (C.x 0)) i d + 29*count (missed C) i d ∧
    count (high C (C.x 0)) i d ≤
    15*count (rise C (C.x 0)) i d + 17*count (missed C) i d + (d-17) := by
  let N := C.x 0
  have bound (j t : ℕ) : count (high C N) j t ≤ t := by
    have e : count (high C N) j t=((range t).filter fun s => high C N (j+s)).card := by simp [count]
    rw [e]
    simpa using card_le_card (filter_subset (fun s => high C N (j+s)) (range t))
  have a := bound i d
  by_cases r : realVisit C i
  · have pn := C.large 0
    unfold realVisit at r
    have l : C.x i<2*N := by unfold N; omega
    have m : C.x (i+1)<2*N := by
      have z := C.step i
      have e := Nat.mul_le_mul_right (C.x (i+1))
        (Nat.pow_le_pow_right (by decide : 0<2) (w.pos i))
      norm_num at e
      unfold N; omega
    have pair : count (high C N) i 2=0 := by
      simp [count, sum_range_succ,high,not_le.mpr l,not_le.mpr m]
    have b := join (high C N) i 2 (d-2)
    rw [Nat.add_sub_of_le p] at b
    have t := bound (i+2) (d-2)
    by_cases g : count (rise C N) i d=0
    · have stay (j : ℕ) (e : count (rise C N) i j=0) : count (high C N) i j=0 ∧ C.x (i+j)<2*N := by
        induction j with
        | zero => simp [count,l]
        | succ j ih =>
          rw [join] at e
          obtain ⟨z,f⟩ := ih (by omega)
          rw [join,z]
          have n : ¬ rise C N (i+j) := by
            intro y
            simp [count,y] at e
          have o : C.x (i+j+1)<2*N := lt_of_not_ge (fun a => n ⟨f,a⟩)
          rw [← Nat.add_assoc]
          simp [count,high,not_le.mpr f,o]
      have := (stay d g).1
      unfold N at *
      omega
    unfold N at *
    omega
  · have z : missed C i := ⟨u,r⟩
    have b := join (missed C) i 1 (d-1)
    rw [Nat.add_sub_of_le (by omega : 1≤d)] at b
    have q : count (missed C) i 1=1 := by simp only [count,range_one,sum_singleton,Nat.add_zero,z,ite_true]
    unfold N at a
    omega

theorem gapsAux {n : ℕ} (f : Strip n) (pn : 0<n) (id : virtualVisit C=hit f)
    (d i : ℕ) (a : hit f i) (b : hit f (i+d)) :
    count (high C (C.x 0)) i d ≤
    27*count (rise C (C.x 0)) i d + 29*count (missed C) i d ∧
    count (high C (C.x 0)) i d ≤
    15*count (rise C (C.x 0)) i d + 17*count (missed C) i d +
    12*count (next29 (hit f)) i d := by
  induction d using Nat.strong_induction_on generalizing i with
  | ind d ih =>
    by_cases zero : d=0
    · simp [zero,count]
    have ex : ∃ t,0<t ∧ hit f (i+t) := ⟨d,by omega,b⟩
    let t := Nat.find ex
    obtain ⟨p,h⟩ := Nat.find_spec ex
    change 0<t at p
    change hit f (i+t) at h
    have le : t≤d := Nat.find_min' ex ⟨by omega,b⟩
    have gap (s) (q : 0<s) (r : s<t) : ¬hit f (i+s) :=
      fun z => Nat.find_min ex r ⟨q,z⟩
    have pair := firstPair f pn a p h gap
    have co := gapCharge C (i:=i) (d:=t) (by omega) (by omega) (by rw [id]; exact a)
    have z : t-17≤12*count (next29 (hit f)) i t := by
      by_cases e : t=29
      · have y : next29 (hit f) i := ⟨a,by rw [←e];exact h,by rw [←e];exact gap⟩
        rw [single _ p (fun s q r w => gap s q r w.1),if_pos y];omega
      omega
    have eq : d=t+(d-t) := by omega
    have rest := ih (d-t) (by omega) (i+t) h (by rwa [Nat.add_assoc,← eq])
    rw [eq,join,join,join,join]
    omega

theorem highGaps (mn : ∀ i,C.x 0≤C.x i) :
    count (high C (C.x 0)) 0 w.k ≤
    27*count (rise C (C.x 0)) 0 w.k + 29*count (missed C) 0 w.k ∧
    count (high C (C.x 0)) 0 w.k ≤
    15*count (rise C (C.x 0)) 0 w.k + 17*count (missed C) 0 w.k +
    12*count (next29 (virtualVisit C)) 0 w.k := by
  obtain ⟨M,f,_,sc,_,_⟩ := normalize C (minBound C mn) mn
  have id := virtual_eq C sc
  have pn := C.large 0
  have e : C.x w.k=C.x 0 := by simpa using C.per 0
  have ini : virtualVisit C 0 := by
    unfold virtualVisit
    have := Nat.le_mul_of_pos_left (C.x 0) (show 0<2^lev (C.x 0) (C.x 0) by positivity)
    omega
  rw [id]
  exact gapsAux C f (by positivity) id w.k 0 (by rw [←id];exact ini)
    (by rw [←id];unfold virtualVisit; rw [Nat.zero_add,e]; exact ini)

theorem anchor (big : 4000000 ≤ C.x 0)
    (prefix12 : 2^12*(C.x 12+1)=3^12*(C.x 0+1)) :
    missed C 12 := by
  have a : 128*C.x 0≤C.x 12 := by norm_num at prefix12; omega
  have b : 20*C.x 12≤21*(128*C.x 0) := by norm_num at prefix12; omega
  have h : 7≤lev (C.x 0) (C.x 12) := by
    have d : 128≤C.x 12/C.x 0 := (Nat.le_div_iff_mul_le (by omega)).mpr a
    exact Nat.le_log_of_pow_le (by decide) d
  have l := Nat.mul_le_mul_right (C.x 0) (Nat.pow_le_pow_right (by decide : 0<2) h)
  constructor
  · exact b.trans (Nat.mul_le_mul_left _ l)
  · unfold realVisit;omega

theorem transport {i j a b : ℕ} {x y z : ℤ}
    (l : 2^a*y=3^i*x) (r : 2^b*z=3^j*y) :
    2^(a+b)*z=3^(i+j)*x := by
  rw [pow_add,pow_add,mul_assoc,r,mul_left_comm,l]
  ring

theorem variety {ι : Type} (I : Finset ι) (n c p : ι → ℕ)
    (cap : ∀ i ∈ I,n i ≤ c i) (t : ℕ) :
    t*(∑ i ∈ I,n i) ≤ (∑ i ∈ I,p i*n i) + ∑ i ∈ I,(t-p i)*c i := by
  rw [Finset.mul_sum,← sum_add_distrib]
  apply sum_le_sum
  intro i hi
  have h := Nat.mul_le_mul_left (t-p i) (cap i hi)
  have f := Nat.mul_le_mul_right (n i) (show t≤p i+(t-p i) by omega)
  rw [add_mul] at f
  omega
end
end Collatz.R48
