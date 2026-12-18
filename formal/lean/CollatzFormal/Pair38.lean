import CollatzFormal.Memory37
import Mathlib.Tactic.NormNum.Prime

namespace Collatz.R38
open R37
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192

def I := List.range 46
def Z := joint.factors true
def atRow (t : List ℕ) (i : ℕ) := t[i]?.getD 0
def valid (i y : ℕ) (t : List ℕ) : Prop :=
  t.length=46 ∧ t.Nodup ∧ atRow t i=y ∧
  (I.all fun j => (joint.grid j).contains (atRow t j))=true
def mass (t : List ℕ) : ℤ :=
  (I.map fun i => 1+(3-(2:ℤ)^joint.a (i+45))*(atRow t i:ℤ)).sum
def num (t : List ℕ) := (t.map fun x => 3*x+1).prod
def den (t : List ℕ) := 2^73*t.prod
def ratio (t : List ℕ) : ℚ := (num t : ℚ)/den t
def cert (i y : ℕ) (a b : List ℕ) :=
  valid i y a ∧ valid i y b ∧ mass a=0 ∧ mass b=0 ∧
  0<num a ∧ num a < den a ∧ 0<den b ∧ den b < num b

theorem cert25 : cert 25 1607 (Z.set 25 1607)
    (((Z.set 25 1607).set 22 467).set 36 4375) := by
  unfold cert valid
  decide +kernel

theorem cert26 : cert 26 2411 ((Z.set 26 2411).set 36 4375)
    (((Z.set 26 2411).set 22 467).set 36 4363) := by
  unfold cert valid
  decide +kernel

def NoPrice (i y : ℕ) := ∀ (B : ℚ), 1 < B → ∀ p q : ℤ,
  ∃ t, valid i y t ∧ 1 ≤ B^(p*mass t) * (ratio t)^q

theorem noPrice {i y : ℕ} {a b : List ℕ} (h : cert i y a b) : NoPrice i y := by
  obtain ⟨va,vb,ma,mb,pa,la,pb,lb⟩ := h
  intro B _ p q
  have ha : 0 < (num a:ℚ) := by exact_mod_cast pa
  have al : (num a:ℚ) < den a := by exact_mod_cast la
  have hb : 0 < (den b:ℚ) := by exact_mod_cast pb
  have bl : (den b:ℚ) < num b := by exact_mod_cast lb
  rcases le_total 0 q with l|l
  · refine ⟨b,vb,?_⟩
    rw [mb,mul_zero,zpow_zero,one_mul]
    exact one_le_zpow₀ ((le_div_iff₀ hb).mpr (by simpa using bl.le)) l
  · refine ⟨a,va,?_⟩
    rw [ma,mul_zero,zpow_zero,one_mul,← neg_neg q,zpow_neg]
    apply one_le_inv₀ (zpow_pos (div_pos ha (ha.trans al)) _ ) |>.mpr
    exact zpow_le_one₀ (div_pos ha (ha.trans al))
      ((div_le_iff₀ (ha.trans al)).mpr (by simpa using al.le)) (by omega)

theorem singles : NoPrice 25 1607 ∧ NoPrice 26 2411 := ⟨noPrice cert25,noPrice cert26⟩

def close (t : List ℕ) : Prop := num t=den t
def allValues := I.flatMap joint.grid
theorem lattice : allValues.length=122 ∧ allValues.Nodup ∧ joint.a 25=1 ∧
    ((joint.grid 25).flatMap fun x => ((joint.grid 26).filter fun y =>
      3*x+1==2*y).map (fun y => (x,y))) = [(1583,2375),(1607,2411)] := by
  decide +kernel

theorem lower : let t := (Z.set 25 1607).set 26 2411
                10^12*num t ≥ (10^12+726965)*den t ∧
                num (Z.set 25 1583)>den (Z.set 25 1583) := by decide +kernel

theorem primeData :
    (allValues.all fun x => (3*x+1)%1607 != 0 && x%3617 != 0 &&
       (x==4837 || (3*x+1)%907 != 0) && x%907 != 0 && (3*x+1)%4933 != 0)=true ∧
    joint.grid 38=[4837,4933] := by decide +kernel

