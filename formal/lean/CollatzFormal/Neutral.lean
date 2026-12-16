import CollatzFormal.OffsetMass
import CollatzFormal.Stronger

open Finset
namespace Collatz.R29

def hits (w : Word) (u v : ℕ) :=
  (range w.k).filter fun i => S (w.rot u) i + 2 ≤ S (w.rot v) i

def losses (w : Word) (u v : ℕ) :=
  (range w.k).filter fun i => S (w.rot v) i ≤ S (w.rot u) i

variable {w : Word} (c : Cycle w) (u v : ℕ)

theorem orbit (i j : ℕ) : U^[j] (c.x i) = c.x (i+j) := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Function.iterate_succ_apply',ih,← Nat.add_assoc]
    exact (uniqueStep (c.odd _) (c.step _)).2.symm

theorem neutralGap {t b : ℕ} (limit : t+b < w.k)
    (bounds : ∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x v)
    (run : ∀ i ≤ b, S (w.rot v) (t+i) = S (w.rot u) (t+i)+1) :
    2*3^b ≤ c.x v-c.x u := by
  let s : Schedule := ⟨w.rot (u+t),fun _ => w.pos _⟩
  have eq (i : ℕ) (hi : i < b) : w.a (v+t+i) = w.a (u+t+i) := by
    have e := run (i+1) hi
    have f := run i hi.le
    have step (z) : S (w.rot z) (t+(i+1)) = S (w.rot z) (t+i)+w.a (z+t+i) := by
      simp only [S,← Nat.add_assoc t i 1,sum_range_succ,Word.rot,Nat.add_assoc z t i]
    rw [step,step] at e
    omega
  have p : pattern s.a b (c.x (u+t)) := by
    intro i _
    rw [orbit]
    exact (uniqueStep (c.odd _) (c.step _)).1.symm
  have q : pattern s.a b (c.x (v+t)) := by
    intro i hi
    rw [orbit]
    exact (uniqueStep (c.odd _) (c.step _)).1.symm.trans (eq i hi)
  have ne : c.x (u+t) ≠ c.x (v+t) := by
    intro h
    have e := congrArg (U^[w.k-t]) h
    rw [orbit,orbit,Nat.add_assoc,Nat.add_assoc v,Nat.add_sub_of_le (by omega : t ≤ w.k),
      c.per,c.per] at e
    have := c.J06 u v bounds
    omega
  have mx := bounds (u+t+b)
  have my := bounds (v+t+b)
  rcases ne.lt_or_gt with h|h
  · have g := (repeatGap s (c.odd _) (c.odd _) p q h).2
    rw [orbit,orbit] at g
    omega
  · have g := (repeatGap s (c.odd _) (c.odd _) q p h).2
    rw [orbit,orbit] at g
    omega

theorem lengthL (b : ℕ) (bounds : ∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x v)
    (wide : c.x v-c.x u < 2*3^b) :
    w.k ≤ ((hits w u v).card + (losses w u v).card)*(b+1) := by
  let D := hits w u v ∪ losses w u v
  have zero : 0 ∈ D := by
    have hk := w.len
    exact mem_union_right _ (mem_filter.mpr ⟨mem_range.mpr (by omega),by simp [S]⟩)
  have cover : range w.k ⊆ D.biUnion (fun j => Icc j (j+b)) := by
    intro i hi
    have ik := mem_range.mp hi
    by_contra hn
    have far (j : ℕ) (hj : j ∈ D) (ji : j ≤ i) : j+b < i := by
      by_contra! h
      exact hn (mem_biUnion.mpr ⟨j,hj,mem_Icc.mpr ⟨ji,h⟩⟩)
    have bi := far 0 zero (by omega)
    apply wide.not_ge
    apply neutralGap c u v (t := i-b) (by omega) bounds
    intro a ha
    have h : i-b+a ∉ D := by
      intro h
      have := far _ h (by omega)
      omega
    have k : i-b+a ∈ range w.k := mem_range.mpr (by omega)
    simp only [D,hits,losses,mem_union,mem_filter,k,true_and] at h
    omega
  calc
    w.k = (range w.k).card := (card_range _).symm
    _ ≤ _ := (card_le_card cover).trans card_biUnion_le
    _ = D.card*(b+1) := by simp [Nat.card_Icc, Nat.add_assoc]
    _ ≤ _ := Nat.mul_le_mul_right _ (card_union_le _ _)

