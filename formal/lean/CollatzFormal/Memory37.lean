import CollatzFormal.Cover36
import CollatzFormal.Lifts

namespace Collatz.R37
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192

-- A witness supplies exactly the two anchored segments, not the inner path.
structure Data where
  n : ℕ
  w : List ℕ
  front : List ℕ
  back : List ℕ

namespace Data
def k (d : Data) := d.w.length
def h (d : Data) := d.k/8
def q (d : Data) := d.k-d.h
def s (d : Data) (i : ℕ) := (d.w.take i).sum
def a (d : Data) (i : ℕ) := d.w[i%d.k]?.getD 0
def fixedVal (d : Data) (i : ℕ) :=
  if i ≤ d.h then d.front[i]?.getD 0 else d.back[i-d.q]?.getD 0

def up (x y : ℕ) := (x+y-1)/y
def limits (d : Data) (i : ℕ) : ℕ × ℕ :=
  if i ≤ d.h || d.q ≤ i then (d.fixedVal i,d.fixedVal i)
  else
    let n := d.n
    let r := i-d.h
    let t := d.q-i
    let D := 2^d.s i
    let E := 2^(d.s i-d.s d.h)
    let F := d.fixedVal d.q*2^(d.s d.q-d.s i)
    let x := d.fixedVal d.h
    (max (max (n+2) (up (n*3^i) D))
       (max (up (x*3^r) E) (up (F*n^t) ((3*n+1)^t))),
     min (n*(3*n+1)^i/(D*n^i)) (min (x*(3*n+1)^r/(E*n^r)) (F/3^t)))

