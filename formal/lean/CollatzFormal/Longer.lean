import CollatzFormal.Return

namespace Collatz.Cycle
variable {w : Word} (c : Cycle w) (u m : ℕ)
    (b : ∀ i, c.x u ≤ c.x i ∧ c.x i ≤ c.x m)
    (low : 27*c.x m + 37 < 64*c.x u)
    (tight : 4*c.x m < 9*c.x u + 5)

include b low in
private theorem down (i : ℕ) (h : 2*c.x m < 3*c.x i+1) :
    4*c.x (i+1) = 3*c.x i+1 := by
  have f := c.step i
  rcases c.binaryOfLow u m b low i with a|a
  · rw [a,pow_one] at f
    linarith only [f,h,(b (i+1)).2]
  rw [a] at f
  norm_num at f
  exact f

include b low in
private theorem up (i : ℕ) (h : 3*c.x i+1 < 4*c.x u) :
    2*c.x (i+1) = 3*c.x i+1 := by
  have f := c.step i
  rcases c.binaryOfLow u m b low i with a|a
  · rwa [a,pow_one] at f
  rw [a] at f
  norm_num at f
  linarith only [f,h,(b (i+1)).1]

include b low in
theorem fourFromMax :
    128*c.x (m+4) = 81*c.x m+143 := by
  have f := c.down u m b low m (by omega)
  have g := c.down u m b low (m+1) (by linarith only [f])
  have h := c.up u m b low (m+2) (by linarith only [f,g,low])
  have j := c.down u m b low (m+3) (by linarith only [f,g,h])
  linarith only [f,g,h,j]

include b tight in
theorem sixFromMin :
    512*c.x (u+6) = 729*c.x u+1085 := by
  have l := c.lowOfTight u m b tight
  have n := c.narrowMinimum u m b tight
  have f := c.step u
  rw [(c.minimum u (fun i => (b i).1)).1,pow_one] at f
  have g := c.down u m b l (u+1) (by linarith only [f,tight])
  have h := c.up u m b l (u+2) (by linarith only [f,g,n])
  have j := c.down u m b l (u+3) (by linarith only [f,g,h,tight,n])
  have r : 64*c.x (u+4) = 81*c.x u+85 := by linarith only [f,g,h,j]
  have s := c.up u m b l (u+4) (by linarith only [r,n])
  have t := c.down u m b l (u+5) (by linarith only [r,s,tight,n])
  linarith only [r,s,t]

private theorem minCRT (n t x : ℕ) (p : 128*n = 81*t+119) (q : 729*n+573 = 1024*x) :
    n % 82944 = 61435 := by
  have f : 128*(n:ℤ) = 81*t+119 := by exact_mod_cast p
  have g : 729*(n:ℤ)+573 = 1024*x := by exact_mod_cast q
  have e : (n:ℤ) = 82944*(26111*(t:ℤ)-57959*x+70792)+61435 := by linarith only [f,g]
  clear p q f g
  omega

private theorem maxCRT (n t x : ℕ) (p : 64*n = 81*t+119) (q : 81*n+15 = 256*x) :
    n % 20736 = 3233 := by
  have f : 64*(n:ℤ) = 81*t+119 := by exact_mod_cast p
  have g : 81*(n:ℤ)+15 = 256*x := by exact_mod_cast q
  have e : (n:ℤ) = 20736*(2657*(x:ℤ)-1064*t-1719)+3233 := by linarith only [f,g]
  clear p q f g
  omega

include b tight in
theorem extendedClasses :
    c.x u % 82944 = 61435 ∧ c.x m % 20736 = 3233 ∧
    (c.x m - 2*c.x u) % 20736 = 4779 := by
  have l := c.lowOfTight u m b tight
  have n : c.x u % 82944 = 61435 := by
    obtain ⟨t,ht⟩ := c.lowerSource u m b l
    obtain ⟨x,hx⟩ := c.odd (u+6)
    exact minCRT _ t x ht (by linarith only [hx,c.sixFromMin u m b tight])
  have a : c.x m % 20736 = 3233 := by
    obtain ⟨t,ht⟩ := c.upperSource u m b l tight
    obtain ⟨x,hx⟩ := c.odd (m+4)
    exact maxCRT _ t x ht (by linarith only [hx,c.fourFromMax u m b l])
  have big := c.J06 u m b
  exact ⟨n,a,by omega⟩

