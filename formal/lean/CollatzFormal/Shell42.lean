import CollatzFormal.GrowthMasks
import CollatzFormal.Balances
import CollatzFormal.Entropy
import CollatzFormal.Length39

namespace Collatz.R42
open Finset
noncomputable section
set_option maxHeartbeats 2400000

def short (x : ℕ) := if x%2=0 then x/2 else (3*x+1)/2
def digit (x j : ℕ) := decide (short^[j] x % 2 = 1)
def bitCode (m x : ℕ) (i : Fin m) := digit x i
def count (m x : ℕ) := ∑ j ∈ range m, if digit x j then 1 else 0
def addend (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | j+1 => if digit x j then 3*addend x j+2^j else addend x j

theorem shortEq (m x : ℕ) :
    2^m*short^[m] x=3^count m x*x+addend x m := by
  induction m with
  | zero => simp [count,addend]
  | succ m ih =>
    rw [show count (m+1) x=count m x+(if digit x m then 1 else 0) from sum_range_succ _ _,
      addend,Function.iterate_succ_apply',pow_succ 2, mul_assoc]
    by_cases h : digit x m=true
    · have a : 2*short (short^[m] x)=3*short^[m] x+1 := by
        simp [digit] at h
        rw [short]; split <;> omega
      simp only [a,h,↓reduceIte,pow_succ]
      linarith
    · have a : 2*short (short^[m] x)=short^[m] x := by
        simp [digit] at h
        rw [short]; split <;> omega
      simp [a,h,ih]

theorem addBound (m x : ℕ) : addend x m + 2^m ≤ 3^m := by
  induction m with
  | zero => simp [addend]
  | succ m ih =>
    rw [addend,pow_succ,pow_succ]
    split <;> omega

theorem sameCode (m x y : ℕ) (h : bitCode m x=bitCode m y) :
    count m x=count m y ∧ addend x m=addend y m := by
  induction m with
  | zero => simp [count,addend]
  | succ m ih =>
    obtain ⟨a,b⟩ := ih (by funext i; exact congrFun h ⟨i.val,by omega⟩)
    have d : digit x m=digit y m := congrFun h ⟨m,by omega⟩
    unfold count at a ⊢
    rw [sum_range_succ,sum_range_succ,a,d,addend,addend,b,d]
    exact ⟨rfl,rfl⟩

theorem codeInj (m x y : ℕ) (h : bitCode m x=bitCode m y)
    (q : x/2^m=y/2^m) : x=y := by
  obtain ⟨a,b⟩ := sameCode m x y h
  have div (z : ℕ) : 2^m ∣ 3^count m z*z+addend z m := ⟨_,(shortEq m z).symm⟩
  have dx := div x
  rw [a,b] at dx
  have reduce (z : ℕ) (e : 2^m ∣ 3^count m y*z+addend y m) :
      2^m ∣ 3^count m y*(z%2^m)+addend y m := by
    rw [Nat.dvd_iff_mod_eq_zero,Nat.add_mod,Nat.mul_mod,Nat.mod_mod,← Nat.mul_mod,← Nat.add_mod]
    exact Nat.dvd_iff_mod_eq_zero.mp e
  have g := R39.smallRoot (((show Nat.Coprime 2 3 by decide).pow_left m).pow_right _)
    (Nat.mod_lt x (by positivity)) (Nat.mod_lt y (by positivity)) (reduce x dx) (reduce y (div y))
  have p := Nat.mod_add_div x (2^m)
  rw [g,q,Nat.mod_add_div] at p
  exact p.symm

def wt (b : Bool) : ℝ := if b then 3/2 else 1

theorem codeWeight (m x : ℕ) :
    (∏ i : Fin m, wt (bitCode m x i))=(3/2:ℝ)^count m x := by
  unfold bitCode
  rw [Fin.prod_univ_eq_prod_range (fun j => wt (digit x j))]
  unfold count
  rw [Finset.prod_congr (s₂:=range m) (g:=fun j => (3/2:ℝ)^(if digit x j then 1 else 0 : ℕ))
    rfl (by intro j _; unfold wt; split <;> simp),prod_pow_eq_pow_sum]

theorem mass (m : ℕ) (P : Finset ℕ)
    (lo : ∀ x∈P, 2^m ≤ x) (hi : ∀ x∈P, x < 32*2^m) :
    (∑ x∈P, (3/2:ℝ)^count m x) ≤ 31*(5/2:ℝ)^m := by
  classical
  let f (x : ℕ) := (x/2^m,bitCode m x)
  let g (z : ℕ × (Fin m → Bool)) := ∏ j, wt (z.2 j)
  have inj : Set.InjOn f P := by
    intro x _ y _ e
    exact codeInj m x y (congrArg Prod.snd e) (congrArg Prod.fst e)
  have sub : P.image f ⊆ Ico 1 32 ×ˢ (univ : Finset (Fin m → Bool)) := by
    intro z hz
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hz
    refine mem_product.mpr ⟨mem_Ico.mpr ⟨?_,?_⟩,mem_univ _⟩
    · exact (Nat.le_div_iff_mul_le (by positivity : 0<2^m)).mpr (by simpa using lo x hx)
    · exact (Nat.div_lt_iff_lt_mul (by positivity : 0<2^m)).mpr (hi x hx)
  have total : (∑ c : Fin m → Bool, ∏ i, wt (c i)) = (5/2:ℝ)^m := by
    rw [← Fintype.prod_sum (κ:=fun _ : Fin m => Bool) (fun _ b => wt b)]
    norm_num [Fintype.sum_bool,wt,div_pow]
  calc
    _ = ∑ z∈P.image f, g z := by rw [sum_image inj];exact sum_congr rfl fun x _ => (codeWeight m x).symm
    _ ≤ ∑ z∈Ico 1 32 ×ˢ (univ : Finset (Fin m → Bool)), g z :=
      sum_le_sum_of_subset_of_nonneg sub (by
        intro z _ _;exact prod_nonneg fun j _ => by unfold wt; split <;> norm_num)
    _ = _ := by rw [sum_product]; simp [g,total]

def g (t : ℕ) : ℝ := 32*(27/32:ℝ)^t+(243/1024:ℝ)^t+31*(3125/3456:ℝ)^t

theorem shell (t : ℕ) (P : Finset ℕ)
    (lo : ∀ x∈P, 32^t ≤ x) (hi : ∀ x∈P, x < 32^(t+1))
    (inj : Set.InjOn (short^[5*t]) P) : (P.card:ℝ) ≤ 32^t*g t := by
  let m := 5*t
  have two : (2:ℕ)^m=32^t := by unfold m;rw [pow_mul];norm_num
  let L := P.filter (fun x => count m x ≤ 3*t)
  let H := P.filter (fun x => ¬ count m x ≤ 3*t)
  let B := 32*27^t*32^t+3^m
  have small : L.image (short^[m]) ⊆ range (B/32^t) := by
    intro z hz
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hz
    obtain ⟨p,q⟩ := mem_filter.mp hx
    have d := hi x p
    rw [pow_succ] at d
    have a := Nat.mul_le_mul (Nat.pow_le_pow_right (by decide : 0<3) q) d.le
    rw [pow_mul] at a
    have b := addBound m x
    rw [mem_range,Nat.lt_iff_add_one_le,Nat.le_div_iff_mul_le (by positivity),mul_comm,← two,
      Nat.mul_add,shortEq]
    rw [two] at b
    rw [two]
    unfold B
    norm_num at a
    linarith only [a,b,two]
  have low : (L.card:ℝ) * 32^t ≤ 32*27^t*32^t+(3:ℝ)^m := by
    have d := card_le_card small
    rw [card_range,card_image_of_injOn (inj.mono (filter_subset _ _))] at d
    have v := (Nat.le_div_iff_mul_le (by positivity : 0<32^t)).mp d
    unfold B at v
    exact_mod_cast v
  have high : (H.card:ℝ) * (3/2:ℝ)^(3*t) ≤ 31*(5/2:ℝ)^m := by
    have a : H ⊆ P := filter_subset _ _
    have v := mass m H (fun x h => by rw [two];exact lo x (a h))
      (fun x h => by rw [two,mul_comm,← pow_succ];exact hi x (a h))
    refine le_trans ?_ v
    rw [← nsmul_eq_mul,← sum_const]
    apply sum_le_sum
    intro x h
    exact pow_le_pow_right₀ (by norm_num) (le_of_not_ge (mem_filter.mp h).2)
  have c : P.card=L.card+H.card := (card_filter_add_card_filter_not _).symm
  have hl : (L.card:ℝ) ≤ 32^t*(32*(27/32:ℝ)^t+(243/1024:ℝ)^t) := by
    apply le_of_mul_le_mul_right _ (show (0:ℝ)<32^t by positivity)
    apply low.trans
    unfold m
    rw [pow_mul]
    have a : (32:ℝ)^t*(27/32:ℝ)^t=27^t := by rw [← mul_pow];norm_num
    have b : (32:ℝ)^t*(243/1024:ℝ)^t*32^t=243^t := by rw [← mul_pow,← mul_pow];norm_num
    rw [show (3:ℝ)^5=243 by norm_num]
    apply le_of_eq
    linarith only [congrArg (fun x : ℝ => x*32^t) a,b]
  have hh : (H.card:ℝ) ≤ 32^t*(31*(3125/3456:ℝ)^t) := by
    apply le_of_mul_le_mul_right _ (show (0:ℝ)<(3/2:ℝ)^(3*t) by positivity)
    apply high.trans
    unfold m
    rw [pow_mul,pow_mul]
    have h : (32:ℝ)^t*(3125/3456:ℝ)^t*((3/2:ℝ)^3)^t=((5/2:ℝ)^5)^t := by
      rw [← mul_pow,← mul_pow];norm_num
    apply le_of_eq
    linarith only [h]
  rw [c,Nat.cast_add,g,mul_add]
  exact add_le_add hl hh

def tail (t : ℕ) : ℝ := 32*(27/32:ℝ)^t/(1-27/32)+(243/1024:ℝ)^t/(1-243/1024)+
    31*(3125/3456:ℝ)^t/(1-3125/3456)

theorem tailEq (t : ℕ) : tail t = g t + tail (t+1) := by
  unfold g tail
  simp only [pow_succ]
  ring

theorem aggregate (G T : ℕ → ℝ) (nn : ∀ j, 0≤T j)
    (rec' : ∀ j, T j=G j+T (j+1)) (P : Finset ℕ) (J : ℕ) (lo : ∀ x∈P, 32^J ≤ x)
    (cnt : ∀ t (L : Finset ℕ), L ⊆ P → (∀ x∈L, 32^t ≤ x) → (∀ x∈L, x<32^(t+1)) →
      (L.card:ℝ) ≤ 32^t*G t) :
    (∑ x∈P, (1:ℝ)/x) ≤ T J := by
  have aux (b : ℕ) (Q : Finset ℕ) (j : ℕ) (sub : Q ⊆ P)
      (l : ∀ x∈Q, 32^j ≤ x) (h : ∀ x∈Q, x<32^(j+b)) :
      (∑ x∈Q, (1:ℝ)/x) ≤ T j := by
    induction b generalizing Q j with
    | zero =>
      have e : Q=∅ := eq_empty_iff_forall_notMem.mpr fun x hx => not_lt.mpr (l x hx) (h x hx)
      rw [e,sum_empty]
      exact nn j
    | succ b ih =>
      let L := Q.filter (fun x => x<32^(j+1))
      let H := Q.filter (fun x => ¬x<32^(j+1))
      have a : L ⊆ Q := filter_subset _ _
      have d : H ⊆ Q := filter_subset _ _
      have sl := cnt j L (a.trans sub) (fun x hx => l x (a hx)) (fun x hx => (mem_filter.mp hx).2)
      have sh := ih H (j+1) (d.trans sub) (fun x hx => le_of_not_gt (mem_filter.mp hx).2)
        (fun x hx => by rw [show j+1+b=j+(b+1) by omega];exact h x (d hx))
      rw [← sum_filter_add_sum_filter_not Q (fun x => x<32^(j+1)),rec' j]
      refine add_le_add ?_ sh
      calc
        _ ≤ ∑ _x∈L, (1:ℝ)/(32^j) := by
          apply sum_le_sum
          intro x hx
          exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast l x (a hx))
        _ = (L.card:ℝ)/32^j := by rw [sum_const,nsmul_eq_mul];ring
        _ ≤ G j := (div_le_iff₀ (by positivity)).mpr (by rwa [mul_comm (G j)])
  apply aux (P.sup id+1) P J (Subset.refl _) lo
  intro x hx
  have l : x≤P.sup id := le_sup (f:=id) hx
  exact lt_of_le_of_lt (by omega : x ≤ J+(P.sup id+1))
    (Nat.lt_pow_self (by decide : 1<32))

theorem lengthFree (P : Finset ℕ) (J : ℕ) (lo : ∀ x∈P, 32^J ≤ x)
    (inj : ∀ t : ℕ, Set.InjOn (short^[5*t]) P) :
    (∑ x∈P, (1:ℝ)/x) ≤ tail J := by
  apply aggregate g tail (by intro j; unfold tail; norm_num; positivity) tailEq P J lo
  exact fun t L sub l h => shell t L l h ((inj t).mono sub)

theorem compensation (P : Finset ℕ) (J : ℕ) (lo : ∀ x∈P, 32^J ≤ x)
    (inj : ∀ t : ℕ, Set.InjOn (short^[5*t]) P) :
    (∏ x∈P, (1+1/(3*(x:ℝ)))) ≤ Real.exp (tail J/3) := by
  have h := lengthFree P J lo inj
  calc
    _ ≤ ∏ x∈P, Real.exp ((1/(x:ℝ))/3) := by
      apply prod_le_prod₀ (by intros; positivity)
      intro x _
      rw [show 1+1/(3*(x:ℝ))=1/x/3+1 by ring]
      exact Real.add_one_le_exp _
    _ ≤ _ := by rw [← Real.exp_sum,← sum_div];exact Real.exp_le_exp.mpr (by linarith)

theorem iterateShort (a x y : ℕ) (ox : Odd x) (p : 0<a) (e : 2^a*y=3*x+1) :
    short^[a] x=y := by
  have halv (i : ℕ) : short^[i] (2^i*y)=y := by
    induction i with
    | zero => simp
    | succ i ih =>
      rw [Function.iterate_succ_apply,pow_succ,mul_right_comm]
      simpa [short] using ih
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero p.ne'
  rw [Function.iterate_succ_apply,short]
  rw [Nat.odd_iff] at ox
  simp only [ox,one_ne_zero,↓reduceIte,← e,pow_succ]
  rw [mul_right_comm (2^j) 2 y,Nat.mul_div_cancel _ (by decide : 0<2)]
  exact halv j

theorem cycleComp {w : Word} (C : Cycle w) (J : ℕ) (lo : ∀ i<w.k, 32^J ≤ C.x i) :
    (2:ℝ)^S w.a w.k/3^w.k ≤ Real.exp (tail J/3) := by
  let P := (range w.k).image C.x
  have step (i : ℕ) : short^[w.a i] (C.x i)=C.x (i+1) :=
    iterateShort _ _ _ (C.odd i) (w.pos i) (C.step i)
  have path (i : ℕ) : short^[S w.a i] (C.x 0)=C.x i := by
    induction i with
    | zero => simp [S]
    | succ i ih =>
      rw [show S w.a (i+1)=S w.a i+w.a i from sum_range_succ _ _,add_comm,
        Function.iterate_add_apply,ih,step]
  let k := S w.a w.k
  have pos : 0<k := by
    have := single_le_sum (f:=w.a) (fun _ _ => Nat.zero_le _) (mem_range.mpr
      (show 0<w.k by have := w.len;omega))
    exact lt_of_lt_of_le (w.pos 0) this
  have per (x : ℕ) (h : x∈P) : short^[k] x=x := by
    obtain ⟨i,_,rfl⟩ := mem_image.mp h
    have p : short^[k] (C.x 0)=C.x 0 := (path w.k).trans (by simpa using C.per 0)
    rw [← path i,← Function.iterate_add_apply,add_comm,Function.iterate_add_apply,p]
  have rep (x : ℕ) (h : x∈P) (m : ℕ) : short^[k*m] x=x := by
    induction m with
    | zero => simp
    | succ m ih => rw [Nat.mul_succ,Function.iterate_add_apply,per x h,ih]
  have inj (t : ℕ) : Set.InjOn (short^[5*t]) P := by
    intro x hx y hy e
    have r := rep x hx (5*t)
    have s := rep y hy (5*t)
    have q : k*(5*t)=(k*(5*t)-5*t)+5*t := (Nat.sub_add_cancel (Nat.le_mul_of_pos_left _ pos)).symm
    rw [q,Function.iterate_add_apply,e,← Function.iterate_add_apply,← q,s] at r
    exact r.symm
  have l (x : ℕ) (h : x∈P) : 32^J≤x := by
    obtain ⟨i,hi,rfl⟩ := mem_image.mp h
    exact lo _ (mem_range.mp hi)
  have v := compensation P J l inj
  unfold P at v
  rw [prod_image (show Set.InjOn C.x (range w.k) from
    fun i hi j hj => C.inj i j (mem_range.mp hi) (mem_range.mp hj))] at v
  rw [C.product]
  exact v

theorem shortPath {n : ℕ} (o : Odd n) (i : ℕ) :
    short^[budgetAt n i] n=U^[i] n := by
  induction i with
  | zero => simp [budgetAt,S]
  | succ i ih =>
    rw [nextBudget,add_comm,Function.iterate_add_apply,ih,Function.iterate_succ_apply']
    exact iterateShort _ _ _ (oddAt o i) (posV (oddAt o i)) (exactStep _)

theorem oddSlot {n : ℕ} (o : Odd n) (k t : ℕ) (h : t<budgetAt n k)
    (odd : Odd (short^[t] n)) : ∃ i<k, short^[t] n=U^[i] n := by
  induction k with
  | zero => simp [budgetAt,S] at h
  | succ k ih =>
    by_cases q : t<budgetAt n k
    · obtain ⟨i,l,e⟩ := ih q
      exact ⟨i,by omega,e⟩
    obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le (le_of_not_gt q)
    rw [nextBudget] at h
    rw [add_comm (budgetAt n k) j,Function.iterate_add_apply,shortPath o] at odd ⊢
    cases j with
    | zero => exact ⟨k,by omega,rfl⟩
    | succ j =>
      let x := U^[k] n
      obtain ⟨b,hb⟩ := Nat.exists_eq_add_of_le (show j+1+1≤v x by unfold x;omega)
      have half (r y : ℕ) : short^[r] (2^r*y)=y := by
        induction r with
        | zero => simp
        | succ r ih =>
          rw [Function.iterate_succ_apply,pow_succ,mul_right_comm]
          simpa [short] using ih
      have g : short x=2^j*(2*(2^b*U x)) := by
        have f := exactStep x
        rw [hb,pow_add,pow_succ,pow_succ] at f
        have ox : x%2=1 := Nat.odd_iff.mp (oddAt o k)
        rw [short,ite_eq_right (by omega)]
        have eq : 3*x+1=2*(2^j*(2*(2^b*U x))) := by linarith only [f]
        rw [eq,Nat.mul_div_cancel_left _ (by decide : 0<2)]
      change Odd (short^[j+1] x) at odd
      rw [Function.iterate_succ_apply,g,half,Nat.odd_iff] at odd
      omega

theorem distinctImage {n : ℕ} (o : Odd n) (m i j : ℕ) (l : i<j)
    (e : short^[m] (U^[i] n)=short^[m] (U^[j] n)) :
    ∃ a<j+m, U^[a] n=U^[j+m] n := by
  have sm : StrictMono (budgetAt n) := strictMono_nat_of_lt_succ (by
    intro x;rw [nextBudget]; exact Nat.lt_add_of_pos_right (posV (oddAt o x)))
  have d : budgetAt n j+m ≤ budgetAt n (j+m) := by
    clear e
    induction m with
    | zero => simp
    | succ m ih =>
      rw [← Nat.add_assoc j m 1]
      have := sm (show j+m<j+m+1 by omega)
      omega
  let r := budgetAt n (j+m)-(budgetAt n j+m)
  have f : short^[r+(m+budgetAt n i)] n=U^[j+m] n := by
    rw [Function.iterate_add_apply,Function.iterate_add_apply,shortPath o,e,
      ← shortPath o j,← Function.iterate_add_apply,← Function.iterate_add_apply,
      show r+m+budgetAt n j=budgetAt n (j+m) by unfold r; omega,shortPath o]
  obtain ⟨a,p,q⟩ := oddSlot o (j+m) (r+(m+budgetAt n i))
    (by have := sm l;unfold r;omega) (by rw [f];exact oddAt o _)
  exact ⟨a,p,q.symm.trans f⟩

theorem freeCap (n : ℕ) (o : Odd n) (f : Free n) : Cap n := by
  refine ⟨tail 0/3,?_⟩
  intro k
  let P := (range k).image (fun i => U^[i] n)
  have l (x : ℕ) (h : x∈P) : 32^0≤x := by
    obtain ⟨i,_,rfl⟩ := mem_image.mp h
    have := Nat.odd_iff.mp (oddAt o i)
    norm_num;omega
  have inj (t : ℕ) : Set.InjOn (short^[5*t]) P := by
    intro x hx y hy e
    obtain ⟨i,_,rfl⟩ := mem_image.mp hx
    obtain ⟨j,_,rfl⟩ := mem_image.mp hy
    rcases lt_trichotomy i j with ij|ij|ij
    · obtain ⟨a,p,q⟩ := distinctImage o _ _ _ ij e
      exact (p.ne (f q)).elim
    · rw [ij]
    · obtain ⟨a,p,q⟩ := distinctImage o _ _ _ ij e.symm
      exact (p.ne (f q)).elim
  have h := lengthFree P 0 l inj
  unfold P at h
  unfold Free at f
  rw [sum_image f.injOn] at h
  apply le_trans _ (div_le_div_of_nonneg_right h (by norm_num : (0:ℝ)≤3))
  rw [sum_div]
  apply sum_le_sum
  intro i _
  unfold correction
  have z := Real.log_le_sub_one_of_pos (show (0:ℝ)<1+1/(3*(U^[i] n:ℝ)) by positivity)
  convert z using 1
  ring

theorem jumps : (∀ n : ℕ, Odd n → ¬Free n) ↔ ∀ s : Schedule, s.Light → s.Jumps :=
  growthJumps freeCap

theorem tailLimit : Filter.Tendsto tail Filter.atTop (nhds 0) := by
  have h (x : ℝ) (p : 0≤x) (l : x<1) (a : ℝ) :
      Filter.Tendsto (fun j : ℕ => a*x^j/(1-x)) Filter.atTop (nhds 0) := by
    simpa using ((tendsto_pow_atTop_nhds_zero_of_lt_one p l).const_mul a).div_const (1-x)
  unfold tail
  simpa using ((h (27/32) (by norm_num) (by norm_num) 32).add
    (h (243/1024) (by norm_num) (by norm_num) 1)).add (h (3125/3456) (by norm_num) (by norm_num) 31)
def edgeCost (j : ℕ) : ℝ := (5*(j:ℝ)*(32/31)+160/961)/32^j

theorem finitePath {n : ℕ} (o : Odd n) (k J : ℕ)
    (distinct : Set.InjOn (fun i => U^[i] n) (range k))
    (lo : ∀ i<k, 32^J≤U^[i] n) :
    (∑ i∈range k, (1:ℝ)/U^[i] n) ≤ tail J + edgeCost J := by
  let P := (range k).image (fun i => U^[i] n)
  have l (x : ℕ) (hx : x∈P) : 32^J≤x := by
    obtain ⟨i,h,rfl⟩ := mem_image.mp hx
    exact lo _ (mem_range.mp h)
  rw [← sum_image (f:=fun x : ℕ => (1:ℝ)/x) distinct]
  apply aggregate (fun t => g t+5*t/(32:ℝ)^t) (fun j => tail j+edgeCost j)
    (by intro j;unfold tail edgeCost;norm_num;positivity) _ P J l
  · intro t L sub a b
    let V := (range (k-5*t)).image (fun i => U^[i] n)
    have inj : Set.InjOn (short^[5*t]) V := by
      intro x hx y hy e
      obtain ⟨i,hi,rfl⟩ := mem_image.mp hx
      obtain ⟨j,hj,rfl⟩ := mem_image.mp hy
      rw [mem_range] at hi hj
      rcases lt_trichotomy i j with ij|ij|ij
      · obtain ⟨d,p,q⟩ := distinctImage o _ _ _ ij e
        exact (p.ne (distinct (mem_range.mpr (by omega)) (mem_range.mpr (by omega)) q)).elim
      · rw [ij]
      · obtain ⟨d,p,q⟩ := distinctImage o _ _ _ ij e.symm
        exact (p.ne (distinct (mem_range.mpr (by omega)) (mem_range.mpr (by omega)) q)).elim
    have low := shell t (L ∩ V) (fun x hx => a x (mem_inter.mp hx).1)
      (fun x hx => b x (mem_inter.mp hx).1) (inj.mono (inter_subset_right))
    have s : L ⊆ L ∩ V ∪ ((Ico (k-5*t) k).image (fun i => U^[i] n)) := by
      intro x hx
      obtain ⟨i,hi,rfl⟩ := mem_image.mp (sub hx)
      by_cases c : i<k-5*t
      · exact mem_union_left _ (mem_inter.mpr ⟨hx,mem_image.mpr ⟨i,mem_range.mpr c,rfl⟩⟩)
      · exact mem_union_right _ (mem_image.mpr ⟨i,mem_Ico.mpr ⟨le_of_not_gt c,mem_range.mp hi⟩,rfl⟩)
    have u := ((card_le_card s).trans (card_union_le _ _)).trans (Nat.add_le_add_left card_image_le _)
    rw [Nat.card_Ico] at u
    have q : (L.card:ℝ) ≤ ((L ∩ V).card:ℝ)+5*t := by
      exact_mod_cast (show L.card ≤ (L ∩ V).card+5*t by omega)
    rw [mul_add,mul_div_cancel₀ _ (by positivity : (32:ℝ)^t≠0)]
    exact q.trans (add_le_add_left low _)
  · intro j
    rw [tailEq]
    unfold edgeCost
    push_cast
    rw [pow_succ]
    ring
end
end Collatz.R42
