import Search
namespace Collatz.Batch001
open Supplement
set_option maxHeartbeats 2000000
#print axioms sieve
#print axioms load
def A001 : Prop := ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 16279421764493 → ¬ w.d ∣ B w.a w.k
#check A001
theorem A001_barrier : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+16279421764493 → 984572842736 < x) := by
  fail_if_success
    have attempt : A001 := by
      intro w k s ceil d e
      apply sieve w k s ceil d
      rw [e]
      decide +kernel
  intro h
  exact (by decide : ¬ 984572842736 < 737824103419) (h 737824103419 852855862747 ⟨426427931373, by decide⟩ (by decide))
#print axioms A001_barrier

theorem A002 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 15902849049185 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A002

theorem A003 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 15944690461997 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A003

def A004 : Prop := ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 15981882828941 → ¬ w.d ∣ B w.a w.k
#check A004
theorem A004_barrier : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+15981882828941 → 984572842736 < x) := by
  fail_if_success
    have attempt : A004 := by
      intro w k s ceil d e
      apply sieve w k s ceil d
      rw [e]
      decide +kernel
  intro h
  exact (by decide : ¬ 984572842736 < 349702029051) (h 349702029051 404222936485 ⟨202111468242, by decide⟩ (by decide))
#print axioms A004_barrier

theorem A005 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 15882703183757 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A005

theorem A006 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 15926783026061 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A006

theorem A007 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 15965965108109 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A007

theorem A008 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 15861479555981 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A008

theorem A009 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 15907917579149 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A009

theorem A010 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 15949195821965 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A010

theorem A011 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 15985887593357 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A011

theorem A012 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 15888042869645 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A012

def A013 : Prop := ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 15931529413517 → ¬ w.d ∣ B w.a w.k
#check A013
theorem A013_barrier : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+15931529413517 → 984572842736 < x) := by
  fail_if_success
    have attempt : A013 := by
      intro w k s ceil d e
      apply sieve w k s ceil d
      rw [e]
      decide +kernel
  intro h
  exact (by decide : ¬ 984572842736 < 913917762555) (h 913917762555 1056403712281 ⟨528201856140, by decide⟩ (by decide))
#print axioms A013_barrier

theorem A014 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 15970184119181 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A014

theorem A015 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 15867104904077 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A015

theorem A016 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 13990573877249 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A016

theorem A017 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 13536367455233 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A017

theorem A018 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 14124857548385 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A018

theorem A019 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 15168646333325 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A019

theorem A020 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 14139098352941 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A020

theorem A021 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 13621743560705 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A021

theorem A022 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 14159803379969 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A022

theorem A023 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 14176025454893 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A023

theorem A024 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 12581935679489 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A024

theorem A025 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 12387581153537 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A025

theorem A026 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 13844484425729 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A026

theorem A027 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 14086026141581 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A027

def A028 : Prop := ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 12098688175361 → ¬ w.d ∣ B w.a w.k
#check A028
theorem A028_barrier : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+12098688175361 → 984572842736 < x) := by
  fail_if_success
    have attempt : A028 := by
      intro w k s ceil d e
      apply sieve w k s ceil d
      rw [e]
      decide +kernel
  intro h
  exact (by decide : ¬ 984572842736 < 702453019303) (h 702453019303 811970187799 ⟨405985093899, by decide⟩ (by decide))
#print axioms A028_barrier

theorem A029 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 13085304638765 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A029

theorem A030 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 13554860937473 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A030

def A031 : Prop := ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 14151050349869 → ¬ w.d ∣ B w.a w.k
#check A031
theorem A031_barrier : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+14151050349869 → 984572842736 < x) := by
  fail_if_success
    have attempt : A031 := by
      intro w k s ceil d e
      apply sieve w k s ceil d
      rw [e]
      decide +kernel
  intro h
  exact (by decide : ¬ 984572842736 < 202252780379) (h 202252780379 233785354405 ⟨116892677202, by decide⟩ (by decide))
