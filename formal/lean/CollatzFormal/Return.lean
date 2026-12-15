import CollatzFormal.RelativeGap
import CollatzFormal.ModelCheck

namespace Collatz.Cycle
variable {w : Word} (c : Cycle w)

/-- A04 with the exact ordinary time measured from the preceding odd state. -/
theorem viaDouble (u i : ℕ) (mn : ∀ j, c.x u ≤ c.x j) (e : c.x (i+1) = c.x u) :
    2 ≤ w.a i ∧ c.x u < c.x i ∧ 2^w.a i*c.x u = 3*c.x i+1 ∧
    C^[w.a i] (c.x i) = 2*c.x u ∧ C (2*c.x u) = c.x u := by
  have d := directions (c.large i) (w.pos i) (c.step i)
  have a : 2 ≤ w.a i := by
    have := mn i
    have := w.pos i
    omega
  have f := c.step i
  rw [e] at f
  refine ⟨a,e ▸ d.2.mpr a,f,?_,by simp [C]⟩
  have half (j n : ℕ) : C^[j] (2^j*n) = n := by
    induction j with
    | zero => simp
    | succ j ih =>
      rw [Function.iterate_succ_apply, pow_succ, mul_right_comm]
      simpa [C] using ih
  obtain ⟨j,hj⟩ := Nat.exists_eq_add_of_le (show 1 ≤ w.a i by omega)
  rw [hj,add_comm,Function.iterate_succ_apply,
    show C (c.x i) = 3*c.x i+1 by simp [C,Nat.odd_iff.mp (c.odd i)],
    ← f,hj,add_comm 1,pow_succ,mul_assoc,half]

/-- A return with exponent two separates the two incoming sources. -/
theorem sourceGap (u m i : ℕ) (b : ∀ j, c.x u ≤ c.x j ∧ c.x j ≤ c.x m)
    (e : c.x (i+1) = c.x u) (a : w.a i = 2) :
    ∃ p, c.x (p+1) = c.x m ∧ w.a p = 1 ∧
      3*c.x p + 4*c.x u = 3*c.x i + 2*c.x m ∧
      3*(c.x i:ℝ) + 2*gap*c.x u < 3*(c.x p:ℝ) := by
  obtain ⟨_,p,hp,ap,_⟩ := c.maximum m (fun j => (b j).2)
  have f := c.step i
  have g := c.step p
  rw [a,e] at f
  rw [ap,hp] at g
  have eq : 3*c.x p + 4*c.x u = 3*c.x i + 2*c.x m := by norm_num at f g; omega
  refine ⟨p,hp,ap,eq,?_⟩
  have r : 3*(c.x p:ℝ) + 4*c.x u = 3*(c.x i:ℝ) + 2*c.x m := by exact_mod_cast eq
  linarith [T03 c u m b]

/-- The suffix from the maximum must finance the full gap and its own additive term. -/
theorem suffixGap (u m h : ℕ) (b : ∀ j, c.x u ≤ c.x j ∧ c.x j ≤ c.x m)
    (e : c.x (m+h) = c.x u) :
    (3:ℝ)^h * ((2+gap)*c.x u) + B (fun j => w.a (m+j)) h <
      (2:ℝ)^S (fun j => w.a (m+j)) h * c.x u := by
  have f := openPath (fun j => w.a (m+j)) (fun j => c.x (m+j)) h
    (fun j _ => by simpa only [Nat.add_assoc] using c.step (m+j))
  simp only [e,Nat.add_zero] at f
  have r : (2:ℝ)^S (fun j => w.a (m+j)) h * c.x u =
      (3:ℝ)^h * c.x m + B (fun j => w.a (m+j)) h := by exact_mod_cast f
  rw [r]
  linarith only [mul_lt_mul_of_pos_left (T03 c u m b) (by positivity : (0:ℝ) < 3^h)]

