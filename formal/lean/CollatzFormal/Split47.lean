import CollatzFormal.Layer47
open Finset
namespace Collatz.R47
open R46
open scoped Classical
noncomputable section
set_option maxHeartbeats 6000000

def count (P : ℕ → Prop) (i d : ℕ) :=
  ∑ t ∈ range d, if P (i+t) then 1 else 0

def next29 (P : ℕ → Prop) (i : ℕ) :=
  P i ∧ P (i+29) ∧ ∀ t,0<t → t<29 → ¬P (i+t)

theorem join (P : ℕ → Prop) (i d s : ℕ) :
    count P i (d+s) = count P i d+count P (i+d) s := by
  simp only [count,sum_range_add,Nat.add_assoc]

theorem single (P : ℕ → Prop) {i d : ℕ} (p : 0<d)
    (none : ∀ t,0<t → t<d → ¬P (i+t)) :
    count P i d=if P i then 1 else 0 := by
  unfold count
  rw [sum_eq_single_of_mem 0 (mem_range.mpr p)]
  · simp
  intro t ht hn
  simp [none t (by omega) (mem_range.mp ht)]

theorem accounting {n : ℕ} (f : Strip n) (pn : 0<n) (d i : ℕ)
    (a : hit f i) (b : hit f (i+d)) :
    count (hit f) i d + count (next29 (hit f)) i d + 5*total f.a i d=8*d := by
  induction d using Nat.strong_induction_on generalizing i with
  | ind d ih =>
    by_cases zero : d=0
    · simp [zero,count,total]
    have ex : ∃ t,0<t ∧ hit f (i+t) := ⟨d,by omega,b⟩
    let t := Nat.find ex
    obtain ⟨p,h⟩ := Nat.find_spec ex
    change 0<t at p
    change hit f (i+t) at h
    have le : t≤d := Nat.find_min' ex ⟨by omega,b⟩
    have gap (s) (q : 0<s) (r : s<t) : ¬hit f (i+s) :=
      fun z => Nat.find_min ex r ⟨q,z⟩
    have pair := firstPair f pn a p h gap
    have iff : next29 (hit f) i ↔ t=29 := by
      constructor
      · intro w
        by_cases q : t<29
        · exact False.elim (w.2.2 t p q h)
        omega
      · intro z
        exact ⟨a,by rw [← z];exact h,by rw [← z];exact gap⟩
    have eq : d=t+(d-t) := by omega
    have rest := ih (d-t) (by omega) (i+t) h (by rwa [Nat.add_assoc,← eq])
    have pre := single (hit f) p gap
    have aux := single (next29 (hit f)) (i:=i) p
      (fun s q r w => gap s q r w.1)
    rw [if_pos a] at pre
    simp only [iff] at aux
    conv_lhs => rw [eq,join,join,spliceLocal]
    split at aux <;> omega

def realVisit {w : Word} (C : Cycle w) (i : ℕ) := 20*C.x i≤21*C.x 0
def virtualVisit {w : Word} (C : Cycle w) (i : ℕ) :=
  20*C.x i ≤ 21*(2^lev (C.x 0) (C.x i)*C.x 0)
def missed {w : Word} (C : Cycle w) (i : ℕ) := virtualVisit C i ∧ ¬realVisit C i

theorem virtual_eq {w : Word} (C : Cycle w) {M : ℕ} {f : Strip (2^M*C.x 0)}
    (sc : ∀ i, f.y i*2^lev (C.x 0) (C.x i)=2^M*C.x i) :
    virtualVisit C=hit f := by
  funext i
  apply propext
  unfold virtualVisit hit
  have l := sc i
  rw [← Nat.mul_le_mul_left_iff (by positivity : 0<2^M)]
  conv_rhs => rw [← Nat.mul_le_mul_left_iff (by positivity : 0<2^lev (C.x 0) (C.x i))]
  constructor <;> intro t <;> nlinarith only [l,t]

theorem totalShift {a b h : ℕ → ℕ} (e : ∀ i,b i+h i=a i+h (i+1)) (k : ℕ) :
    total b 0 k+h 0=total a 0 k+h k := by
  induction k with
  | zero => simp [total]
  | succ k ih =>
    rw [total,total,Nat.zero_add]
    have := e k
    omega

theorem splitCount {w : Word} (C : Cycle w) :
    count (virtualVisit C) 0 w.k=count (realVisit C) 0 w.k+count (missed C) 0 w.k := by
  unfold count
  rw [← sum_add_distrib]
  apply sum_congr rfl
  intro i _
  have imp (h : realVisit C (0+i)) : virtualVisit C (0+i) :=
    h.trans (Nat.mul_le_mul_left _ (Nat.le_mul_of_pos_left _ (by positivity)))
  by_cases a : realVisit C (0+i)
  · simp only [missed,imp a,a,not_true_eq_false,and_false,ite_false,ite_true,add_zero]
  · simp only [missed,a,not_false_eq_true,and_true,ite_false]
    exact (zero_add _).symm

theorem decomposition {w : Word} (C : Cycle w) (mn : ∀ i,C.x 0≤C.x i) :
    8*w.k-5*total w.a 0 w.k-count (realVisit C) 0 w.k =
      count (next29 (virtualVisit C)) 0 w.k + count (missed C) 0 w.k := by
  have big := minBound C mn
  obtain ⟨M,f,_,sc,eq,_⟩ := normalize C big mn
  have id := virtual_eq C sc
  have t := totalShift (h:=fun i => lev (C.x 0) (C.x i)) eq w.k
  have e : C.x w.k=C.x 0 := by simpa using C.per 0
  rw [e] at t
  have ini : virtualVisit C 0 := by
    unfold virtualVisit
    have := Nat.le_mul_of_pos_left (C.x 0) (show 0<2^lev (C.x 0) (C.x 0) by positivity)
    omega
  have p := accounting f (by have : 0<C.x 0 := by omega
                             positivity) w.k 0 (by rw [← id];exact ini) (by
    rw [← id]; unfold virtualVisit; rw [Nat.zero_add,e]; exact ini)
  rw [← id] at p
  have := splitCount C
  omega

end
end Collatz.R47
