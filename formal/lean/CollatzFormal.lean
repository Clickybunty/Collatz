import CollatzFormal.Balance51
import CollatzFormal.Dust50
import CollatzFormal.Gate50
import CollatzFormal.Energy50
import CollatzFormal.One49
import CollatzFormal.Layers49
import CollatzFormal.Anchor49
import CollatzFormal.Gaps48
import CollatzFormal.Band48
import CollatzFormal.Occupy48
import CollatzFormal.Edge48
import CollatzFormal.Load48
import CollatzFormal.Interval47
import CollatzFormal.Jump47
import CollatzFormal.Rank47
import CollatzFormal.ThirtyFive47
import CollatzFormal.Link45
import CollatzFormal.Run46
import CollatzFormal.Elimination43
import CollatzFormal.Synthesis42
import CollatzFormal.Inverse42
import CollatzFormal.Barrier42
import CollatzFormal.Shell42
import CollatzFormal.Window42
import CollatzFormal.Cut41
import CollatzFormal.Support41
import CollatzFormal.Potential41
import CollatzFormal.Pair38
import CollatzFormal.Reserve38
import CollatzFormal.Semantic38
import CollatzFormal.Phase40
import CollatzFormal.Drop40
import CollatzFormal.Bridge39
import CollatzFormal.Conflict39
import CollatzFormal.Tables39
import CollatzFormal.Length39
import CollatzFormal.Square39
import CollatzFormal.HTable37
import CollatzFormal.Memory37
import CollatzFormal.Wide37
import CollatzFormal.Table37
import CollatzFormal.Cover36
import CollatzFormal.Phase
import CollatzFormal.Capacity
import CollatzFormal.Signs
import CollatzFormal.Inner
import CollatzFormal.Potentials
import CollatzFormal.Families
import CollatzFormal.Balances
import CollatzFormal.Return
import CollatzFormal.Deviation
import CollatzFormal.Stronger
import CollatzFormal.Longer
import CollatzFormal.Hit
import CollatzFormal.Mask
import CollatzFormal.LengthTest
import CollatzFormal.LocalJump
import CollatzFormal.InnerMask
import CollatzFormal.Distribution
import CollatzFormal.BalanceTest
import CollatzFormal.OrbitDrift
import CollatzFormal.Lifts
import CollatzFormal.PeriodicLift
import CollatzFormal.MinimumBudget
import CollatzFormal.EscapeTest
import CollatzFormal.VisitCover
import CollatzFormal.GrowthMasks
import CollatzFormal.Blocks
import CollatzFormal.Relative
import CollatzFormal.FourMark
import CollatzFormal.PairBound
import CollatzFormal.OffsetMass
import CollatzFormal.Neutral
import CollatzFormal.ShiftRuns
import CollatzFormal.Three

namespace Collatz
/-- End-to-end statement for the very first return of an odd integer.
No word, extremal witnesses or exponent bounds are supplied by the caller. -/
theorem firstReturnGap {n k : ℕ} (hk : 1 < k) (odd : Odd n)
    (ret : U^[k] n = n) (first : ∀ j, 0 < j → j < k → U^[j] n ≠ n) :
    ∃ u v : ℕ, (∀ i, U^[u] n ≤ U^[i] n ∧ U^[i] n ≤ U^[v] n) ∧
      (2+gap)*(U^[u] n : ℝ) < U^[v] n := by
  obtain ⟨w,c,_,e⟩ := (firstReturn hk odd).mp ⟨ret,first⟩
  have orbit (i) : U^[i] n = c.x i := by
    induction i with
    | zero => exact e.symm
    | succ i ih =>
      rw [Function.iterate_succ_apply',ih]
      exact (uniqueStep (c.odd _) (c.step i)).2.symm
  obtain ⟨u,v,b⟩ := c.limits
  exact ⟨u,v,by simpa only [orbit] using b,by simpa only [orbit] using T03 c u v b⟩

namespace Cycle
variable {w : Word} (c : Cycle w)

theorem ordinaryReturn : C^[w.k+S w.a w.k] (c.x 0) = c.x 0 := by
  have aux (i : ℕ) : C^[i+S w.a i] (c.x 0) = c.x i := by
    induction i with
    | zero => simp [S]
    | succ i ih =>
      have d := uniqueStep (c.odd _) (c.step i)
      have e : i+1+S w.a (i+1) = v (c.x i)+1+(i+S w.a i) := by
        rw [show S w.a (i+1) = S w.a i+w.a i from Finset.sum_range_succ _ _,d.1]
        omega
      rw [e,Function.iterate_add_apply,ih,ordinary (c.odd i),d.2]
  rw [aux]
  simpa using c.per 0

theorem atMod (i : ℕ) : c.x i = c.x (i%w.k) := by
  have aux (j : ℕ) : c.x (i%w.k+w.k*j) = c.x (i%w.k) := by
    induction j with
    | zero => simp
    | succ j ih => rw [Nat.mul_succ,← Nat.add_assoc,c.per,ih]
  simpa only [Nat.mod_add_div] using aux (i/w.k)

theorem uniquePred (i : ℕ) : ∃! y, (∃ j, c.x j = y) ∧ U y = c.x i := by
  obtain ⟨t,ht⟩ := c.pred i
  have e (j) := (uniqueStep (c.odd _) (c.step j)).2
  refine ⟨c.x t,⟨⟨t,rfl⟩,(e t).symm.trans ht⟩,?_⟩
  rintro y ⟨⟨j,rfl⟩,eq⟩
  have h : c.x (j+1) = c.x (t+1) := (e j).trans (eq.trans ht.symm)
  have p := w.len
  rw [c.atMod (j+1),c.atMod (t+1)] at h
  have m := c.inj _ _ (Nat.mod_lt _ (by omega)) (Nat.mod_lt _ (by omega)) h
  have g : j%w.k = t%w.k := by
    have d := congrArg (fun x => (x+(w.k-1))%w.k) m
    simp only [Nat.mod_add_mod, Nat.add_assoc,show 1+(w.k-1) = w.k by omega,Nat.add_mod_right] at d
    exact d
  rw [c.atMod j,c.atMod t,g]
end Cycle
end Collatz