theorem binaryOfLow (u m : ℕ) (b : ∀ j, c.x u ≤ c.x j ∧ c.x j ≤ c.x m)
    (low : 27*c.x m + 37 < 64*c.x u) (t : ℕ) : w.a t = 1 ∨ w.a t = 2 := by
    have h := w.pos t
    by_contra! h'
    have d := Nat.mul_le_mul_right (c.x u)
      (Nat.pow_le_pow_right (by decide : 0 < 2) (show 3 ≤ w.a t by omega))
    have g := c.maxPower u m b t
    norm_num at d
    omega

private theorem fourthSource (u m i d : ℕ) (b : ∀ j, c.x u ≤ c.x j ∧ c.x j ≤ c.x m)
    (low : 27*c.x m + 37 < 64*c.x u) (eq : d = 27*c.x i + 23)
    (small : 2*d < 27*(3*c.x u+1)+46) : ∃ t : ℕ, 4*d = 81*t+119 := by
  obtain ⟨t,ht⟩ := c.pred i
  have f := c.step t
  rw [ht] at f
  rcases c.binaryOfLow u m b low t with a|a
  · rw [a,pow_one] at f
    linarith only [eq,small,f,(b t).1]
  rw [a] at f
  norm_num at f
  exact ⟨c.x t,by linarith only [eq,f]⟩

/-- Below the height of three consecutive descents the terminal pattern fixes
the minimum modulo 108. No bound on the length is assumed. -/
theorem terminalClass (u m : ℕ) (b : ∀ j, c.x u ≤ c.x j ∧ c.x j ≤ c.x m)
    (low : 27*c.x m + 37 < 64*c.x u) :
    c.x u % 108 = 91 ∧ ∃ i j l, c.x (i+1) = c.x u ∧ c.x (j+1) = c.x i ∧
      c.x (l+1) = c.x j ∧ w.a i = 2 ∧ w.a j = 2 ∧ w.a l = 1 := by
  have mn := fun t => (b t).1
  have bin := c.binaryOfLow u m b low
  obtain ⟨i,hi⟩ := c.pred u
  obtain ⟨j,hj⟩ := c.pred i
  obtain ⟨l,hl⟩ := c.pred j
  have ai : w.a i = 2 := by
    have := (c.viaDouble u i mn hi).1
    rcases bin i with h|h <;> omega
  have f := c.step i
  have g := c.step j
  have h := c.step l
  rw [hi,ai] at f
  rw [hj] at g
  rw [hl] at h
  norm_num at f
  have aj : w.a j = 2 := by
    rcases bin j with a|a
    · rw [a,pow_one] at g
      have := mn j
      omega
    exact a
  rw [aj] at g
  norm_num at g
  have al : w.a l = 1 := by
    rcases bin l with a|a
    · exact a
    rw [a] at h
    norm_num at h
    have := (b l).2
    omega
  rw [al,pow_one] at h
  refine ⟨?_,i,j,l,hi,hj,hl,ai,aj,al⟩
  have r := (c.minimum u mn).2.1
  omega