#print axioms A031_barrier

theorem A032 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 14255490134273 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A032

def A033 : Prop := ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 14523358286381 → ¬ w.d ∣ B w.a w.k
#check A033
theorem A033_barrier : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+14523358286381 → 984572842736 < x) := by
  fail_if_success
    have attempt : A033 := by
      intro w k s ceil d e
      apply sieve w k s ceil d
      rw [e]
      decide +kernel
  intro h
  exact (by decide : ¬ 984572842736 < 344866981467) (h 344866981467 398634072337 ⟨199317036168, by decide⟩ (by decide))
#print axioms A033_barrier

theorem A034 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 14730923053613 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A034

def A035 : Prop := ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 13548134658305 → ¬ w.d ∣ B w.a w.k
#check A035
theorem A035_barrier : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+13548134658305 → 984572842736 < x) := by
  fail_if_success
    have attempt : A035 := by
      intro w k s ceil d e
      apply sieve w k s ceil d
      rw [e]
      decide +kernel
  intro h
  exact (by decide : ¬ 984572842736 < 198109294247) (h 198109294247 228995870809 ⟨114497935404, by decide⟩ (by decide))
#print axioms A035_barrier

theorem A036 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 13742462575757 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A036

theorem A037 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 14449672298381 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A037

def A038 : Prop := ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 13887166255661 → ¬ w.d ∣ B w.a w.k
#check A038
theorem A038_barrier : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+13887166255661 → 984572842736 < x) := by
  fail_if_success
    have attempt : A038 := by
      intro w k s ceil d e
      apply sieve w k s ceil d
      rw [e]
      decide +kernel
  intro h
  exact (by decide : ¬ 984572842736 < 890864698971) (h 890864698971 1029756520435 ⟨514878260217, by decide⟩ (by decide))
#print axioms A038_barrier

def A039 : Prop := ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 15137336632205 → ¬ w.d ∣ B w.a w.k
#check A039
theorem A039_barrier : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+15137336632205 → 984572842736 < x) := by
  fail_if_success
    have attempt : A039 := by
      intro w k s ceil d e
      apply sieve w k s ceil d
      rw [e]
      decide +kernel
  intro h
  exact (by decide : ¬ 984572842736 < 741540199419) (h 741540199419 857151323203 ⟨428575661601, by decide⟩ (by decide))
#print axioms A039_barrier

def A040 : Prop := ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 14578424619617 → ¬ w.d ∣ B w.a w.k
#check A040
theorem A040_barrier : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+14578424619617 → 984572842736 < x) := by
  fail_if_success
    have attempt : A040 := by
      intro w k s ceil d e
      apply sieve w k s ceil d
      rw [e]
      decide +kernel
  intro h
  exact (by decide : ¬ 984572842736 < 734764385351) (h 734764385351 849319113973 ⟨424659556986, by decide⟩ (by decide))
#print axioms A040_barrier

theorem A041 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 14137524092513 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A041

theorem A042 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 14083765611521 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A042

theorem A043 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 13052026211585 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A043

theorem A044 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 14609229803777 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A044

theorem A045 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 13444129661837 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A045

theorem A046 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 14495002951565 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A046

theorem A047 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 14962190684717 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A047

theorem A048 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 14052925868033 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A048

theorem A049 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 13553600262701 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A049

def A050 : Prop := ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 15594460922765 → ¬ w.d ∣ B w.a w.k
#check A050
theorem A050_barrier : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+15594460922765 → 984572842736 < x) := by
  fail_if_success
    have attempt : A050 := by
      intro w k s ceil d e
      apply sieve w k s ceil d
      rw [e]
      decide +kernel
  intro h
  exact (by decide : ¬ 984572842736 < 354455346171) (h 354455346171 409717327837 ⟨204858663918, by decide⟩ (by decide))
#print axioms A050_barrier

theorem A051 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 14588607580301 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A051

theorem A052 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 13355226975533 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A052

