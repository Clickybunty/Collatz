import CollatzFormal.Return
namespace Collatz
noncomputable section

def offset (N z : ℕ) : ℤ := (z:ℤ) - 2*N

theorem offsetStep (N z : ℕ) :
    2*offset N (C z) = if z%2 = 0 then offset N z - 2*N
      else 6*offset N z + 8*N + 2 := by
  unfold offset C
  split <;> omega

theorem hitNext {N z : ℕ} (o : Odd N) : offset N z = 0 ↔ C z = N := by
  unfold offset C
  rw [Nat.odd_iff] at o
  split <;> omega

theorem hitTime (N t : ℕ) (o : Odd N) :
    offset N (C^[t] N) = 0 ↔ C^[t+1] N = N := by
  rw [Function.iterate_succ_apply',hitNext o]

theorem halvings (r z : ℕ) : C^[r] (2^r*z) = z := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [Function.iterate_succ_apply,pow_succ,mul_right_comm]
    simpa [C] using ih

def clockAt (a : ℕ → ℕ) (j : ℕ) := j + S a j

theorem clockNext (a : ℕ → ℕ) (i : ℕ) :
    clockAt a (i+1) = clockAt a i + 1 + a i := by
  unfold clockAt
  rw [show S a (i+1) = S a i + a i from Finset.sum_range_succ _ _]
  omega

namespace Cycle
variable {w : Word} (c : Cycle w)

theorem oddSlot (i : ℕ) : C^[clockAt w.a i] (c.x 0) = c.x i := by
  induction i with
  | zero => simp [clockAt,S]
  | succ i ih =>
    have d := uniqueStep (c.odd _) (c.step i)
    rw [clockNext,show clockAt w.a i+1+w.a i = v (c.x i)+1+clockAt w.a i by omega,
      Function.iterate_add_apply,ih,ordinary (c.odd i),d.2]

theorem evenSlot (i r s : ℕ) (e : w.a i = r+s) :
    C^[clockAt w.a i + 1 + r] (c.x 0) = 2^s*c.x (i+1) := by
  rw [Nat.add_comm _ r,Function.iterate_add_apply,Function.iterate_succ_apply',
    c.oddSlot,show C (c.x i) = 3*c.x i+1 by simp [C,Nat.odd_iff.mp (c.odd i)],
    ← c.step i,e,pow_add,mul_assoc,halvings]

theorem hitSlot (i r s : ℕ) (hi : i < w.k) (e : w.a i = r+(s+1)) :
    offset (c.x 0) (C^[clockAt w.a i + 1 + r] (c.x 0)) = 0 ↔
      i+1 = w.k ∧ s = 0 := by
  rw [c.evenSlot i r (s+1) e]
  unfold offset
  have o := Nat.odd_iff.mp (c.odd 0)
  have last : c.x w.k = c.x 0 := by simpa using c.per 0
  constructor
  · intro h
    have z : s = 0 := by
      by_contra hn
      have dv : 4 ∣ 2^(s+1)*c.x (i+1) :=
        dvd_mul_of_dvd_left (pow_dvd_pow 2 (show 2 ≤ s+1 by omega)) _
      omega
    rw [z] at h
    norm_num at h
    by_cases g : i+1 = w.k
    · exact ⟨g,z⟩
    have := c.inj (i+1) 0 (by omega) (by omega) (by omega)
    omega
  · rintro ⟨g,rfl⟩
    rw [g,last]
    norm_num

theorem hitUnique (t : ℕ) (ht : t < clockAt w.a w.k) :
    offset (c.x 0) (C^[t] (c.x 0)) = 0 ↔ t+1 = clockAt w.a w.k := by
  have cover (n : ℕ) (h : t < clockAt w.a n) :
      ∃ i < n, clockAt w.a i ≤ t ∧ t < clockAt w.a (i+1) := by
    induction n with
    | zero => simp [clockAt,S] at h
    | succ n ih =>
      by_cases z : t < clockAt w.a n
      · obtain ⟨i,p,b⟩ := ih z
        exact ⟨i,by omega,b⟩
      exact ⟨n,by omega,by omega,h⟩
  have mono : StrictMono (clockAt w.a) := by
    apply strictMono_nat_of_lt_succ
    intro i
    rw [clockNext]
    omega
  obtain ⟨i,hi,l,r⟩ := cover w.k ht
  have le := mono.monotone (show i+1 ≤ w.k from hi)
  have step := clockNext w.a i
  have pos := w.pos i
  by_cases z : t = clockAt w.a i
  · rw [z,c.oddSlot]
    have := Nat.odd_iff.mp (c.odd i)
    unfold offset
    omega
  obtain ⟨a,ha⟩ := Nat.exists_eq_add_of_le (show clockAt w.a i+1 ≤ t by omega)
  obtain ⟨s,hs⟩ := Nat.exists_eq_add_of_le (show a+1 ≤ w.a i by omega)
  rw [ha,c.hitSlot i a s hi (by omega)]
  constructor
  · rintro ⟨e,rfl⟩
    rw [← e]
    omega
  · intro h
    exact ⟨mono.injective (by omega),by omega⟩

theorem evenSeparation (mn : ∀ i, c.x 0 ≤ c.x i) (i r s : ℕ)
    (e : w.a i = r+(s+1)) :
    let d := offset (c.x 0) (C^[clockAt w.a i + 1 + r] (c.x 0))
    d = 0 ∨ 4 ≤ d := by
  rw [c.evenSlot i r (s+1) e]
  dsimp only [offset]
  have l := mn (i+1)
  have n := c.large 0
  have a := Nat.odd_iff.mp (c.odd 0)
  have b := Nat.odd_iff.mp (c.odd (i+1))
  by_cases z : s = 0
  · rw [z]
    norm_num
    omega
  have f := Nat.mul_le_mul_right (c.x (i+1))
    (Nat.pow_le_pow_right (by decide : 0 < 2) (show 2 ≤ s+1 by omega))
  norm_num at f
  right
  omega

end Cycle
end
end Collatz