theorem upperSource (u m : ℕ) (b : ∀ j, c.x u ≤ c.x j ∧ c.x j ≤ c.x m)
    (low : 27*c.x m + 37 < 64*c.x u) (tight : 4*c.x m < 9*c.x u + 5) :
    ∃ t : ℕ, 64*c.x m = 81*t+119 := by
  have n := (c.terminalClass u m b low).1
  have big := c.J06 u m b
  obtain ⟨am,p,hp,ap,_⟩ := c.maximum m (fun j => (b j).2)
  have bin := c.binaryOfLow u m b low
  have g := c.step p
  rw [hp,ap,pow_one] at g
  obtain ⟨r,hr⟩ := c.pred p
  obtain ⟨s,hs⟩ := c.pred r
  have h := c.step r
  have j := c.step s
  rw [hr] at h
  rw [hs] at j
  have ar : w.a r = 2 := by
    rcases bin r with a|a
    · rw [a,pow_one] at h
      have := (b r).1
      omega
    exact a
  rw [ar] at h
  norm_num at h
  have as' : w.a s = 1 := by
    rcases bin s with a|a
    · exact a
    rw [a] at j
    norm_num at j
    linarith only [g,h,j,(b s).2,big,c.large u,n,
      Nat.mod_le (c.x u) 108]
  rw [as',pow_one] at j
  have eq : 16*c.x m = 27*c.x s + 23 := by linarith only [g,h,j]
  obtain ⟨t,ht⟩ := c.fourthSource u m s _ b low eq (by linarith only [tight,c.large u])
  exact ⟨t,by linarith only [ht]⟩

theorem lowerSource (u m : ℕ) (b : ∀ j, c.x u ≤ c.x j ∧ c.x j ≤ c.x m)
    (low : 27*c.x m + 37 < 64*c.x u) : ∃ t : ℕ, 128*c.x u = 81*t+119 := by
  obtain ⟨_,i,j,l,hi,hj,hl,ai,aj,al⟩ := c.terminalClass u m b low
  have f := c.step i
  have g := c.step j
  have h := c.step l
  rw [hi,ai] at f
  rw [hj,aj] at g
  rw [hl,al] at h
  norm_num at f g h
  have eq : 32*c.x u = 27*c.x l+23 := by linarith only [f,g,h]
  obtain ⟨t,ht⟩ := c.fourthSource u m l _ b low eq (by linarith)
  exact ⟨t,by linarith only [ht]⟩

private theorem nextTwo (u m i : ℕ) (b : ∀ j, c.x u ≤ c.x j ∧ c.x j ≤ c.x m)
    (low : 27*c.x m + 37 < 64*c.x u)
    (high : 2*c.x m < 3*c.x i+1) (small : 9*c.x i+7 < 16*c.x u) :
    ∃ t : ℕ, 3*c.x i+1 = 16*t+12 := by
  have f := c.step i
  have g := c.step (i+1)
  have a : w.a i = 2 := by
    rcases c.binaryOfLow u m b low i with a|a
    · rw [a,pow_one] at f
      linarith only [f,high,(b (i+1)).2]
    exact a
  rw [a] at f
  norm_num at f
  rcases c.binaryOfLow u m b low (i+1) with d|d
  · rw [d,pow_one] at g
    have := Nat.odd_iff.mp (c.odd (i+1+1))
    exact ⟨c.x (i+1) / 4,by omega⟩
  rw [d] at g
  norm_num at g
  linarith only [f,g,small,(b (i+1+1)).1]

private theorem combine (δ a b x y : ℕ) (p : 64*δ+81*a = 81*b)
    (q : 9*δ+64*x = 64*y+3) : δ % 5184 = 4779 := by
  have e : (δ:ℤ) = 81*(49*(δ:ℤ)-62*((b:ℤ)-a)) := by
    have r : 64*(δ:ℤ)+81*a = 81*b := by exact_mod_cast p
    linarith
  obtain ⟨t,ht⟩ : ∃ t : ℤ, (δ:ℤ) = 81*t := ⟨_,e⟩
  have r : 9*(δ:ℤ)+64*x = 64*y+3 := by exact_mod_cast q
  have s : t = 64*(41*((y:ℤ)-x)-467*t+1)+59 := by linarith only [r,ht]
  have z : (δ:ℤ) = 5184*(41*((y:ℤ)-x)-467*t+1)+4779 := by linarith only [ht,s]
  clear p q r e ht s
  omega

theorem lowOfTight (u m : ℕ) (b : ∀ j, c.x u ≤ c.x j ∧ c.x j ≤ c.x m)
    (tight : 4*c.x m < 9*c.x u + 5) : 27*c.x m + 37 < 64*c.x u := by
  have big := c.J06 u m b
  have mn := fun i => (b i).1
  have o := (c.minimum u mn).2.1
  obtain ⟨i,hi⟩ := c.pred u
  have a := (c.viaDouble u i mn hi).1
  have two : w.a i = 2 := by
    by_contra h
    have d := Nat.mul_le_mul_right (c.x u)
      (Nat.pow_le_pow_right (by decide : 0 < 2) (show 3 ≤ w.a i by omega))
    have g := c.maxPower u m b i
    norm_num at d
    omega
  have f := c.step i
  rw [hi,two] at f
  norm_num at f
  have bound : 19 ≤ c.x u := by omega
  have sharpen : 4*c.x m ≤ 9*c.x u + 1 := by omega
  linarith only [bound,sharpen]

theorem narrowResidue (u m : ℕ) (b : ∀ j, c.x u ≤ c.x j ∧ c.x j ≤ c.x m)
    (tight : 4*c.x m < 9*c.x u + 5) :
    (c.x m - 2*c.x u) % 5184 = 4779 := by
  have low := c.lowOfTight u m b tight
  have big := c.J06 u m b
  have f := c.step u
  have g := c.step m
  rw [(c.minimum u (fun i => (b i).1)).1,pow_one] at f
  have am := (c.maximum m (fun i => (b i).2)).1
  have two : w.a m = 2 := by rcases c.binaryOfLow u m b low m with a|a <;> omega
  rw [two] at g
  norm_num at g
  obtain ⟨x,hx⟩ := c.nextTwo u m (u+1) b low (by linarith only [f,tight])
    (by linarith only [f,low,big])
  obtain ⟨y,hy⟩ := c.nextTwo u m (m+1) b low (by linarith only [g])
    (by linarith only [g,low])
  obtain ⟨a,ha⟩ := c.lowerSource u m b low
  obtain ⟨d,hd⟩ := c.upperSource u m b low tight
  have e := Nat.sub_add_cancel (show 2*c.x u ≤ c.x m by linarith only [big])
  exact combine _ a d x y (by linarith only [e,ha,hd]) (by linarith only [e,f,g,hx,hy])

theorem narrowMinimum (u m : ℕ) (b : ∀ j, c.x u ≤ c.x j ∧ c.x j ≤ c.x m)
    (tight : 4*c.x m < 9*c.x u + 5) : 19115 ≤ c.x u := by
  have h := c.narrowResidue u m b tight
  have big := c.J06 u m b
  have o := (c.minimum u (fun i => (b i).1)).2.1
  omega

private theorem minimumCRT (n t x : ℕ) (p : 128*n = 81*t+119) (q : 9*n = 32*x+19) :
    n % 2592 = 1819 := by
  have f : 128*(n:ℤ) = 81*t+119 := by exact_mod_cast p
  have g : 9*(n:ℤ) = 32*x+19 := by exact_mod_cast q
  have e : (n:ℤ) = 2592*(118*(t:ℤ)-663*x-221)+1819 := by linarith only [f,g]
  clear p q f g
  omega

theorem narrowMinimumClass (u m : ℕ) (b : ∀ j, c.x u ≤ c.x j ∧ c.x j ≤ c.x m)
    (tight : 4*c.x m < 9*c.x u + 5) :
    c.x u % 2592 = 1819 ∧ 19963 ≤ c.x u := by
  have low := c.lowOfTight u m b tight
  have mn := c.narrowMinimum u m b tight
  have f := c.step u
  rw [(c.minimum u (fun i => (b i).1)).1,pow_one] at f
  obtain ⟨x,hx⟩ := c.nextTwo u m (u+1) b low (by linarith only [f,tight])
    (by linarith only [f,mn])
  obtain ⟨t,ht⟩ := c.lowerSource u m b low
  have h := minimumCRT _ t x ht (by linarith only [f,hx])
  clear ht hx f
  exact ⟨h,by omega⟩
end Collatz.Cycle
