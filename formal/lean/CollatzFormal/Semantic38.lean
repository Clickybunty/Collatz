import CollatzFormal.HTable37

namespace Collatz.R38
open R37 R37.H29
set_option maxHeartbeats 1500000

-- Remaining three inverse steps, in their actual order. No tree search in the premise.
inductive Tail (n z S : ℕ) : ℕ → ℕ → ℕ → Prop where
  | start : Tail n z S 0 z S
  | step {k y b} (prev : Tail n z S k y b) (a t : ℕ)
      (pa : 0<a) (eq : t*2^a=3*y+1) (large : n<y) (free : y%3≠0) :
      Tail n z S (k+1) t (b+a)

-- Normalized interior coordinates: index 0 stands for position 3.
structure Interior (n p z S : ℕ) where
  X : ℕ → Set ℕ
  d : ℕ → ℕ
  s : ℕ → ℕ
  zero : X 0 = {p}
  first : s 1=depth p
  start : d 0=depth p
  next : ∀ i, 1≤ i → i≤22 → s (i+1)=s i+d i
  room : ∀ i, 1≤ i → i≤22 → s i+(23-i)≤S
  grid : ∀ i, 1≤ i → i≤22 → ∀ x ∈ X i,
    max (n+2) (Data.up (p*3^i) (2^s i)) ≤ x ∧
    x ≤ p*(3*n+1)^i/(n^i*2^s i) ∧
    Data.up (z*2^(S-s i)*n^(23-i)) ((3*n+1)^(23-i)) ≤ x ∧
    x ≤ z*2^(S-s i)/3^(23-i)
  phase : ∀ i, 1≤ i → i≤22 → ∀ x ∈ X i, ∀ y ∈ X i,
      x ≡ y [MOD 6*2^(d i)]
  val : ∀ i, i≤22 → ∀ x ∈ X i, depth x=d i
  edge : ∀ j, j<22 → ∃ x ∈ X j, go x ∈ X (j+1)
  double : ∀ j, j+1<22 → d j=d (j+1) →
    ∃ x ∈ X j, go x ∈ X (j+1) ∧ go (go x) ∈ X (j+2)

