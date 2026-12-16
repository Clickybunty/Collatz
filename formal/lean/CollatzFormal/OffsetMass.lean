import CollatzFormal.PairBound

namespace Collatz.R28
open Finset

-- Last depth first. W l h has length l+1 and sum h+1.
def inc : List ℕ → List ℕ
  | [] => []
  | a :: w => (a+1) :: w

def b : List ℕ → ℕ
  | [] => 0
  | _ :: w => 3*b w + 2^w.sum

def W : ℕ → ℕ → Finset (List ℕ)
  | 0, h => {[h+1]}
  | _+1, 0 => ∅
  | l+1, h+1 => (W (l+1) h).image inc ∪ (W l h).image (List.cons 1)
termination_by _l h => h

theorem memW (w : List ℕ) (l h : ℕ) :
    w ∈ W l h ↔ w.length = l+1 ∧ w.sum = h+1 ∧ ∀ a ∈ w, 0 < a := by
  induction h generalizing l w with
  | zero =>
    cases l with
    | zero =>
      match w with
      | [] => simp [W]
      | [a] => simp [W]; omega
      | a::b'::t => simp [W]
    | succ l =>
      match w with
      | [] => simp [W]
      | [a] => simp [W]
      | a::b'::t => simp [W]; omega
  | succ h ih =>
    cases l with
    | zero =>
      match w with
      | [] => simp [W]
      | [a] => simp [W]; omega
      | a::b'::t => simp [W]
    | succ l =>
      rw [W, mem_union, mem_image, mem_image]
      constructor
      · rintro (⟨t,ht,rfl⟩|⟨t,ht,rfl⟩)
        · rw [ih] at ht
          cases t with
          | nil => simp at ht
          | cons a t => simp [inc] at *; grind
        · rw [ih] at ht
          simp at *
          grind
      · match w with
        | [] => simp
        | 0::t => simp
        | 1::t =>
          intro e
          right
          refine ⟨t,(ih t l).mpr ?_,rfl⟩
          simp at *
          grind
        | (a+2)::t =>
          intro e
          left
          refine ⟨(a+1)::t,(ih _ _).mpr ?_,rfl⟩
          simp at *
          grind

def mass (l h : ℕ) := ∑ w ∈ W l h, b w

theorem recMass (l h : ℕ) :
    mass (l+1) (h+1) = mass (l+1) h + 3*mass l h + (W l h).card * 2^(h+1) ∧
    (W (l+1) (h+1)).card = (W (l+1) h).card + (W l h).card := by
  have inj : Function.Injective inc := by
    intro x y e
    cases x <;> cases y <;> simp [inc] at *
    exact e
  have sep : Disjoint ((W (l+1) h).image inc) ((W l h).image (List.cons 1)) := by
    rw [disjoint_left]
    intro x hx hy
    obtain ⟨u,hu,rfl⟩ := mem_image.mp hx
    obtain ⟨v,_,e⟩ := mem_image.mp hy
    rw [memW] at hu
    cases u <;> simp [inc] at *; omega
  have f : Function.Injective (List.cons (1:ℕ)) := fun _ _ e => (List.cons.inj e).2
  unfold mass
  rw [W, sum_union sep, sum_image inj.injOn, sum_image f.injOn, card_union_of_disjoint sep,
      card_image_of_injective _ inj, card_image_of_injective _ f]
  have z (w : List ℕ) : b (inc w) = b w := by cases w <;> rfl
  simp only [z, b, and_true]
  have t : ∑ w ∈ W l h, (3*b w + 2^w.sum) = ∑ w ∈ W l h, (3*b w + 2^(h+1)) := by
    apply sum_congr rfl
    intro w hw
    rw [((memW w l h).mp hw).2.1]
  rw [t, sum_add_distrib, ← mul_sum, sum_const, smul_eq_mul, add_assoc]

def tail : ℕ → ℕ → ℕ
  | 0,h => 2^h
  | _+1,0 => 0
  | l+1,h+1 => tail (l+1) h + tail l h
termination_by _l h => h

theorem tailDiff (l h : ℕ) : tail l h = tail (l+1) h + (W l h).card := by
  induction h generalizing l with
  | zero => cases l <;> simp [tail,W]
  | succ h ih =>
    cases l with
    | zero =>
      have e := ih 0
      simp only [tail, W, card_singleton, pow_succ] at *
      omega
    | succ l =>
      simp only [tail, (recMass l h).2]
      have := ih l
      have := ih (l+1)
      omega

theorem reserve (l h : ℕ) : mass l h + 2^(h+1)*tail l h ≤ 3*4^h := by
  induction h generalizing l with
  | zero => cases l <;> simp [mass,W,b,tail]
  | succ h ih =>
    cases l with
    | zero =>
      simp only [mass,W,sum_singleton,b,List.sum_nil,pow_zero,tail]
      have z : 2^(h+1)*2^h = 2*4^h := by
        rw [pow_succ, show 4^h = 2^h*2^h by rw [← mul_pow]; rfl]
        ring
      rw [pow_succ 2 (h+1),pow_succ 4, pow_succ 2 h]
      rw [pow_succ 2 h] at z
      have t : 0 < 4^h := by positivity
      nlinarith
    | succ l =>
      rw [(recMass l h).1,tail,pow_succ 2 (h+1),pow_succ 4]
      have e := congrArg (fun x => 2^(h+1)*x) (tailDiff l h)
      linarith only [e,ih l,ih (l+1)]

theorem lemmaA (l h : ℕ) : (∑ w ∈ W l h, b w) < 4^(h+1) := by
  have e := reserve l h
  unfold mass at e
  rw [pow_succ]
  have t : 0 < 4^h := by positivity
  omega