def grid (d : Data) (i : ℕ) :=
  let (l,r) := d.limits i
  let b := d.a i
  let c := d.a (i+d.k-1)
  (List.range' l (r+1-l)).filter fun x =>
    x%2 == 1 && (2^c*x)%3 == 1 && (3*x+1)%2^(b+1) == 2^b

def ok (d : Data) : Bool :=
  let n := d.n
  let I := List.range d.k
  let A := d.s d.k
  let ends := d.front ++ d.back.dropLast
  decide (d.k ≥ 2 ∧ n > 1 ∧ n%2=1 ∧ n%3≠0 ∧
    3^d.k < 2^A ∧ 2^A*n^d.k ≤ (3*n+1)^d.k ∧
    d.front.length=d.h+1 ∧ d.back.length=d.h+1 ∧
    d.fixedVal 0=n ∧ d.fixedVal d.k=n ∧ ends.Nodup) &&
  (ends.drop 1).all (fun x => decide (n+2 ≤ x)) &&
  (I.drop 1).all (fun j => I.any fun i => d.a i != d.a (i+j)) &&
  I.all fun i =>
    let X := d.grid i
    let Y := d.grid ((i+1)%d.k)
    decide (0 < d.a i) && X.any fun x => Y.any fun y => 3*x+1 == 2^d.a i*y

def same (d e : Data) (L : ℕ) : Bool :=
  d.n == e.n && d.k == e.k && d.s d.k == e.s e.k &&
  d.front == e.front && d.back == e.back && d.a (d.k-1) == e.a (e.k-1) &&
  d.a 0 == e.a 0 && d.w.reverse.take L == e.w.reverse.take L

def factors (d : Data) (lower : Bool) :=
  (List.range d.k).map fun i =>
    let X := d.grid i
    if lower then X.getLast?.getD 0 else X.head?.getD 0

def below (d : Data) : Bool :=
  let xs := d.factors false
  decide ((xs.map (fun x => 3*x+1)).prod < 2^d.s d.k * xs.prod)

def above (d : Data) : Bool :=
  let xs := d.factors true
  decide (2^d.s d.k * xs.prod < (xs.map (fun x => 3*x+1)).prod)
end Data

def M := ∀ u v : Data, u.ok = true → v.ok = true →
  u.same v (Nat.sqrt (u.k-1)+1) = true →
  (u.below = true ∧ v.below = true) ∨ (u.above = true ∧ v.above = true)

def left : Data := ⟨103,[1,1,2,1,1,1,2,3,1,1,2,1,2,1,1,1,1,1,1,1,2,1,1,1,2,3,5,3,2],[103,155,233,175],[3893,365,137,103]⟩
def right : Data := ⟨103,[1,1,2,1,1,1,2,3,1,1,2,1,2,1,1,1,1,1,1,2,1,1,1,1,2,3,5,3,2],[103,155,233,175],[3893,365,137,103]⟩

theorem okLeft : left.ok = true := by decide +kernel
theorem okRight : right.ok = true := by decide +kernel
theorem sides : left.below = true ∧ left.above = false ∧
    right.below = false ∧ right.above = true := by decide +kernel
theorem notM : ¬ M := by
  intro h
  rcases h left right okLeft okRight (by decide +kernel) with h|h
  · exact Bool.false_ne_true (sides.2.2.1.symm.trans h.2)
  · exact Bool.false_ne_true (sides.2.1.symm.trans h.1)

theorem memory {α : Type} (opposite : α → α → Prop) (common : α → α → ℕ)
    (u v : α) (w : opposite u v)
    (maximal : ∀ a b, opposite a b → common a b ≤ common u v) (L : ℕ) :
    (∀ a b, opposite a b → common a b < L) ↔ common u v + 1 ≤ L := by
  constructor
  · exact fun h => h u v w
  · intro h a b ab
    exact lt_of_le_of_lt (maximal a b ab) h

theorem cut (D l u b c : ℚ) (hb : 0 < b) (hc : 0 < c) :
    (l ≤ D/b ∧ D/c ≤ u) ↔ (l*b ≤ D ∧ D ≤ u*c) := by
  rw [le_div_iff₀ hb,div_le_iff₀ hc]

theorem equalZero (e f : ℤ) (h : e=f) (s : e+f=0) : e=0 ∧ f=0 := by omega

def triple (d : Data) : Bool :=
  (d.grid 16).any fun x => (d.grid 17).any fun y => (d.grid 18).any fun z =>
    3*x+1 == 2*y && 3*y+1 == 2*z

theorem conflict : left.a 16=1 ∧ left.a 17=1 ∧ right.a 16=1 ∧ right.a 17=1 ∧
    triple left=false ∧ triple right=false := by decide +kernel

theorem shiftStep (x y c d m D : ℕ) (h : D*y=3*x+1) (s : D*d=3*c) :
    D*(y+d*m)=3*(x+c*m)+1 := by
  rw [mul_add,← mul_assoc D d,s,h]
  ring

theorem jumpCut (s : Schedule) (t : ℕ → ℕ) (large : ∀ i, i ≤ t i)
    (jump : ∀ i, ∃ j, t i ≤ j ∧ j < t (i+1) ∧ s.rep j < s.rep (j+1)) :
    ¬ ∃ n, Odd n ∧ ∀ i, v (U^[i] n) = s.a i := by
  rw [← s.stableIff,← s.jumpsIff]
  intro i
  obtain ⟨j,l,_,r⟩ := jump i
  exact ⟨j,le_trans (large i) l,r⟩

theorem rejectH (d : Data) (hd : d=left ∨ d=right) (x y z : ℕ)
    (hx : x ∈ d.grid 16) (hy : y ∈ d.grid 17) (hz : z ∈ d.grid 18)
    (e f : ℤ) (he : e=2*(y:ℤ)-3*x-1) (hf : f=2*(z:ℤ)-3*y-1)
    (eq : e=f) (s : e+f=0) : False := by
  have zero := equalZero e f eq s
  have ht : triple d=true := by
    unfold triple
    refine List.any_eq_true.mpr ⟨x,hx,List.any_eq_true.mpr ⟨y,hy,
      List.any_eq_true.mpr ⟨z,hz,?_⟩⟩⟩
    simp only [Bool.and_eq_true,beq_iff_eq]
    omega
  have no : triple d=false := by
    rcases hd with rfl|rfl
    · exact conflict.2.2.2.2.1
    · exact conflict.2.2.2.2.2
  simp [no] at ht

theorem memoryPair (L : ℕ) :
    left.w.reverse.take L = right.w.reverse.take L ↔ L ≤ 8 := by
  constructor
  · intro h
    by_contra! hL
    have t := congrArg (List.take 9) h
    simp only [List.take_take,min_eq_left (show 9 ≤ L by omega)] at t
    exact (by decide +kernel : left.w.reverse.take 9 ≠ right.w.reverse.take 9) t
  · intro h
    interval_cases L <;> decide +kernel

def single : Data := ⟨31,
  [1,1,1,1,2,2,1,2,1,1,2,1,1,1,2,3,1,1,2,1,2,1,1,1,1,1,1,2,1,3,2,1,2,2,1,1,2,3,2,1,1,1,3,1,2,6],
  [31,47,71,107,161,121],[1043,1565,587,881,661,31]⟩

def Individual := ∀ d : Data, d.ok=true → d.below=true ∨ d.above=true

theorem single46 : single.ok=true ∧ single.below=false ∧ single.above=false := by
  decide +kernel

theorem notIndividual : ¬ Individual := by
  intro h
  have f := h single single46.1
  simp [single46.2.1,single46.2.2] at f

theorem mixedGap (a b c : ℤ) (ha : 0 ≤ a ∧ a ≤ 3) (hb : 0 ≤ b ∧ b ≤ 2)
    (hc : 0 ≤ c ∧ c ≤ 1) : 16*c-2*b-3*a ≠ 2 := by omega

theorem mixed46 : single.a 35=1 ∧ single.a 36=2 ∧
    single.grid 35=[1427,1439,1451,1463] ∧ single.grid 36=[2129,2153,2177] ∧
    single.grid 37=[1597,1645] ∧
    ((single.grid 35).any fun x => (single.grid 36).any fun y =>
      (single.grid 37).any fun z => 4*z == 3*x+y+2) = false := by decide +kernel

theorem phase48 (a b c d f : ℤ)
    (ha : 0 ≤ a) (hb : 0 ≤ b ∧ b ≤ 5) (hd : 0 ≤ d ∧ d ≤ 6) (hf : f ≤ 5)
    (e : 2+4*b-3*a = 4*d-3*c) (g : 2*c-3*b = 1+4*f-3*d) :
    b-d=1 ∧ a=4+2*f ∧
      48 ∣ -2*(24+48*b-36*a+(48*c-72*b)) := by
  have h : b-d=1 := by omega
  have u : a=4+2*f := by omega
  refine ⟨h,u,?_⟩
  exact ⟨5+b+3*f-2*c,by omega⟩

theorem constantBlock (I : Finset ℕ) (e : ℕ → ℤ) (p : ℤ) (ne : I.Nonempty)
    (same : ∀ i ∈ I, e i=p) (zero : ∑ i ∈ I, e i=0) : p=0 := by
  have h : (I.card:ℤ)*p=0 := by
    rw [← zero,Finset.sum_congr rfl same,Finset.sum_const,nsmul_eq_mul]
  exact (mul_eq_zero.mp h).resolve_left (by exact_mod_cast ne.card_pos.ne')

def joint : Data := ⟨31,
  [1,1,1,1,2,2,1,2,1,1,2,1,1,1,2,3,1,1,2,1,2,1,1,1,1,1,1,1,3,3,1,1,1,1,1,2,1,2,4,3,1,2,1,1,2,6],
  [31,47,71,107,161,121],[521,391,587,881,661,31]⟩

def fixedLower (d : Data) (i y : ℕ) :=
  let xs := (d.factors true).set i y
  2^d.s d.k * xs.prod < (xs.map (fun x => 3*x+1)).prod

theorem jointPrice : joint.ok=true ∧ joint.above=false ∧ joint.below=false ∧
    joint.a 24=1 ∧ joint.a 25=1 ∧
    joint.grid 24=[1055,1067,1079] ∧ joint.grid 25=[1583,1595,1607,1619] ∧
    joint.grid 26=[2363,2375,2387,2399,2411,2423,2435] ∧
    fixedLower joint 24 1055 := by
  unfold fixedLower
  decide +kernel

theorem jointCut (x y z : ℕ) (hx : x ∈ joint.grid 24) (hy : y ∈ joint.grid 25)
    (hz : z ∈ joint.grid 26) (price : x ≠ 1055)
    (tie : 2*(y:ℤ)-3*x-1=2*(z:ℤ)-3*y-1)
    (bal : (2*(y:ℤ)-3*x-1)+(2*(z:ℤ)-3*y-1)=0) : False := by
  obtain ⟨_,_,_,_,_,a,b,c,_⟩ := jointPrice
  rw [a] at hx
  rw [b] at hy
  rw [c] at hz
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hx hy hz
  omega

end Collatz.R37
