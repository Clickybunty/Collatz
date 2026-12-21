import CollatzFormal.Definitions

namespace Collatz.R46
set_option maxHeartbeats 5000000
set_option maxRecDepth 8000

/-- Two exact, one-sided estimates along an actual segment above 20000. -/
structure Leg (x y d s : ℕ) : Prop where
  low : 3^d*x ≤ 2^s*y
  high : 2^s*20000^d*y ≤ 60001^d*x
  cost : d ≤ s

theorem Leg.append {x y z d s f t : ℕ} (a : Leg x y d s) (b : Leg y z f t) :
    Leg x z (d+f) (s+t) := by
  constructor
  · rw [pow_add,pow_add]
    calc
      _ = 3^f*(3^d*x) := by ring
      _ ≤ 3^f*(2^s*y) := Nat.mul_le_mul_left _ a.low
      _ = 2^s*(3^f*y) := by ring
      _ ≤ 2^s*(2^t*z) := Nat.mul_le_mul_left _ b.low
      _ = _ := by ring
  · rw [pow_add,pow_add,pow_add]
    calc
      _ = 2^s*20000^d*(2^t*20000^f*z) := by ring
      _ ≤ 2^s*20000^d*(60001^f*y) := Nat.mul_le_mul_left _ b.high
      _ = 60001^f*(2^s*20000^d*y) := by ring
      _ ≤ 60001^f*(60001^d*x) := Nat.mul_le_mul_left _ a.high
      _ = _ := by ring
  · exact Nat.add_le_add a.cost b.cost

def total (a : ℕ → ℕ) (i : ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => total a i n + a (i+n)

theorem path {w : Word} (C : Cycle w) (h : ∀ i, 20000 ≤ C.x i) (i n : ℕ) :
    Leg (C.x i) (C.x (i+n)) n (total w.a i n) := by
  induction n with
  | zero => constructor <;> simp [total]
  | succ n ih =>
    rw [← Nat.add_assoc,total]
    apply ih.append
    constructor
    · rw [pow_one,C.step]; omega
    · rw [pow_one,pow_one,mul_right_comm,C.step]
      have := h (i+n)
      omega
    · exact w.pos _

def Band (N x : ℕ) := N ≤ x ∧ 20*x ≤ 21*N

theorem limits {N x y d s : ℕ} (pn : 0<N) (bx : Band N x) (by' : Band N y)
    (a : Leg x y d s) :
    20*3^d ≤ 21*2^s ∧ 20*2^s*20000^d ≤ 21*60001^d := by
  constructor
  · apply Nat.le_of_mul_le_mul_right _ pn
    nlinarith only [Nat.mul_le_mul_left (3^d) bx.1, a.low, Nat.mul_le_mul_left (2^s) by'.2]
  · apply Nat.le_of_mul_le_mul_right _ pn
    nlinarith only [Nat.mul_le_mul_left (2^s*20000^d) by'.1,a.high,Nat.mul_le_mul_left (60001^d) bx.2]

theorem cone {d s : ℕ} (hd : 0<d) (lo : 20*3^d ≤ 21*2^s)
    (hi : 20*2^s*20000^d ≤ 21*60001^d) : 17*s ≤ 27*d ∧ 19*d ≤ 12*s := by
  have large : 4 ≤ d := by
    by_contra! h
    have sb : s < 6 := by
      by_contra! k
      have := Nat.pow_le_pow_right (by decide : 0<2) k
      interval_cases d <;> norm_num at hi <;> omega
    interval_cases d <;> interval_cases s <;> norm_num at lo <;> norm_num at hi
  constructor
  · have aux : 21^17*60001^(d*17) < 20^17*2^(27*d+1)*20000^(d*17) := by
      clear hd lo hi
      induction d, large using Nat.le_induction with
      | base => decide +kernel
      | succ d _ ih =>
        rw [Nat.succ_mul,Nat.mul_succ 27,show 27*d+27+1=27*d+1+27 by omega,
          pow_add,pow_add 2,pow_add 20000]
        have m := Nat.mul_lt_mul_of_pos_right ih (by decide : 0<60001^17)
        have r := Nat.mul_le_mul_left (20^17*2^(27*d+1)*20000^(d*17))
          (by decide : 60001^17 ≤ 2^27*20000^17)
        exact lt_of_eq_of_lt (by ring) (lt_of_lt_of_eq (m.trans_le r) (by ring))
    by_contra! h
    have g := Nat.pow_le_pow_right (by decide : 0<2) (show 27*d+1 ≤ s*17 by omega)
    have b := Nat.pow_le_pow_left hi 17
    rw [mul_pow,mul_pow,mul_pow,← pow_mul,← pow_mul,← pow_mul] at b
    exact (not_le_of_gt aux) ((Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ g)).trans b)
  · by_contra! h
    have g := Nat.pow_le_pow_right (by decide : 0<2) (show s*12+1 ≤ 19*d by omega)
    rw [pow_succ,pow_mul 2 19] at g
    have r := g.trans (Nat.pow_le_pow_left (by decide : 2^19 ≤ 3^12) d)
    rw [← pow_mul, Nat.mul_comm 12 d] at r
    have b := Nat.pow_le_pow_left lo 12
    rw [mul_pow,mul_pow,← pow_mul,← pow_mul] at b
    have t := (Nat.mul_le_mul_left (20^12) r).trans b
    have v := Nat.mul_lt_mul_of_pos_right (by decide : 21^12 < 20^12*2)
      (by positivity : 0<2^(s*12))
    rw [mul_assoc, mul_comm 2 (2^(s*12))] at v
    exact (not_le_of_gt v) t

theorem price {d s : ℕ} (hd : 0<d) (p : 17*s ≤ 27*d) (q : 19*d ≤ 12*s) :
    5*s+1 ≤ 8*d ∧ d=12*(27*d-17*s)+17*(12*s-19*d) ∧
    s=19*(27*d-17*s)+27*(12*s-19*d) ∧
    (8*d=5*s+1 → (d=12 ∧ s=19) ∨ (d=17 ∧ s=27)) := by omega

theorem depth {d s a E : ℕ} (p : 17*s ≤ 27*d) (q : 19*d ≤ 12*s)
    (budget : 8*d ≤ 5*s+E+1) (ha : a+d ≤ s+1) :
    a ≤ 7*(27*d-17*s)+10*(12*s-19*d)+1 ∧ a ≤ 10*(E+1)+1 := by omega

end Collatz.R46