-- Work from the least boundary. No endpoint closure is needed.
theorem packing {α : Type} [DecidableEq α] (D : Finset α) (cost : α → ℕ)
    (w : ℕ → α) (x : ℕ → ℕ) (m gap scale base : ℕ)
    (ps : 0 < scale) (inside : ∀ i < m, w i ∈ D)
    (low : ∀ i < m, x 0 ≤ x i)
    (step : ∀ i < m, scale*x (i+1) ≤ max (scale*x i) (scale*x 0+base) + cost (w i))
    (sep : ∀ i j, i < j → j < m → w i = w j → x i + gap ≤ x j ∨ x j + gap ≤ x i)
    (small : base + ∑ a ∈ D, cost a < scale*gap) :
    Set.InjOn w ↑(range m) := by
  have bound (n : ℕ) (hn : n ≤ m) :
      scale*x n ≤ scale*x 0 + base + ∑ a ∈ (range n).image w, cost a := by
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      cases n with
      | zero => simp
      | succ n =>
        have tight (i : ℕ) (hi : i ≤ n) : x i < x 0 + gap := by
          apply (Nat.mul_lt_mul_left ps).mp
          rw [mul_add]
          have sub : (range i).image w ⊆ D := by
            intro a ha
            obtain ⟨j,hj,rfl⟩ := mem_image.mp ha
            exact inside j (lt_of_lt_of_le (mem_range.mp hj) (by omega))
          have s := sum_le_sum_of_subset (f := cost) sub
          have u := ih i (by omega) (by omega)
          omega
        have fresh : w n ∉ (range n).image w := by
          intro h
          obtain ⟨i,hi,he⟩ := mem_image.mp h
          have lt := mem_range.mp hi
          have a := low i (by omega)
          have b' := low n (by omega)
          have t := tight i lt.le
          have u := tight n le_rfl
          have d := sep i n lt (by omega) he
          omega
        rw [range_add_one,image_insert,sum_insert fresh]
        have d := step n (by omega)
        have u := ih n (by omega) (by omega)
        omega
  have tight (i : ℕ) (hi : i < m) : x i < x 0 + gap := by
    apply (Nat.mul_lt_mul_left ps).mp
    rw [mul_add]
    have sub : (range i).image w ⊆ D := by
      intro a ha
      obtain ⟨j,hj,rfl⟩ := mem_image.mp ha
      exact inside j (lt_trans (mem_range.mp hj) hi)
    have s := sum_le_sum_of_subset (f := cost) sub
    have u := bound i hi.le
    omega
  intro i hi j hj e
  have a := mem_range.mp hi
  have d := mem_range.mp hj
  have u := low i a
  have v := low j d
  have ti := tight i a
  have tj := tight j d
  rcases lt_trichotomy i j with h|h|h
  · have := sep i j h d e
    omega
  · exact h
  · have := sep j i h a e.symm
    omega

theorem separation {x y u v p a z : ℕ} (cp : Nat.Coprime (2*p) a) (ou : Odd u) (ov : Odd v)
    (e : p*u = a*x+z) (f : p*v = a*y+z) (ne : x ≠ y) :
    x + 2*p ≤ y ∨ y + 2*p ≤ x := by
  have aux {x y u v : ℕ} (lt : x < y) (ou : Odd u) (ov : Odd v)
      (e : p*u = a*x+z) (f : p*v = a*y+z) : x + 2*p ≤ y := by
    have d : 2*p ∣ y-x := by
      apply cp.dvd_of_dvd_mul_left
      rw [Nat.mul_sub, show a*y-a*x = p*v-p*u by omega, ← Nat.mul_sub]
      have h : 2 ∣ v-u := by have := Nat.odd_iff.mp ou; have := Nat.odd_iff.mp ov; omega
      rw [mul_comm 2]
      exact Nat.mul_dvd_mul_left _ h
    have := Nat.le_of_dvd (by omega : 0 < y-x) d
    omega
  rcases ne.lt_or_gt with h|h
  · exact Or.inl (aux h ou ov e f)
  · exact Or.inr (aux h ov ou f e)

