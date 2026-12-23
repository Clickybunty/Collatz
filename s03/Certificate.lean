import Extensions
namespace Collatz.S03
open Grain
set_option maxHeartbeats 4000000
def witness (t : Tape) (i j : ℕ) : Bool :=
  let v := H t [(1,i),(-1,j)]
  decide (i < j ∧ j < t.k ∧ 0 < d t ∧ 0<v ∧ v < 5*d t ∧ v ≠ d t)
theorem checkPair (t : Tape) (i j : ℕ) (ok : witness t i j = true) :
    ¬ d t ∣ top t 0 := by
  simp only [witness,decide_eq_true_eq] at ok
  obtain ⟨_,_,a,b,c,e⟩ := ok
  exact five t a _ b c e
def certified (rows : List (Tape × ℕ × ℕ)) :=
  rows.all (fun r => witness r.1 r.2.1 r.2.2)
theorem coverage (rows : List (Tape × ℕ × ℕ)) (ok : certified rows = true)
    (t : Tape) (hd : 0 < d t)
    (mem : ∃ r ∈ rows, ∃ i, d r.1=d t ∧ top r.1 0=top t i) :
    0 < top t 0 % d t := by
  obtain ⟨r,h,i,e,f⟩ := mem
  have a := checkPair _ _ _ (List.all_eq_true.mp ok r h)
  rw [e,f] at a
  exact Nat.pos_of_ne_zero (fun z => a (Nat.dvd_of_mod_eq_zero ((residue t hd i).2.mpr z)))
def correction (t : Tape) (w : Weights) (a : ℕ) : ℤ :=
 (w.map fun z => z.1*((2:ℤ)^(t.a z.2-a)-1)*top t (z.2+1)).sum
theorem asynchronous (t : Tape) (w : Weights) (a : ℕ)
    (low : ∀ z ∈ w, a ≤ t.a z.2) :
    (2:ℤ)^a*lin t w 1 = 3*lin t w 0+D t.a t.k*(w.map Prod.fst).sum-
      2^a*correction t w a := by
  induction w with
  | nil => simp [lin,correction]
  | cons z w ih =>
    specialize ih (fun b hb => low b (List.mem_cons_of_mem _ hb))
    have h := shift t z.2
    conv_rhs at h =>
      lhs
      rw [← Nat.add_sub_of_le (low z (by simp)),pow_add]
    simp only [lin,correction,List.map_cons,List.sum_cons,Nat.add_zero] at ih ⊢
    linear_combination ih - z.1*h
theorem primeExcess (p a c d h m : ℕ) (eq : h = d*m)
    (de : d = p^a*(d/p^a)) (cp : Nat.Coprime (p^c) (d/p^a))
    (pos : 0 < p) (dv : p^(a+c) ∣ h) : p^c ∣ m := by
  rw [eq,pow_add] at dv
  conv_rhs at dv => lhs; rw [de]
  rw [mul_assoc] at dv
  exact cp.dvd_of_dvd_mul_left (Nat.dvd_of_mul_dvd_mul_left (by positivity) dv)
end Collatz.S03
