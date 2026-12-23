import Diff
namespace Collatz.S02
open Grain
set_option maxHeartbeats 6000000
set_option maxRecDepth 8000
def sample : Tape where
  a i := [2,2,1,1,1,1,1,3,3,4,1,1,2,1,1,1,1][i%17]?.getD 1
  k := 17
  len := by decide
  pos i := by
    have e : ∀ j : Fin 17, 0 < [2,2,1,1,1,1,1,3,3,4,1,1,2,1,1,1,1][j.val]?.getD (1:ℕ) := by decide
    exact e ⟨i%17,Nat.mod_lt _ (by decide)⟩
  per i := by simp
theorem data17 : sample.k = 17 ∧ S sample.a sample.k = 27 ∧ d sample = 5077565 ∧
    top sample 0 = 1760545693 ∧ top sample 11 = 302679151 ∧ top sample 14 = 518070067 ∧
    top sample 9 = 1065473233 := by decide +kernel
theorem calc17 : L sample 11 14 9 = -1310197248 ∧
    (L sample 11 14 9).natAbs = 2^9*3^3*94777 ∧ C (L sample 11 14 9).natAbs = 94777 := by
  obtain ⟨_,_,_,_,x,y,z⟩ := data17
  rw [L,x,y,z]
  decide +kernel
theorem result17 : ¬ d sample ∣ top sample 0 ∧ ¬ Nonempty (Cycle (word sample (by decide))) := by
  have hd : 0 < d sample := by rw [data17.2.2.1]; decide
  have p := L6d sample hd 11 14 9 (by rw [calc17.2.2]; decide)
    (by rw [calc17.2.2,data17.2.2.1]; decide)
  exact ⟨p,noCycle sample hd _ p⟩
end Collatz.S02