theorem restore {x y l u m : ℕ} (hm : 0<m) (hx : l≤x) (hy : l≤y) (hu : x≤u)
    (e : x ≡ y [MOD m]) :
    x ∈ List.range' (l+(y-l)%m) ((u-(l+(y-l)%m))/m+1) m := by
  have eq : (x-l)%m=(y-l)%m := by
    apply Nat.ModEq.add_left_cancel' l
    rwa [Nat.add_sub_of_le hx,Nat.add_sub_of_le hy]
  rw [← eq,List.mem_range']
  refine ⟨(x-l)/m,?_,?_⟩
  · apply Nat.lt_succ_of_le
    rw [Nat.le_div_iff_mul_le hm,mul_comm]
    have := Nat.mod_add_div (x-l) m
    omega
  · have := Nat.mod_add_div (x-l) m
    omega

theorem live {n p z S : ℕ} (C : Interior n p z S)
    (Z B : ℕ) (model : (Z=0 ∧ S≤B) ∨ (Z=z ∧ S=B))
    (fuel j : ℕ) (endAt : j+fuel≤22)
    (X P : List ℕ) (a : ℕ)
    (cx : ∀ x ∈ C.X j, x ∈ X)
    (prev : (j=0 ∧ a=0) ∨ (0<j ∧ a=C.d (j-1) ∧ ∀ x ∈ C.X (j-1), x ∈ P))
    (pos : 0<depth p) :
    dead n p Z B fuel (j+1) (C.s (j+1)) X a P=false := by
  induction fuel generalizing j X P a with
  | zero => rfl
  | succ f ih =>
    let i := j+1
    have li : 1≤ i := by omega
    have ui : i≤22 := by omega
    have cap := C.room i li ui
    have le : S≤B := by omega
    have room : ¬ C.s i + (23-i)>B := by omega
    let l := max (n+2) (Data.up (p*3^i) (2^C.s i))
    let u := p*(3*n+1)^i/(n^i*2^C.s i)
    let L := if Z=0 then l else max l (Data.up (Z*2^(B-C.s i)*n^(23-i)) ((3*n+1)^(23-i)))
    let U := if Z=0 then u else min u (Z*2^(B-C.s i)/3^(23-i))
    have bounds (x) (hx : x ∈ C.X i) : L≤x ∧ x≤U := by
      obtain ⟨l1,u1,l2,u2⟩ := C.grid i li ui x hx
      unfold L U
      split
      · exact ⟨l1,u1⟩
      · obtain ⟨rfl,rfl⟩ := model.resolve_left (fun h => by exact (by assumption : Z≠0) h.1)
        exact ⟨max_le l1 l2,le_min u1 u2⟩
    obtain ⟨x,hx,hy⟩ := C.edge j (by omega)
    have dy := C.val i ui _ hy
    have dx := C.val j (by omega) x hx
    obtain ⟨ly,uy⟩ := bounds _ hy
    let m := 6*2^depth (go x)
    let Y := List.range' (L+(go x-L)%m) ((U-(L+(go x-L)%m))/m+1) m
    have cy : ∀ y ∈ C.X i, y ∈ Y := by
      intro y h
      obtain ⟨l1,u1⟩ := bounds y h
      exact restore (by unfold m; positivity) l1 ly u1 (by unfold m; rw [dy]; exact C.phase i li ui y h _ hy)
    have good : (decide (a=depth x) && !(P.any fun u => X.contains (go u) && Y.contains (go (go u))))=false := by
      by_cases he : a=depth x
      · rcases prev with ⟨rfl,rfl⟩|⟨pj,pa,cp⟩
        · rw [C.start] at dx
          omega
        · obtain ⟨v,hv,gv,hv2⟩ := C.double (j-1) (by omega) (by rw [Nat.sub_add_cancel pj]; exact pa.symm.trans (he.trans dx))
          rw [Nat.sub_add_cancel pj] at gv
          rw [show j-1+2=i by omega] at hv2
          have hp : (P.any fun u => X.contains (go u) && Y.contains (go (go u)))=true :=
            List.any_eq_true.mpr ⟨v,cp _ hv,by simp [cx _ gv,cy _ hv2]⟩
          rw [hp]; simp
      · simp [he]
    rw [dead,ite_eq_right room]
    change (if U<L then true else X.all _) = false
    rw [ite_eq_right (not_lt.mpr (ly.trans uy))]
    apply Bool.eq_false_iff.mpr
    intro all
    have t := List.all_eq_true.mp all x (cx x hx)
    have recu := ih i (by omega) Y X (depth x) cy
      (Or.inr ⟨li,by simpa [i] using dx,by simpa [i] using cx⟩)
    rw [C.next i li ui,← dy] at recu
    change (if decide (go x<L) || decide (U<go x) then true else
      if decide (a=depth x) && !(P.any fun u => X.contains (go u) && Y.contains (go (go u)))
      then true else dead n p Z B f (i+1) (C.s i+depth (go x)) Y (depth x) X)=true at t
    simp only [decide_eq_false_iff_not.mpr (not_lt.mpr ly),
      decide_eq_false_iff_not.mpr (not_lt.mpr uy),Bool.false_or,Bool.false_eq_true,ite_false] at t
    rw [good] at t
    simp [recu] at t

theorem backwards {n p z S : ℕ} (C : Interior n p z S) (hs : 23≤S)
    (low : p*3^23≤z*2^S) (high : n^23*(z*2^S)≤p*(3*n+1)^23)
    (pos : 0<depth p) {k t b : ℕ} (path : Tail n z S k t b) :
    23+k+S-23≤b ∧ back n p k t b=false := by
  induction path with
  | start =>
    constructor
    · omega
    rw [back,ite_eq_right]
    · rw [← C.first]
      exact live C z S (Or.inr ⟨rfl,rfl⟩) 22 0 (by decide) [p] [] 0 (by simp [C.zero]) (Or.inl ⟨rfl,rfl⟩) pos
    · simp only [Bool.or_eq_true,decide_eq_true_eq,not_or]; exact ⟨not_lt.mpr low,not_lt.mpr high⟩
  | @step k y b prev a t pa eq large free ih =>
    constructor
    · omega
    rw [back]
    apply Bool.eq_false_iff.mpr
    intro w
    have r := List.all_eq_true.mp w a (by rw [List.mem_range'_1]; omega)
    rw [eq] at r
    simp only [show 3*y+1-1=3*y by omega,show 3*y/3=y by omega,
      show 3*y%3=0 by omega,show b+a-a=b by omega] at r
    simp [free,not_le.mpr large,ih.2] at r

theorem h29 {n z S A : ℕ} (hn : 7≤n) (phase : n%4=3) (free : n%3≠0)
    (l : 3^29<2^A) (u : n^29*2^A≤(3*n+1)^29)
    (x y p : ℕ) (ex : go n=x) (ey : go x=y) (ep : go y=p)
    (lx : n<x) (ly : n<y) (lp : n<p) (pos : 0<depth p)
    (C : Interior n p z S) (hs : 23≤S)
    (low : p*3^23≤z*2^S) (high : n^23*(z*2^S)≤p*(3*n+1)^23)
    (path : Tail n z S 3 n (A-(depth n+depth x+depth y))) : False := by
  obtain ⟨size,no⟩ := backwards C hs low high pos path
  have B := live C 0 (A-(depth n+depth x+depth y)-3) (Or.inl ⟨rfl,by omega⟩)
    18 0 (by decide) [p] [] 0 (by simp [C.zero]) (Or.inl ⟨rfl,rfl⟩) pos
  rw [C.first] at B
  have g := allRows n A hn phase l u
  unfold row at g
  simp only [ex,ey,ep] at g
  have room : ¬ A<depth n+depth x+depth y+26 := by omega
  rw [mul_comm (n^29)] at u
  simp [free,not_lt.mpr u,not_le.mpr lx,not_le.mpr ly,not_le.mpr lp,room,B,no] at g

-- Every survivor of the 1- and 2-edge tests supplies these local witnesses.
def Local (X : ℕ → Set ℕ) (d : ℕ → ℕ) :=
  (∀ j, j<22 → ∃ x ∈ X j, go x ∈ X (j+1)) ∧
  ∀ j, j+1<22 → ∃ x ∈ X j, ∃ y ∈ X (j+1), ∃ z ∈ X (j+2),
    let e := (2:ℤ)^d j*y-3*x-1
    let f := (2:ℤ)^d (j+1)*z-3*y-1
    e+f=0 ∧ (d j=d (j+1) → e=f)

theorem valExact (x y a b : ℕ) (odd : y%2=1) (bound : a≤b) (step : 2^a*y=3*x+1) :
    valuation b (3*x+1)=a := by
  rw [← step]
  clear step
  induction a generalizing b with
  | zero =>
    cases b with
    | zero => rfl
    | succ b => simp [valuation,odd]
  | succ a ih =>
    cases b with
    | zero => omega
    | succ b =>
      rw [valuation,pow_succ',mul_assoc]
      simp [ih b (by omega)]

theorem extractDouble (X : ℕ → Set ℕ) (d : ℕ → ℕ) (ok : Local X d)
    (odd : ∀ i≤22, ∀ x ∈ X i, x%2=1) (bd : ∀ i≤22, d i≤47)
    (j : ℕ) (bound : j+1<22) (tie : d j=d (j+1)) :
    ∃ x ∈ X j, go x ∈ X (j+1) ∧ go (go x) ∈ X (j+2) := by
  obtain ⟨x,hx,y,hy,z,hz,e,r⟩ := ok.2 j bound
  specialize r tie
  have a : 2^d j*y=3*x+1 := by
    zify
    omega
  have b : 2^d (j+1)*z=3*y+1 := by
    zify
    omega
  have f : go x=y := by
    unfold go depth
    rw [valExact x y _ _ (odd _ (by omega) _ hy) (le_trans (bd j (by omega)) (by decide)) a,← a]
    exact Nat.mul_div_cancel_left _ (by positivity)
  have g : go y=z := by
    unfold go depth
    rw [valExact y z _ _ (odd _ (by omega) _ hz) (le_trans (bd (j+1) (by omega)) (by decide)) b,← b]
    exact Nat.mul_div_cancel_left _ (by positivity)
  exact ⟨x,hx,by rwa [f],by rwa [f,g]⟩

-- Unfiltered directed boxes can equivalently be specified by one residue
-- modulo 6*2^d and the existence of an odd quotient of 3*x+1.
structure V2 (n p z S : ℕ) where
  X : ℕ → Set ℕ
  d : ℕ → ℕ
  s : ℕ → ℕ
  zero : X 0 = {p}
  first : s 1=d 0
  next : ∀ i, 1≤ i → i≤22 → s (i+1)=s i+d i
  room : ∀ i, 1≤ i → i≤22 → s i+(23-i)≤S
  grid : ∀ i, 1≤ i → i≤22 → ∀ x ∈ X i,
    max (n+2) (Data.up (p*3^i) (2^s i)) ≤ x ∧
    x ≤ p*(3*n+1)^i/(n^i*2^s i) ∧
    Data.up (z*2^(S-s i)*n^(23-i)) ((3*n+1)^(23-i)) ≤ x ∧
    x ≤ z*2^(S-s i)/3^(23-i)
  phase : ∀ i, 1≤ i → i≤22 → ∀ x ∈ X i, ∀ y ∈ X i,
      x ≡ y [MOD 6*2^(d i)]
  bounds : ∀ i≤22, 0<d i ∧ d i≤47
  odd : ∀ i≤22, ∀ x ∈ X i, x%2=1
  directed : ∀ i≤22, ∀ x ∈ X i, ∃ y, y%2=1 ∧ 2^d i*y=3*x+1

-- The two pure price sides need not use the same assignment.
def middle (x : ℕ → ℕ) : ℚ := ∏ i ∈ Finset.range 23, (3+1/(x i:ℚ))
def bracket (n p z S : ℕ) :=
  ∃ x y : ℕ → ℕ, (∀ i<23, n≤x i ∧ n≤y i) ∧
     p*middle x ≤ z*(2:ℚ)^S ∧ z*(2:ℚ)^S ≤ p*middle y

theorem band23 {n p z S : ℕ} (hn : 7≤n) (g : bracket n p z S) :
    p*3^23≤z*2^S ∧ n^23*(z*2^S)≤p*(3*n+1)^23 := by
  obtain ⟨x,y,h,l,u⟩ := g
  have a : (3:ℚ)^23≤middle x := by
    calc
      _ = ∏ _i ∈ Finset.range 23, (3:ℚ) := by simp
      _ ≤ _ := Finset.prod_le_prod₀ (by intros; positivity) (fun i _ => by exact le_add_of_nonneg_right (by positivity))
  have b : (n:ℚ)^23 * middle y ≤ (3*(n:ℚ)+1)^23 := by
    unfold middle
    rw [show (n:ℚ)^23 = ∏ _i ∈ Finset.range 23,(n:ℚ) by simp,
        show (3*(n:ℚ)+1)^23 = ∏ _i ∈ Finset.range 23,(3*(n:ℚ)+1) by simp,
        ← Finset.prod_mul_distrib]
    apply Finset.prod_le_prod₀ (by intros; positivity)
    intro i hi
    have hi' := (h i (Finset.mem_range.mp hi)).2
    have py : 0 < (y i:ℚ) := by exact_mod_cast (show 0<y i by omega)
    rw [mul_add, mul_one_div,mul_comm (n:ℚ) 3]
    exact add_le_add le_rfl ((div_le_iff₀ py).mpr (by simpa using (show (n:ℚ)≤y i by exact_mod_cast hi')))
  constructor
  · exact_mod_cast (mul_le_mul_of_nonneg_left a (Nat.cast_nonneg (α:=ℚ) p)).trans l
  · have c := mul_le_mul_of_nonneg_left u (show 0≤(n:ℚ)^23 by positivity)
    rw [mul_left_comm _ (p:ℚ)] at c
    exact_mod_cast c.trans (mul_le_mul_of_nonneg_left b (Nat.cast_nonneg (α:=ℚ) p))

theorem semantic29 {n z S A : ℕ} (hn : 7≤n) (phase : n%4=3) (free : n%3≠0)
    (l : 3^29<2^A) (u : n^29*2^A≤(3*n+1)^29)
    (x y p : ℕ) (ex : go n=x) (ey : go x=y) (ep : go y=p)
    (lx : n<x) (ly : n<y) (lp : n<p) (V : V2 n p z S) (hs : 23≤S)
    (path : Tail n z S 3 n (A-(depth n+depth x+depth y)))
    (prices : bracket n p z S) (Y : ℕ → Set ℕ) (sub : ∀ i, Y i ⊆ V.X i)
    (ok : Local Y V.d) : False := by
  have val (i) (hi : i≤22) (t) (ht : t ∈ V.X i) : depth t=V.d i := by
    obtain ⟨r,o,e⟩ := V.directed i hi t ht
    exact valExact _ _ _ _ o (le_trans (V.bounds i hi).2 (by decide)) e
  have dp := val 0 (by decide) p (by simp [V.zero])
  have db := extractDouble Y V.d ok (fun i hi t ht => V.odd i hi t (sub i ht))
    (fun i hi => (V.bounds i hi).2)
  have bd := band23 hn prices
  refine h29 hn phase free l u x y p ex ey ep lx ly lp
    (by rw [dp]; exact (V.bounds 0 (by decide)).1)
    ⟨V.X,V.d,V.s,V.zero,V.first.trans dp.symm,dp.symm,V.next,V.room,V.grid,V.phase,val,?_,?_⟩
    hs bd.1 bd.2 path
  · intro j hj
    obtain ⟨r,h,g⟩ := ok.1 j hj
    exact ⟨r,sub j h,sub _ g⟩
  · intro j hj e
    obtain ⟨r,h,g,k⟩ := db j hj e
    exact ⟨r,sub j h,sub _ g,sub _ k⟩

end Collatz.R38