def T (w : Word) (u j : ℕ) := 3^(w.k-1-j)*2^S (w.rot u) j

theorem signed (w : Word) (u v : ℕ) :
    B (w.rot v) w.k + ∑ j ∈ losses w u v, T w u j ≤
      2*B (w.rot u) w.k + ∑ j ∈ hits w u v, T w v j := by
  rw [losses,hits,sum_filter,sum_filter,weighted,weighted,mul_sum,← sum_add_distrib,
    ← sum_add_distrib]
  apply sum_le_sum
  intro i _
  unfold T
  by_cases a : S (w.rot v) i ≤ S (w.rot u) i
  · rw [ite_eq_left a,ite_eq_right (by omega : ¬ S (w.rot u) i+2 ≤ S (w.rot v) i)]
    linarith only [Nat.mul_le_mul_left (3^(w.k-1-i)) (Nat.pow_le_pow_right (by decide : 0 < 2) a)]
  rw [ite_eq_right a]
  split
  · omega
  · have h := Nat.pow_le_pow_right (by decide : 0 < 2)
      (show S (w.rot v) i ≤ S (w.rot u) i+1 by omega)
    rw [pow_succ] at h
    linarith only [Nat.mul_le_mul_left (3^(w.k-1-i)) h]

theorem path (i j : ℕ) :
    2^S (w.rot i) j * c.x (i+j) = 3^j*c.x i + B (w.rot i) j := by
  simpa using openPath (w.rot i) (fun t => c.x (i+t)) j
    (fun t _ => by simpa [Word.rot,Nat.add_assoc] using c.step (i+t))

theorem close (i : ℕ) : B (w.rot i) w.k = w.d*c.x i := by
  have e := path c i w.k
  rw [c.per,w.rotS] at e
  rw [Word.d,Nat.sub_mul,e,Nat.add_sub_cancel_left]

theorem weightL (bounds : ∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x v) :
    (3*c.x u+1)*(c.x v*(w.d*(c.x v-2*c.x u)) +
      (losses w u v).card*(3^(w.k-1)*c.x u)) ≤
        (hits w u v).card*(2^S w.a w.k*c.x v*c.x v) := by
  have lower : (losses w u v).card*(3^(w.k-1)*c.x u) ≤
      c.x v * ∑ j ∈ losses w u v, T w u j := by
    rw [← smul_eq_mul,← sum_const,mul_sum]
    apply sum_le_sum
    intro j hj
    have jk := mem_range.mp (mem_filter.mp hj).1
    have e := path c u j
    have g := Nat.mul_le_mul_left (2^S (w.rot u) j) (bounds (u+j)).2
    unfold T
    conv_lhs => rw [show w.k-1 = w.k-1-j+j by omega, pow_add]
    linarith only [Nat.mul_le_mul_left (3^(w.k-1-j)) (show 3^j*c.x u ≤ 2^S (w.rot u) j*c.x v by omega)]
  have upper : (3*c.x u+1)*(∑ j ∈ hits w u v, T w v j) ≤
      (hits w u v).card*(2^S w.a w.k*c.x v) := by
    rw [mul_sum]
    conv_rhs => rw [← smul_eq_mul,← sum_const]
    apply sum_le_sum
    intro j hj
    have jk := mem_range.mp (mem_filter.mp hj).1
    have e := R28.suffixCap (w.rot v) (fun i => c.x (v+i)) j (w.k-1-j) (c.x u)
      (bounds (v+j)).1 (fun i => by simpa [Word.rot,Nat.add_assoc] using c.step (v+i))
    rw [show j+1+(w.k-1-j) = w.k by omega,c.per,w.rotS] at e
    exact e
  have e := signed (w := w) u v
  rw [close c v,close c u] at e
  have base := Nat.mul_le_mul_left w.d (show 2*c.x u ≤ c.x v by have := c.J06 u v bounds; omega)
  have g : w.d*(c.x v-2*c.x u) + (∑ j ∈ losses w u v, T w u j) ≤ ∑ j ∈ hits w u v, T w v j := by
    rw [mul_left_comm w.d] at base
    rw [Nat.mul_sub,mul_left_comm w.d]
    omega
  have f := Nat.mul_le_mul_left (c.x v) g
  rw [mul_add] at f
  have l := Nat.add_le_add_left lower (c.x v * (w.d*(c.x v-2*c.x u)))
  linarith only [Nat.mul_le_mul_left (3*c.x u+1) (l.trans f),Nat.mul_le_mul_left (c.x v) upper]

