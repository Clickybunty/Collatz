import CollatzFormal.Groups
import CollatzFormal.Locations

open Real
noncomputable section
namespace Collatz
def widthLog {w : Word} (r : Loop w) (u v : ℕ) := height r v-height r u
def lengthL (w : Word) (u v : ℕ) := Nat.log 3 ((w.z v-w.z u)/2)+1
def periodT (w : Word) := w.k / Nat.gcd (S w.a w.k) w.k

theorem T01 {w : Word} (r : Loop w) (pr : Primitive w)
    (u v : ℕ) (b : ∀ i, r.x u ≤ r.x i ∧ r.x i ≤ r.x v)
    (J : ℕ) (hj : 0 < J)
    (low : 1 ≤ widthLog r u v + 1/J + excess w)
    (high : widthLog r u v + 1/J + excess w < 2) :
    log ((w.k:ℝ)/J)/log 2 ≤ ((lengthL w u v:ℝ)+1)*
      (widthLog r u v-1+2/J+excess w+1/periodT w) := by
  let L := lengthL w u v
  let H := widthLog r u v
  let E := excess w
  have hd := (canonical r 0).1
  have pq : (0:ℚ) < w.q := by exact_mod_cast w.qp hd
  have hz (i : ℕ) : w.z u ≤ w.z i ∧ w.z i ≤ w.z v := by
    have e := b i
    rw [(canonical r u).2,(canonical r i).2,(canonical r v).2,
        div_le_div_iff_of_pos_right pq,div_le_div_iff_of_pos_right pq] at e
    exact_mod_cast e
  have mono (i j : ℕ) (e : r.x i ≤ r.x j) : height r i ≤ height r j :=
    div_le_div_of_nonneg_right (log_le_log (by exact_mod_cast r.pos i) (by exact_mod_cast e))
      (log_pos (by norm_num)).le
  obtain ⟨d,h⟩ := driftBounds r
  let f (i : Fin w.k) := Int.fract ((i.val:ℝ)*w.avg)
  let off (i : Fin w.k) := ⌊(i.val:ℝ)*w.avg⌋
  let g (i : Fin w.k) : Fin J :=
    ⟨⌊f i*J⌋₊,(Nat.floor_lt (mul_nonneg (Int.fract_nonneg _) (by positivity))).mpr
      (by have p : f i < 1 := Int.fract_lt_one _
          exact (mul_lt_mul_of_pos_right p (by positivity : (0:ℝ)<J)).trans_eq (one_mul _))⟩
  let left (a : Fin J) := (a.val:ℝ)/J
  have cells (i : Fin w.k) : left (g i) ≤ f i ∧ f i < left (g i)+1/J := by
    have jp : (0:ℝ) < J := by positivity
    unfold left
    rw [div_le_iff₀ jp,← add_div,lt_div_iff₀ jp]
    exact ⟨Nat.floor_le (mul_nonneg (Int.fract_nonneg _) jp.le),Nat.lt_floor_add_one _⟩
  let n (i : Fin w.k) (j : Fin (L+1)) : ℤ := S w.a (i.val+j.val)-off i
  let c (j : Fin (L+1)) := (j.val:ℝ)*w.avg+1/J+(d-height r u)+E
  let top (a : Fin J) (j : Fin (L+1)) := left a + c j
  have inj (i i' : Fin w.k) (_ : g i = g i') (e : n i = n i') : i = i' := by
    apply Fin.ext
    apply w.windows hd pr _ _ hz _ _ i.isLt i'.isLt
    intro m hm
    change m < L at hm
    have a := congrFun e ⟨m,by omega⟩
    have y := congrFun e ⟨m+1,by omega⟩
    simp only [n] at a y
    have ss (p : ℕ) : S w.a (p+(m+1)) = S w.a (p+m)+w.a (p+m) := by
      rw [← Nat.add_assoc]; exact Finset.sum_range_succ _ _
    rw [ss,ss] at y
    omega
  have span (i : Fin w.k) (j : Fin (L+1)) :
      top (g i) j-(1+(H-1+1/J+E)) ≤ n i j ∧ (n i j:ℝ) ≤ top (g i) j := by
    have hh := h (i.val+j.val)
    have a := mono u _ (b (i.val+j.val)).1
    have z := mono _ v (b (i.val+j.val)).2
    have cc := cells i
    unfold drift at hh
    unfold top c n H widthLog E
    unfold f Int.fract at cc
    unfold off
    push_cast at hh ⊢
    constructor <;> linarith
  have sh (i : Fin w.k) (j : Fin (L+1)) :
      0 ≤ (i.val:ℝ)*w.avg+c j-off i-top (g i) j ∧
      (i.val:ℝ)*w.avg+c j-off i-top (g i) j ≤ 1/J := by
    have cc := cells i
    unfold f Int.fract at cc
    unfold top off
    constructor <;> linarith
  have t := groupCount (A := S w.a w.k) (show 0 < w.k by have := w.len; omega)
    hj g n inj top (H-1+1/J+E) (by unfold H E; linarith) (by unfold H E; linarith) span c off sh
  push_cast at t
  unfold H E at t
  unfold periodT
  exact t.trans_eq (by ring)
end Collatz
