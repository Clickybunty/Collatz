import CollatzFormal.Quota47
namespace Collatz.R47
open R46
set_option maxHeartbeats 6000000

theorem intervalQuota {w : Word} (C : Cycle w) (mn : ∀ i,C.x 0≤C.x i)
    (big : 1008755705≤C.x 0) :
    214≤excess C ∧ ((w.k=47468 ∧ total w.a 0 w.k=75235) ∨ (79335≤w.k ∧ 358≤excess C)) := by
  have l : 2^50508 < 3^31867 := by decide +kernel
  have h : (3*1008755705+1)^63069 < 2^99962*1008755705^63069 := by decide +kernel
  have m := fun i => big.trans (mn i)
  have a := (sector C m (by decide) (by decide : 0<31867) (Or.inl l)).1 l
  have b := (sector C m (by decide) (by decide : 0<63069) (Or.inr h)).2 h
  have z := (relative C mn (by omega)).1
  by_cases e : 47468*total w.a 0 w.k = 75235*w.k
  · have t : w.k=47468*(31867*total w.a 0 w.k-50508*w.k) := by
      rw [Nat.mul_sub_left_distrib]; omega
    omega
  have k : 79335≤w.k := by
    rcases lt_or_gt_of_ne e with lt|gt
    · have eq : w.k+47468*(50508*w.k)+31867*(47468*total w.a 0 w.k)=
          47468*(31867*total w.a 0 w.k)+31867*(75235*w.k) := by ring
      omega
    · have eq : w.k+47468*(63069*total w.a 0 w.k)+63069*(75235*w.k)=
          47468*(99962*w.k)+63069*(47468*total w.a 0 w.k) := by ring
      omega
  omega
end Collatz.R47