theorem primeList (p : ℕ) (hp : Nat.Prime p) (L : List ℕ)
    (h : ∀ x ∈ L, ¬p ∣ x) : ¬p ∣ L.prod := by
  induction L with
  | nil => simpa using hp.not_dvd_one
  | cons x L ih =>
    rw [List.prod_cons,hp.dvd_mul]
    exact fun e => e.elim (h x (by simp)) (ih fun y hy => h y (by simp [hy]))

theorem cell (i y : ℕ) (t : List ℕ) (v : valid i y t) (x : ℕ) (hx : x ∈ t) :
    x ∈ allValues := by
  obtain ⟨j,hj,rfl⟩ := List.mem_iff_getElem.mp hx
  have mem : j ∈ I := List.mem_range.mpr (by rw [← v.1]; exact hj)
  refine List.mem_flatMap.mpr ⟨j,mem,?_⟩
  have g := List.all_eq_true.mp v.2.2.2 j mem
  simpa [atRow,hj] using g

theorem primeGap (i y : ℕ) (t : List ℕ) (v : valid i y t)
    (fix : (i=25 ∧ y=1607) ∨ (i=26 ∧ y=2411)) : ¬ close t := by
  have mem : y ∈ t := by
    rw [← v.2.2.1]
    have hi : i<t.length := by rw [v.1]; omega
    simp [atRow,hi]
  intro eq
  unfold close num den at eq
  rcases fix with ⟨_,rfl⟩|⟨_,rfl⟩
  · have m := dvd_mul_of_dvd_right (List.dvd_prod mem) (2^73)
    rw [← eq] at m
    apply primeList 1607 (by norm_num) _ _ m
    intro x h
    obtain ⟨s,hs,rfl⟩ := List.mem_map.mp h
    have r := List.all_eq_true.mp primeData.1 s (cell i _ t v s hs)
    simp only [Bool.and_eq_true,bne_iff_ne] at r
    exact Nat.dvd_iff_mod_eq_zero.not.mpr r.1.1.1.1
  · have hp : Nat.Prime 3617 := by norm_num
    have m : 3617 ∣ (t.map (fun x => 3*x+1)).prod :=
      dvd_trans (show 3617 ∣ 3*2411+1 by decide)
        (List.dvd_prod (List.mem_map.mpr ⟨2411,mem,rfl⟩))
    rw [eq,hp.dvd_mul] at m
    rcases m with m|m
    · exact (by decide : ¬3617 ∣ 2) (hp.dvd_of_dvd_pow m)
    apply primeList _ hp t _ m
    intro s hs
    have r := List.all_eq_true.mp primeData.1 s (cell i _ t v s hs)
    simp only [Bool.and_eq_true,bne_iff_ne] at r
    exact Nat.dvd_iff_mod_eq_zero.not.mpr r.1.1.1.2

theorem twoPrimes (t : List ℕ) (v : valid 38 (atRow t 38) t) : ¬close t := by
  have h := List.all_eq_true.mp v.2.2.2 38 (by decide +kernel)
  rw [primeData.2] at h
  have m : atRow t 38 ∈ t := by
    have a : 38<t.length := by rw [v.1]; decide
    simp [atRow,a]
  simp at h
  intro eq
  unfold close num den at eq
  rcases h with h|h
  · rw [h] at m
    have hp : Nat.Prime 907 := by norm_num
    have d : 907 ∣ (t.map (fun x => 3*x+1)).prod :=
      dvd_trans (show 907 ∣ 3*4837+1 by decide)
        (List.dvd_prod (List.mem_map.mpr ⟨4837,m,rfl⟩))
    rw [eq,hp.dvd_mul] at d
    rcases d with d|d
    · exact (by decide : ¬907 ∣ 2) (hp.dvd_of_dvd_pow d)
    apply primeList _ hp t _ d
    intro s hs
    have r := List.all_eq_true.mp primeData.1 s (cell _ _ t v s hs)
    simp only [Bool.and_eq_true,bne_iff_ne] at r
    exact Nat.dvd_iff_mod_eq_zero.not.mpr r.1.2
  · rw [h] at m
    have d := dvd_mul_of_dvd_right (List.dvd_prod m) (2^73)
    rw [← eq] at d
    apply primeList 4933 (by norm_num) _ _ d
    intro x hx
    obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hx
    have r := List.all_eq_true.mp primeData.1 s (cell _ _ t v s hs)
    simp only [Bool.and_eq_true,bne_iff_ne] at r
    exact Nat.dvd_iff_mod_eq_zero.not.mpr r.2

