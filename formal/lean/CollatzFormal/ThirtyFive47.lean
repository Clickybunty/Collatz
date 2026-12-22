import CollatzFormal.Small47
import CollatzFormal.Quota47
namespace Collatz.R47
open R46
set_option maxHeartbeats 6000000

theorem leaf (i j r : ℕ) (h : chunk j i=true) (l : 2^j*i≤r) (u : r<2^j*(i+1)) :
    fast (4*r+3) 330 (4*r+3)=true := by
  induction j generalizing i with
  | zero =>
    simp only [pow_zero,one_mul] at l u
    rw [show r=i by omega]
    exact h
  | succ j ih =>
    rw [chunk,Bool.and_eq_true] at h
    rw [pow_succ] at l u
    by_cases p : r<2^j*(2*i+1)
    · apply ih (2*i) h.1 _ p
      nlinarith
    · apply ih (2*i+1) h.2 (by omega)
      nlinarith

theorem allChunks (i : ℕ) (hi : i<64) : chunk 14 i=true := by
  interval_cases i
  · exact batch0
  · exact batch1
  · exact batch2
  · exact batch3
  · exact batch4
  · exact batch5
  · exact batch6
  · exact batch7
  · exact batch8
  · exact batch9
  · exact batch10
  · exact batch11
  · exact batch12
  · exact batch13
  · exact batch14
  · exact batch15
  · exact batch16
  · exact batch17
  · exact batch18
  · exact batch19
  · exact batch20
  · exact batch21
  · exact batch22
  · exact batch23
  · exact batch24
  · exact batch25
  · exact batch26
  · exact batch27
  · exact batch28
  · exact batch29
  · exact batch30
  · exact batch31
  · exact batch32
  · exact batch33
  · exact batch34
  · exact batch35
  · exact batch36
  · exact batch37
  · exact batch38
  · exact batch39
  · exact batch40
  · exact batch41
  · exact batch42
  · exact batch43
  · exact batch44
  · exact batch45
  · exact batch46
  · exact batch47
  · exact batch48
  · exact batch49
  · exact batch50
  · exact batch51
  · exact batch52
  · exact batch53
  · exact batch54
  · exact batch55
  · exact batch56
  · exact batch57
  · exact batch58
  · exact batch59
  · exact batch60
  · exact batch61
  · exact batch62
  · exact batch63

theorem fourMillion {w : Word} (c : Cycle w) (mn : ∀ i,c.x 0 ≤ c.x i) :
    4000000 ≤ c.x 0 := by
  have safe (j i s : ℕ) : fast (c.x 0) j (2^s*c.x i) = false := by
    induction j generalizing i s with
    | zero => rfl
    | succ j ih =>
      have ge := (mn i).trans (Nat.le_mul_of_pos_left (c.x i) (by positivity : 0<2^s))
      have no : Nat.blt (2^s*c.x i) (c.x 0)=false := by
        apply Bool.eq_false_iff.mpr
        intro q
        have l : 2^s*c.x i < c.x 0 := by simpa [Nat.blt,Nat.ble_eq] using q
        omega
      rw [fast,no,Bool.false_or]
      cases s with
      | zero =>
        rw [pow_zero,one_mul,Nat.odd_iff.mp (c.odd i),one_mul,
          show c.x i+(2*c.x i+1)=3*c.x i+1 by omega,← c.step]
        have e : w.a i=(w.a i-1)+1 := by have := w.pos i;omega
        conv_lhs => arg 3; lhs; lhs; rhs; rw [e]
        rw [pow_succ',mul_assoc,Nat.mul_div_cancel_left _ (by decide : 0<2)]
        exact ih _ _
      | succ s =>
        rw [pow_succ',mul_assoc,show 2*(2^s*c.x i)%2=0 by omega,zero_mul,add_zero,
          Nat.mul_div_cancel_left _ (by decide : 0<2)]
        exact ih _ _
  have e := c.step 0
  have h := c.large 0
  have one : w.a 0 = 1 := by
    have := w.pos 0
    by_contra! hne
    have l := Nat.pow_le_pow_right (by decide : 0<2) (show 2≤w.a 0 by omega)
    have m := Nat.mul_le_mul_right (c.x (0+1)) l
    have := mn (0+1)
    omega
  rw [one,pow_one] at e
  have := Nat.odd_iff.mp (c.odd (0+1))
  by_contra! bad
  let r := c.x 0/4
  have ok := leaf (r/16384) 14 r (allChunks _ (by unfold r; omega))
    (by norm_num;omega) (by norm_num;omega)
  rw [show 4*r+3=c.x 0 by unfold r;omega] at ok
  have s := safe 330 0 0
  simp [ok] at s

theorem thirtyFive {w : Word} (C : Cycle w) (mn : ∀ i,C.x 0≤C.x i) :
    4625740*excess C>20863*w.k ∧ 35≤excess C :=
  relative C mn (fourMillion C mn)

end Collatz.R47