def A053 : Prop := ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 14200890926945 → ¬ w.d ∣ B w.a w.k
#check A053
theorem A053_barrier : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+14200890926945 → 984572842736 < x) := by
  fail_if_success
    have attempt : A053 := by
      intro w k s ceil d e
      apply sieve w k s ceil d
      rw [e]
      decide +kernel
  intro h
  exact (by decide : ¬ 984572842736 < 152936908615) (h 152936908615 176780805265 ⟨88390402632, by decide⟩ (by decide))
#print axioms A053_barrier

theorem A054 : ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 12057875500289 → ¬ w.d ∣ B w.a w.k := by
  intro w k s ceil d e
  apply sieve w k s ceil d
  rw [e]
  decide +kernel
#print axioms A054

def A055 : Prop := ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 13344400967681 → ¬ w.d ∣ B w.a w.k
#check A055
theorem A055_barrier : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+13344400967681 → 984572842736 < x) := by
  fail_if_success
    have attempt : A055 := by
      intro w k s ceil d e
      apply sieve w k s ceil d
      rw [e]
      decide +kernel
  intro h
  exact (by decide : ¬ 984572842736 < 627853324199) (h 627853324199 725739896551 ⟨362869948275, by decide⟩ (by decide))
#print axioms A055_barrier

def A056 : Prop := ∀ (w : Word), w.k = 190537 → S w.a w.k = 301994 → (∀ i < w.k, S w.a i ≤ grid i) → S w.a 26 = 41 → B w.a 26 = 12976905572609 → ¬ w.d ∣ B w.a w.k
#check A056
theorem A056_barrier : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+12976905572609 → 984572842736 < x) := by
  fail_if_success
    have attempt : A056 := by
      intro w k s ceil d e
      apply sieve w k s ceil d
      rw [e]
      decide +kernel
  intro h
  exact (by decide : ¬ 984572842736 < 418238107303) (h 418238107303 483444252073 ⟨241722126036, by decide⟩ (by decide))
#print axioms A056_barrier

theorem L057_refuted : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+13123448849549 → 984572842736 < x) := by
  intro h
  exact (by decide : ¬ 984572842736 < 43500372731) (h 43500372731 50282374549 ⟨25141187274, by decide⟩ (by decide))
#print axioms L057_refuted

theorem L058_refuted : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+14758525487405 → 984572842736 < x) := by
  intro h
  exact (by decide : ¬ 984572842736 < 593545848667) (h 593545848667 686083653949 ⟨343041826974, by decide⟩ (by decide))
#print axioms L058_refuted

theorem L059_refuted : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+14416529640449 → 984572842736 < x) := by
  intro h
  exact (by decide : ¬ 984572842736 < 802644085671) (h 802644085671 927781717879 ⟨463890858939, by decide⟩ (by decide))
#print axioms L059_refuted

theorem L060_refuted : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+12890844918317 → 984572842736 < x) := by
  intro h
  exact (by decide : ¬ 984572842736 < 263862658651) (h 263862658651 305000628673 ⟨152500314336, by decide⟩ (by decide))
#print axioms L060_refuted

theorem L061_refuted : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+14201924054573 → 984572842736 < x) := by
  intro h
  exact (by decide : ¬ 984572842736 < 170631236187) (h 170631236187 197233797973 ⟨98616898986, by decide⟩ (by decide))
#print axioms L061_refuted

theorem L062_refuted : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+13338765610241 → 984572842736 < x) := by
  intro h
  exact (by decide : ¬ 984572842736 < 926674219687) (h 926674219687 1071148987207 ⟨535574493603, by decide⟩ (by decide))
#print axioms L062_refuted

theorem L063_refuted : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+13825724500109 → 984572842736 < x) := by
  intro h
  exact (by decide : ¬ 984572842736 < 867020152571) (h 867020152571 1002194448259 ⟨501097224129, by decide⟩ (by decide))
#print axioms L063_refuted

