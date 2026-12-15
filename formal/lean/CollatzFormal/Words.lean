import CollatzFormal.Definitions

namespace Collatz
def S (a : ℕ → ℕ) (n : ℕ) := ∑ i ∈ Finset.range n, a i
def B (a : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | j+1 => 3*B a j + 2^S a j

theorem weighted (a : ℕ → ℕ) (k : ℕ) :
    B a k = ∑ i ∈ Finset.range k, 3^(k-1-i)*2^S a i := by
  induction k with
  | zero => simp [B]
  | succ k ih =>
    rw [B,ih,Finset.sum_range_succ,Finset.mul_sum]
    congr 1
    · refine Finset.sum_congr rfl fun i hi => ?_
      have := Finset.mem_range.mp hi
      rw [show k+1-1-i = k-1-i+1 by omega, pow_succ]
      ring
    · simp

theorem openPath (a x : ℕ → ℕ) (k : ℕ)
    (e : ∀ i < k, 2^a i*x (i+1) = 3*x i+1) :
    2^S a k*x k = 3^k*x 0+B a k := by
  induction k with
  | zero => simp [S,B]
  | succ k ih =>
    have h := ih (fun i hi => e i (by omega))
    rw [B,show S a (k+1) = S a k+a k from Finset.sum_range_succ a k,
        pow_add,mul_assoc,e k (by omega),pow_succ]
    nlinarith

def D (a : ℕ → ℕ) (k : ℕ) : ℤ := (2:ℤ)^S a k - 3^k

theorem closure (a x : ℕ → ℕ) (k : ℕ)
    (e : ∀ i < k, 2^a i*x (i+1) = 3*x i+1) :
    x k = x 0 ↔ D a k*x 0 = B a k := by
  have h : (2:ℤ)^S a k*x k = 3^k*x 0+B a k := by exact_mod_cast openPath a x k e
  unfold D
  constructor
  · intro eq
    rw [eq] at h
    linarith
  · intro eq
    have r : (2:ℤ)^S a k*x k = 2^S a k*x 0 := by linarith
    exact_mod_cast mul_left_cancel₀ (by positivity) r

namespace Word
def rot (w : Word) (i j : ℕ) := w.a (i+j)
def top (w : Word) (i : ℕ) := B (w.rot i) w.k
def d (w : Word) := 2^S w.a w.k - 3^w.k
theorem headS (w : Word) (i n : ℕ) :
    S (w.rot i) (n+1) = S (w.rot (i+1)) n + w.a i := by
  simp [S,Finset.sum_range_succ',rot, Nat.add_assoc, Nat.add_comm 1]

theorem rotS (w : Word) (i : ℕ) : S (w.rot i) w.k = S w.a w.k := by
  induction i with
  | zero => rw [show w.rot 0 = w.a by funext j; simp [rot]]
  | succ i ih =>
    have h := w.headS i w.k
    rw [show S (w.rot i) (w.k+1) = S (w.rot i) w.k + w.rot i w.k from
      Finset.sum_range_succ _ _,ih,show w.rot i w.k = w.a i from w.per i] at h
    omega

theorem headB (w : Word) (i n : ℕ) :
    B (w.rot i) (n+1) = 3^n+2^w.a i*B (w.rot (i+1)) n := by
  induction n with
  | zero => simp [B,S]
  | succ n ih =>
    rw [B,ih,B,w.headS,pow_add,pow_succ]
    ring

theorem shift (w : Word) (i : ℕ) (hd : 0 < w.d) :
    2^w.a i*w.top (i+1) = 3*w.top i+w.d := by
  have h := w.headB i w.k
  rw [B,w.rotS] at h
  unfold top d at *
  omega

theorem oddTop (w : Word) (i : ℕ) : Odd (w.top i) := by
  have hk := w.len
  obtain ⟨n,hn⟩ := Nat.exists_eq_succ_of_ne_zero (show w.k ≠ 0 by omega)
  unfold top
  rw [hn,w.headB]
  have h : Odd (3^n : ℕ) := (show Odd (3:ℕ) by decide).pow
  obtain ⟨m,hm⟩ := Nat.exists_eq_succ_of_ne_zero (w.pos i).ne'
  rw [hm,pow_succ,mul_right_comm]
  rw [Nat.odd_iff] at *
  omega

theorem perTop (w : Word) (i : ℕ) : w.top (i+w.k) = w.top i := by
  have h : w.rot (i+w.k) = w.rot i := by
    funext j
    unfold rot
    rw [Nat.add_right_comm,w.per]
  simp [top,h]
end Word
end Collatz
