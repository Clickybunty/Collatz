import CollatzFormal.Cover36
namespace Collatz.R37
set_option maxHeartbeats 2500000
set_option maxRecDepth 8192

def T (n : ℕ) := if n%2=0 then n/2 else (3*n+1)/2
def run : ℕ → ℕ → ℕ
  | 0,n => n
  | j+1,n => run j (T n)

theorem runAdd (i j x : ℕ) : run (i+j) x = run j (run i x) := by
  induction i generalizing x with
  | zero => simp [run]
  | succ i ih => rw [Nat.succ_add,run,run,ih]

theorem evenRun (a y : ℕ) : run a (2^a*y) = y := by
  induction a with
  | zero => simp [run]
  | succ a ih =>
    rw [run,pow_succ',mul_assoc]
    simpa [T] using ih

theorem bitBlock (x a y : ℕ) (o : Odd x) (h : 2^(a+1)*y=3*x+1) :
    run (a+1) x = y := by
  rw [run,T,ite_eq_right (by have := Nat.odd_iff.mp o; omega),← h,pow_succ',mul_assoc]
  simpa using evenRun a y

theorem clock {w : Word} (C : Cycle w) (i : ℕ) :
    run (S w.a i) (C.x 0) = C.x i := by
  induction i with
  | zero => simp [S,run]
  | succ i ih =>
    rw [R33.nextSum,runAdd,ih]
    obtain ⟨a,e⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt (w.pos i))
    rw [e]
    exact bitBlock _ _ _ (C.odd i) (by simpa only [e] using C.step i)

theorem table29 : (List.range' 3 384).all (fun n =>
    (List.range' 46 5).all fun a => run a n != n) = true := by decide +kernel

theorem bound29 (N A : ℕ) (hn : 3 ≤ N) (l : 3^29 < 2^A)
    (u : N^29*2^A ≤ (3*N+1)^29) : N < 387 ∧ 46 ≤ A ∧ A ≤ 50 := by
  have ha : 46 ≤ A := by
    by_contra! h
    exact (by decide : ¬ 3^29 < 2^45) (lt_of_lt_of_le l
      (Nat.pow_le_pow_right (by decide) (by omega)))
  have cmp (b t : ℕ) (pb : 0 < b) (le : b ≤ N) (ht : t ≤ A)
      (bad : (3*b+1)^29 < b^29*2^t) : False := by
    have q := Nat.pow_le_pow_left (show b*(3*N+1) ≤ N*(3*b+1) by nlinarith) 29
    rw [mul_pow,mul_pow] at q
    have p := Nat.mul_le_mul_left (b^29) ((Nat.mul_le_mul_left (N^29)
      (Nat.pow_le_pow_right (by decide : 0 < 2) ht)).trans u)
    have r := Nat.mul_lt_mul_of_pos_left bad (show 0<N^29 by positivity)
    apply (not_lt_of_ge (p.trans q))
    convert r using 1
    ring
  exact ⟨by by_contra! h; exact cmp 387 46 (by decide) h ha (by decide +kernel),
    ha,by by_contra! h; exact cmp 3 51 (by decide) hn h (by decide +kernel)⟩

theorem cycle29 {w : Word} (C : Cycle w) (len : w.k=29)
    (lo : ∀ i, C.x 0 ≤ C.x i) : False := by
  have back := C.per 0
  rw [zero_add,len] at back
  have u := (R35.anchor C _ 0 29 lo).2
  simp only [zero_add,back] at u
  rw [← mul_assoc] at u
  have p := C.large 0
  have l := (canonical C.loop 0).1
  unfold Word.d at l
  rw [len] at l
  have hn : 3 ≤ C.x 0 := by have := Nat.odd_iff.mp (C.odd 0); omega
  obtain ⟨n,a,b⟩ := bound29 (C.x 0) (S w.a 29) hn (by omega)
    (Nat.le_of_mul_le_mul_right u (by omega))
  have g := List.all_eq_true.mp table29 (C.x 0) (by rw [List.mem_range'_1]; omega)
  have f := List.all_eq_true.mp g (S w.a 29) (by rw [List.mem_range'_1]; omega)
  simp [clock C 29,back] at f

end Collatz.R37
