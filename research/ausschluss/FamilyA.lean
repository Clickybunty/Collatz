import CoverA
namespace Collatz.Supplement
set_option maxHeartbeats 2000000
set_option maxRecDepth 8000

def pool : List Pair → List ℕ
  | [] => []
  | (x,y)::l => x ++ y ++ pool l

def valid (i : ℕ) : Prop :=
  189038 ≤ i ∧ i < 190537 ∧ 20000 ≤ i*301994%190537 ∧ i*301994%190537 < 79080
instance (i : ℕ) : Decidable (valid i) := by unfold valid; infer_instance

def ok (x t : List ℕ) : Bool :=
  decide x.Nodup && x.all (fun i => decide (valid i) && decide (i ∉ t))
def check : List Pair → Bool
  | [] => true
  | (x,y)::l => (x.length == y.length) && ok x (pool l) && ok y (pool l) && check l
def count : List Pair → ℕ
  | [] => 0
  | (x,_)::l => x.length + count l

theorem checked : check (one++two) = true ∧ count (one++two) = 161 := by decide +kernel

theorem legal {l t} (h : Pick l t) (e : check l = true) :
    t.Nodup ∧ t.length = count l ∧ ∀ i ∈ t, i ∈ pool l ∧ valid i := by
  induction h with
  | nil => simp [count]
  | @cons x y t l z hz _ ih =>
    simp only [check,Bool.and_eq_true,beq_iff_eq] at e
    obtain ⟨nd,len,mem⟩ := ih e.2
    have oz : ok z (pool l) = true := hz.elim (fun h => h.symm ▸ e.1.1.2) (fun h => h.symm ▸ e.1.2)
    simp only [ok,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true] at oz
    refine ⟨List.nodup_append.mpr ⟨oz.1,nd,?_⟩,?_,?_⟩
    · intro i hi j hj eq
      subst j
      exact (oz.2 i hi).2 (mem i hj).1
    · rw [List.length_append,count,len]
      rcases hz with rfl | rfl
      · rfl
      · rw [e.1.1.1]
    · intro i hi
      rcases List.mem_append.mp hi with a|a
      · refine ⟨?_,(oz.2 i a).1⟩
        rcases hz with rfl|rfl <;> simp [pool,a]
      · exact ⟨List.mem_append_right _ (mem i a).1,(mem i a).2⟩

def profile (t : List ℕ) (i : ℕ) := pref i - if i ∈ t then 1 else 0
def steps (t : List ℕ) (i : ℕ) := profile t (i+1) - profile t i

theorem strip {t : List ℕ} (ht : ∀ i ∈ t, valid i) (i : ℕ) :
    190537*profile t i ≤ i*301994 ∧ i*301994 < 190537*profile t i + 269617 := by
  have a := ht i
  unfold valid at a
  have eq := Nat.mod_add_div (i*301994) 190537
  have lt := Nat.mod_lt (i*301994) (by decide : 0 < 190537)
  unfold profile pref grid
  by_cases h : i ∈ t
  · specialize a h
    simp only [h,↓reduceIte]
    split <;> omega
  · simp only [h,↓reduceIte]
    split <;> omega

theorem slope {t : List ℕ} (ht : ∀ i ∈ t, valid i) (i : ℕ) :
    profile t i < profile t (i+1) ∧ profile t (i+1) ≤ profile t i + 2 := by
  have a := strip ht i
  have b := strip ht (i+1)
  constructor
  · by_contra! h; linarith
  · by_contra! h; have : profile t i + 3 ≤ profile t (i+1) := h; linarith

def word (t : List ℕ) (ht : ∀ i ∈ t, valid i) : Word where
  k := 190537
  a i := steps t (i%190537)
  len := by decide
  pos i := Nat.sub_pos_of_lt (slope ht _).1
  per i := by simp

theorem path {t : List ℕ} (ht : ∀ i ∈ t, valid i) (i : ℕ) (hi : i ≤ 190537) :
    S (word t ht).a i = profile t i := by
  induction i with
  | zero => simp [S,profile,pref,grid]
  | succ i ih =>
    rw [S,Finset.sum_range_succ,← S,ih (by omega)]
    change profile t i + steps t (i%190537) = _
    rw [Nat.mod_eq_of_lt (by omega),steps,Nat.add_sub_of_le (slope ht i).1.le]