theorem lowerMono (x y : List ℕ)
    (h : List.Forall₂ (fun a b => 0<a ∧ a≤b) x y) :
    num y * x.prod ≤ num x * y.prod := by
  induction h with
  | nil => simp [num]
  | @cons a b xs ys h _ ih =>
    have le : (3*b+1)*a ≤ (3*a+1)*b := by nlinarith [h.2]
    unfold num at *
    simp only [List.map_cons,List.prod_cons]
    convert Nat.mul_le_mul le ih using 1 <;> ring

theorem forbid (x y : List ℕ) (h : List.Forall₂ (fun a b => 0<a ∧ a≤b) x y)
    (hi : den y<num y) (pos : 0<x.prod) : ¬close x := by
  intro c
  have m := lowerMono x y h
  rw [show num x = den x from c] at m
  apply (not_lt_of_ge m)
  unfold den at *
  convert Nat.mul_lt_mul_of_pos_right hi pos using 1
  ring

def ceiling (a : ℕ) := if a=1583 then Z.set 25 1583 else (Z.set 25 1607).set 26 2411

def upperCheck (a b : ℕ) :=
  let c := ceiling a
  c.length == 46 && decide (den c < num c) &&
    I.all (fun i => (joint.grid i).all fun x =>
      decide ((i=25 → x=a) → (i=26 → x=b) → 0<x ∧ x≤atRow c i))

theorem allEdges (a b : ℕ) (ha : a ∈ joint.grid 25) (hb : b ∈ joint.grid 26)
    (step : 3*a+1=2*b) : upperCheck a b=true := by
  have E : (a,b) ∈ (joint.grid 25).flatMap (fun x =>
      ((joint.grid 26).filter fun y => 3*x+1==2*y).map (fun y => (x,y))) :=
    List.mem_flatMap.mpr ⟨a,ha,List.mem_map.mpr ⟨b,List.mem_filter.mpr ⟨hb,by simp [step]⟩,rfl⟩⟩
  rw [lattice.2.2.2] at E
  simp at E
  rcases E with ⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> decide +kernel

theorem positiveList (x y : List ℕ)
    (h : List.Forall₂ (fun a b => 0<a ∧ a≤b) x y) : 0<x.prod := by
  induction h with
  | nil => simp
  | cons h _ ih => rw [List.prod_cons]; exact Nat.mul_pos h.1 ih

theorem windowEmpty (a b : ℕ) (step : 3*a+1=2*b)
    (t : List ℕ) (l : valid 25 a t) (r : valid 26 b t) : den t < num t := by
  have mem (i y) (v : valid i y t) (hi : i<46) : y ∈ joint.grid i := by
    have h := List.all_eq_true.mp v.2.2.2 i (List.mem_range.mpr hi)
    simpa [v.2.2.1] using h
  have h := allEdges a b (mem _ _ l (by decide)) (mem _ _ r (by decide)) step
  unfold upperCheck at h
  simp only [Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at h
  obtain ⟨⟨len,gt⟩,chk⟩ := h
  have rel : List.Forall₂ (fun x y => 0<x ∧ x≤y) t (ceiling a) := by
    refine List.forall₂_iff_get.mpr ⟨l.1.trans len.symm,?_⟩
    intro i hi hj
    have inI : i ∈ I := List.mem_range.mpr (l.1 ▸ hi)
    have m : atRow t i ∈ joint.grid i := by simpa using List.all_eq_true.mp l.2.2.2 i inI
    have g := of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp chk i inI) _ m)
    have z := g (by rintro rfl; exact l.2.2.1) (by rintro rfl; exact r.2.2.1)
    simpa [atRow,hi,hj] using z
  have hp := positiveList _ _ rel
  have f := Nat.mul_lt_mul_of_pos_right gt hp
  have m := f.trans_le (lowerMono _ _ rel)
  unfold den at *
  have e : 2^73*t.prod*(ceiling a).prod < num t*(ceiling a).prod := by
    convert m using 1
    ring
  exact Nat.lt_of_mul_lt_mul_right e

end Collatz.R38