theorem L064_refuted : ¬ (∀ x y : ℕ, Odd y → 2^41*y = 3^26*x+14150537511521 → 984572842736 < x) := by
  intro h
  exact (by decide : ¬ 984572842736 < 717152642119) (h 717152642119 828961581061 ⟨414480790530, by decide⟩ (by decide))
#print axioms L064_refuted

theorem B065 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → 8750 ≤ 1*rises c + 1*misses c := by
  intro w c mn k big top
  have h := load c mn big 13
  norm_num at h
  omega
#print axioms B065

theorem B066 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → 35000 ≤ 4*rises c + 3*misses c := by
  intro w c mn k big top
  have h := load c mn big 13
  norm_num at h
  omega
#print axioms B066

theorem B067 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17179869184 → 26250 ≤ 3*rises c + 2*misses c := by
  intro w c mn k big top
  have h := load c mn big 13
  norm_num at h
  omega
#print axioms B067

theorem B068 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 34359738368 → 8558 ≤ 1*rises c + 1*misses c := by
  intro w c mn k big top
  have h := load c mn big 13
  norm_num at h
  omega
#print axioms B068

theorem B069 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 34359738368 → 34230 ≤ 4*rises c + 3*misses c := by
  intro w c mn k big top
  have h := load c mn big 13
  norm_num at h
  omega
#print axioms B069

theorem B070 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 34359738368 → 25672 ≤ 3*rises c + 2*misses c := by
  intro w c mn k big top
  have h := load c mn big 13
  norm_num at h
  omega
#print axioms B070

theorem B071 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 68719476736 → 8387 ≤ 1*rises c + 1*misses c := by
  intro w c mn k big top
  have h := load c mn big 14
  norm_num at h
  omega
#print axioms B071

theorem B072 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 68719476736 → 33545 ≤ 4*rises c + 3*misses c := by
  intro w c mn k big top
  have h := load c mn big 14
  norm_num at h
  omega
#print axioms B072

theorem B073 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 68719476736 → 25159 ≤ 3*rises c + 2*misses c := by
  intro w c mn k big top
  have h := load c mn big 14
  norm_num at h
  omega
#print axioms B073

theorem B074 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 137438953472 → 8187 ≤ 1*rises c + 1*misses c := by
  intro w c mn k big top
  have h := load c mn big 15
  norm_num at h
  omega
#print axioms B074

theorem B075 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 137438953472 → 32746 ≤ 4*rises c + 3*misses c := by
  intro w c mn k big top
  have h := load c mn big 15
  norm_num at h
  omega
#print axioms B075

theorem B076 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 137438953472 → 24559 ≤ 3*rises c + 2*misses c := by
  intro w c mn k big top
  have h := load c mn big 15
  norm_num at h
  omega
#print axioms B076

theorem B077 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 274877906944 → 8027 ≤ 1*rises c + 1*misses c := by
  intro w c mn k big top
  have h := load c mn big 15
  norm_num at h
  omega
#print axioms B077

theorem B078 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 274877906944 → 32107 ≤ 4*rises c + 3*misses c := by
  intro w c mn k big top
  have h := load c mn big 15
  norm_num at h
  omega
#print axioms B078

theorem B079 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 274877906944 → 24081 ≤ 3*rises c + 2*misses c := by
  intro w c mn k big top
  have h := load c mn big 15
  norm_num at h
  omega
#print axioms B079

theorem B080 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 549755813888 → 7871 ≤ 1*rises c + 1*misses c := by
  intro w c mn k big top
  have h := load c mn big 16
  norm_num at h
  omega
#print axioms B080

theorem B081 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 549755813888 → 31483 ≤ 4*rises c + 3*misses c := by
  intro w c mn k big top
  have h := load c mn big 16
  norm_num at h
  omega
#print axioms B081

theorem B082 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 549755813888 → 23613 ≤ 3*rises c + 2*misses c := by
  intro w c mn k big top
  have h := load c mn big 16
  norm_num at h
  omega
#print axioms B082

