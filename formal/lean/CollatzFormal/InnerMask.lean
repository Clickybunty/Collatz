import CollatzFormal.Longer

namespace Collatz.Cycle
variable {w : Word} (c : Cycle w) (u m : ℕ)
    (b : ∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x m)
    (inner : 243*c.x m+557 < 512*c.x u)

include b inner in
private theorem tailFive (i : ℕ) (hi : 2*c.x m < 3*c.x i+1)
    (lo : 20*c.x i ≤ 31*c.x u) : 256*c.x (i+5) = 243*c.x i+421 := by
  have tight := c.innerTight u m inner
  have bin := c.binaryOfLow u m b (c.lowOfTight u m b tight)
  have n := c.narrowMinimum u m b tight
  have d (j : ℕ) (h : 2*c.x m < 3*c.x j+1) : 4*c.x (j+1) = 3*c.x j+1 := by
    have e := c.step j
    rcases bin j with a|a
    · rw [a,pow_one] at e
      linarith only [e,h,(b (j+1)).2]
    rw [a] at e
    norm_num at e
    exact e
  have r (j : ℕ) (h : 3*c.x j+1 < 4*c.x u) : 2*c.x (j+1) = 3*c.x j+1 := by
    have e := c.step j
    rcases bin j with a|a
    · rwa [a,pow_one] at e
    rw [a] at e
    norm_num at e
    linarith only [e,h,(b (j+1)).1]
  have f := d i hi
  have g := r (i+1) (by linarith only [lo,n,f])
  have h := d (i+2) (by linarith only [f,g,hi])
  have j := r (i+3) (by linarith only [f,g,h,lo,n])
  have k := d (i+4) (by linarith only [f,g,h,j,hi])
  linarith only [f,g,h,j,k]

include b inner in
theorem elevenSteps :
    131072*c.x (u+11) = 177147*c.x u+479207 ∧
    262144*c.x (m+11) = 177147*c.x m+899365 := by
  have n := c.narrowMinimum u m b (c.innerTight u m inner)
  have f := c.sixFromMin u m b (c.innerTight u m inner)
  have g := c.sixFromMax u m b inner
  have p := c.tailFive u m b inner (u+6) (by linarith only [inner,f,n]) (by linarith only [f,n])
  have q := c.tailFive u m b inner (m+6) (by linarith only [g]) (by linarith only [g,inner,n])
  exact ⟨by linarith only [p,f],by linarith only [q,g]⟩

private theorem deltaCRT (δ x y : ℕ) (a : δ % 497664 = 336555)
    (f : 177147*δ + 524288*x = 524288*y + 59049) :
    δ % 127401984 = 101362347 := by
  obtain ⟨t,ht⟩ : ∃ t : ℕ, δ = 243*t := ⟨2048*(δ/497664)+1385,by omega⟩
  have p : 177147*(δ:ℤ)+524288*x = 524288*y+59049 := by exact_mod_cast f
  have q : (δ:ℤ) = 243*t := by exact_mod_cast ht
  have e : (δ:ℤ) = 127401984*(1497515*(t:ℤ)-18239*((y:ℤ)-x)-2055)+101362347 :=
    by linarith only [p,q]
  clear p q a f ht
  omega

private theorem minCRT20 (n t x : ℕ) (p : 256*n = 243*t+319)
    (q : 177147*n+348135 = 262144*x) : n % 63700992 = 40786939 := by
  have f : 256*(n:ℤ) = 243*t+319 := by exact_mod_cast p
  have g : 177147*(n:ℤ)+348135 = 262144*x := by exact_mod_cast q
  have e : (n:ℤ) = 63700992*(7074052*(t:ℤ)-11028287*x+23932404)+40786939 :=
    by linarith only [f,g]
  clear p q f g
  omega

include b inner in
theorem innerGrid :
    (c.x m-2*c.x u) % 127401984 = 101362347 ∧
    c.x u % 63700992 = 40786939 ∧ 996301819 ≤ c.x u := by
  obtain ⟨f,g⟩ := c.elevenSteps u m b inner
  obtain ⟨x,hx⟩ := c.odd (u+11)
  obtain ⟨y,hy⟩ := c.odd (m+11)
  obtain ⟨i,hi⟩ := (c.fifthSources u m b inner).1
  have n := minCRT20 _ _ x hi (by linarith only [f,hx])
  have e := Nat.sub_add_cancel (show 2*c.x u ≤ c.x m by linarith only [c.J06 u m b])
  have d := deltaCRT _ x y (c.innerClass u m b inner).1 (by linarith only [f,g,hx,hy,e])
  have le := Nat.mod_le (c.x m-2*c.x u) 127401984
  rw [d] at le
  have l : 947348111 ≤ c.x u := by linarith only [e,inner,le]
  refine ⟨d,n,?_⟩
  clear f g hx hy hi e d le
  omega
end Collatz.Cycle
