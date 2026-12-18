import CollatzFormal.Cut41

namespace Collatz.R42
open Finset R41
set_option maxHeartbeats 2400000
noncomputable section

def fullCell (a : ℕ → ℕ) (i : ℕ) := 1/2 < r a i ∧ r a i ≤ 1
def run (a : ℕ → ℕ) (b i : ℕ) := ∀ j≤b, fullCell a (i+j)
def spanA (a : ℕ → ℕ) (i j : ℕ) := S a (i+j)-S a i
def score (a : ℕ → ℕ) (b i : ℕ) := ∑ j ∈ range b, spanA a i (j+1)

theorem topCell {a : ℕ → ℕ} {l : ℕ} (h : R41.cut a l) (i : ℕ) (hi : i<l)
    (t : ¬ S a i < Nat.log 2 (3^i)) : fullCell a i := by
  refine ⟨?_,unit h hi⟩
  have v := Nat.lt_pow_succ_log_self (by decide : 1<2) (3^i)
  have f : (3:ℚ)^i < 2^(S a i+1) := by
    exact_mod_cast v.trans_le (Nat.pow_le_pow_right (by decide : 0<2) (by omega : Nat.log 2 (3^i)+1≤S a i+1))
  rw [pow_succ] at f
  unfold r
  rw [lt_div_iff₀ (by positivity)]
  linarith

theorem orderSpan {a : ℕ → ℕ} {b i j : ℕ} (u : run a b i) (v : run a b j)
    (p : r a i ≤ r a j) (s : ℕ) (hs : s≤b) :
    spanA a j s ≤ spanA a i s ∧ spanA a i s ≤ spanA a j s+1 := by
  have f := ratioShift a i s
  have g := ratioShift a j s
  have l := (u s hs).1
  have t := (v s hs).2
  have x : 1/2<r a i := by simpa using (u 0 (by omega)).1
  have y : r a j≤1 := by simpa using (v 0 (by omega)).2
  unfold spanA
  constructor
  · by_contra! h
    have d := pow_le_pow_right₀ (show (1:ℚ)≤2 by norm_num) (show S a (i+s)-S a i+1≤S a (j+s)-S a j by omega)
    rw [pow_succ] at d
    have z := mul_le_mul p d (by positivity) (show 0≤r a j by linarith)
    linarith only [f,g,z,mul_lt_mul_of_pos_right l (show (0:ℚ)<3^s by positivity),
      mul_le_mul_of_nonneg_right t (show (0:ℚ)≤3^s by positivity)]
  · by_contra! h
    have d := pow_le_pow_right₀ (show (1:ℚ)≤2 by norm_num) (show S a (j+s)-S a j+2≤S a (i+s)-S a i by omega)
    rw [pow_add] at d
    have z := mul_le_mul (show r a j≤2*r a i by linarith) d (by positivity) (by linarith)
    linarith only [f,g,z,mul_lt_mul_of_pos_right (v s hs).1 (show (0:ℚ)<3^s by positivity),
      mul_le_mul_of_nonneg_right (u s hs).2 (show (0:ℚ)≤3^s by positivity)]

theorem spread {a : ℕ → ℕ} {b i j : ℕ} (u : run a b i) (v : run a b j) :
    score a b i ≤ score a b j+b := by
  unfold score
  have t (s : ℕ) (hs : s∈range b) : spanA a i (s+1) ≤ spanA a j (s+1)+1 := by
    rcases le_total (r a i) (r a j) with h|h
    · exact (orderSpan u v h _ (mem_range.mp hs)).2
    · exact Nat.le_succ_of_le (orderSpan v u h _ (mem_range.mp hs)).1
  simpa [sum_add_distrib] using sum_le_sum t

theorem equalSpan {a : ℕ → ℕ} {b i j : ℕ} (u : run a b i) (v : run a b j)
    (e : score a b i = score a b j) : ∀ s≤b, spanA a i s=spanA a j s := by
  have aux {p q : ℕ} (l : run a b p) (h : run a b q)
      (z : r a p≤r a q) (eq : score a b p=score a b q) (s : ℕ) (hs : s≤b) :
      spanA a p s=spanA a q s := by
    cases s with
    | zero => simp [spanA]
    | succ s =>
      by_contra ne
      have g : score a b q < score a b p := sum_lt_sum
        (fun j hj => (orderSpan l h z (j+1) (mem_range.mp hj)).1)
        ⟨s,mem_range.mpr hs,lt_of_le_of_ne (orderSpan l h z _ hs).1 (Ne.symm ne)⟩
      omega
  intro s hs
  rcases le_total (r a i) (r a j) with p|p
  · exact aux u v p e s hs
  · exact (aux v u p e.symm s hs).symm

theorem spanNext (a : ℕ → ℕ) (i s : ℕ) :
    spanA a i (s+1)=spanA a i s+a (i+s) := by
  have l : S a i≤S a (i+s) := by unfold S;rw [sum_range_add];omega
  unfold spanA
  rw [← Nat.add_assoc,show S a (i+s+1)=S a (i+s)+a (i+s) from sum_range_succ _ _]
  omega

