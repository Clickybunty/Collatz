import CollatzFormal.Visits46
namespace Collatz.R47
open R46
set_option maxHeartbeats 60000000
set_option maxRecDepth 10000
def fast (n : ℕ) : ℕ → ℕ → Bool
  | 0, _ => false
  | j+1, x => Nat.blt x n || fast n j ((x+(x%2)*(2*x+1))/2)
def chunk : ℕ → ℕ → Bool
  | 0,i => fast (4*i+3) 330 (4*i+3)
  | j+1,i => chunk j (2*i) && chunk j (2*i+1)

theorem batch0 : chunk 14 0 = true := by decide +kernel
theorem batch1 : chunk 14 1 = true := by decide +kernel
theorem batch2 : chunk 14 2 = true := by decide +kernel
theorem batch3 : chunk 14 3 = true := by decide +kernel
theorem batch4 : chunk 14 4 = true := by decide +kernel
theorem batch5 : chunk 14 5 = true := by decide +kernel
theorem batch6 : chunk 14 6 = true := by decide +kernel
theorem batch7 : chunk 14 7 = true := by decide +kernel
theorem batch8 : chunk 14 8 = true := by decide +kernel
theorem batch9 : chunk 14 9 = true := by decide +kernel
theorem batch10 : chunk 14 10 = true := by decide +kernel
theorem batch11 : chunk 14 11 = true := by decide +kernel
theorem batch12 : chunk 14 12 = true := by decide +kernel
theorem batch13 : chunk 14 13 = true := by decide +kernel
theorem batch14 : chunk 14 14 = true := by decide +kernel
theorem batch15 : chunk 14 15 = true := by decide +kernel
theorem batch16 : chunk 14 16 = true := by decide +kernel
theorem batch17 : chunk 14 17 = true := by decide +kernel
theorem batch18 : chunk 14 18 = true := by decide +kernel
theorem batch19 : chunk 14 19 = true := by decide +kernel
theorem batch20 : chunk 14 20 = true := by decide +kernel
theorem batch21 : chunk 14 21 = true := by decide +kernel
theorem batch22 : chunk 14 22 = true := by decide +kernel
theorem batch23 : chunk 14 23 = true := by decide +kernel
theorem batch24 : chunk 14 24 = true := by decide +kernel
theorem batch25 : chunk 14 25 = true := by decide +kernel
theorem batch26 : chunk 14 26 = true := by decide +kernel
theorem batch27 : chunk 14 27 = true := by decide +kernel
theorem batch28 : chunk 14 28 = true := by decide +kernel
theorem batch29 : chunk 14 29 = true := by decide +kernel
theorem batch30 : chunk 14 30 = true := by decide +kernel
theorem batch31 : chunk 14 31 = true := by decide +kernel
theorem batch32 : chunk 14 32 = true := by decide +kernel
theorem batch33 : chunk 14 33 = true := by decide +kernel
theorem batch34 : chunk 14 34 = true := by decide +kernel
theorem batch35 : chunk 14 35 = true := by decide +kernel
theorem batch36 : chunk 14 36 = true := by decide +kernel
theorem batch37 : chunk 14 37 = true := by decide +kernel
theorem batch38 : chunk 14 38 = true := by decide +kernel
theorem batch39 : chunk 14 39 = true := by decide +kernel
theorem batch40 : chunk 14 40 = true := by decide +kernel
theorem batch41 : chunk 14 41 = true := by decide +kernel
theorem batch42 : chunk 14 42 = true := by decide +kernel
theorem batch43 : chunk 14 43 = true := by decide +kernel
theorem batch44 : chunk 14 44 = true := by decide +kernel
theorem batch45 : chunk 14 45 = true := by decide +kernel
theorem batch46 : chunk 14 46 = true := by decide +kernel
theorem batch47 : chunk 14 47 = true := by decide +kernel
theorem batch48 : chunk 14 48 = true := by decide +kernel
theorem batch49 : chunk 14 49 = true := by decide +kernel
theorem batch50 : chunk 14 50 = true := by decide +kernel
theorem batch51 : chunk 14 51 = true := by decide +kernel
theorem batch52 : chunk 14 52 = true := by decide +kernel
theorem batch53 : chunk 14 53 = true := by decide +kernel
theorem batch54 : chunk 14 54 = true := by decide +kernel
theorem batch55 : chunk 14 55 = true := by decide +kernel
theorem batch56 : chunk 14 56 = true := by decide +kernel
theorem batch57 : chunk 14 57 = true := by decide +kernel
theorem batch58 : chunk 14 58 = true := by decide +kernel
theorem batch59 : chunk 14 59 = true := by decide +kernel
theorem batch60 : chunk 14 60 = true := by decide +kernel
theorem batch61 : chunk 14 61 = true := by decide +kernel
theorem batch62 : chunk 14 62 = true := by decide +kernel
theorem batch63 : chunk 14 63 = true := by decide +kernel
end Collatz.R47