include b low in
private theorem fromRise (i : ℕ) (h : 3*c.x m+1 < 4*c.x i) :
    ∃ t, 2*c.x i = 3*c.x t+1 := by
  obtain ⟨t,ht⟩ := c.pred i
  have f := c.step t
  rw [ht] at f
  rcases c.binaryOfLow u m b low t with a|a
  · exact ⟨t,by rwa [a,pow_one] at f⟩
  rw [a] at f
  norm_num at f
  linarith only [f,h,(b t).2]

include b low in
private theorem fromFall (i : ℕ) (h : 2*c.x i < 3*c.x u+1) :
    ∃ t, 4*c.x i = 3*c.x t+1 := by
  obtain ⟨t,ht⟩ := c.pred i
  have f := c.step t
  rw [ht] at f
  rcases c.binaryOfLow u m b low t with a|a
  · rw [a,pow_one] at f
    linarith only [f,h,(b t).1]
  rw [a] at f
  norm_num at f
  exact ⟨t,f⟩

variable (inner : 243*c.x m+557 < 512*c.x u)

include inner in
theorem innerTight : 4*c.x m < 9*c.x u+5 := by linarith

include b inner in
theorem fifthSources :
    (∃ i, 256*c.x u = 243*c.x i+319) ∧ (∃ i, 128*c.x m = 243*c.x i+319) := by
  have h := c.innerTight u m inner
  have l := c.lowOfTight u m b h
  have r := c.fromRise u m b l
  have d := c.fromFall u m b l
  have n := c.narrowMinimum u m b h
  have z := c.J06 u m b
  constructor
  · obtain ⟨i,f⟩ := d u (by omega)
    obtain ⟨j,g⟩ := d i (by linarith only [f])
    obtain ⟨k,s⟩ := r j (by linarith only [f,g,l])
    obtain ⟨p,t⟩ := d k (by linarith only [f,g,s])
    have e : 128*c.x u = 81*c.x p+119 := by linarith only [f,g,s,t]
    obtain ⟨v,a⟩ := r p (by linarith only [e,inner])
    exact ⟨v,by linarith only [e,a]⟩
  · obtain ⟨i,f⟩ := r m (by linarith only [n,z])
    obtain ⟨j,g⟩ := d i (by linarith only [f,h])
    obtain ⟨k,s⟩ := r j (by linarith only [f,g,z,n])
    obtain ⟨p,t⟩ := d k (by linarith only [f,g,s,h,n])
    have e : 64*c.x m = 81*c.x p+119 := by linarith only [f,g,s,t]
    obtain ⟨v,a⟩ := r p (by linarith only [e,n,z])
    exact ⟨v,by linarith only [e,a]⟩

include b inner in
theorem sixFromMax : 1024*c.x (m+6) = 729*c.x m+1927 := by
  have h := c.innerTight u m inner
  have l := c.lowOfTight u m b h
  have a := c.fourFromMax u m b l
  have f := c.up u m b l (m+4) (by linarith only [a,inner])
  have g := c.down u m b l (m+5) (by linarith only [a,f])
  linarith only [a,f,g]

private theorem innerCRT (δ a b x y : ℕ) (p : 128*δ+243*a = 243*b)
    (q : 729*δ+2048*x = 2048*y+243) : δ % 497664 = 336555 := by
  have f : 128*(δ:ℤ)+243*a = 243*b := by exact_mod_cast p
  have g : 729*(δ:ℤ)+2048*x = 2048*y+243 := by exact_mod_cast q
  have e : (δ:ℤ) = 497664*((-16469)*((b:ℤ)-a)+(24371)*((y:ℤ)-x)+(2891))+336555 := by linarith only [f,g]
  clear p q f g
  omega

include b inner in
theorem innerClass :
    (c.x m - 2*c.x u) % 497664 = 336555 ∧ 3145517 ≤ c.x u := by
  have h := c.innerTight u m inner
  obtain ⟨⟨i,f⟩,⟨j,g⟩⟩ := c.fifthSources u m b inner
  have e := Nat.sub_add_cancel (show 2*c.x u ≤ c.x m by linarith only [c.J06 u m b])
  obtain ⟨x,hx⟩ := c.odd (u+6)
  obtain ⟨y,hy⟩ := c.odd (m+6)
  have r := innerCRT (c.x m - 2*c.x u) (c.x i) (c.x j) x y
    (by linarith only [e,f,g])
    (by linarith only [e,hx,hy,c.sixFromMin u m b h,c.sixFromMax u m b inner])
  have v := Nat.mod_le (c.x m - 2*c.x u) 497664
  rw [r] at v
  exact ⟨r,by linarith only [inner,e,v]⟩

end Collatz.Cycle
