import CollatzFormal.IntegerClosure

namespace Collatz.Supplement
set_option maxHeartbeats 900000
set_option maxRecDepth 8000

def grid (i : ℕ) := i * 301994 / 190537
def pref (i : ℕ) := grid i - if 0 < i * 301994 % 190537 ∧ i * 301994 % 190537 < 20000 then 1 else 0
def offset (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | i+1 => 3 * offset f i + 2 ^ f i

theorem transfer (a : ℕ → ℕ) (n : ℕ) (h : ∀ i ≤ n, S a i = pref i) :
    B a n = offset pref n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [B, offset, ih (fun i hi => h i (by omega)), h n (by omega)]

theorem shortCut (x y : ℕ) (o : Odd y)
    (e : 2^pref 21*y = 3^21*x+offset pref 21)
    (l : 659372551529 ≤ x) (u : x ≤ 660384405332) : False := by
  obtain ⟨z,rfl⟩ := o
  rw [show 2^pref 21 = 8589934592 by decide +kernel,show 3^21 = 10460353203 by decide,show offset pref 21 = 50667715967 by decide +kernel] at e
  have eq : x + 17179869184*(689392508*x+2773147969) =
      11061682171 + 17179869184*(1132244091*z) := by linarith only [e]
  by_cases h : 1132244091*z ≤ 689392508*x+2773147969+37 <;> linarith only [eq,h,l,u]

theorem longCut (x y : ℕ) (o : Odd y)
    (e : 2^pref 25*y = 3^25*x+offset pref 25) : 1007494094843 ≤ x := by
  obtain ⟨z,rfl⟩ := o
  rw [show 2^pref 25 = 549755813888 by decide +kernel,show 3^25 = 847288609443 by decide,show offset pref 25 = 4834229433647 by decide +kernel] at e
  have eq : x + 1099511627776*(205948975442*x+1041419585327) =
      1007494094843 + 1099511627776*(267256387851*z) := by linarith only [e]
  by_cases h : 267256387851*z < 205948975442*x+1041419585327 <;> linarith only [eq,h,Nat.zero_le x]

theorem cap (a : ℕ → ℕ) (k s : ℕ) (pos : 0 < k) (gap : 3^k < 2^s)
    (ceiling : ∀ i < k, S a i ≤ i*s/k) : 3*B a k ≤ k*2^s := by
  rw [weighted,Finset.mul_sum]
  calc
    _ ≤ ∑ _i ∈ Finset.range k, (2:ℕ)^s := by
      apply Finset.sum_le_sum
      intro i hi
      have h := Finset.mem_range.mp hi
      have b := (Nat.le_div_iff_mul_le pos).mp (ceiling i h)
      rw [← mul_assoc, ← pow_succ', show k-1-i+1=k-i by omega]
      refine le_of_not_gt fun lt => (Nat.not_le_of_lt (Nat.pow_lt_pow_left lt pos.ne')) ?_
      rw [mul_pow,← pow_mul, Nat.mul_comm (k-i),pow_mul,← pow_mul 2,← pow_mul 2]
      calc
        _ ≤ (2^s)^(k-i)*2^(i*s) :=
          Nat.mul_le_mul (Nat.pow_le_pow_left gap.le _) (Nat.pow_le_pow_right (by decide) b)
        _ = _ := by rw [← pow_mul,← pow_add,mul_comm i,← mul_add,Nat.sub_add_cancel h.le]
    _ = _ := by simp

theorem numeric :
    let d := (2^301994 - 3^190537 : ℕ)
    3^190537 < 2^301994 ∧ d % 11190050737 = 0 ∧
    190537*2^301994 < 3*(d*1007494094843) := by decide +kernel

theorem exclude (w : Word) (len : w.k = 190537) (total : S w.a w.k = 301994)
    (ceiling : ∀ i < w.k, S w.a i ≤ grid i)
    (pre : ∀ i ≤ 25, S w.a i = pref i) : ¬ w.d ∣ B w.a w.k := by
  have gap : 3^w.k < 2^301994 := by rw [len]; exact numeric.1
  have hd : 0 < w.d := by rw [Word.d,total]; exact Nat.sub_pos_of_lt gap
  intro div
  have one := (w.q_one hd).mpr div
  have step (i : ℕ) : 2^w.a i*w.z (i+1) = 3*w.z i+1 := by rw [w.normalized hd,one]
  have e := openPath w.a w.z 25 (fun i _ => step i)
  rw [pre 25 le_rfl,transfer _ _ pre] at e
  have lo := longCut _ _ (w.oddZ hd 25) e
  have eq : w.d*w.z 0 = B w.a w.k := by
    have g := w.gq
    rw [one,mul_one] at g
    rw [← g,w.gz hd,w.top_zero]
  have bound := cap w.a w.k 301994 (by omega) gap (by rw [len] at ceiling ⊢; exact ceiling)
  rw [← eq] at bound
  have bad := (Nat.mul_le_mul_left 3 (Nat.mul_le_mul_left w.d lo)).trans bound
  rw [Word.d,total,len] at bad
  exact (not_lt_of_ge bad) numeric.2.2

theorem noCycle (w : Word) (len : w.k = 190537) (total : S w.a w.k = 301994)
    (ceiling : ∀ i < w.k, S w.a i ≤ grid i)
    (pre : ∀ i ≤ 25, S w.a i = pref i) (c : Cycle w) : False := by
  apply exclude w len total ceiling pre
  refine ⟨c.x 0, ?_⟩
  have e := openPath w.a c.x w.k (fun i _ => c.step i)
  rw [show c.x w.k = c.x 0 by simpa using c.per 0] at e
  rw [Word.d,Nat.sub_mul]
  omega

theorem actual (x : ℕ → ℕ) (step : ∀ i, x (i+1) = U (x i))
    (pre : ∀ i ≤ 25, S (fun j => v (x j)) i = pref i) : 1007494094843 ≤ x 0 := by
  have e := openPath (fun j => v (x j)) x 25 (fun i _ => by rw [step i]; exact exactStep _)
  rw [pre 25 le_rfl,transfer _ _ pre] at e
  exact longCut _ _ (by rw [show x 25 = U (x 24) from step 24]; exact oddU _) e

end Collatz.Supplement
