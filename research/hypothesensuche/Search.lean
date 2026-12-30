import PrefixA
import CollatzFormal.Gaps48
import CollatzFormal.Quota47

namespace Collatz.Batch001
open Supplement R46 R47 R48
set_option maxHeartbeats 2000000
set_option maxRecDepth 8000

def residue (c : ℕ) :=
  (2199023255552 + 4398046511103 * 2288108718169 * c) % 4398046511104

theorem localBound (c x y : ℕ) (odd : Odd y)
    (e : 2^41*y = 3^26*x+c) : residue c ≤ x := by
  obtain ⟨z,rfl⟩ := odd
  rw [show (2:ℕ)^41 = 2199023255552 by decide,
      show (3:ℕ)^26 = 2541865828329 by decide] at e
  have eq : 2199023255552 + 4398046511103 * 2288108718169 * c +
      4398046511104 * (2288108718169*z + 1144054359084) =
      x + 4398046511104 * (1322420158025*x + 2288108718169*c) := by
    linarith only [e]
  have h := congrArg (fun t : ℕ => t % 4398046511104) eq
  simp only [Nat.add_mul_mod_self_left] at h
  unfold residue
  exact h.le.trans (Nat.mod_le _ _)

theorem sieve (w : Word) (len : w.k = 190537) (total : S w.a w.k = 301994)
    (ceiling : ∀ i < w.k, S w.a i ≤ grid i)
    (depth : S w.a 26 = 41) (cut : 984572842736 < residue (B w.a 26)) :
    ¬ w.d ∣ B w.a w.k := by
  have gap : 3^w.k < 2^301994 := by rw [len]; exact numeric.1
  have hd : 0 < w.d := by rw [Word.d,total]; exact Nat.sub_pos_of_lt gap
  intro div
  have one := (w.q_one hd).mpr div
  have step (i : ℕ) : 2^w.a i*w.z (i+1) = 3*w.z i+1 := by rw [w.normalized hd,one]
  have e := openPath w.a w.z 26 (fun i _ => step i)
  rw [depth] at e
  have lo : 984572842737 ≤ w.z 0 := cut.trans_le (localBound _ _ _ (w.oddZ hd 26) e)
  have eq : w.d*w.z 0 = B w.a w.k := by
    have g := w.gq
    rw [one,mul_one] at g
    rw [← g,w.gz hd,w.top_zero]
  have bound := cap w.a w.k 301994 (by omega) gap (by rw [len] at ceiling ⊢; exact ceiling)
  rw [← eq] at bound
  have bad := (Nat.mul_le_mul_left 3 (Nat.mul_le_mul_left w.d lo)).trans bound
  rw [Word.d,total,len] at bad
  exact (not_lt_of_ge bad) (by decide +kernel)

noncomputable section
variable {w : Word} (c : Cycle w)
def rises := count (rise c (c.x 0)) 0 w.k
def misses := count (missed c) 0 w.k

theorem rare (mn : ∀ i,c.x 0 ≤ c.x i) (big : 4000000 ≤ c.x 0) :
    10816890 * count (next29 (virtualVisit c)) 0 w.k + 3325 ≤ 65059*w.k := by
  have l : 2^25781 < 3^16266 := by decide +kernel
  have a := (sector c mn (by omega) (by decide : 0<16266) (Or.inl l)).1 l
  have v := (phaseBound c mn big).1
  have h := decomposition c mn
  have s := splitCount c
  have p := w.len
  by_cases z : count (next29 (virtualVisit c)) 0 w.k = 0
  · omega
  · have eq : 8*w.k = 5*total w.a 0 w.k + count (virtualVisit c) 0 w.k +
        count (next29 (virtualVisit c)) 0 w.k := by omega
    linarith only [eq,v,show 25781*w.k+1 ≤ 16266*total w.a 0 w.k from a]

theorem load (mn : ∀ i,c.x 0 ≤ c.x i) (big : 4000000 ≤ c.x 0) (b : ℕ) :
    10036182*w.k + 39900 ≤ 10816890 *
      (b+1+(c.x 0-1)/(2*3^b)+(b+15)*rises c+17*misses c) := by
  have h := runCover c (c.x 0) b mn
  have g := (highGaps c mn).2
  have r := rare c mn big
  unfold rises misses
  linarith only [h,g,r]
end
end Collatz.Batch001
