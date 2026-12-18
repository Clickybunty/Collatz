import CollatzFormal.FourMark
import Mathlib.FieldTheory.Finite.Basic

namespace Collatz.R41
set_option maxHeartbeats 1500000

def Falls (f : ℕ → ℝ) (M : ℕ) :=
  ∀ x : ℕ, Odd x → M < x → M < U x → f (U x) < f x

theorem riseChain {f : ℕ → ℝ} {M : ℕ} (d : Falls f M)
    (e s x : ℕ) (eq : x+1=2^e*(2*s)) (large : M<x) :
    ∃ z, z+1=3^e*(2*s) ∧ f z ≤ f x ∧ M<z := by
  induction e generalizing x s with
  | zero => exact ⟨x,by simpa using eq,le_rfl,large⟩
  | succ e ih =>
    have t : x+1=4*(2^e*s) := by rw [eq,pow_succ]; ring
    have o : Odd x := Nat.odd_iff.mpr (by omega)
    have one : v x = 1 := (firstMask x).mpr (by omega)
    have b := exactStep x
    rw [one,pow_one] at b
    have l : M < U x := by omega
    have h : U x+1=2^e*(2*(3*s)) := by
      rw [show 2^e*(2*(3*s))=6*(2^e*s) by ring]
      omega
    obtain ⟨z,a,p,q⟩ := ih _ _ h l
    exact ⟨z,by rw [a,pow_succ]; ring,p.trans (d x o large l).le,q⟩

theorem oddMultiple (Q : ℕ) (o : Odd Q) :
    ∃ h t : ℕ, 0<t ∧ 2^h=Q*t+1 := by
  have pos : 0<Q := by have := Nat.odd_iff.mp o; omega
  have e := Nat.ModEq.pow_totient (Nat.coprime_two_left.mpr o)
  have p := Nat.totient_pos.mpr pos
  have l : 1 < 2^Nat.totient Q := one_lt_pow₀ (by decide : 1<(2:ℕ)) p.ne'
  obtain ⟨t,tq⟩ := (Nat.modEq_iff_dvd' l.le).mp e.symm
  refine ⟨_,t,?_,show 2^Nat.totient Q=Q*t+1 by omega⟩
  by_contra! h
  rw [show t=0 by omega,mul_zero] at tq
  omega

theorem downReturn (f : ℕ → ℝ) (m M : ℕ) (hm : 0<m) (d : Falls f M) :
    ∃ x y : ℕ, M<y ∧ y<x ∧ Odd x ∧ Odd y ∧ m ∣ x+1 ∧ m ∣ y+1 ∧ f y < f x := by
  obtain ⟨e,q,oq,rfl⟩ := Nat.exists_eq_two_pow_mul_odd hm.ne'
  have pq : 0<q := by have := Nat.odd_iff.mp oq; omega
  let Q := 3^(e+1)*q
  have oQ : Odd Q := (show Odd (3:ℕ) by decide).pow.mul oq
  obtain ⟨h,t,pt,et⟩ := oddMultiple Q oQ
  let b := 2^e*(M+1)
  have pb : M+1 ≤ b := Nat.le_mul_of_pos_left _ (by positivity)
  have pQ : 0<Q := by unfold Q; positivity
  let y := Q*(2*b)-1
  have ey : y+1=Q*(2*b) := Nat.sub_add_cancel (by have := Nat.le_mul_of_pos_left (2*b) pQ; omega)
  have ly : M<y := by have := Nat.le_mul_of_pos_left (2*b) pQ; omega
  have oy : Odd y := by rw [Nat.odd_iff]; rw [mul_left_comm] at ey; omega
  let s := t*y+2*b
  have ls : y<s := by have := Nat.le_mul_of_pos_left y pt; unfold s; omega
  let x := 2^e*(2*(q*s))-1
  have ps : 0<q*s := Nat.mul_pos pq (by omega)
  have ex : x+1=2^e*(2*(q*s)) := Nat.sub_add_cancel (show 0<2^e*(2*(q*s)) by positivity)
  have lx : y<x := by
    have := Nat.le_mul_of_pos_left s pq
    have := Nat.le_mul_of_pos_left (2*(q*s)) (show 0<2^e by positivity)
    omega
  have ox : Odd x := by rw [Nat.odd_iff]; rw [mul_left_comm] at ex; omega
  obtain ⟨z,ez,fz,lz⟩ := riseChain d e (q*s) x ex (by omega)
  have eq : Q*s=2^h*y+1 := by
    unfold s
    rw [et,mul_add Q,← ey]
    ring
  have last : 2^(h+1)*y=3*z+1 := by
    unfold Q at eq
    rw [pow_succ] at eq ⊢
    linarith only [eq,ez]
  have u := (uniqueStep oy last).2
  have less := d z (by rw [Nat.odd_iff]; rw [mul_left_comm] at ez; omega) lz (by omega)
  rw [← u] at less
  refine ⟨x,y,ly,lx,ox,oy,?_,?_,less.trans_le fz⟩
  · exact ⟨2*s,by rw [ex]; ring⟩
  · exact ⟨3^(e+1)*2*(M+1),by rw [ey]; unfold Q b; ring⟩

theorem noMono (f : ℕ → ℝ) (m M : ℕ) (hm : 0<m) (d : Falls f M) :
    let X : Set ℕ := {x | M<x ∧ Odd x ∧ m ∣ x+1}
    ¬ MonotoneOn f X ∧ ¬ AntitoneOn f X := by
  intro X
  constructor
  · intro a
    let s := m*(M+1)
    have ls : M+1 ≤ s := Nat.le_mul_of_pos_left _ hm
    let x := 4*s-1
    let y := 6*s-1
    have ex : x+1=4*s := Nat.sub_add_cancel (by omega)
    have ey : y+1=6*s := Nat.sub_add_cancel (by omega)
    have ox : Odd x := Nat.odd_iff.mpr (by omega)
    have oy : Odd y := Nat.odd_iff.mpr (by omega)
    have u := (uniqueStep (a:=1) (x:=x) oy (by rw [pow_one]; omega)).2
    have p : x ∈ X := ⟨by omega,ox,⟨4*(M+1),by rw [ex]; unfold s; ring⟩⟩
    have q : y ∈ X := ⟨by omega,oy,⟨6*(M+1),by rw [ey]; unfold s; ring⟩⟩
    have z := d x ox (by omega) (by omega)
    rw [← u] at z
    exact (not_lt.mpr (a p q (by omega))) z
  · intro a
    obtain ⟨x,y,l,t,ox,oy,p,q,z⟩ := downReturn f m M hm d
    exact (not_lt.mpr (a (show y ∈ X from ⟨l,oy,q⟩) (show x ∈ X from ⟨by omega,ox,p⟩) t.le)) z

end Collatz.R41
