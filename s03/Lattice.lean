import Intervals
namespace Collatz.S03
open Grain
set_option maxHeartbeats 3000000
theorem lattice (u x y z q : ℕ) (odd : Odd z) (oq : Odd q)
    (a : 4*x=3*u+q) (b : 2*y=3*x+q) (c : 4*z=3*y+q) :
    (x+5*q)%48=0 := by
  obtain ⟨j,h⟩ := odd
  obtain ⟨l,hq⟩ := oq
  omega
theorem denominator (x q : ℕ) (pos : 0 < q) (unit : q=1 ∨ (5≤q ∧ ¬2 ∣ q ∧ ¬3 ∣ q))
    (crt : (x+5*q)%48=0) (lo : 24*q<x) (hi : x<29*q) : 11≤q := by
  by_contra! h
  have split : q=1 ∨ q=5 ∨ q=7 := by omega
  rcases split with rfl|rfl|rfl <;> omega
theorem localBound (t : Tape) (hd : 0 < d t) (i : ℕ)
    (a : t.a i=2) (b : t.a (i+1)=1) (c : t.a (i+2)=2)
    (lo : 24*q t<Grain.z t (i+1)) (hi : Grain.z t (i+1)<29*q t) : 11≤q t := by
  have e (j : ℕ) := (Grain.reduced t hd j).2.2.2.2.2
  have x := e i
  have y := e (i+1)
  have z := e (i+2)
  rw [a] at x
  rw [b] at y
  rw [c] at z
  have oq := Nat.coprime_two_left.mp ((units t hd).1.of_dvd_right (show q t ∣ d t from ⟨g t, (Grain.reduced t hd 0).2.1.symm.trans (mul_comm ..)⟩))
  have r := lattice _ _ _ _ _ (Grain.reduced t hd (i+3)).2.2.2.1 oq x y z
  have p := (Grain.reduced t hd 0).2.2.2.2.1
  apply denominator _ _ p _ r lo hi
  obtain ⟨u,v⟩ := units t hd
  have dv : q t ∣ d t := ⟨g t, (Grain.reduced t hd 0).2.1.symm.trans (mul_comm ..)⟩
  by_cases h : q t = 1
  · exact .inl h
  exact .inr ⟨minimumQ t hd (by omega),Nat.prime_two.coprime_iff_not_dvd.mp (u.of_dvd_right dv),
    Nat.prime_three.coprime_iff_not_dvd.mp (v.of_dvd_right dv)⟩
theorem enclosure (x : ℕ → ℕ) (n q : ℕ) (p : 0 < n) (pos : 0 < q)
    (close : x n=x 0)
    (blocks : ∀ i < n, ∃ s r b : ℕ, r<s ∧ 24*(s-r)<b ∧ b<29*(s-r) ∧
        s*x (i+1)=r*x i+b*q) :
    24*q<x 0 ∧ x 0<29*q := by
  have step (i : ℕ) (hi : i<n) :
      (x i ≤ 24*q → x i < x (i+1)) ∧ (24*q < x i → 24*q < x (i+1)) ∧
      (29*q ≤ x i → x (i+1)<x i) ∧ (x i<29*q → x (i+1)<29*q) := by
    obtain ⟨s,r,b,l,u,v,e⟩ := blocks i hi
    have low := Nat.mul_lt_mul_of_pos_right u pos
    have high := Nat.mul_lt_mul_of_pos_right v pos
    generalize h : s-r = d at *
    have sd : s=r+d := by omega
    rw [sd] at e
    refine ⟨?_,?_,?_,?_⟩ <;> intro a <;> apply Nat.lt_of_mul_lt_mul_left (a:=s) <;> rw [sd] <;> nlinarith
  have aux (j : ℕ) (hj : j≤n) :
      (x 0≤24*q → 0<j → x 0<x j) ∧ (29*q≤x 0 → 0<j → x j<x 0) := by
    induction j with
    | zero => omega
    | succ j ih =>
      have := ih (by omega)
      have := step j (by omega)
      by_cases h : j=0
      · subst j; omega
      omega
  have := aux n le_rfl
  omega
theorem familyBound (t : Tape) (hd : 0 < d t) (i : ℕ)
    (a : t.a i=2) (b : t.a (i+1)=1) (c : t.a (i+2)=2)
    (x : ℕ → ℕ) (n : ℕ) (p : 0<n) (init : x 0=Grain.z t (i+1)) (close : x n=x 0)
    (blocks : ∀ j < n, ∃ s r b : ℕ, r<s ∧ 24*(s-r)<b ∧ b<29*(s-r) ∧
        s*x (j+1)=r*x j+b*q t) : 11 ≤ q t ∧ ¬ d t ∣ top t 0 := by
  have h := enclosure x n (q t) p (Grain.reduced t hd 0).2.2.2.2.1 close blocks
  rw [init] at h
  have bound := localBound t hd i a b c h.1 h.2
  exact ⟨bound,fun e => by have := (one t hd).mpr e; omega⟩
end Collatz.S03