theorem B083 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 1099511627776 → 7692 ≤ 1*rises c + 1*misses c := by
  intro w c mn k big top
  have h := load c mn big 17
  norm_num at h
  omega
#print axioms B083

theorem B084 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 1099511627776 → 30765 ≤ 4*rises c + 3*misses c := by
  intro w c mn k big top
  have h := load c mn big 17
  norm_num at h
  omega
#print axioms B084

theorem B085 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 1099511627776 → 23074 ≤ 3*rises c + 2*misses c := by
  intro w c mn k big top
  have h := load c mn big 17
  norm_num at h
  omega
#print axioms B085

theorem B086 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 2199023255552 → 7559 ≤ 1*rises c + 1*misses c := by
  intro w c mn k big top
  have h := load c mn big 17
  norm_num at h
  omega
#print axioms B086

theorem B087 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 2199023255552 → 30233 ≤ 4*rises c + 3*misses c := by
  intro w c mn k big top
  have h := load c mn big 17
  norm_num at h
  omega
#print axioms B087

theorem B088 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 2199023255552 → 22675 ≤ 3*rises c + 2*misses c := by
  intro w c mn k big top
  have h := load c mn big 17
  norm_num at h
  omega
#print axioms B088

theorem B089 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 4398046511104 → 7416 ≤ 1*rises c + 1*misses c := by
  intro w c mn k big top
  have h := load c mn big 18
  norm_num at h
  omega
#print axioms B089

theorem B090 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 4398046511104 → 29661 ≤ 4*rises c + 3*misses c := by
  intro w c mn k big top
  have h := load c mn big 18
  norm_num at h
  omega
#print axioms B090

theorem B091 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 4398046511104 → 22246 ≤ 3*rises c + 2*misses c := by
  intro w c mn k big top
  have h := load c mn big 18
  norm_num at h
  omega
#print axioms B091

theorem B092 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 8796093022208 → 7253 ≤ 1*rises c + 1*misses c := by
  intro w c mn k big top
  have h := load c mn big 19
  norm_num at h
  omega
#print axioms B092

theorem B093 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 8796093022208 → 29011 ≤ 4*rises c + 3*misses c := by
  intro w c mn k big top
  have h := load c mn big 19
  norm_num at h
  omega
#print axioms B093

theorem B094 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 8796093022208 → 21758 ≤ 3*rises c + 2*misses c := by
  intro w c mn k big top
  have h := load c mn big 19
  norm_num at h
  omega
#print axioms B094

theorem B095 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17592186044416 → 7142 ≤ 1*rises c + 1*misses c := by
  intro w c mn k big top
  have h := load c mn big 19
  norm_num at h
  omega
#print axioms B095

theorem B096 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17592186044416 → 28566 ≤ 4*rises c + 3*misses c := by
  intro w c mn k big top
  have h := load c mn big 19
  norm_num at h
  omega
#print axioms B096

theorem B097 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 17592186044416 → 21425 ≤ 3*rises c + 2*misses c := by
  intro w c mn k big top
  have h := load c mn big 19
  norm_num at h
  omega
#print axioms B097

theorem B098 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 35184372088832 → 7010 ≤ 1*rises c + 1*misses c := by
  intro w c mn k big top
  have h := load c mn big 20
  norm_num at h
  omega
#print axioms B098

theorem B099 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 35184372088832 → 28038 ≤ 4*rises c + 3*misses c := by
  intro w c mn k big top
  have h := load c mn big 20
  norm_num at h
  omega
#print axioms B099

theorem B100 : ∀ {w : Word} (c : Cycle w), (∀ i, c.x 0 ≤ c.x i) → 269872 ≤ w.k → 4000000 ≤ c.x 0 → c.x 0 ≤ 35184372088832 → 21029 ≤ 3*rises c + 2*misses c := by
  intro w c mn k big top
  have h := load c mn big 20
  norm_num at h
  omega
#print axioms B100

end Collatz.Batch001