theorem pack {a x : ℕ → ℕ} {b : ℕ} (P : Finset ℕ)
    (pos : ∀ i, 0<a i) (st : ∀ i, 2^a i*x (i+1)=3*x i+1)
    (ok : ∀ i∈P, run a b i) (height : ∀ i∈P, x i<2^b)
    (inj : Set.InjOn x P) : P.card≤b+1 := by
  have unique : Set.InjOn (score a b) P := by
    intro i hi j hj e
    have t := equalSpan (ok i hi) (ok j hj) e
    let d := fun s => a (i+s)
    have h : b ≤ S d b := by
      simpa [S] using sum_le_sum (s:=range b) (f:=fun _ => 1) (g:=d) (fun s _ => pos (i+s))
    have l := Nat.pow_le_pow_right (by decide : 0<2) h
    have w (s : ℕ) (hs : s<b) : d s=a (j+s) := by
      have r := t (s+1) hs
      rw [spanNext,spanNext,t s hs.le] at r
      exact Nat.add_left_cancel r
    have f := openPath d (fun s => x (i+s)) b (fun s _ => st (i+s))
    have g := openPath d (fun s => x (j+s)) b (fun s hs => by rw [w s hs];exact st (j+s))
    apply inj hi hj
    exact R39.smallRoot (((show Nat.Coprime 2 3 by decide).pow_left (S d b)).pow_right b)
      ((height i hi).trans_le l) ((height j hj).trans_le l)
      (d:=B d b) ⟨_,f.symm⟩ ⟨_,g.symm⟩
  by_cases ne : P.Nonempty
  · obtain ⟨i,hi,least⟩ := exists_min_image P (score a b) ne
    have sub : P.image (score a b) ⊆ Icc (score a b i) (score a b i+b) := by
      intro z hz
      obtain ⟨j,hj,rfl⟩ := mem_image.mp hz
      exact mem_Icc.mpr ⟨least j hj,spread (ok j hj) (ok i hi)⟩
    have t := card_le_card sub
    rw [card_image_of_injOn unique,Nat.card_Icc] at t
    omega
  · simp [not_nonempty_iff_eq_empty.mp ne]

theorem windows {a x : ℕ → ℕ} {b l : ℕ}
    (h : R41.cut a l) (pos : ∀ i, 0<a i) (st : ∀ i, 2^a i*x (i+1)=3*x i+1)
    (high : ∀ i<l, fullCell a i → x i<2^b)
    (inj : Set.InjOn x (range l)) :
    l ≤ 2*b+1+(b+1)*((range l).filter (fun i => S a i < Nat.log 2 (3^i))).card := by
  classical
  let Z := (range l).filter (fun i => S a i < Nat.log 2 (3^i))
  let P := (range (l-b)).filter (fun i => run a b i)
  have sub : P ⊆ range l := by
    intro i hi
    have := mem_range.mp (mem_filter.mp hi).1
    exact mem_range.mpr (by omega)
  have ok (i) (hi : i∈P) := (mem_filter.mp hi).2
  have good := pack P pos st ok (fun i hi => high i (mem_range.mp (sub hi))
    (by simpa using ok i hi 0 (by omega))) (inj.mono sub)
  let Q := (range (b+1) ×ˢ Z).image (fun t => t.2-t.1)
  have cover : range (l-b) ⊆ P ∪ Q := by
    intro i hi
    by_cases q : run a b i
    · exact mem_union_left _ (mem_filter.mpr ⟨hi,q⟩)
    · unfold run at q
      push Not at q
      obtain ⟨j,hj,nj⟩ := q
      have l' : i+j<l := by have := mem_range.mp hi; omega
      have d : i+j∈Z := mem_filter.mpr ⟨mem_range.mpr l',by
        by_contra r;exact nj (topCell h _ l' r)⟩
      exact mem_union_right _ (mem_image.mpr ⟨(j,i+j),mem_product.mpr ⟨mem_range.mpr (Nat.lt_succ_of_le hj),d⟩,by simp⟩)
  have t := (card_le_card cover).trans (card_union_le P Q)
  have q : Q.card≤(b+1)*Z.card := by
    unfold Q
    exact card_image_le.trans (by rw [card_product,card_range])
  rw [card_range] at t
  change l ≤ 2*b+1+(b+1)*Z.card
  omega
theorem price {a x : ℕ → ℕ} {b l : ℕ}
    (h : R41.cut a l) (pos : ∀ i, 0<a i) (st : ∀ i, 2^a i*x (i+1)=3*x i+1)
    (height : 2*((x 0:ℚ)+l/3) ≤ 2^b)
    (inj : Set.InjOn x (range l)) :
    12*((∑ i∈range l, (2:ℚ)^Nat.log 2 (3^i)/3^i)/3-R41.cap a l)*(b+1)+2*b+1 ≥ l := by
  have high (i : ℕ) (hi : i<l) (cell : fullCell a i) : x i<2^b := by
    have e : (2:ℚ)^S a i*x i=3^i*x 0+B a i := by
      exact_mod_cast openPath a x i (fun j _ => st j)
    have f : r a i*x i=(x 0:ℚ)+R41.cap a i := by
      unfold r R41.cap
      field_simp
      linarith
    have t : R41.cap a i ≤ (i:ℚ)/3 := by
      rw [thirds]
      apply div_le_div_of_nonneg_right _ (by norm_num)
      simpa using sum_le_sum (s:=range i) (g:=fun _ => (1:ℚ))
        (fun j hj => R41.unit h (lt_trans (mem_range.mp hj) hi))
    have v : (x i:ℚ)<2^b := by
      have g := mul_le_mul_of_nonneg_right cell.1.le (Nat.cast_nonneg (α:=ℚ) (x i))
      linarith only [e,f,t,g,height,show (i:ℚ)<l by exact_mod_cast hi]
    exact_mod_cast v
  have m := windows h pos st high inj
  have v : (l:ℚ) ≤ 2*b+1+((b:ℚ)+1)*(((range l).filter (fun i => S a i < Nat.log 2 (3^i))).card:ℚ) := by
    exact_mod_cast m
  linarith only [v,mul_le_mul_of_nonneg_right (R41.lossTotal h) (show (0:ℚ)≤b+1 by positivity)]
end
end Collatz.R42
