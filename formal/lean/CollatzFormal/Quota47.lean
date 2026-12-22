import CollatzFormal.Phase47
open Finset
namespace Collatz.R47
open R46
open scoped Classical
noncomputable section
set_option maxHeartbeats 6000000

theorem sector {w : Word} (C : Cycle w) {H d s : ℕ}
    (mn : ∀ i,H≤C.x i) (hp : 0<H) (hd : 0<d)
    (lo : 2^s < 3^d ∨ (3*H+1)^d < 2^s*H^d) :
    (2^s < 3^d → s*w.k < d*total w.a 0 w.k) ∧
    ((3*H+1)^d < 2^s*H^d → d*total w.a 0 w.k < s*w.k) := by
  have pos : 0<w.k := by have := w.len;omega
  have link (n : ℕ) :
      3^n*C.x 0 ≤ 2^(total w.a 0 n)*C.x n ∧
      2^(total w.a 0 n)*H^n*C.x n≤(3*H+1)^n*C.x 0 := by
    induction n with
    | zero => simp [total]
    | succ n ih =>
      rw [total,zero_add,pow_add 2,pow_succ 3,pow_succ H,pow_succ (3*H+1)]
      constructor
      · rw [mul_assoc (2^_),C.step]
        nlinarith only [ih.1,show 0≤2^(total w.a 0 n) by positivity]
      · have z := Nat.mul_le_mul_right (2^(total w.a 0 n)*H^n) (mn n)
        have e := congrArg (fun t => 2^(total w.a 0 n)*H^n*H*t) (C.step n)
        nlinarith only [z,e,Nat.mul_le_mul_left (3*H+1) ih.2]
  have z := link w.k
  rw [show C.x w.k=C.x 0 by simpa using C.per 0] at z
  have p := C.large 0
  have l := Nat.le_of_mul_le_mul_right z.1 (by omega)
  have h := Nat.le_of_mul_le_mul_right z.2 (by omega)
  constructor
  · intro a
    have r : (2^s)^w.k < (2^total w.a 0 w.k)^d := (Nat.pow_lt_pow_left a pos.ne').trans_le (by
      rw [← pow_mul,Nat.mul_comm d w.k,pow_mul]
      exact Nat.pow_le_pow_left l d)
    rw [← pow_mul,← pow_mul,Nat.mul_comm (total _ _ _) d] at r
    exact Nat.lt_of_not_ge (fun e => r.not_ge (Nat.pow_le_pow_right (by decide : 0<2) e))
  · intro a
    have r := (Nat.pow_le_pow_left h d).trans_lt (by
      rw [← pow_mul,Nat.mul_comm w.k d,pow_mul]
      exact Nat.pow_lt_pow_left a pos.ne')
    rw [mul_pow,mul_pow,← pow_mul,← pow_mul,← pow_mul,← pow_mul,
      Nat.mul_comm w.k d,Nat.mul_comm (total _ _ _) d] at r
    have e := Nat.lt_of_mul_lt_mul_right r
    exact Nat.lt_of_not_ge (fun g => e.not_ge (Nat.pow_le_pow_right (by decide : 0<2) g))

def excess {w : Word} (C : Cycle w) :=
  8*w.k-5*total w.a 0 w.k-count (realVisit C) 0 w.k

theorem relative {w : Word} (C : Cycle w) (mn : ∀ i,C.x 0≤C.x i)
    (big : 4000000≤C.x 0) :
    4625740*excess C>20863*w.k ∧ 35≤excess C := by
  have l : 2^1054 < 3^665 := by decide +kernel
  have h : (3*4000000+1)^6956 < 2^11025*4000000^6956 := by decide +kernel
  have m := fun i => big.trans (mn i)
  have a := (sector C m (by decide) (by decide : 0<665) (Or.inl l)).1 l
  have b := (sector C m (by decide) (by decide : 0<6956) (Or.inr h)).2 h
  have v := (phaseBound C mn big).2
  rw [splitCount] at v
  have k : 7621≤w.k := by
    have eq : w.k+665*(6956*total w.a 0 w.k)+6956*(1054*w.k)=
        665*(11025*w.k)+6956*(665*total w.a 0 w.k) := by ring
    omega
  unfold excess
  omega

theorem historical {w : Word} (C : Cycle w) (mn : ∀ i,C.x 0≤C.x i)
    (big : 206178386≤C.x 0) (len : 20000<w.k) : 141≤excess C := by
  have l : 2^25781 < 3^16266 := by decide +kernel
  have h : (3*206178386+1)^30537 < 2^48400*206178386^30537 := by decide +kernel
  have m := fun i => big.trans (mn i)
  have a := (sector C m (by decide) (by decide : 0<16266) (Or.inl l)).1 l
  have b := (sector C m (by decide) (by decide : 0<30537) (Or.inr h)).2 h
  have z := (relative C mn (by omega)).1
  by_cases e : 15601*total w.a 0 w.k = 24727*w.k
  · have t : w.k=15601*(665*total w.a 0 w.k-1054*w.k) := by
      rw [Nat.mul_sub_left_distrib];omega
    omega
  have k : 31202≤w.k := by
    rcases lt_or_gt_of_ne e with lt|gt
    · have eq : w.k+15601*(25781*w.k)+16266*(15601*total w.a 0 w.k)=
          15601*(16266*total w.a 0 w.k)+16266*(24727*w.k) := by ring
      omega
    · have eq : w.k+15601*(30537*total w.a 0 w.k)+30537*(24727*w.k)=
          15601*(48400*w.k)+30537*(15601*total w.a 0 w.k) := by ring
      omega
  omega
end
end Collatz.R47
