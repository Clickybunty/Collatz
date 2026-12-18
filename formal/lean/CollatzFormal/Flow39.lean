import CollatzFormal.Conflict39
import CollatzFormal.Memory37

namespace Collatz.R39
open R37 Finset

def weights : List ℤ := [0,0,2,0,31,16,0,0,40,0,14,0,0,29,0,0,15,26,0,0,39,0,17,0,0,0,65,0,14,2,0,3,0,0,0,24,0,0,2,0,64,0,0,0,26,0,0,17,0,3,0,0,0,48,0,0,14,0,15,0,0,0,24,0,15,2,0,39,0,0,0,41,0,0,17,0,42,0,0,0,89]
def F (x : ℕ) := weights[x%81]?.getD 0
def delta (a x : ℕ) := F ((3*x+1)/2^a)-F x
def floorCost (a : ℕ) (g : List ℕ) : ℤ :=
  g.foldr (fun x z => min (delta a x) z) 90
def score (d : Data) : ℕ → ℤ
  | 0 => 0
  | n+1 => score d n + floorCost (d.a n) (d.grid n)

theorem floorLe (a x : ℕ) (g : List ℕ) (h : x ∈ g) :
    floorCost a g ≤ delta a x := by
  induction g with
  | nil => simp at h
  | cons y ys ih =>
    change min (delta a y) (floorCost a ys) ≤ _
    rcases List.mem_cons.mp h with rfl|e
    · exact min_le_left _ _
    · exact (min_le_right _ _).trans (ih e)

theorem scoreLe (d : Data) (n : ℕ) (x : ℕ → ℕ)
    (mem : ∀ i<n, x i ∈ d.grid i) (depth : ∀ i<n, v (x i)=d.a i) :
    score d n ≤ ∑ i ∈ range n, (F (U (x i))-F (x i)) := by
  induction n with
  | zero => simp [score]
  | succ n ih =>
    rw [score,sum_range_succ]
    refine add_le_add (ih (fun i h => mem i (by omega)) (fun i h => depth i (by omega))) ?_
    unfold U
    rw [depth n (by omega)]
    exact floorLe _ _ _ (mem n (by omega))

theorem flowCut (d : Data) (pos : 0 < score d d.k) {w : Word} (c : Cycle w)
    (len : d.k=w.k) (word : ∀ i<w.k, w.a i=d.a i)
    (mem : ∀ i<w.k, c.x i ∈ d.grid i) : False := by
  rw [len] at pos
  have h := scoreLe d w.k c.x mem (fun i hi =>
    (uniqueStep (c.odd _) (c.step i)).1.symm.trans (word i hi))
  rw [sum_sub_distrib,moment c F,sub_self] at h
  exact (not_lt_of_ge h) pos

end Collatz.R39
