import Search
import Mathlib.Data.Nat.ModEq

namespace Collatz.Batch002
open Supplement Batch001 R47 R48
set_option maxHeartbeats 3000000
set_option maxRecDepth 8000

theorem transport (n d x y c a r : ℕ) (odd : Odd y)
    (e : 2^d*y = 3^n*x+c) (off : c ≡ a [MOD 2^(d+1)])
    (cert : 3^n*r+a ≡ 2^d [MOD 2^(d+1)]) :
    x ≡ r [MOD 2^(d+1)] := by
  obtain ⟨z,rfl⟩ := odd
  have h : 3^n*x+c ≡ 2^d [MOD 2^(d+1)] := by
    rw [← e, show 2^d*(2*z+1) = 2^d + 2^(d+1)*z by ring]
    exact Nat.add_mul_mod_self_left _ _ _
  have cop : Nat.Coprime (2^(d+1)) (3^n) :=
    ((show Nat.Coprime 2 3 by decide).pow_left _).pow_right _
  exact Nat.ModEq.cancel_left_of_coprime cop.gcd_eq_one (off.add_right_cancel (h.trans cert.symm))

def valid (x : ℕ) : List (ℕ × ℕ) → Bool
  | [] => true
  | (a,y)::t => decide (2^a*y=3*x+1 ∧ y%2=1) && valid y t

def weight : List (ℕ × ℕ) → ℕ
  | [] => 0
  | (a,_)::t => a + weight t

theorem follow (w : Word) (x : ℕ → ℕ) (step : ∀ i, 2^w.a i*x (i+1)=3*x i+1)
    (odd : ∀ i, Odd (x i)) (t : List (ℕ × ℕ)) (i : ℕ) (h : valid (x i) t = true) :
    S w.a (i+t.length) = S w.a i + weight t := by
  induction t generalizing i with
  | nil => simp [weight]
  | cons p t ih =>
    obtain ⟨a,y⟩ := p
    simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at h
    have l := uniqueStep (odd (i+1)) (step i)
    have r := uniqueStep (Nat.odd_iff.mpr h.1.2) h.1.1
    have ay := l.1.trans r.1.symm
    have xy := l.2.trans r.2.symm
    have u := ih (i+1) (by rw [xy]; exact h.2)
    have s : S w.a (i+1) = S w.a i + w.a i := Finset.sum_range_succ _ _
    rw [List.length_cons, show i+(t.length+1) = i+1+t.length by omega, u,s,weight,ay]
    omega

def Ceiling (w : Word) := ∀ i < w.k, S w.a i ≤ grid i

theorem capA (w : Word) (k : w.k=190537) (s : S w.a w.k=301994)
    (ceil : Ceiling w) : 0 < w.d ∧ B w.a w.k < w.d*(984572842736+1) := by
  have gap : 3^w.k < 2^301994 := by rw [k]; exact numeric.1
  constructor
  · rw [Word.d,s]; exact Nat.sub_pos_of_lt gap
  · have bound := cap w.a w.k 301994 (by omega) gap (by
      unfold Ceiling grid at ceil
      rw [k] at ceil ⊢
      exact ceil)
    have lim : 190537*2^301994 < 3*((2^301994-3^190537)*(984572842736+1)) := by decide +kernel
    rw [Word.d,s,k]
    rw [k] at bound
    exact Nat.lt_of_mul_lt_mul_left (bound.trans_lt lim)

theorem exclude (w : Word) (n d a r H : ℕ)
    (budget : 0 < w.d ∧ B w.a w.k < w.d*(H+1))
    (depth : S w.a n=d) (off : B w.a n ≡ a [MOD 2^(d+1)])
    (cert : 3^n*r+a ≡ 2^d [MOD 2^(d+1)])
    (avoid : ∀ x : ℕ → ℕ, (∀ i, 2^w.a i*x (i+1)=3*x i+1) → (∀ i, Odd (x i)) →
      x 0 ≤ H → x 0 ≡ r [MOD 2^(d+1)] → False) :
    ¬ w.d ∣ B w.a w.k := by
  intro div
  have hd := budget.1
  have one := (w.q_one hd).mpr div
  have step (i : ℕ) : 2^w.a i*w.z (i+1) = 3*w.z i+1 := by rw [w.normalized hd,one]
  have e := openPath w.a w.z n (fun i _ => step i)
  rw [depth] at e
  have g := w.gq
  rw [one,mul_one] at g
  have eq : w.d*w.z 0 = B w.a w.k := by rw [← g,w.gz hd,w.top_zero]
  have upper : w.z 0 ≤ H := Nat.le_of_lt_succ (Nat.lt_of_mul_lt_mul_left (eq.le.trans_lt budget.2))
  exact avoid _ step (w.oddZ hd) upper (transport _ _ _ _ _ _ _ (w.oddZ hd n) e off cert)

theorem lower {x r M : ℕ} (h : x ≡ r [MOD M]) (l : r < M) : r ≤ x :=
  h.symm.le_of_lt_add (by omega)

theorem uniqueLift {x r M : ℕ} (h : x ≡ r [MOD M]) (l : r < M) (u : x < r+M) :
    x = r := le_antisymm (h.le_of_lt_add u) (h.symm.le_of_lt_add (by omega))

theorem recover (w : Word) (k : w.k=190537) (s : S w.a w.k=301994)
    (ceil : Ceiling w) (n d a r : ℕ) (t : List (ℕ × ℕ))
    (depth : S w.a n=d) (off : B w.a n ≡ a [MOD 2^(d+1)])
    (cert : 3^n*r+a ≡ 2^d [MOD 2^(d+1)]) (small : r < 2^(d+1))
    (lift : 984572842736 < r+2^(d+1)) (ok : valid r t = true)
    (stop : t.length < 190537 ∧ grid t.length < weight t) :
    ¬ w.d ∣ B w.a w.k := by
  refine exclude w n d a r _ (capA w k s ceil) depth off cert ?_
  intro x step odd upper cong
  have eq := uniqueLift cong small (upper.trans_lt lift)
  have f := follow w x step odd t 0 (by rw [eq]; exact ok)
  simp only [zero_add,show S w.a 0 = 0 by simp [S]] at f
  exact stop.2.not_ge (f ▸ ceil t.length (by rw [k]; exact stop.1) : weight t ≤ grid t.length)

noncomputable section
variable {w : Word} (c : Cycle w)

theorem coarse (mn : ∀ i, c.x 0 ≤ c.x i) (b : ℕ) :
    w.k ≤ b+1+(c.x 0-1)/(2*3^b)+(b+27)*rises c+29*misses c := by
  unfold rises misses
  linarith only [runCover c (c.x 0) b mn, (highGaps c mn).1]

theorem coupled (mn : ∀ i, c.x 0 ≤ c.x i) (big : 4000000 ≤ c.x 0)
    (n d a r b : ℕ) (dep : S w.a n=d) (off : B w.a n ≡ a [MOD 2^(d+1)])
    (cert : 3^n*r+a ≡ 2^d [MOD 2^(d+1)]) (small : r < 2^(d+1))
    (top : c.x 0 < r+2^(d+1)) :
    10036182*w.k+39900 ≤ 10816890*(b+1+(r-1)/(2*3^b)+(b+15)*rises c+17*misses c) := by
  have e := openPath w.a c.x n (fun i _ => c.step i)
  rw [dep] at e
  have eq := uniqueLift (transport _ _ _ _ _ _ _ (c.odd n) e off cert) small top
  have h := load c mn big b
  rw [eq] at h
  exact h
end
end Collatz.Batch002