theorem balance {t : List ℕ} (ht : ∀ i ∈ t, valid i) (nd : t.Nodup) :
    B (word t ht).a 190537 + cost t = offset pref 190537 := by
  have sum : cost t = ∑ i ∈ Finset.range 190537, if i ∈ t then weight i else 0 := by
    rw [← Finset.sum_filter]
    have eq : (Finset.range 190537).filter (fun i => i ∈ t) = t.toFinset := by
      ext i
      simp only [Finset.mem_filter,Finset.mem_range,List.mem_toFinset]
      exact ⟨And.right,fun h => ⟨(ht i h).2.1,h⟩⟩
    rw [eq,List.sum_toFinset _ nd]
    rfl
  have base (k : ℕ) : offset pref k = ∑ i ∈ Finset.range k, 3^(k-1-i)*2^pref i := by
    induction k with
    | zero => simp [offset]
    | succ k ih =>
      rw [offset,ih,Finset.sum_range_succ,Finset.mul_sum]
      congr 1
      · refine Finset.sum_congr rfl fun i hi => ?_
        have := Finset.mem_range.mp hi
        rw [show k+1-1-i = k-1-i+1 by omega, pow_succ]
        ring
      · simp
  rw [weighted,sum,← Finset.sum_add_distrib,base]
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [path ht i (Finset.mem_range.mp hi).le,profile]
  by_cases h : i ∈ t
  · have v := ht i h
    unfold valid at v
    have g : pref i = grid i := by unfold pref; split <;> omega
    have b : grid i - 1 + 1 = grid i := by unfold grid; omega
    simp only [h,↓reduceIte,g,weight]
    change 3^(190536-i)*2^(grid i-1) + 3^(190536-i)*2^(grid i-1) = 3^(190536-i)*2^grid i
    rw [← mul_two,mul_assoc,← pow_succ,b]
  · simp [h]


theorem family (n : ℕ) :
    ∃ (t : List ℕ) (ht : ∀ i ∈ t, valid i),
      Pick (one++two) t ∧ t.Nodup ∧ t.length = 161 ∧
      let w := word t ht
      S w.a w.k = 301994 ∧ (∀ i < w.k, S w.a i ≤ grid i) ∧
      (∀ i ≤ 189037, S w.a i = pref i) ∧
      Nat.ModEq 11190050737 (B w.a w.k) n ∧ ¬ w.d ∣ B w.a w.k := by
  let base := offset pref 190537
  obtain ⟨t,pick,res⟩ := simultaneous (base+11190050737-n%11190050737)
  obtain ⟨nd,len,mem⟩ := legal pick checked.1
  have ht (i) (hi : i ∈ t) := (mem i hi).2
  refine ⟨t,ht,pick,nd,len.trans checked.2,?_⟩
  let w := word t ht
  have total : S w.a w.k = 301994 := by
    have no : 190537 ∉ t := fun h => (Nat.lt_irrefl _) (ht _ h).2.1
    rw [show w.k = 190537 from rfl,path ht _ le_rfl,profile]
    simp only [no,↓reduceIte,Nat.sub_zero]
    decide +kernel
  have ceiling (i) (hi : i < w.k) : S w.a i ≤ grid i := by
    rw [path ht i hi.le,profile,pref]
    exact (Nat.sub_le ..).trans (Nat.sub_le ..)
  have pre (i) (hi : i ≤ 189037) : S w.a i = pref i := by
    have no : i ∉ t := fun h => by have := (ht i h).1; omega
    rw [path ht i (by omega),profile]
    simp [no]
  refine ⟨total,ceiling,pre,?_,exclude w rfl total ceiling (fun i hi => pre i (by omega))⟩
  have eq : B w.a w.k + cost t = base := balance ht nd
  have h := (Nat.ModEq.refl (B w.a w.k) (n:=11190050737)).add res
  rw [eq] at h
  have b := h.symm.add (Nat.ModEq.refl (n%11190050737))
  rw [add_assoc, Nat.sub_add_cancel (by omega : n%11190050737 ≤ base+11190050737),
      ← add_assoc, Nat.add_modulus_modEq_iff, add_comm base] at b
  exact (Nat.ModEq.add_right_cancel' base b).trans (show Nat.ModEq 11190050737 (n%11190050737) n from Nat.mod_mod _ _)


def low := (Finset.range 190537).filter fun i => 0 < i*301994%190537 ∧ i*301994%190537 < 20000

theorem inverse (i : ℕ) (hi : i < 190537) :
    (i*301994%190537)*111202%190537 = i := by
  rw [Nat.mod_mul_mod,mul_assoc,← Nat.mul_mod_mod,
      show 301994*111202%190537=1 by decide,mul_one,Nat.mod_eq_of_lt hi]

theorem lowCount : low.card = 19999 := by
  have eq : low.card = (Finset.range 19999).card := by
    apply Finset.card_bij (fun i _ => i*301994%190537-1)
    · intro i hi
      have h := (Finset.mem_filter.mp hi).2
      exact Finset.mem_range.mpr (by omega)
    · intro i hi j hj eq
      obtain ⟨a,b,c⟩ := Finset.mem_filter.mp hi
      obtain ⟨d,e,f⟩ := Finset.mem_filter.mp hj
      have same : i*301994%190537 = j*301994%190537 := by omega
      exact (inverse i (Finset.mem_range.mp a)).symm.trans (by rw [same,inverse j (Finset.mem_range.mp d)])
    · intro j hj
      have h := Finset.mem_range.mp hj
      refine ⟨(j+1)*111202%190537,?_,?_⟩
      all_goals
        have r : (j+1)*111202%190537*301994%190537 = j+1 := by
          rw [Nat.mod_mul_mod,mul_assoc,← Nat.mul_mod_mod,
            show 111202*301994%190537=1 by decide,mul_one,Nat.mod_eq_of_lt (by omega)]
      · exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.mod_lt _ (by decide)),by rw [r]; omega⟩
      · rw [r]; omega
  rw [eq,Finset.card_range]