theorem rotProduct (s : ℕ) :
    ∏ i ∈ range w.k, c.x (s+i) = ∏ i ∈ range w.k, c.x i := by
  induction s with
  | zero => simp
  | succ s ih =>
    have e := (prod_range_succ' (fun i => c.x (s+i)) w.k).symm.trans
      (prod_range_succ (fun i => c.x (s+i)) w.k)
    rw [c.per, Nat.add_zero,ih] at e
    have p : 0 < c.x s := by have := c.large s; omega
    simpa only [Nat.succ_add,Nat.add_succ] using mul_right_cancel₀ p.ne' e

theorem prefixCap (i j : ℕ) (hj : j ≤ w.k) :
    3^(w.k-j)*(2^S (w.rot i) j * c.x (i+j)) ≤ 2^S w.a w.k*c.x i := by
  have move (n : ℕ) : 3^n*(2^S (w.rot i) j * c.x (i+j)) ≤
      2^S (w.rot i) (j+n)*c.x (i+(j+n)) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [← Nat.add_assoc j n,show S (w.rot i) (j+n+1) = S (w.rot i) (j+n)+w.a (i+(j+n))
        from sum_range_succ (w.rot i) _, pow_add 2,mul_assoc (2^_), ← Nat.add_assoc i (j+n),
        c.step,pow_succ]
      linarith only [ih,Nat.zero_le (2^S (w.rot i) (j+n))]
  simpa only [Nat.add_sub_of_le hj,w.rotS,c.per] using move (w.k-j)

theorem shiftCompare (j : ℕ) (hj : j < w.k)
    (miss : S (w.rot v) j ≤ S (w.rot u) j + 1) :
    (3^w.k*c.x v)*c.x (u+j) ≤ (2*2^S w.a w.k*c.x u)*c.x (v+j) := by
  have e := path c v j
  have p := prefixCap c u j hj.le
  have ps := Nat.pow_le_pow_right (by decide : 0 < 2) miss
  rw [pow_succ] at ps
  have d : 3^j*c.x v ≤ 2^S (w.rot u) j*2*c.x (v+j) :=
    (show 3^j*c.x v ≤ 2^S (w.rot v) j*c.x (v+j) by omega).trans
      (Nat.mul_le_mul_right _ ps)
  conv_lhs => rw [show w.k = w.k-j+j from (Nat.sub_add_cancel hj.le).symm,pow_add]
  linarith only [Nat.mul_le_mul_left (3^(w.k-j)*c.x (u+j)) d,
    Nat.mul_le_mul_left (2*c.x (v+j)) p]

theorem cyclicProduct (bounds : ∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x v) :
    let h := (hits w u v).card
    (3^w.k*c.x v)^(w.k-h)*c.x u^h ≤ (2*2^S w.a w.k*c.x u)^(w.k-h)*c.x v^h := by
  let J := hits w u v
  let I := range w.k \ J
  have sub : J ⊆ range w.k := filter_subset _ _
  have split (f : ℕ → ℕ) : (∏ i ∈ I, f i)*(∏ i ∈ J, f i) = ∏ i ∈ range w.k, f i :=
    prod_sdiff sub
  have a : ∏ i ∈ I, ((3^w.k*c.x v)*c.x (u+i)) ≤
      ∏ i ∈ I, ((2*2^S w.a w.k*c.x u)*c.x (v+i)) := by
    apply prod_le_prod
    intro i hi
    obtain ⟨m,n⟩ := mem_sdiff.mp hi
    exact shiftCompare c u v i (mem_range.mp m) (by
      simp only [J,hits,mem_filter,m,true_and] at n
      omega)
  have b : ∏ i ∈ J, (c.x u*c.x (u+i)) ≤ ∏ i ∈ J, (c.x v*c.x (v+i)) := by
    apply prod_le_prod
    intro i _
    rw [mul_comm (c.x u)]
    exact Nat.mul_le_mul (bounds (u+i)).2 (bounds (v+i)).1
  simp only [prod_mul_distrib,prod_const] at a b
  have p : 0 < ∏ i ∈ range w.k, c.x i := prod_pos (fun i _ => by have := c.large i; omega)
  have e := Nat.mul_le_mul a b
  rw [mul_mul_mul_comm,mul_mul_mul_comm (2^I.card*(2^S w.a w.k)^I.card*c.x u^I.card),
    split (fun i => c.x (u+i)),split (fun i => c.x (v+i)),rotProduct,rotProduct] at e
  have count : I.card = w.k-J.card := by unfold I; rw [card_sdiff_of_subset sub,card_range]
  rw [count] at e
  simp only [mul_pow]
  exact (Nat.mul_le_mul_right_iff p).mp e


theorem density (bounds : ∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x v) :
    w.k*(c.x v-2*c.x u)*(3*c.x u+1) ≤
      (hits w u v).card*c.x v*(3*c.x v+w.k) := by
  have pm : 0 < c.x v := by have := c.large v; omega
  have lb : w.k*3^w.k ≤ 3*B (w.rot v) w.k := by
    rw [weighted,mul_sum]
    conv_lhs => rw [← card_range w.k,← smul_eq_mul,← sum_const]
    apply sum_le_sum
    intro i hi
    have j := mem_range.mp hi
    have p := path c v i
    have q := Nat.mul_le_mul_left (2^S (w.rot v) i) (bounds (v+i)).2
    have a := (Nat.mul_le_mul_right_iff pm).mp
      (show 3^i*c.x v ≤ 2^S (w.rot v) i*c.x v by omega)
    conv_lhs => rw [card_range,show w.k = 1+(w.k-1-i)+i by omega,pow_add,pow_add,pow_one]
    rw [mul_assoc]
    exact Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ a)
  rw [close c v] at lb
  have pg : 0 < w.d := by
    by_contra! h
    have : w.d = 0 := by omega
    rw [this] at lb
    have : 0 < w.k*3^w.k := Nat.mul_pos (by have := w.len; omega) (by positivity)
    omega
  have e : 2^S w.a w.k = w.d+3^w.k := by unfold Word.d at *; omega
  have l := weightL c u v bounds
  have b : (3*c.x u+1)*(w.d*(c.x v-2*c.x u)) ≤ (hits w u v).card*2^S w.a w.k*c.x v := by
    apply (Nat.mul_le_mul_right_iff pm).mp
    linarith only [l, Nat.zero_le ((3*c.x u+1)*((losses w u v).card*(3^(w.k-1)*c.x u)))]
  rw [e] at b
  apply (Nat.mul_le_mul_right_iff pg).mp
  linarith only [Nat.mul_le_mul_left w.k b, Nat.mul_le_mul_left ((hits w u v).card*c.x v) lb]

theorem segmentWidth {x y i j p a F W : ℕ} (lt : x < y) (pp : 0 < p)
    (div : 2*p*F ∣ y-x) (step : p*j+a*x = p*i+a*y)
    (start : y ≤ x+W) (finish : j ≤ i+W) :
    2*max p a*F ≤ W := by
  have d := Nat.le_of_dvd (by omega : 0 < y-x) div
  rcases le_total a p with e|e
  · rw [max_eq_left e]; omega
  rw [max_eq_right e]
  apply (Nat.mul_le_mul_left_iff pp).mp
  rw [Nat.le_sub_iff_add_le (by omega : x ≤ y)] at d
  linarith only [Nat.mul_le_mul_left a d,step,Nat.mul_le_mul_left p finish]
end Collatz.R29
