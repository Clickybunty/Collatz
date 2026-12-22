import CollatzFormal.Phase47
open Finset
namespace Collatz.R47
open R46
open scoped Classical
noncomputable section
set_option maxHeartbeats 6000000

def long (t s : ℕ → ℕ) (i : ℕ) :=
  5*s (i+1)+8*t i+2 ≤ 5*s i+8*t (i+1)

theorem jumpCount {m k A : ℕ} (p : 0<m) (t s : ℕ → ℕ)
    (t0 : t 0=0) (s0 : s 0=0)
    (pt : ∀ i,t (i+m)=t i+k) (ps : ∀ i,s (i+m)=s i+A)
    (bill : ∀ i,5*s (i+1)+8*t i+1 ≤ 5*s i+8*t (i+1))
    (stop : ∀ i,∃ j<22,long t s (i+j)) :
    m≤22*count (long t s) 0 m ∧ count (long t s) 0 m≤8*k-5*A-m := by
  have per (i : ℕ) : long t s (i+m) ↔ long t s i := by
    unfold long
    rw [show i+m+1=i+1+m by omega,pt,pt,ps,ps]
    omega
  have aux (i : ℕ) : 1≤count (long t s) i 22 := by
    obtain ⟨j,hj,z⟩ := stop i
    unfold count
    exact le_trans (by simp [z] : 1≤ if long t s (i+j) then 1 else 0)
      (single_le_sum (f:=fun d => if long t s (i+d) then 1 else 0)
        (fun _ _ => Nat.zero_le _) (mem_range.mpr hj))
  have g := sum_le_sum (s:=range m) (fun i _ => aux i)
  rw [cyclicSum per,sum_const,card_range,smul_eq_mul] at g
  have totalBill (n : ℕ) : 5*s n+n+count (long t s) 0 n ≤ 8*t n := by
    induction n with
    | zero => simp [count,s0,t0]
    | succ n ih =>
      rw [join]
      have e : count (long t s) (0+n) 1 = if long t s n then 1 else 0 := by simp only [count,range_one,sum_singleton,Nat.zero_add,Nat.add_zero]
      rw [e]
      have := bill n
      unfold long at *
      split <;> omega
  have a := totalBill m
  have b := pt 0
  have c := ps 0
  rw [zero_add,t0,zero_add] at b
  rw [zero_add,s0,zero_add] at c
  omega

theorem gaps {w : Word} (C : Cycle w) {m : ℕ} (p : 0<m)
    (mn : ∀ i,C.x 0≤C.x i) (t : ℕ → ℕ) (t0 : t 0=0)
    (pt : ∀ i,t (i+m)=t i+w.k) (inc : ∀ i,t i<t (i+1))
    (band : ∀ i,realVisit C (t i)) :
    let s := fun i => total w.a 0 (t i)
    m≤22*count (long t s) 0 m ∧ count (long t s) 0 m≤8*w.k-5*total w.a 0 w.k-m := by
  let s := fun i => total w.a 0 (t i)
  let N := C.x 0
  have big := minBound C mn
  have pn : 0<N := by unfold N; omega
  have bt (j : ℕ) : Band N (C.x (t j)) := ⟨mn _,band j⟩
  have ps (i : ℕ) : s (i+m)=s i+total w.a 0 w.k := by
    have e (d : ℕ) : total w.a w.k d=total w.a 0 d := by
      induction d with
      | zero => rfl
      | succ d ih => rw [total,total,ih,Nat.add_comm w.k,w.per,zero_add]
    unfold s
    rw [pt,add_comm,splice,e,add_comm]
  have seg (i j : ℕ) (lt : t i<t j) :
      ∃ d r,t j=t i+d ∧ s j=s i+r ∧ Leg (C.x (t i)) (C.x (t j)) d r ∧
        17*r≤27*d ∧ 19*d≤12*r := by
    let d := t j-t i
    have eq : t i+d=t j := by unfold d;omega
    have a := path C (fun q => big.trans (mn q)) (t i) d
    rw [eq] at a
    have b := splice w.a (t i) d
    rw [eq] at b
    obtain ⟨l,u⟩ := limits pn (bt i) (bt j) a
    exact ⟨d,_,eq.symm,b,a,cone (by unfold d;omega : 0<d) l u⟩
  apply jumpCount p t s t0 (by simp [s,t0,total]) pt ps
  · intro i
    obtain ⟨d,r,e,h,_,l,u⟩ := seg i _ (inc i)
    have := (price (by have := inc i;omega : 0<d) l u).1
    omega
  intro i
  by_contra! h
  have eq (j : ℕ) (hj : j<22) :
      8*t (i+(j+1))+5*s (i+j)=8*t (i+j)+5*s (i+(j+1))+1 ∧
      t (i+j)+12≤t (i+(j+1)) ∧ t (i+(j+1))≤t (i+j)+17 := by
    obtain ⟨d,r,e,g,_,l,u⟩ := seg (i+j) _ (inc (i+j))
    have z := h j hj
    unfold long at z
    have := price (by have := inc (i+j);omega : 0<d) l u
    rw [← Nat.add_assoc]
    omega
  have bill (j : ℕ) (hj : j≤22) :
      8*t (i+j)+5*s i=8*t i+5*s (i+j)+j := by
    induction j with
    | zero => simp
    | succ j ih =>
      have := eq j hj
      have := ih (by omega)
      omega
  apply no22 (x:=fun j => C.x (t (i+j))) pn (fun _ _ => bt _) (fun j => t (i+j))
    (fun j => s (i+j)) (fun j hj => (eq j hj).2)
  intro j k jk hk
  obtain ⟨d,r,e,g,a,_,_⟩ := seg (i+j) (i+k) (strictMono_nat_of_lt_succ inc (by omega))
  have := bill j (by omega)
  have := bill k hk
  exact ⟨d,r,e,g,a,by omega⟩
end
end Collatz.R47