theorem heights {t : List ℕ} (p : Pick (one++two) t) (ht : ∀ i ∈ t, valid i) :
    ((Finset.range 190537).filter fun i => S (word t ht).a i < grid i).card = 20160 := by
  obtain ⟨nd,len,_⟩ := legal p checked.1
  have dis : Disjoint low t.toFinset := by
    apply Finset.disjoint_left.mpr
    intro i h k
    exact (not_lt_of_ge (ht i (List.mem_toFinset.mp k)).2.2.1) (Finset.mem_filter.mp h).2.2
  have eq : ((Finset.range 190537).filter fun i => S (word t ht).a i < grid i) = low ∪ t.toFinset := by
    ext i
    simp only [low,Finset.mem_union,Finset.mem_filter,Finset.mem_range,List.mem_toFinset]
    by_cases h : i < 190537
    · rw [path ht i h.le,profile,pref]
      by_cases k : i ∈ t
      · have := (ht i k).1
        have g : 0 < grid i := by unfold grid; omega
        simp only [k,↓reduceIte,or_true,iff_true]
        refine ⟨h,lt_of_le_of_lt (Nat.sub_le_sub_right (Nat.sub_le _ _) _) (Nat.sub_lt g (by decide))⟩
      · simp only [k,↓reduceIte,Nat.sub_zero,or_false]
        by_cases z : i=0
        · subst i; decide
        have g : 0 < grid i := by unfold grid; omega
        split
        · rename_i e; simp [h,e,Nat.sub_lt g (show 0 < (1:ℕ) by decide)]
        · rename_i e; simp [e]
    · have k : i ∉ t := fun k => h (ht i k).2.1
      simp [h,k]
  rw [eq,Finset.card_union_of_disjoint dis,lowCount,List.toFinset_card_of_nodup nd,len,checked.2]

theorem zeroWitness : ∃ w : Word, w.k = 190537 ∧ S w.a w.k = 301994 ∧
    11190050737 ∣ w.d ∧ (∀ i, 11190050737 ∣ w.top i) ∧ ¬ w.d ∣ B w.a w.k := by
  obtain ⟨t,ht,_,_,_,total,_,_,res,ex⟩ := family 0
  let w := word t ht
  have hd : 0 < w.d := by rw [Word.d,total,show w.k = 190537 from rfl]; decide +kernel
  have m : 11190050737 ∣ w.d := by rw [Word.d,total,show w.k = 190537 from rfl]; apply Nat.dvd_of_mod_eq_zero; decide +kernel
  exact ⟨w,rfl,total,m,w.divides hd m (Nat.dvd_of_mod_eq_zero res),ex⟩

theorem rationalTest :
    offset (fun i => i) 4 = 65 ∧ (2^7 - 3^4 : ℕ) = 47 ∧
    ¬ (47:ℕ) ∣ offset (fun i => i) 4 := by decide +kernel

end Collatz.Supplement
