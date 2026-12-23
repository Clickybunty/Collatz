import csv
rows=list(csv.DictReader(open('s02/428.csv')))
with open('s02/Batch.lean','w',encoding='utf8') as f:
 print("""import Example
namespace Collatz.S02
open Grain
set_option maxHeartbeats 8000000
set_option maxRecDepth 8000
def tape17 (x : ℕ) : Tape where
  a i := x / 16^(i%17) % 16 + 1
  k := 17
  len := by decide
  pos _ := Nat.succ_pos _
  per _ := by simp
def check17 (x i j h : ℕ) : Bool :=
  let t := tape17 x
  let c := C (L t i j h).natAbs
  decide (d t = 5077565 ∧ i < j ∧ j < 17 ∧ h < 17 ∧ i ≠ h ∧ j ≠ h ∧ 0 < c ∧ c < 5077565)
theorem sound (x i j h : ℕ) (e : check17 x i j h = true) :
    ¬ d (tape17 x) ∣ top (tape17 x) 0 := by
  simp only [check17,decide_eq_true_eq] at e
  obtain ⟨a,_,_,_,_,_,p,s⟩ := e
  exact L6d _ (by rw [a]; decide) i j h p (by rw [a]; exact s)
""",file=f)
 for n,r in enumerate(rows):
  x=sum((int(a,16)-1)*16**j for j,a in enumerate(r['word']))
  print(f"theorem case{n} : check17 {x} {r['u']} {r['v']} {r['h']} = true := by decide +kernel",file=f)
 print("""theorem allPairs : ∀ i j : Fin 17, i < j →
    5983081 ≤ C ((top sample i.val : ℤ)-top sample j.val).natAbs := by decide +kernel
end Collatz.S02""",file=f)