theorem lemmaC (D : Finset (List ℕ)) (w : ℕ → List ℕ) (x : ℕ → ℕ) (m H q : ℕ)
    (inside : ∀ i < m, w i ∈ D) (charge : ∀ i < m, 0 < q*b (w i))
    (low : ∀ i < m, x 0 ≤ x i) (pos : 0 < x 0)
    (odd : ∀ i ≤ m, Odd (x i)) (inj : Set.InjOn x ↑(range m))
    (contract : ∀ i < m, 3^(w i).length < 2^H)
    (step : ∀ i < m, 2^H*x (i+1) = 3^(w i).length*x i + q*b (w i))
    (repeatW : ¬ Set.InjOn w ↑(range m)) :
    2*(2^H)^2 < q * ∑ a ∈ D, b a := by
  by_contra! h
  have dec (i : ℕ) (hi : i < m) : 3^(w i).length*x i < 2^H*x i :=
    Nat.mul_lt_mul_of_pos_right (contract i hi) (pos.trans_le (low i hi))
  have mm : 0 < m := by
    by_contra! hz
    exact repeatW (by simp [show m = 0 by omega])
  apply repeatW
  apply packing D (fun a => q*b a-1) w x m (2*2^H) (2^H) 0 (by positivity) inside low
  · intro i hi
    have := dec i hi
    have := step i hi
    omega
  · intro i j ij jm eq
    have im := ij.trans jm
    have e := step i im
    rw [eq] at e
    have cp : Nat.Coprime (2*2^H) (3^(w j).length) := by
      rw [← pow_succ']
      exact ((show Nat.Coprime 2 3 by decide).pow_left _).pow_right _
    apply separation cp (odd _ im) (odd _ jm) e (step j jm)
    exact fun ex => ij.ne (inj (mem_range.mpr im) (mem_range.mpr jm) ex)
  · have s : ∑ a ∈ D, (q*b a-1) < ∑ a ∈ D, q*b a := by
      apply sum_lt_sum (fun i _ => Nat.sub_le _ _)
      refine ⟨w 0, inside 0 mm, ?_⟩
      have := charge 0 mm
      omega
    rw [← mul_sum] at s
    rw [zero_add,show 2^H*(2*2^H) = 2*(2^H)^2 by ring]
    exact s.trans_le h

theorem bSmall (w : List ℕ) (pos : ∀ a ∈ w, 0 < a) :
    2*b w < 3^w.length * 2^w.sum := by
  induction w with
  | nil => simp [b]
  | cons a t ih =>
    simp at pos
    have e := ih pos.2
    have s := Nat.pow_le_pow_right (by decide : 0 < 2) pos.1
    have p : 1 ≤ 3^t.length := Nat.succ_le_of_lt (by positivity)
    simp only [b,List.length_cons,List.sum_cons,pow_add,pow_succ]
    have h := Nat.mul_le_mul_right (3^t.length * 2^t.sum) s
    have g := Nat.mul_le_mul_right (2^t.sum) p
    simp only [pow_one, one_mul] at h g
    linarith

theorem shortCap {P Q X Y B : ℕ} (e : P*Y = Q*X+B)
    (s : 3*Q ≤ P) (t : 2*B < Q*P) :
    4*P*Y ≤ max (4*P*X) (P^2) := by
  rcases le_total (4*X) P with h|h
  · apply le_max_of_le_right
    nlinarith only [e,t,Nat.mul_le_mul_left Q h,Nat.mul_le_mul_right P s]
  · apply le_max_of_le_left
    nlinarith only [e,t,Nat.mul_le_mul_left Q h,Nat.mul_le_mul_right X s]

theorem lemmaB (w : ℕ → List ℕ) (x : ℕ → ℕ) (m h l : ℕ)
    (words : ∀ i < m, (w i).sum = h+1 ∧ ∀ a ∈ w i, 0 < a)
    (low : ∀ i < m, x 0 ≤ x i)
    (odd : ∀ i ≤ m, Odd (x i)) (inj : Set.InjOn x ↑(range m))
    (lengths : ∀ i < m, (w i).length ≤ l+1) (contract : 3^(l+1) < 2^(h+1))
    (step : ∀ i < m, 2^(h+1)*x (i+1) = 3^(w i).length*x i + b (w i)) :
    Set.InjOn w ↑(range m) := by
  let D := (range m).image w
  let P := 2^(h+1)
  let c := fun a => if a ∈ W l h then 4*b a else 0
  apply packing D c w x m (2*P) (4*P) (P^2) (by unfold P; positivity)
    (fun i hi => mem_image_of_mem w (mem_range.mpr hi)) low
  · intro i hi
    have e : P*x (i+1) = 3^(w i).length*x i + b (w i) := step i hi
    have hlen := lengths i hi
    have mw := words i hi
    unfold c
    split
    · have a : 3^(w i).length ≤ P :=
        (Nat.pow_le_pow_right (by decide) hlen).trans contract.le
      have d := Nat.mul_le_mul_right (x i) a
      have z := le_max_left (4*P*x i) (4*P*x 0+P^2)
      linarith only [e,d,z]
    · rename_i hn
      have lt : (w i).length + 1 ≤ l+1 := by
        by_contra! h
        exact hn ((memW _ _ _).mpr ⟨by omega,mw⟩)
      have s : 3*3^(w i).length ≤ P := by
        rw [← pow_succ']
        exact (Nat.pow_le_pow_right (by decide) lt).trans contract.le
      have t := bSmall (w i) mw.2
      rw [mw.1] at t
      have u := shortCap e s t
      omega
  · intro i j ij jm eq
    have im := ij.trans jm
    have e := step i im
    rw [eq] at e
    have cp : Nat.Coprime (2*2^(h+1)) (3^(w j).length) := by
      rw [← pow_succ']
      exact ((show Nat.Coprime 2 3 by decide).pow_left _).pow_right _
    apply separation cp (odd _ im) (odd _ jm) e (step j jm)
    exact fun ex => ij.ne (inj (mem_range.mpr im) (mem_range.mpr jm) ex)
  · have s : ∑ a ∈ D, c a ≤ 4 * mass l h := by
      unfold c mass
      rw [← sum_filter, mul_sum]
      apply sum_le_sum_of_subset
      intro a ha
      exact (mem_filter.mp ha).2
    have p : P^2 = 4*4^h := by
      unfold P
      rw [← pow_mul, Nat.mul_comm, pow_mul]
      norm_num [pow_succ, mul_comm]
    have z := reserve l h
    have u : 0 < 4^h := by positivity
    rw [show 4*P*(2*P) = 8*P^2 by ring]
    omega

def readWord (a : ℕ → ℕ) : ℕ → List ℕ
  | 0 => []
  | n+1 => a n :: readWord a n

theorem readSpec (a : ℕ → ℕ) (n : ℕ) :
    (readWord a n).length = n ∧ (readWord a n).sum = S a n ∧
    b (readWord a n) = B a n := by
  induction n with
  | zero => simp [readWord,S,B,b]
  | succ n ih =>
    rw [readWord,List.length_cons,List.sum_cons,b,B,ih.1,ih.2.1,ih.2.2]
    simp [S,sum_range_succ,add_comm]

theorem blockPath (a y : ℕ → ℕ) (n q : ℕ)
    (e : ∀ i < n, 2^a i*y (i+1) = 3*y i+q) :
    2^S a n*y n = 3^n*y 0 + q*b (readWord a n) := by
  rw [(readSpec a n).2.2]
  induction n with
  | zero => simp [B,S]
  | succ n ih =>
    have h := ih (fun i hi => e i (by omega))
    rw [B,show S a (n+1) = S a n+a n from sum_range_succ a n,pow_add,mul_assoc,e n (by omega),
      pow_succ]
    linarith only [h]

theorem countW (l h : ℕ) : (W l h).card = Nat.choose h l := by
  induction h generalizing l with
  | zero => cases l <;> simp [W]
  | succ h ih =>
    cases l with
    | zero => simp [W]
    | succ l => rw [(recMass l h).2,ih,ih,Nat.choose_succ_succ,add_comm]

-- If all early budget leads are at most one, the same holds
-- for the corresponding weighted offsets up to a factor of two.
theorem prefixRatio (a d : ℕ → ℕ) (j N M x y : ℕ)
    (pa : 2^S a j*x = 3^j*N+B a j) (pd : 2^S d j*y = 3^j*M+B d j)
    (mn : N ≤ y) (mx : x ≤ M) (wide : 2*N ≤ M)
    (early : ∀ i < j, S d i ≤ S a i+1) (jump : S a j+3 ≤ S d j) :
    8*N^2 ≤ M^2 := by
  have bb : B d j ≤ 2*B a j := by
    rw [weighted,weighted,mul_sum]
    apply sum_le_sum
    intro i hi
    have e := Nat.pow_le_pow_right (by decide : 0 < 2) (early i (mem_range.mp hi))
    rw [pow_succ] at e
    linarith only [Nat.mul_le_mul_left (3^(j-1-i)) e]
  have z : N*B d j ≤ M*B a j := by
    linarith only [Nat.mul_le_mul_left N bb,Nat.mul_le_mul_right (B a j) wide]
  have p := Nat.pow_le_pow_right (by decide : 0 < 2) jump
  rw [pow_add] at p
  apply (Nat.mul_le_mul_left_iff (show 0 < 2^S a j by positivity)).mp
  linarith only [Nat.mul_le_mul_right (N*N) p,
    Nat.mul_le_mul_left (2^S d j*N) mn,Nat.mul_le_mul_left (2^S a j*M) mx,
    congrArg (fun t => N*t) pd,congrArg (fun t => M*t) pa,z]

theorem tailMass (a x : ℕ → ℕ) (n M : ℕ) (top : ∀ i ≤ n, x i ≤ M)
    (e : ∀ i ≤ n, 2^S a i*x i = 3^i*x 0+B a i) :
    3^n ≤ B a (n+1) ∧
    n*(3*x 0+1)*3^n + 3*M*3^n ≤ 3*M*B a (n+1) := by
  induction n with
  | zero => simp [B,S]
  | succ n ih =>
    obtain ⟨p,h⟩ := ih (fun i hi => top i (by omega)) (fun i hi => e i (by omega))
    have z := e (n+1) le_rfl
    rw [pow_succ] at z
    rw [B,pow_succ 3 n]
    constructor
    · linarith only [p,Nat.zero_le (2^S a (n+1))]
    · linarith only [h,p,z,Nat.mul_le_mul_left (2^S a (n+1)) (top _ le_rfl)]

theorem suffixCap (a x : ℕ → ℕ) (j n N : ℕ)
    (low : N ≤ x j) (step : ∀ i, 2^a i*x (i+1) = 3*x i+1) :
    (3*N+1)*(3^n*2^S a j) ≤ 2^S a (j+1+n)*x (j+1+n) := by
  induction n with
  | zero =>
    rw [Nat.add_zero,show S a (j+1) = S a j+a j from sum_range_succ a j,
      pow_add,mul_assoc,step,pow_zero,one_mul,mul_comm]
    exact Nat.mul_le_mul_left _ (by omega)
  | succ n ih =>
    rw [← Nat.add_assoc,show S a (j+1+n+1) = S a (j+1+n)+a (j+1+n) from sum_range_succ a _,
      pow_add 2,mul_assoc (2^_),step,pow_succ]
    linarith only [ih,Nat.zero_le (2^S a (j+1+n))]

theorem noSingle (N M δ G c T : ℕ) (size : 7 ≤ N) (gap : 3 ≤ δ)
    (mm : M = 2*N+δ) (pc : 0 < c)
    (rest : 4*(3*N+1)*c + 3*M*c ≤ 3*M*(G*N))
    (cap : (3*N+1)*T ≤ (G+3*c)*M)
    (casesH : 2*(G*δ+c) ≤ T ∨ (G*δ+c ≤ T ∧ 8*N^2 ≤ M^2)) : False := by
  have nc : 0 < N*c := by positivity
  have gn : c < G*N := by
    apply (Nat.mul_lt_mul_left (show 0 < 3*M by omega)).mp
    linarith only [rest,nc,pc]
  rcases casesH with h|⟨h,s⟩
  · have u := Nat.mul_lt_mul_of_pos_right gn (show 0 < δ by omega)
    have v := Nat.mul_le_mul_left (G*N) gap
    subst M
    linarith only [Nat.mul_le_mul_left (3*N+1) h,cap,u,v,pc,gn,Nat.zero_le (G*δ)]
  · have ratio : 14*N ≤ 5*M := by
      by_contra! h'
      nlinarith only [s, Nat.mul_lt_mul_of_pos_right h' (show 0 < 14*N+5*M by omega)]
    have big : 6 ≤ δ := by omega
    have gain : 3*M < 4*(3*δ-2) := by omega
    have eq : 3*δ-2+2 = 3*δ := by omega
    have z : (3*δ-2)*(G*N-c) ≤ (3*N+1)*c := by
      have u := Nat.sub_add_cancel gn.le
      linarith only [Nat.mul_le_mul_left (3*N+1) h,cap,congrArg (fun t => (G+3*c)*t) mm,
        congrArg (fun t => (3*δ-2)*t) u,congrArg (fun t => G*N*t) eq,congrArg (fun t => c*t) eq]
    have lo : 4*((3*N+1)*c) ≤ 3*M*(G*N-c) := by
      linarith only [rest,congrArg (fun t => 3*M*t) (Nat.sub_add_cancel gn.le)]
    linarith only [Nat.mul_le_mul_left (3*δ-2) lo,Nat.mul_le_mul_left (3*M) z,
      Nat.mul_lt_mul_of_pos_right gain (show 0 < (3*N+1)*c by positivity)]

theorem oneLead (a d : ℕ → ℕ) (k j r : ℕ) (hj : j < k)
    (other : ∀ i < k, i ≠ j → S d i ≤ S a i+1)
    (coef : r = 1 ∨ (r = 2 ∧ S d j ≤ S a j+2)) :
    r*(B d k + 3^(k-1)) ≤ 2*r*B a k + 3^(k-1-j)*2^S d j := by
  let T (u : ℕ → ℕ) (i : ℕ) := 3^(k-1-i)*2^S u i
  have cmp (i : ℕ) (hi : i < k) :
      r*(T d i + if i = 0 then 3^(k-1) else 0) ≤
        2*r*T a i + if i = j then T d i else 0 := by
    by_cases z : i = 0
    · subst i
      simp only [T,S,range_zero,sum_empty,pow_zero,mul_one,tsub_zero,ite_true]
      linarith only [Nat.zero_le (if 0 = j then 3^(k-1) else 0)]
    rw [ite_eq_right z,add_zero]
    by_cases w : i = j
    · subst i
      rw [ite_eq_left rfl]
      rcases coef with e|⟨e,h⟩
      · rw [e]; omega
      · have u := Nat.pow_le_pow_right (by decide : 0 < 2) h
        rw [pow_add] at u
        unfold T
        rw [e]
        linarith only [Nat.mul_le_mul_left (3^(k-1-j)) u]
    rw [ite_eq_right w,add_zero]
    have u := Nat.pow_le_pow_right (by decide : 0 < 2) (other i hi w)
    rw [pow_succ] at u
    unfold T
    linarith only [Nat.mul_le_mul_left (r*3^(k-1-i)) u]
  have z := sum_le_sum (s := range k) (fun i hi => cmp i (mem_range.mp hi))
  simp only [← mul_sum,sum_add_distrib,sum_ite_eq',mem_range,show 0 < k by omega,
    hj,ite_true,T] at z
  rw [weighted,weighted]
  exact z

theorem twoLeads (a d x y : ℕ → ℕ) (n G : ℕ)
    (lo : ∀ i, x 0 ≤ y i) (hi : ∀ i, x i ≤ y 0)
    (size : 7 ≤ x 0) (wide : 2*x 0+3 ≤ y 0)
    (ex : ∀ i, 2^a i*x (i+1) = 3*x i+1)
    (ey : ∀ i, 2^d i*y (i+1) = 3*y i+1)
    (bx : B a (n+1) = G*x 0) (by' : B d (n+1) = G*y 0)
    (ret : y (n+1) = y 0) (pow : 2^S d (n+1) = G+3^(n+1)) (len : 4 ≤ n) :
    ∃ i < n+1, ∃ j < n+1, i ≠ j ∧ S a i+2 ≤ S d i ∧ S a j+2 ≤ S d j := by
  have px (i) := openPath a x i (fun j _ => ex j)
  have py (i) := openPath d y i (fun j _ => ey j)
  have someJ : ∃ j < n+1, S a j+2 ≤ S d j := by
    by_contra! h
    have e := oneLead a d (n+1) 0 2 (by omega) (fun i hi _ => by have := h i hi; omega)
      (Or.inr ⟨rfl,by simp [S]⟩)
    simp only [bx,by',S,range_zero,sum_empty,pow_zero,mul_one,tsub_zero,Nat.add_sub_cancel] at e
    have p : 0 < 3^n := by positivity
    linarith only [e,p,Nat.mul_le_mul_left G wide,Nat.zero_le G]
  obtain ⟨j,hj,lead⟩ := someJ
  by_contra! h
  have other (i) (hi : i < n+1) (ne : i ≠ j) : S d i ≤ S a i+1 := by
    by_contra! u
    exact lead.not_gt (h i hi j hj ne (by omega))
  have m := (tailMass a x n (y 0) (fun i _ => hi i) (fun i _ => px i)).2
  rw [bx] at m
  have cap := suffixCap d y j (n-j) (x 0) (lo j) ey
  rw [show j+1+(n-j) = n+1 by omega,ret,pow,pow_succ 3 n,mul_comm (3^n) 3] at cap
  let δ := y 0-2*x 0
  have mm : y 0 = 2*x 0+δ := by unfold δ; omega
  apply noSingle (x 0) (y 0) δ G (3^n) (3^(n-j)*2^S d j) size (by omega) mm (by positivity)
    _ cap
  · have aux (r : ℕ) (c : r = 1 ∨ r = 2 ∧ S d j ≤ S a j+2) :
        r*(G*δ+3^n) ≤ 3^(n-j)*2^S d j := by
      have e := oneLead a d (n+1) j r hj other c
      rw [bx,by',Nat.add_sub_cancel,mm] at e
      linarith only [e]
    by_cases small : S d j ≤ S a j+2
    · exact Or.inl (aux 2 (Or.inr ⟨rfl,small⟩))
    · right
      refine ⟨by simpa using aux 1 (Or.inl rfl),?_⟩
      exact prefixRatio a d j _ _ _ _ (px j) (py j) (lo j) (hi j) (by omega)
        (fun i lt => other i (by omega) lt.ne) (by omega)
  · linarith only [m,Nat.mul_le_mul_right ((3*x 0+1)*3^n) len]

theorem cycleTwo {w : Word} (c : Cycle w) (u v : ℕ)
    (bounds : ∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x v) :
    ∃ i < w.k, ∃ j < w.k, i ≠ j ∧ S (w.rot u) i+2 ≤ S (w.rot v) i ∧
      S (w.rot u) j+2 ≤ S (w.rot v) j := by
  have len := c.beyondFour
  have big := c.J06 u v bounds
  have r := (c.minimum u (fun i => (bounds i).1)).2.1
  obtain ⟨t,ht⟩ := c.pred u
  have e := c.step t
  rw [ht] at e
  have ne : c.x u ≠ 3 := by
    intro eq
    rw [eq,mul_comm] at e
    omega
  have size : 7 ≤ c.x u := by omega
  let X := fun (s i : ℕ) => c.x (s+i)
  have st (s i) : 2^(w.rot s i)*X s (i+1) = 3*X s i+1 := by
    simpa [Word.rot,X,Nat.add_assoc] using c.step (s+i)
  have ret (s) : X s w.k = X s 0 := by simp [X,c.per]
  have aff (s) := openPath (w.rot s) (X s) w.k (fun i _ => st s i)
  have d : 3^w.k ≤ 2^S w.a w.k := by
    have a := aff u
    rw [ret,w.rotS] at a
    apply (Nat.mul_le_mul_right_iff (show 0 < X u 0 by simpa [X] using
      (show 0 < c.x u by omega))).mp
    omega
  have bc (s) : B (w.rot s) w.k = w.d*X s 0 := by
    have a := aff s
    rw [ret,w.rotS] at a
    rw [Word.d,Nat.sub_mul,a,Nat.add_sub_cancel_left]
  obtain ⟨n,hn⟩ := Nat.exists_eq_succ_of_ne_zero (show w.k ≠ 0 by omega)
  have g : 2^S (w.rot v) w.k = w.d+3^w.k := by rw [w.rotS,Word.d,Nat.sub_add_cancel d]
  have p := bc u
  have q := bc v
  have t' := ret v
  rw [hn] at p q t' g ⊢
  exact twoLeads _ _ _ _ n w.d (fun i => (bounds (v+i)).1) (fun i => (bounds (u+i)).2)
    size big (st u) (st v) p q t' g (by omega)

theorem segmentDiv {x y u v p a z q b' F R S : ℕ}
    (lt : x < y) (cp : Nat.Coprime (2*p) a) (ou : Odd u) (ov : Odd v)
    (e : p*u = a*x+z) (f : p*v = a*y+z)
    (seg : R*y = S*x + q*b') (unit : Nat.Coprime F R) (unit' : Nat.Coprime F (2*p))
    (d : F ∣ q) (eq : R ≡ S [MOD F]) : 2*p*F ∣ y-x := by
  have g : 2*p ∣ y-x := by
    apply cp.dvd_of_dvd_mul_left
    rw [Nat.mul_sub, show a*y-a*x = p*v-p*u by omega, ← Nat.mul_sub]
    have h : 2 ∣ v-u := by have := Nat.odd_iff.mp ou; have := Nat.odd_iff.mp ov; omega
    rw [mul_comm 2]
    exact Nat.mul_dvd_mul_left _ h
  have h : R*x ≡ R*y [MOD F] := by
    rw [seg]
    apply (eq.mul_right x).trans
    have t : 0 ≡ q*b' [MOD F] := Nat.modEq_zero_iff_dvd.mpr (dvd_mul_of_dvd_left d _) |>.symm
    simpa using t.add_left (S*x)
  have w := Nat.ModEq.cancel_left_of_coprime unit h
  have k : F ∣ y-x := (Nat.modEq_iff_dvd' lt.le).mp w
  exact unit'.symm.mul_dvd_of_dvd_of_dvd g k

noncomputable section
open Real

def rank (q : ℕ) (p z : ℤ) (i : ℕ) := ((z+p*i)%q).toNat

theorem gridPerm (q : ℕ) (p z : ℤ) (hq : 0 < q) (cp : Int.gcd q p = 1) :
    Set.InjOn (rank q p z) ↑(range q) ∧ (range q).image (rank q p z) = range q := by
  have pq : (0:ℤ) < q := by omega
  have nn (i : ℕ) := Int.emod_nonneg (z+p*i) pq.ne'
  have one : Set.InjOn (rank q p z) ↑(range q) := by
    intro i hi j hj e
    have li := mem_range.mp hi
    have lj := mem_range.mp hj
    unfold rank at e
    have u : z+p*i ≡ z+p*j [ZMOD (q:ℤ)] := by
      unfold Int.ModEq
      have := nn i
      have := nn j
      omega
    have t := Int.ModEq.cancel_left_div_gcd pq (Int.ModEq.add_left_cancel' z u)
    simp only [cp, Nat.cast_one, Int.ediv_one, Int.ModEq,
      Int.emod_eq_of_lt (by omega : (0:ℤ) ≤ i) (by omega : (i:ℤ) < q),
      Int.emod_eq_of_lt (by omega : (0:ℤ) ≤ j) (by omega : (j:ℤ) < q)] at t
    omega
  refine ⟨one,eq_of_subset_of_card_le ?_ (by rw [card_image_of_injOn one])⟩
  intro j hj
  obtain ⟨i,_,rfl⟩ := mem_image.mp hj
  apply mem_range.mpr
  unfold rank
  have := Int.emod_lt_of_pos (z+p*i) pq
  omega

theorem gridHeight (q : ℕ) (p : ℤ) (hq : 0 < q)
    (y : ℕ → ℝ) (A : ℕ → ℕ) (b : ℝ) (hb : 0 ≤ b)
    (low : ∀ i < q, 0 ≤ y i)
    (step : ∀ i, i+1 < q →
      |(y (i+1) + A (i+1)) - (y i + A i) - p/q| ≤ b) :
    ∃ z : ℤ, ∀ i < q, max 0 ((rank q p z i:ℝ)/q - ((q:ℝ)-1)*b) ≤ y i := by
  let E (i : ℕ) : ℝ := y i + A i - i*((p:ℝ)/q)
  have bd (i : ℕ) (hi : i+1 < q) : |E (i+1)-E i| ≤ b := by
    unfold E
    push_cast
    convert step i hi using 2
    ring
  have walk (i n : ℕ) (h : i+n < q) : |E (i+n)-E i| ≤ n*b := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [← Nat.add_assoc]
      push_cast
      linarith only [abs_sub_le (E (i+n+1)) (E (i+n)) (E i),
        bd (i+n) (by omega),ih (by omega)]
  obtain ⟨t,ht,top⟩ := exists_max_image (range q) E ⟨0,mem_range.mpr hq⟩
  have tq := mem_range.mp ht
  have pos : (0:ℝ) < q := by positivity
  refine ⟨⌊(q:ℝ)*E t⌋,?_⟩
  intro i hi
  apply max_le (low i hi)
  have diff : E t-E i ≤ ((q:ℝ)-1)*b := by
    have aux (n : ℕ) (hn : n < q) : (n:ℝ)*b ≤ ((q:ℝ)-1)*b := by
      apply mul_le_mul_of_nonneg_right _ hb
      have : (n:ℝ)+1 ≤ q := by exact_mod_cast hn
      linarith
    rcases le_total i t with h|h
    · have a := walk i (t-i) (by omega)
      rw [Nat.add_sub_of_le h] at a
      exact (le_abs_self _).trans (a.trans (aux _ (by omega)))
    · have a := walk t (i-t) (by omega)
      rw [Nat.add_sub_of_le h,abs_sub_comm] at a
      exact (le_abs_self _).trans (a.trans (aux _ (by omega)))
  let z := ⌊(q:ℝ)*E t⌋
  let v : ℤ := z + p*i + (q:ℤ)*(-(A i:ℤ))
  have eq : (q:ℝ)*(y i + (E t-E i)) = q*E t + p*i - (q:ℝ)*A i := by
    unfold E
    field_simp
    ring
  have vi : 0 ≤ v := by
    have u : (0:ℝ) ≤ q*E t + p*i - (q:ℝ)*A i := by
      rw [← eq]
      exact mul_nonneg pos.le (add_nonneg (low i hi) (sub_nonneg.mpr (top i (mem_range.mpr hi))))
    have l : (q:ℤ)*A i-p*i ≤ z := by
      apply Int.le_floor.mpr
      push_cast
      linarith
    unfold v
    rw [mul_neg]
    omega
  have pq : (0:ℤ) < q := by omega
  have le : (rank q p z i : ℤ) ≤ v := by
    unfold rank
    rw [Int.toNat_of_nonneg (Int.emod_nonneg _ pq.ne')]
    have r : v%q ≤ v := by
      rcases lt_or_ge v (q:ℤ) with h|h
      · exact (Int.emod_eq_of_lt vi h).le
      · exact (Int.emod_lt_of_pos v pq).le.trans h
    simpa only [v,Int.add_mul_emod_self_left] using r
  have lr : (rank q p z i : ℝ) ≤ v := by exact_mod_cast le
  unfold v at lr
  push_cast at lr
  change (rank q p z i:ℝ)/q - _ ≤ _
  rw [sub_le_iff_le_add,div_le_iff₀ pos]
  have zle : (z:ℝ) ≤ q*E t := Int.floor_le _
  linarith only [lr,zle,eq,mul_le_mul_of_nonneg_left diff pos.le]

def corr (x : ℝ) := log (1+1/(3*x))/log 2

def radius (p : ℤ) (q : ℕ) (N : ℝ) :=
  max |log 3/log 2 - p/q| |log 3/log 2 + corr N - p/q|

theorem corrAnti {x y : ℝ} (p : 0 < x) (le : x ≤ y) : corr y ≤ corr x := by
  unfold corr
  apply div_le_div_of_nonneg_right _ (log_pos (by norm_num : (1:ℝ) < 2)).le
  have := p.trans_le le
  apply log_le_log (by positivity)
  gcongr

theorem window (x : ℕ → ℝ) (a : ℕ → ℕ) (N : ℝ) (p : ℤ) (q : ℕ)
    (n : 1 < N) (hq : 0 < q) (cp : Int.gcd q p = 1)
    (low : ∀ i < q, N ≤ x i)
    (step : ∀ i, i+1 < q → (2:ℝ)^a i*x (i+1) = 3*x i+1) :
    (∑ i ∈ range q, corr (x i))/q ≤
    (∑ j ∈ range q, corr (N*exp (max 0 ((j:ℝ)/q-((q:ℝ)-1)*radius p q N)*log 2)))/q := by
  have pn : 0 < N := by linarith
  have px (i) (hi : i < q) := pn.trans_le (low i hi)
  have l2 := log_pos (by norm_num : (1:ℝ) < 2)
  let y (i) := (log (x i)-log N)/log 2
  have ly (i) (hi : i < q) : 0 ≤ y i :=
    div_nonneg (sub_nonneg.mpr (log_le_log pn (low i hi))) l2.le
  have bd (i) (hi : i+1 < q) :
      |(y (i+1) + S a (i+1)) - (y i + S a i) - p/q| ≤ radius p q N := by
    have pi := px i (by omega)
    have pj := px _ hi
    have t := congrArg log (step i hi)
    rw [log_mul (by positivity) pj.ne',log_pow,
      show 3*x i+1 = (3*x i)*(1+1/(3*x i)) by field_simp,
      log_mul (by positivity) (by positivity),log_mul (by norm_num) pi.ne'] at t
    have u : (y (i+1) + S a (i+1)) - (y i + S a i) = log 3/log 2 + corr (x i) := by
      rw [show S a (i+1) = S a i+a i from sum_range_succ a i]
      unfold y corr
      push_cast
      generalize log (1+1/(3*x i)) = L at t ⊢
      field_simp
      linarith only [t]
    rw [u]
    have z : 0 ≤ corr (x i) := div_nonneg (log_nonneg (by simp; positivity)) l2.le
    have up := corrAnti pn (low i (by omega))
    unfold radius
    rw [abs_le]
    constructor
    · linarith only [z,neg_le_abs (log 3/log 2 - (p:ℝ)/q),
        le_max_left |log 3/log 2 - (p:ℝ)/q| |log 3/log 2 + corr N - (p:ℝ)/q|]
    · exact le_max_of_le_right (le_trans (by linarith only [up]) (le_abs_self (log 3/log 2 + corr N - (p:ℝ)/q)))
  obtain ⟨z,hz⟩ := gridHeight q p hq y (S a) (radius p q N) (le_max_of_le_left (abs_nonneg _)) ly bd
  obtain ⟨inj,perm⟩ := gridPerm q p z hq cp
  apply div_le_div_of_nonneg_right _ (by positivity)
  conv_rhs => rw [← perm, sum_image inj]
  apply sum_le_sum
  intro i hi
  have pi := px i (mem_range.mp hi)
  apply corrAnti (by positivity)
  apply (log_le_log_iff (by positivity) pi).mp
  rw [log_mul pn.ne' (by positivity),log_exp]
  have e := (le_div_iff₀ l2).mp (hz i (mem_range.mp hi))
  linarith
end

theorem lowClass {x y N a : ℕ} (minY : N ≤ y)
    (pa : 0 < a) (step : 2^a*y = 3*x+1) (odd : Odd y)
    (low : 3*x+1 < 4*N) (unit : x%3 ≠ 0) :
    a = 1 ∧ x%4 = 3 ∧ (x%12 = 7 ∨ x%12 = 11) := by
  have t : a = 1 := by
    by_contra h
    have d := Nat.pow_le_pow_right (by decide : 0 < 2) (show 2 ≤ a by omega)
    have g := Nat.mul_le_mul_right y d
    norm_num at g
    omega
  rw [t,pow_one] at step
  have o := Nat.odd_iff.mp odd
  omega

theorem lowRank (x : ℕ → ℕ) (s : ℕ)
    (inc : ∀ i < s, x i < x (i+1))
    (cl : ∀ i ≤ s, x i%12 = 7 ∨ x i%12 = 11) :
    x 0 + 4*s + 4*(s/2) ≤ x s := by
  induction s using Nat.strong_induction_on with
  | ind s ih =>
    match s with
    | 0 => simp
    | 1 => have := cl 0 (by decide); have := cl 1 le_rfl; have z : x 0 < x 1 := inc 0 (by decide); omega
    | n+2 =>
      have u := ih n (by omega) (fun i hi => inc i (by omega)) (fun i hi => cl i (by omega))
      have a := cl n (by omega)
      have b' := cl (n+1) (by omega)
      have c := cl (n+2) le_rfl
      have d := inc n (by omega)
      have e : x (n+1) < x (n+2) := inc (n+1) (by omega)
      omega

theorem cycleBlocks {w : Word} (c : Cycle w) (site len : ℕ → ℕ) (m H d : ℕ)
    (bounds : ∀ i < m, site i < w.k) (distinct : Set.InjOn site ↑(range m))
    (least : ∀ i < m, c.x (site 0) ≤ c.x (site i))
    (joins : ∀ i < m, c.x (site i+len i) = c.x (site (i+1)))
    (budget : ∀ i < m, S (w.rot (site i)) (len i) = H+1)
    (sizes : ∀ i < m, len i ≤ d+1) (small : 3^(d+1) < 2^(H+1)) :
    Set.InjOn (fun i => readWord (w.rot (site i)) (len i)) ↑(range m) := by
  refine lemmaB _ (fun i => c.x (site i)) m H d ?_ least (fun i _ => c.odd _) ?_ ?_ small ?_
  rotate_left 3
  · intro i hi
    have e := blockPath (w.rot (site i)) (fun j => c.x (site i+j)) (len i) 1
      (fun j _ => by simpa [Word.rot,Nat.add_assoc] using c.step (site i+j))
    rw [budget i hi,joins i hi,Nat.add_zero,one_mul] at e
    simpa only [Nat.add_zero,(readSpec _ _).1] using e
  · intro i hi
    refine ⟨(readSpec _ _).2.1.trans (budget i hi),?_⟩
    have p (s n : ℕ) : ∀ a ∈ readWord (w.rot s) n, 0 < a := by
      induction n with
      | zero => simp [readWord]
      | succ n ih =>
        intro a ha
        rw [readWord,List.mem_cons] at ha
        rcases ha with rfl|ha
        · exact w.pos _
        · exact ih _ ha
    exact p _ _
  · intro i hi j hj e
    exact distinct hi hj (c.inj _ _ (bounds i (mem_range.mp hi)) (bounds j (mem_range.mp hj)) e)
  · intro i hi
    rw [(readSpec _ _).1]
    exact sizes i hi

theorem betaMass (a d : ℕ → ℕ) (k r : ℕ) (pk : 0 < k) (pr : 2 ≤ r)
    (lead : ∀ i < k, S d i ≤ S a i+r) :
    2^r*(B d k + 3^(k-1)) ≤ 2*2^r*B a k +
      (2^r-2)*∑ i ∈ range k, if S a i+2 ≤ S d i then 3^(k-1-i)*2^S d i else 0 := by
  let T (u : ℕ → ℕ) (i : ℕ) := 3^(k-1-i)*2^S u i
  have cmp (i : ℕ) (hi : i < k) :
      2^r*(T d i + if i = 0 then 3^(k-1) else 0) ≤
        2*2^r*T a i + (2^r-2)*(if S a i+2 ≤ S d i then T d i else 0) := by
    by_cases z : i = 0
    · subst i
      simp [T,S]
      exact le_of_eq (by ring)
    rw [ite_eq_right z,add_zero]
    split
    · have u := Nat.pow_le_pow_right (by decide : 0 < 2) (lead i hi)
      rw [pow_add] at u
      have h : 2 ≤ 2^r := Nat.pow_le_pow_right (by decide : 0 < 2) (show 1 ≤ r by omega)
      have e := congrArg (fun t => t*T d i) (Nat.sub_add_cancel h)
      unfold T at e ⊢
      linarith only [e,Nat.mul_le_mul_left (3^(k-1-i)) u]
    · rename_i h
      have u := Nat.pow_le_pow_right (by decide : 0 < 2) (show S d i ≤ S a i+1 by omega)
      rw [pow_succ] at u
      unfold T
      linarith only [Nat.mul_le_mul_left (2^r*3^(k-1-i)) u]
  have z := sum_le_sum (s := range k) (fun i hi => cmp i (mem_range.mp hi))
  simp only [← mul_sum,sum_add_distrib,sum_ite_eq',mem_range,pk,ite_true,T] at z
  rw [weighted,weighted]
  exact z

end Collatz.R28
